import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../config.dart';
import '../models/saving_entry.dart';

/// Abstraksi sumber data (API + file lokal) agar mudah dites dengan fake.
abstract class SavingsRepository {
  Future<List<SavingEntry>> loadLocal();
  Future<void> saveLocal(List<SavingEntry> items);
  Future<List<SavingEntry>> fetchInitial();
  Future<void> postEntry(SavingEntry entry);
  Future<void> deleteEntry(int id);
}

class ApiSavingsRepository implements SavingsRepository {
  ApiSavingsRepository({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static const _timeout = Duration(seconds: 15);
  static const _headers = {'Content-Type': 'application/json; charset=UTF-8'};

  Future<File> _file() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/savings.json');
  }

  @override
  Future<List<SavingEntry>> loadLocal() async {
    try {
      final f = await _file();
      if (!await f.exists()) return [];
      final data = jsonDecode(await f.readAsString()) as List<dynamic>;
      return data
          .map((e) => SavingEntry.fromJson(e as Map<String, dynamic>))
          .toList();
    } on FormatException {
      return [];
    }
  }

  @override
  Future<void> saveLocal(List<SavingEntry> items) async {
    final f = await _file();
    await f.writeAsString(jsonEncode(items.map((e) => e.toJson()).toList()));
  }

  @override
  Future<List<SavingEntry>> fetchInitial() async {
    final res = await _client
        .get(Uri.parse('$apiBase/posts?_limit=5'))
        .timeout(_timeout);
    if (res.statusCode != 200) {
      throw HttpException('GET failed: ${res.statusCode}');
    }
    final list = jsonDecode(res.body) as List<dynamic>;
    return list
        .map((e) => SavingEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> postEntry(SavingEntry entry) async {
    final res = await _client
        .post(Uri.parse('$apiBase/posts'),
            headers: _headers, body: jsonEncode(entry.toPostJson()))
        .timeout(_timeout);
    if (res.statusCode != 201) {
      throw HttpException('POST failed: ${res.statusCode}');
    }
  }

  @override
  Future<void> deleteEntry(int id) async {
    final res = await _client
        .delete(Uri.parse('$apiBase/posts/$id'))
        .timeout(_timeout);
    if (res.statusCode != 200) {
      throw HttpException('DELETE failed: ${res.statusCode}');
    }
  }
}
