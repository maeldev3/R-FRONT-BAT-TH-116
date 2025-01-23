import 'package:automoto/models/chat/conversation_immatriculation.dart';
import 'package:automoto/screens/chat/conversation%20immatriculation/conversation_immatriculation.dart';
// import 'package:automoto/screens/chat/conversation%20immatriculation/conversation_immatriculation.dart';
import 'package:flutter/material.dart';
import 'package:automoto/models/immatriculation.dart';
import 'package:automoto/repositories/vehicle_repository.dart';

class StartConversation extends StatefulWidget {
  @override
  _StartConversation createState() => _StartConversation();
}

class _StartConversation extends State<StartConversation> {
  bool _isLoading = false;
  String? _selectedImmatriculation;
  List<Immatriculation> _immatriculationList = [];
  String? _errorMessage;

  final VehicleRepository _vehicleRepository = VehicleRepository();

  @override
  void initState() {
    super.initState();
    _fetchVehicleList();
  }

  Future<void> _fetchVehicleList() async {
    setState(() => _isLoading = true);

    try {
      final List<Immatriculation> response =
          await _vehicleRepository.fetchImmatriculation();
      setState(() {
        _immatriculationList = response;
        _isLoading = false;
      });
    } catch (error) {
      setState(() {
        _isLoading = false;
        _errorMessage =
            'Erreur lors de la récupération des immatriculations : $error';
      });
      _showErrorDialog();
    }
  }

  Future<void> _proceed() async {
    if (_selectedImmatriculation == null) {
      setState(() {
        _errorMessage = 'Veuillez sélectionner une immatriculation.';
      });
      _showErrorDialog();
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _vehicleRepository.loginImmatriculation(_selectedImmatriculation!);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ConversationImmatriculation(
            plate: _selectedImmatriculation!,
          ),
        ),
      );
    } catch (error) {
      setState(() {
        _errorMessage = 'Erreur lors de la connexion : $error';
      });
      _showErrorDialog();
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showErrorDialog() {
    if (_errorMessage != null) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Erreur', style: TextStyle(color: Colors.red)),
          content: Text(_errorMessage!),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fermer'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Choisir votre plaque immatriculation',
          // style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_isLoading) const Center(child: CircularProgressIndicator()),
              if (!_isLoading) ...[
                _buildDropdown(),
                const SizedBox(height: 20),
                _buildConnectButton(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.redAccent, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: DropdownButton<String>(
        dropdownColor: Colors.grey.shade100,
        hint: const Text(
          'Sélectionnez une immatriculation',
          style: TextStyle(color: Colors.black54, fontStyle: FontStyle.italic),
        ),
        value: _selectedImmatriculation,
        onChanged: (String? newValue) {
          setState(() {
            _selectedImmatriculation = newValue;
          });
        },
        isExpanded: true,
        underline: Container(
          height: 2,
          color: Colors.redAccent,
        ),
        icon: const Icon(
          Icons.arrow_drop_down_circle,
          color: Colors.redAccent,
        ),
        items: _immatriculationList.map((Immatriculation item) {
          return DropdownMenuItem<String>(
            value: item.immatriculation,
            child: Row(
              children: [
                Icon(Icons.directions_car, color: Colors.black87),
                const SizedBox(width: 10),
                Text(
                  item.immatriculation,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildConnectButton() {
    return ElevatedButton(
      onPressed: _isLoading ? null : _proceed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black87,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Colors.redAccent, width: 2),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
        elevation: 6,
        shadowColor: Colors.grey.shade800,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.directions_car, color: Colors.redAccent),
          const SizedBox(width: 10),
          const Text(
            'Voir la conversation',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
