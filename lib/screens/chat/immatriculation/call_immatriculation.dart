import 'package:automoto/screens/chat/call/incomingcall.dart';
import 'package:automoto/widgets/data/country_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CallImmatriculationPage extends StatefulWidget {
  @override
  _CallImmatriculationPageState createState() =>
      _CallImmatriculationPageState();
}

class _CallImmatriculationPageState extends State<CallImmatriculationPage> {
  TextEditingController _immatriculationController = TextEditingController();
  String? _immatriculation;
  String? _errorMessage;
  CountryData? _selectedCountry;
  String _infoMessage =
      "Select a country and enter the immatriculation number.";

  // Info messages based on countries
  final Map<String, String> countryInfo = {
    'France':
        'A French immatriculation plate is 7 characters long (2 letters, 3 digits, 2 letters).',
    'Germany':
        'A German immatriculation plate typically consists of 1-3 letters followed by 1-4 digits.',
    'Italy':
        'An Italian immatriculation plate is a 2-letter code followed by 6 digits.',
    'Madagascar':
        'A Madagascan immatriculation plate follows a format of 2 letters followed by 4 digits and 2 letters.',
  };

  void _makeCall() {
    setState(() {
      _errorMessage = null; // Reset any error message

      // Validate immatriculation input based on selected country
      if (_immatriculationController.text.isEmpty) {
        _errorMessage = 'Please enter a valid immatriculation number.';
        return;
      }

      if (_selectedCountry?.name == 'France' &&
          !_immatriculationController.text
              .contains(RegExp(r'^[A-Z]{2}\d{3}[A-Z]{2}$'))) {
        _errorMessage = 'Invalid French immatriculation format.';
        return;
      }

      _immatriculation = _immatriculationController.text;
    });

    // Call your API or trigger the action with the immatriculation here
    print('Making call with immatriculation: $_immatriculation');

    // Navigate to the next screen with the immatriculation
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => IncomingCallScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Enter Vehicle Immatriculation')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dropdown for country selection
            DropdownButton<CountryData>(
              value: _selectedCountry,
              hint: Text("Select Country"),
              onChanged: (CountryData? newValue) {
                setState(() {
                  _selectedCountry = newValue;
                  // Update the info message based on the selected country
                  _infoMessage = countryInfo[newValue?.name] ??
                      'Select a country and enter the immatriculation number.';
                });
              },
              items: countries
                  .map<DropdownMenuItem<CountryData>>((CountryData country) {
                return DropdownMenuItem<CountryData>(
                  value: country,
                  child: Text(country.name),
                );
              }).toList(),
            ),
            SizedBox(height: 10),
            // Row with country flag and information icon
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Country Flag SVG based on the selected country
                _selectedCountry != null
                    ? SvgPicture.network(
                        _selectedCountry!.flagUrl,
                        width: 40,
                        height: 40,
                      )
                    : Container(),
                // Information Icon on the Right
                MouseRegion(
                  onEnter: (_) {
                    setState(() {
                      _infoMessage = countryInfo[_selectedCountry?.name] ??
                          "Select a country and enter the immatriculation number.";
                    });
                  },
                  onExit: (_) {
                    setState(() {
                      _infoMessage = countryInfo[_selectedCountry?.name] ??
                          "Select a country and enter the immatriculation number.";
                    });
                  },
                  child: Icon(
                    Icons.info_outline,
                    size: 40,
                    color: Colors.blueAccent,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              'Enter Immatriculation:',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _immatriculationController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Immatriculation',
                hintText: 'Enter vehicle immatriculation',
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _makeCall,
              child: Text('Lancer appel'),
            ),
            SizedBox(height: 20),
            // Display info message
            Text(
              _infoMessage,
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            if (_errorMessage != null) ...[
              SizedBox(height: 10),
              Text(
                _errorMessage!,
                style: TextStyle(color: Colors.red),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// import 'package:automoto/screens/chat/call/incomingcall.dart';
// import 'package:automoto/utils/validation/country_immatriculation_validation.dart';
// import 'package:flutter/material.dart';

// class CallImmatriculationPage extends StatefulWidget {
//   @override
//   _CallImmatriculationPageState createState() =>
//       _CallImmatriculationPageState();
// }

// class _CallImmatriculationPageState extends State<CallImmatriculationPage> {
//   TextEditingController _immatriculationController = TextEditingController();
//   String? _immatriculation;
//   String? _errorMessage;
//   String? _selectedCountry;
//   String _infoMessage =
//       "Select a country and enter the immatriculation number.";

//   void _makeCall() {
//     setState(() {
//       _errorMessage = null; // Reset any error message

//       // Validate immatriculation input based on selected country
//       _errorMessage = CountryImmatriculationValidator.validateImmatriculation(
//           _selectedCountry ?? '', _immatriculationController.text);

//       if (_errorMessage != null) {
//         return; // Stop if validation fails
//       }

//       _immatriculation = _immatriculationController.text;
//     });

//     // Call your API or trigger the action with the immatriculation here
//     print('Making call with immatriculation: $_immatriculation');

//     // Navigate to the next screen with the immatriculation
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => IncomingCallScreen(),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Enter Vehicle Immatriculation')),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Dropdown for country selection
//             DropdownButton<String>(
//               value: _selectedCountry,
//               hint: Text("Select Country"),
//               onChanged: (String? newValue) {
//                 setState(() {
//                   _selectedCountry = newValue;
//                   // Update the info message based on the selected country
//                   _infoMessage = CountryImmatriculationValidator.getCountryInfo(
//                       newValue ?? '');
//                 });
//               },
//               items: <String>['France', 'Germany', 'Italy', 'Madagascar']
//                   .map<DropdownMenuItem<String>>((String value) {
//                 return DropdownMenuItem<String>(
//                   value: value,
//                   child: Text(value),
//                 );
//               }).toList(),
//             ),
//             SizedBox(height: 10),
//             Text(
//               'Enter Immatriculation:',
//               style: TextStyle(fontSize: 18),
//             ),
//             SizedBox(height: 10),
//             TextField(
//               controller: _immatriculationController,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(),
//                 labelText: 'Immatriculation',
//                 hintText: 'Enter vehicle immatriculation',
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _makeCall,
//               child: Text('Lancer appel'),
//             ),
//             SizedBox(height: 20),
//             // Display info message
//             Text(
//               _infoMessage,
//               style: TextStyle(color: Colors.grey, fontSize: 16),
//             ),
//             if (_errorMessage != null) ...[
//               SizedBox(height: 10),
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
