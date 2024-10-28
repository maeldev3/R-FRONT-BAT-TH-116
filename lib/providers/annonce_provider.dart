import 'package:flutter/material.dart';
import '../repositories/annonce_repository.dart';
import '../models/annonce.dart';

class AnnonceProvider with ChangeNotifier {
  final AnnonceRepository repository;

  List<Annonce> _annonces = [];
  bool _isLoading = false;

  AnnonceProvider({required this.repository});

  List<Annonce> get annonces => _annonces;
  bool get isLoading => _isLoading;

  Future<void> fetchAnnonces() async {
    _isLoading = true;
    notifyListeners();
    _annonces = await repository.getAllAnnonces();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addAnnonce(Annonce annonce) async {
    _isLoading = true;
    notifyListeners();
    await repository.createAnnonce(annonce);
    _annonces = await repository.getAllAnnonces();
    _isLoading = false;
    notifyListeners();
  }
}
