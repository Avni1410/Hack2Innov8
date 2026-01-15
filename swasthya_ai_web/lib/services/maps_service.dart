import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/hospital.dart';

class MapsService {
  static const String apiKey = "YOUR_API_KEY";

  static Future<List<Hospital>> getNearbyHospitals(double lat, double lng) async {
    final url =
        "https://maps.googleapis.com/maps/api/place/nearbysearch/json"
        "?location=$lat,$lng&radius=5000&type=hospital&key=$apiKey";

    final response = await http.get(Uri.parse(url));
    final data = json.decode(response.body);

    List results = data['results'] ?? [];
    return results.map((h) => Hospital(
      name: h['name'],
      lat: h['geometry']['location']['lat'],
      lng: h['geometry']['location']['lng'],
    )).toList();
  }
}
