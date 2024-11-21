import 'package:automoto/api/api_localisation.dart';
import 'package:automoto/models/commune.dart';
import 'package:automoto/models/address.dart';
import 'package:automoto/models/departement.dart';
import 'package:automoto/models/region.dart';

class LocalisationRepository {
  final ApiLocalisation api = ApiLocalisation();

  Future<List<Region>> fetchRegions() async {
    List<dynamic> data = await api.fetchRegions();
    return data.map((item) => Region.fromJson(item)).toList();
  }

  Future<List<Departement>> fetchDepartments(String item) async {
    List<dynamic> data = await api.fetchDepartments(item);
    return data.map((item) => Departement.fromJson(item)).toList();
  }

  Future<List<Commune>> fetchCommunes(String item) async {
    List<dynamic> data = await api.fetchCommunes(item);
    return data.map((item) => Commune.fromJson(item)).toList();
  }

  // Future<List<Address>> fetchAddressDetails(
  //     String address, List<String> codepostal) async {
  //   List<dynamic> data = await api.fetchAddressDetails(address, codepostal);
  //   return data.map((item) => Address.fromJson(item)).toList();
  // }

  Future<Map<String, dynamic>> fetchAddressDetails(
      String address, List<String> postalCodes) async {
    try {
      // Fetch data from API
      Map<String, dynamic> fetchedData =
          await api.fetchAddressDetails(address, postalCodes);

      // Check if address details exist
      List<Map<String, dynamic>> addressDetails =
          List<Map<String, dynamic>>.from(fetchedData['addressDetails'] ?? []);

      // Map the data to Address objects
      List<Address> addresses =
          addressDetails.map((item) => Address.fromJson(item)).toList();

      // Return both the addressDetails and the original data
      return {'addressDetails': addresses, 'data': fetchedData['data']};
    } catch (e) {
      // Handle errors
      print('Error fetching address details: $e');
      return {
        'addressDetails': [],
        'data': {}
      }; // Return empty list and empty data in case of error
    }
  }
}
