import '../models/qoutes.dart';

List<Quote> parseQuotes(dynamic json) {
  final Map<String, dynamic> data = json as Map<String, dynamic>;

  final List<dynamic> quotes = data['quotes'];

  return quotes
      .map((e) => Quote.fromJson(e as Map<String, dynamic>))
      .toList();
}