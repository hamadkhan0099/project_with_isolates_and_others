import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../models/qoutes.dart';
import '../services/dio_client.dart';
import '../utils/json_parser.dart';

class QuoteRepository {
  final Dio dio;

  QuoteRepository() : dio = DioClient.create();

  Future<List<Quote>> getQuotes() async {
    final response = await dio.get('/quotes');

    return compute(parseQuotes, response.data);
  }


}
