// import 'package:automoto/models/annonce.dart';
// import 'package:flutter/material.dart';

// class AddAnnonceForm extends StatefulWidget {
//   final Function(Annonce) onAdd;

//   AddAnnonceForm({required this.onAdd});

//   @override
//   _AddAnnonceFormState createState() => _AddAnnonceFormState();
// }

// class _AddAnnonceFormState extends State<AddAnnonceForm> {
//   final _formKey = GlobalKey<FormState>();
//   String? title;
//   String? description;
//   String? type;
//   String? transactionType;
//   double? price;
//   String? imageUrl;
//   bool isSold = false;
//   bool isExchanged = false;
//   bool isDeposited = false;
//   DateTime? datePublication;
//   DateTime? dateExpiration;

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Form(
//         key: _formKey,
//         child: Column(
//           children: [
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Title'),
//               onSaved: (value) => title = value,
//               validator: (value) =>
//                   value!.isEmpty ? 'Please enter a title' : null,
//             ),
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Description'),
//               onSaved: (value) => description = value,
//               validator: (value) =>
//                   value!.isEmpty ? 'Please enter a description' : null,
//             ),
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Type'),
//               onSaved: (value) => type = value,
//               validator: (value) =>
//                   value!.isEmpty ? 'Please enter a type' : null,
//             ),
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Transaction Type'),
//               onSaved: (value) => transactionType = value,
//               validator: (value) =>
//                   value!.isEmpty ? 'Please enter a transaction type' : null,
//             ),
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Price'),
//               keyboardType: TextInputType.number,
//               onSaved: (value) => price = double.tryParse(value!),
//               validator: (value) =>
//                   value!.isEmpty ? 'Please enter a price' : null,
//             ),
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Image URL'),
//               onSaved: (value) => imageUrl = value,
//               validator: (value) =>
//                   value!.isEmpty ? 'Please enter an image URL' : null,
//             ),
//             SwitchListTile(
//               title: Text('Is Sold'),
//               value: isSold,
//               onChanged: (bool value) {
//                 setState(() {
//                   isSold = value;
//                 });
//               },
//             ),
//             SwitchListTile(
//               title: Text('Is Exchanged'),
//               value: isExchanged,
//               onChanged: (bool value) {
//                 setState(() {
//                   isExchanged = value;
//                 });
//               },
//             ),
//             SwitchListTile(
//               title: Text('Is Deposited'),
//               value: isDeposited,
//               onChanged: (bool value) {
//                 setState(() {
//                   isDeposited = value;
//                 });
//               },
//             ),
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Date of Publication'),
//               keyboardType: TextInputType.datetime,
//               onSaved: (value) {
//                 datePublication = DateTime.tryParse(value!);
//               },
//               validator: (value) =>
//                   value!.isEmpty ? 'Please enter a publication date' : null,
//             ),
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Date of Expiration'),
//               keyboardType: TextInputType.datetime,
//               onSaved: (value) {
//                 dateExpiration = DateTime.tryParse(value!);
//               },
//               validator: (value) =>
//                   value!.isEmpty ? 'Please enter an expiration date' : null,
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 if (_formKey.currentState!.validate()) {
//                   _formKey.currentState!.save();
//                   widget.onAdd(Annonce(
//                     id: 0, // You can set the id as needed or handle it in your repository
//                     title: title!,
//                     description: description!,
//                     type: type!,
//                     transactionType: transactionType!,
//                     price: price,
//                     isSold: isSold,
//                     isExchanged: isExchanged,
//                     isDeposited: isDeposited,
//                     datePublication: datePublication,
//                     dateExpiration: dateExpiration,
//                     imageUrl: imageUrl,
//                     isActive: true, // Set the default value for isActive
//                   ));
//                   Navigator.pop(context); // Close the modal after adding
//                 }
//               },
//               child: Text('Add Annonce'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:automoto/models/annonce.dart';
import 'package:flutter/material.dart';

class AddAnnonceForm extends StatefulWidget {
  final Function(Annonce) onAdd;

  AddAnnonceForm({required this.onAdd});

  @override
  _AddAnnonceFormState createState() => _AddAnnonceFormState();
}

class _AddAnnonceFormState extends State<AddAnnonceForm> {
  final _formKey = GlobalKey<FormState>();
  String? title;
  String? description;
  String? type;
  String? transactionType;
  double? price;
  String? imageUrl;
  bool isSold = false;
  bool isExchanged = false;
  bool isDeposited = false;
  DateTime? datePublication;
  DateTime? dateExpiration;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Add Annonce',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                _buildTextField(
                  label: 'Title',
                  onSaved: (value) => title = value,
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter a title' : null,
                ),
                _buildTextField(
                  label: 'Description',
                  onSaved: (value) => description = value,
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter a description' : null,
                ),
                _buildTextField(
                  label: 'Type',
                  onSaved: (value) => type = value,
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter a type' : null,
                ),
                _buildTextField(
                  label: 'Transaction Type',
                  onSaved: (value) => transactionType = value,
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter a transaction type' : null,
                ),
                _buildTextField(
                  label: 'Price',
                  keyboardType: TextInputType.number,
                  onSaved: (value) => price = double.tryParse(value!),
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter a price' : null,
                ),
                _buildTextField(
                  label: 'Image URL',
                  onSaved: (value) => imageUrl = value,
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter an image URL' : null,
                ),
                _buildSwitchListTile(
                  title: 'Is Sold',
                  value: isSold,
                  onChanged: (value) => setState(() => isSold = value),
                ),
                _buildSwitchListTile(
                  title: 'Is Exchanged',
                  value: isExchanged,
                  onChanged: (value) => setState(() => isExchanged = value),
                ),
                _buildSwitchListTile(
                  title: 'Is Deposited',
                  value: isDeposited,
                  onChanged: (value) => setState(() => isDeposited = value),
                ),
                _buildTextField(
                  label: 'Date of Publication',
                  keyboardType: TextInputType.datetime,
                  onSaved: (value) {
                    datePublication = DateTime.tryParse(value!);
                  },
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter a publication date' : null,
                ),
                _buildTextField(
                  label: 'Date of Expiration',
                  keyboardType: TextInputType.datetime,
                  onSaved: (value) {
                    dateExpiration = DateTime.tryParse(value!);
                  },
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter an expiration date' : null,
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      widget.onAdd(Annonce(
                        id: 0, // Set the id as needed
                        title: title!,
                        description: description!,
                        type: type!,
                        transactionType: transactionType!,
                        price: price,
                        isSold: isSold,
                        isExchanged: isExchanged,
                        isDeposited: isDeposited,
                        datePublication: datePublication,
                        dateExpiration: dateExpiration,
                        imageUrl: imageUrl,
                        isActive: true, // Set the default value for isActive
                      ));
                      Navigator.pop(context); // Close the modal after adding
                    }
                  },
                  child: Text('Add Annonce'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    TextInputType? keyboardType,
    required FormFieldSetter<String> onSaved,
    required FormFieldValidator<String> validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        decoration: InputDecoration(labelText: label),
        keyboardType: keyboardType,
        onSaved: onSaved,
        validator: validator,
      ),
    );
  }

  Widget _buildSwitchListTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      title: Text(title),
      value: value,
      onChanged: onChanged,
    );
  }
}
