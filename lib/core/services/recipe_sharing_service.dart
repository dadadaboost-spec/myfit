import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../db/isar_provider.dart';
import '../db/isar_query_ext.dart';
import '../models/product.dart';
import '../models/recipe.dart';

const _schemaVersion = 'myfit.recipe/v1';
const _deepLinkScheme = 'myfit';

class RecipeSharePayload {
  RecipeSharePayload({required this.recipe, required this.json});
  final Recipe recipe;
  final Map<String, dynamic> json;
}

class RecipeSharingService {
  RecipeSharingService(this.isar);
  final Isar isar;

  /// Сериализует рецепт + продукты-зависимости в JSON.
  Future<Map<String, dynamic>> packRecipe(Recipe r) async {
    final productMap = <String, Map<String, dynamic>>{};
    for (final ing in r.ingredients) {
      if (productMap.containsKey(ing.productExternalId)) continue;
      final p = await isar.products
          .filter()
          .externalIdEqualTo(ing.productExternalId)
          .findFirstAny();
      if (p != null) productMap[ing.productExternalId] = _productToJson(p);
    }
    return {
      'schema': _schemaVersion,
      'recipe': _recipeToJson(r),
      'products': productMap,
    };
  }

  /// Делится как deep-link (короткий рецепт) или файлом (длинный).
  Future<void> share(Recipe r) async {
    final json = await packRecipe(r);
    final encoded = _encodeForLink(json);
    final url = '$_deepLinkScheme://recipe?d=$encoded';

    // Лимит iOS на URL длинноват, но Safari режет ~80 КБ. Если deep-link < 6 КБ — шарим ссылкой,
    // иначе — файлом .myfit-recipe.
    if (url.length < 6000) {
      await Share.share(url, subject: r.name);
    } else {
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/${r.externalId}.myfit-recipe');
      await file.writeAsString(jsonEncode(json));
      await Share.shareXFiles(
        [XFile(file.path, mimeType: 'application/json', name: '${r.name}.myfit-recipe')],
      );
    }
  }

  /// Распарсить ссылку myfit://recipe?d=<b64gz-json>
  /// Возвращает null если URL не наш или повреждён.
  Future<RecipeSharePayload?> tryDecodeUri(Uri uri) async {
    if (uri.scheme != _deepLinkScheme) return null;
    if (uri.host != 'recipe') return null;
    final data = uri.queryParameters['d'];
    if (data == null) return null;
    try {
      final json = _decodeFromLink(data);
      return _payloadFromJson(json);
    } catch (_) {
      return null;
    }
  }

  /// Распарсить файл .myfit-recipe
  Future<RecipeSharePayload?> tryDecodeFile(File file) async {
    try {
      final json = jsonDecode(await file.readAsString()) as Map<String, dynamic>;
      return _payloadFromJson(json);
    } catch (_) {
      return null;
    }
  }

  RecipeSharePayload? _payloadFromJson(Map<String, dynamic> json) {
    if (json['schema'] != _schemaVersion) return null;
    final r = _recipeFromJson(json['recipe'] as Map<String, dynamic>);
    return RecipeSharePayload(recipe: r, json: json);
  }

  /// Импорт: сохраняет продукты-зависимости + сам рецепт. Перезаписывает по externalId.
  Future<void> importPayload(RecipeSharePayload payload) async {
    final productsJson = (payload.json['products'] as Map?)?.cast<String, dynamic>() ?? const {};
    await isar.writeTxn(() async {
      for (final entry in productsJson.entries) {
        final pjson = (entry.value as Map).cast<String, dynamic>();
        final p = _productFromJson(pjson)..isCustom = true;
        await isar.products.put(p);
      }
      await isar.recipes.put(payload.recipe);
    });
  }

  // ---------- сериализация ----------

  Map<String, dynamic> _recipeToJson(Recipe r) => {
        'externalId': r.externalId,
        'name': r.name,
        'servings': r.servings,
        'tags': r.tags,
        'ingredients': r.ingredients.map((i) => {
              'productExternalId': i.productExternalId,
              'grams': i.grams,
              'note': i.note,
              'alt': i.alt,
              if (i.sourceProductExternalId != null)
                'from': {'productExternalId': i.sourceProductExternalId, 'grams': i.sourceGrams},
            }).toList(),
        'steps': r.steps.map((s) => {
              'text': s.text,
              'timerSec': s.timerSec,
              'warning': s.warning,
            }).toList(),
      };

  Recipe _recipeFromJson(Map<String, dynamic> j) {
    return Recipe()
      ..externalId = j['externalId'] as String
      ..name = j['name'] as String
      ..servings = (j['servings'] as num?)?.toInt() ?? 1
      ..tags = ((j['tags'] as List?) ?? const []).cast<String>()
      ..ingredients = ((j['ingredients'] as List?) ?? const []).cast<Map>().map((i) {
        final m = i.cast<String, dynamic>();
        final from = (m['from'] as Map?)?.cast<String, dynamic>();
        return RecipeIngredient()
          ..productExternalId = m['productExternalId'] as String
          ..grams = (m['grams'] as num).toDouble()
          ..note = m['note'] as String?
          ..alt = m['alt'] as String?
          ..sourceProductExternalId = from?['productExternalId'] as String?
          ..sourceGrams = (from?['grams'] as num?)?.toDouble();
      }).toList()
      ..steps = ((j['steps'] as List?) ?? const []).cast<Map>().map((s) {
        final m = s.cast<String, dynamic>();
        return RecipeStep()
          ..text = m['text'] as String
          ..timerSec = (m['timerSec'] as num?)?.toInt()
          ..warning = m['warning'] as String?;
      }).toList();
  }

  Map<String, dynamic> _productToJson(Product p) => {
        'externalId': p.externalId,
        'name': p.name,
        'kcal100': p.kcal100,
        'p100': p.p100,
        'f100': p.f100,
        'c100': p.c100,
        'category': p.category,
      };

  Product _productFromJson(Map<String, dynamic> j) {
    return Product()
      ..externalId = j['externalId'] as String
      ..name = j['name'] as String
      ..kcal100 = (j['kcal100'] as num).toDouble()
      ..p100 = (j['p100'] as num).toDouble()
      ..f100 = (j['f100'] as num).toDouble()
      ..c100 = (j['c100'] as num).toDouble()
      ..category = (j['category'] as String?) ?? 'прочее';
  }

  String _encodeForLink(Map<String, dynamic> json) {
    final bytes = utf8.encode(jsonEncode(json));
    final gz = GZipEncoder().encode(bytes) as List<int>;
    return base64Url.encode(gz).replaceAll('=', '');
  }

  Map<String, dynamic> _decodeFromLink(String b64) {
    var pad = b64;
    while (pad.length % 4 != 0) {
      pad += '=';
    }
    final gz = base64Url.decode(pad);
    final bytes = GZipDecoder().decodeBytes(gz);
    return jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
  }
}

final recipeSharingServiceProvider = FutureProvider<RecipeSharingService>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  return RecipeSharingService(isar);
});
