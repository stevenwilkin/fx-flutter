import 'package:http/http.dart' as http;

class FxRates {
  final String apiUrl;

  FxRates(this.apiUrl);

  Future<String> get() async {
    final response = await http.get(Uri.parse(apiUrl));
    return response.body;
  }
}
