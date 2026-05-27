import 'package:http/http.dart' as http;

class ApiClient {
  // สร้างอินสแตนซ์เดียวของ http.Client
  static final http.Client _client = http.Client();

  // ป้องกันการสร้างอินสแตนซ์ใหม่
  ApiClient._();

  // ให้เข้าถึงอินสแตนซ์เดียว
  static http.Client get instance => _client;
}