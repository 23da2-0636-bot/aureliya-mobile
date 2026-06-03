import 'dart:async';
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/user_service.dart';

class UserProvider with ChangeNotifier {
  final UserService _service = UserService();

  UserProfile? _profile;
  List<Address> _addresses = [];
  List<PaymentCard> _paymentCards = [];
  bool _isLoading = false;
  bool _isSaving = false;
  String? _errorMessage;

  StreamSubscription<UserProfile?>? _profileSub;
  StreamSubscription<List<Address>>? _addressesSub;
  StreamSubscription<List<PaymentCard>>? _cardsSub;

  UserProfile? get profile => _profile;
  List<Address> get addresses => _addresses;
  List<PaymentCard> get paymentCards => _paymentCards;
  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
  String? get errorMessage => _errorMessage;
  Address? get defaultAddress =>
      _addresses.isEmpty ? null : (_addresses.firstWhere((a) => a.isDefault, orElse: () => _addresses.first));
  PaymentCard? get defaultCard =>
      _paymentCards.isEmpty ? null : (_paymentCards.firstWhere((c) => c.isDefault, orElse: () => _paymentCards.first));

  void init(String uid) {
    _isLoading = true;
    notifyListeners();

    _profileSub = _service.getUserProfile(uid).listen((p) {
      _profile = p;
      _isLoading = false;
      notifyListeners();
    });

    _addressesSub = _service.getAddresses(uid).listen((list) {
      _addresses = list;
      notifyListeners();
    });

    _cardsSub = _service.getPaymentCards(uid).listen((list) {
      _paymentCards = list;
      notifyListeners();
    });
  }

  void clear() {
    _profileSub?.cancel();
    _addressesSub?.cancel();
    _cardsSub?.cancel();
    _profile = null;
    _addresses = [];
    _paymentCards = [];
    notifyListeners();
  }

  Future<bool> updateProfile(String uid, Map<String, dynamic> data) async {
    _isSaving = true;
    notifyListeners();
    try {
      await _service.updateUserProfile(uid, data);
      _isSaving = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isSaving = false;
      _errorMessage = 'Failed to update profile.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> addAddress(String uid, Address address) async {
    try {
      await _service.addAddress(uid, address);
      return true;
    } catch (e) {
      _errorMessage = 'Failed to add address.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateAddress(String uid, String id, Map<String, dynamic> data) async {
    try {
      await _service.updateAddress(uid, id, data);
      return true;
    } catch (e) {
      _errorMessage = 'Failed to update address.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteAddress(String uid, String addressId) async {
    try {
      await _service.deleteAddress(uid, addressId);
      return true;
    } catch (e) {
      _errorMessage = 'Failed to delete address.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> addPaymentCard(String uid, PaymentCard card) async {
    try {
      await _service.addPaymentCard(uid, card);
      return true;
    } catch (e) {
      _errorMessage = 'Failed to add payment card.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deletePaymentCard(String uid, String cardId) async {
    try {
      await _service.deletePaymentCard(uid, cardId);
      return true;
    } catch (e) {
      _errorMessage = 'Failed to delete card.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> setDefaultCard(String uid, String cardId) async {
    try {
      await _service.setDefaultCard(uid, cardId);
      return true;
    } catch (e) {
      _errorMessage = 'Failed to set default card.';
      notifyListeners();
      return false;
    }
  }

  @override
  void dispose() {
    _profileSub?.cancel();
    _addressesSub?.cancel();
    _cardsSub?.cancel();
    super.dispose();
  }
}
