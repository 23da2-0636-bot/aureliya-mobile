import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/models.dart';

class OrderService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Place a new order
  Future<String> placeOrder(AppOrder order) async {
    final ref = await _db.collection('orders').add(order.toMap());
    return ref.id;
  }

  // Stream all orders for a user (newest first)
  Stream<List<AppOrder>> getUserOrders(String userId) {
    return _db
        .collection('orders')
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map(
          (snap) {
            final list = snap.docs.map((d) => AppOrder.fromFirestore(d)).toList();
            list.sort((a, b) {
              final aTime = a.createdAt;
              final bTime = b.createdAt;
              if (aTime == null && bTime == null) return 0;
              if (aTime == null) return 1;
              if (bTime == null) return -1;
              return bTime.compareTo(aTime);
            });
            return list;
          },
        );
  }
}
