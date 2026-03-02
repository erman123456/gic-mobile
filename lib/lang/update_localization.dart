import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:csv/csv.dart';
import 'package:http/http.dart' as http;

void main() {
  updateLocalizationFile();
}

Future updateLocalizationFile() async {
  //the document id for your google sheet
  const documentId = "1D6t3h3jwoMO6FdussgPBjMVtqrnH6V5i1XVZvZMygA0";
  //the sheetid of your google sheet
  const sheetId = "0";

  String phraseKey = '';
  final List<LocalizationModel> localizations = [];
  // ignore: leading_newlines_in_multiline_strings
  String localizationFile = """import 'package:get/get.dart';

class Localization extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    """;

  try {
    const url =
        'https://docs.google.com/spreadsheets/d/$documentId/export?format=csv&id=$documentId&gid=$sheetId';

    stdout.writeln();
    stdout.writeln('---------------------------------------');
    stdout.writeln('Downloading Google sheet url "$url" ...');
    stdout.writeln('---------------------------------------');
    final response = await http
        .get(Uri.parse(url), headers: {'accept': 'text/csv;charset=UTF-8'});

    // print('Google sheet csv:\n ${response.body}');

    final bytes = response.bodyBytes.toList();
    final csv = Stream<List<int>>.fromIterable([bytes]);

    final fields = await csv
        .transform(utf8.decoder)
        .transform(const CsvToListConverter(
          shouldParseNumbers: false,
        ))
        .toList();

    final index = fields[0]
        .cast<String>()
        .map(_uniformizeKey)
        .takeWhile((x) => x.isNotEmpty)
        .toList();

    for (var r = 1; r < fields.length; r++) {
      final rowValues = fields[r];

      /// Creating a map
      final row = Map<String, String>.fromEntries(
        rowValues
            .asMap()
            .entries
            .where(
              (e) => e.key < index.length,
            )
            .map(
              (e) => MapEntry(index[e.key], e.value.toString()),
            ),
      );

      row.forEach((key, value) {
        if (key == 'key') {
          phraseKey = value;
        } else {
          bool languageAdded = false;
          // ignore: avoid_function_literals_in_foreach_calls
          localizations.forEach((element) {
            if (element.language == key) {
              element.phrases.add(PhraseModel(key: phraseKey, phrase: value));
              languageAdded = true;
            }
          });
          if (languageAdded == false) {
            localizations.add(LocalizationModel(
                language: key,
                phrases: [PhraseModel(key: phraseKey, phrase: value)]));
          }
        }
      });
    }

    // ignore: avoid_function_literals_in_foreach_calls
    localizations.forEach((localization) {
      final language = localization.language;
      final currentLanguageTextCode = "'$language': {\n";
      localizationFile = localizationFile + currentLanguageTextCode;
      // ignore: avoid_function_literals_in_foreach_calls
      localization.phrases.forEach((phrase) {
        final phraseKey = phrase.key;
        // ignore: unnecessary_raw_strings, unnecessary_string_escapes
        final phrasePhrase = phrase.phrase.replaceAll(r"'", "\\\'");
        final currentPhraseTextCode = "'$phraseKey': '$phrasePhrase',\n";
        localizationFile = localizationFile + currentPhraseTextCode;
      });
      const currentLanguageCodeEnding = "},\n";
      localizationFile = localizationFile + currentLanguageCodeEnding;
    });
    const String fileEnding = """
        };
      }
      """;
    localizationFile = localizationFile + fileEnding;

    stdout.writeln();
    stdout.writeln('---------------------------------------');
    stdout.writeln('Saving localization.g.dart');
    stdout.writeln('---------------------------------------');
    final file = File('localization.g.dart');
    await file.writeAsString(localizationFile);
    stdout.writeln('Done...');
  } catch (e) {
    //output error
    stderr.writeln('error: networking error');
    stderr.writeln(e.toString());
  }
}

String _uniformizeKey(String key) {
  // ignore: parameter_assignments, join_return_with_assignment
  key = key.trim().replaceAll('\n', '').toLowerCase();
  return key;
}

//Localization Model
class LocalizationModel {
  final String language;
  final List<PhraseModel> phrases;

  LocalizationModel({
    required this.language,
    required this.phrases,
  });

  factory LocalizationModel.fromMap(Map data) {
    return LocalizationModel(
      language: data['language'].toString(),
      phrases: (data['phrases'] as List)
          .map((v) => PhraseModel.fromMap(v as Map<dynamic, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        "language": language,
        "phrases": List<dynamic>.from(phrases.map((x) => x.toJson())),
      };
}

class PhraseModel {
  String key;
  String phrase;

  PhraseModel({required this.key, required this.phrase});

  factory PhraseModel.fromMap(Map data) {
    return PhraseModel(
      key: data['key'].toString(),
      phrase: data['phrase']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        "key": key,
        "phrase": phrase,
      };
}
