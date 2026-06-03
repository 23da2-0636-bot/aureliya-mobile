import 'dart:async';
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/order_service.dart';

class OrderProvider with ChangeNotifier {
  final OrderService _service = OrderService();

  List<AppOrder> _orders = [];
  bool _isLoading = false;
  bool _isPlacingOrder = false;
  String? _errorMessage;
  StreamSubscription<List<AppOrder>>? _ordersSub;

  List<AppOrder> get orders => _orders;
  bool get isLoading => _isLoading;
  bool get isPlacingOrder => _isPlacingOrder;
  String? get errorMessage => _errorMessage;

  void listenToOrders(String userId) {
    _isLoading = true;
    notifyListeners();
    _ordersSub?.cancel();
    _ordersSub = _service.getUserOrders(userId).listen(
      (orders) {
        _orders = orders;
        _isLoading = false;
        notifyListeners();
      },
      onError: (e) {
        _isLoading = false;
        _errorMessage = 'Failed to load orders.';
        notifyListeners();
      },
    );
  }

  void stopListening() {
    _ordersSub?.cancel();
    _orders = [];
    notifyListeners();
  }

  Future<String?> placeOrder(AppOrder order) async {
    _isPlacingOrder = true;
    _errorMessage = null;
    notifyListeners();
    try {
      final id = await _service.placeOrder(order);
      _isPlacingOrder = false;
      notifyListeners();
      return id;
    } catch (e) {
      _isPlacingOrder = false;
      _errorMessage = 'Failed to place order: $e';
      notifyListeners();
      return null;
    }
  }

  @override
  void dispose() {
    _ordersSub?.cancel();
    super.dispose();
  }
}
