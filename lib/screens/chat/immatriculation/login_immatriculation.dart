// import 'package:automoto/screens/chat/immatriculation/call_immatriculation.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// class LoginImmatriculation extends StatefulWidget {
//   @override
//   _LoginImmatriculationState createState() => _LoginImmatriculationState();
// }

// class _LoginImmatriculationState extends State<LoginImmatriculation> {
//   bool _isLoading = false;
//   String? _selectedImmatriculation;
//   List<String> _immatriculationList = []; // List of registration numbers
//   String? _errorMessage;

//   @override
//   void initState() {
//     super.initState();
//     _fetchVehicleList();
//   }

//   // Fetch the vehicle list from the API
//   Future<void> _fetchVehicleList() async {
//     setState(() {
//       _isLoading = true;
//     });

//     try {
//       final response =
//           await http.get(Uri.parse('https://your-api-endpoint/vehicles'));

//       if (response.statusCode == 200) {
//         // Assuming the response contains a list of registration numbers
//         // Replace this with the actual data from your API response
//         setState(() {
//           _immatriculationList = [
//             'ABC1234',
//             'XYZ5678',
//             'LMN9012', // Sample data, replace with actual
//           ];
//           _isLoading = false;
//         });
//       } else {
//         setState(() {
//           _isLoading = false;
//           _errorMessage = 'Failed to fetch vehicle data.';
//         });
//       }
//     } catch (error) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'Error: $error';
//       });
//     }
//   }

//   // Proceed to the next screen based on the selected vehicle
//   void _proceed() {
//     if (_selectedImmatriculation != null) {
//       // Proceed to next screen with the selected immatriculation
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => CallImmatriculationPage(),
//         ),
//       );
//     } else {
//       setState(() {
//         _errorMessage = 'Please select a vehicle.';
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Choose Vehicle Immatriculation')),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             if (_isLoading)
//               Center(child: CircularProgressIndicator())
//             else ...[
//               DropdownButton<String>(
//                 hint: Text('Select Vehicle Immatriculation'),
//                 value: _selectedImmatriculation,
//                 onChanged: (String? newValue) {
//                   setState(() {
//                     _selectedImmatriculation = newValue;
//                   });
//                 },
//                 items: _immatriculationList
//                     .map<DropdownMenuItem<String>>((String value) {
//                   return DropdownMenuItem<String>(
//                     value: value,
//                     child: Text(value),
//                   );
//                 }).toList(),
//               ),
//               SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: _proceed,
//                 child: Text('Se connecter'),
//               ),
//             ],
//             if (_errorMessage != null) ...[
//               SizedBox(height: 20),
//               Text(
//                 _errorMessage!,
//                 style: TextStyle(color: Colors.red),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:automoto/screens/chat/immatriculation/call_immatriculation.dart';

class LoginImmatriculation extends StatefulWidget {
  @override
  _LoginImmatriculationState createState() => _LoginImmatriculationState();
}

class _LoginImmatriculationState extends State<LoginImmatriculation> {
  bool _isLoading = false;
  String? _selectedImmatriculation;
  List<String> _immatriculationList = []; // List of registration numbers
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchVehicleList();
  }

  // Fetch the vehicle list from the API
  Future<void> _fetchVehicleList() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // final response =
      //     await http.get(Uri.parse('https://your-api-endpoint/vehicles'));

      // if (response.statusCode == 200) {
      setState(() {
        _immatriculationList = [
          'ABC1234',
          'XYZ5678',
          'LMN9012', // Sample data, replace with actual
        ];
        _isLoading = false;
      });
      // } else {
      //   setState(() {
      //     _isLoading = false;
      //     _errorMessage = 'Failed to fetch vehicle data.';
      //   });
      // }
    } catch (error) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Error: $error';
      });
    }
  }

  // Proceed to the next screen based on the selected vehicle
  void _proceed() {
    if (_selectedImmatriculation != null) {
      // Proceed to next screen with the selected immatriculation
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CallImmatriculationPage(),
        ),
      );
    } else {
      setState(() {
        _errorMessage = 'Please select a vehicle.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Choose Vehicle Immatriculation'),
        backgroundColor: Colors.blueGrey, // Auto-related color
        elevation: 4.0,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isLoading)
              Center(child: CircularProgressIndicator())
            else ...[
              // Dropdown to select vehicle immatriculation
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: DropdownButton<String>(
                  hint: Text(
                    'Select Vehicle Immatriculation',
                    style: TextStyle(color: Colors.black54),
                  ),
                  value: _selectedImmatriculation,
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedImmatriculation = newValue;
                    });
                  },
                  isExpanded: true,
                  items: _immatriculationList
                      .map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
              SizedBox(height: 20),
              // Connect button styled
              ElevatedButton(
                onPressed: _proceed,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text(
                    'Connect',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent, // Match with theme
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 30),
                ),
              ),
            ],
            if (_errorMessage != null) ...[
              SizedBox(height: 20),
              Text(
                _errorMessage!,
                style: TextStyle(color: Colors.red, fontSize: 16),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
