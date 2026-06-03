import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/models.dart';

class UserService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ── User Profile ────────────────────────────────────────────────────────────
  Stream<UserProfile?> getUserProfile(String uid) {
    return _db.collection('users').doc(uid).snapshots().map((doc) {
      if (!doc.exists) return null;
      return UserProfile.fromFirestore(doc);
    });
  }

  Future<void> updateUserProfile(
    String uid,
    Map<String, dynamic> data,
  ) async {
    await _db.collection('users').doc(uid).update(data);
  }

  // ── Addresses ────────────────────────────────────────────────────────────────
  Stream<List<Address>> getAddresses(String uid) {
    return _db
        .collection('users')
        .doc(uid)
        .collection('addresses')
        .snapshots()
        .map((snap) => snap.docs.map((d) => Address.fromFirestore(d)).toList());
  }

  Future<String> addAddress(String uid, Address address) async {
    // If marking as default, clear previous defaults
    if (address.isDefault) {
      await _clearDefaultAddresses(uid);
    }
    final ref = await _db
        .collection('users')
        .doc(uid)
        .collection('addresses')
        .add(address.toMap());
    return ref.id;
  }

  Future<void> updateAddress(
    String uid,
    String addressId,
    Map<String, dynamic> data,
  ) async {
    if (data['isDefault'] == true) {
      await _clearDefaultAddresses(uid);
    }
    await _db
        .collection('users')
        .doc(uid)
        .collection('addresses')
        .doc(addressId)
        .update(data);
  }

  Future<void> deleteAddress(String uid, String addressId) async {
    await _db
        .collection('users')
        .doc(uid)
        .collection('addresses')
        .doc(addressId)
        .delete();
  }

  Future<Address?> getDefaultAddress(String uid) async {
    final snap = await _db
        .collection('users')
        .doc(uid)
        .collection('addresses')
        .where('isDefault', isEqualTo: true)
        .limit(1)
        .get();
    if (snap.docs.isEmpty) {
      // Return the first address if no default set
      final all = await _db
          .collection('users')
          .doc(uid)
          .collection('addresses')
          .limit(1)
          .get();
      if (all.docs.isEmpty) return null;
      return Address.fromFirestore(all.docs.first);
    }
    return Address.fromFirestore(snap.docs.first);
  }

  Future<void> _clearDefaultAddresses(String uid) async {
    final snap = await _db
        .collection('users')
        .doc(uid)
        .collection('addresses')
        .where('isDefault', isEqualTo: true)
        .get();
    for (final doc in snap.docs) {
      await doc.reference.update({'isDefault': false});
    }
  }

  // ── Payment Cards ─────────────────────────────────────────────────────────────
  Stream<List<PaymentCard>> getPaymentCards(String uid) {
    return _db
        .collection('users')
        .doc(uid)
        .collection('paymentCards')
        .snapshots()
        .map(
          (snap) => snap.docs.map((d) => PaymentCard.fromFirestore(d)).toList(),
        );
  }

  Future<String> addPaymentCard(String uid, PaymentCard card) async {
    if (card.isDefault) {
      await _clearDefaultCards(uid);
    }
    final ref = await _db
        .collection('users')
        .doc(uid)
        .collection('paymentCards')
        .add(card.toMap());
    return ref.id;
  }

  Future<void> deletePaymentCard(String uid, String cardId) async {
    await _db
        .collection('users')
        .doc(uid)
        .collection('paymentCards')
        .doc(cardId)
        .delete();
  }

  Future<PaymentCard?> getDefaultCard(String uid) async {
    final snap = await _db
        .collection('users')
        .doc(uid)
        .collection('paymentCards')
        .where('isDefault', isEqualTo: true)
        .limit(1)
        .get();
    if (snap.docs.isEmpty) {
      final all = await _db
          .collection('users')
          .doc(uid)
          .collection('paymentCards')
          .limit(1)
          .get();
      if (all.docs.isEmpty) return null;
      return PaymentCard.fromFirestore(all.docs.first);
    }
    return PaymentCard.fromFirestore(snap.docs.first);
  }

  Future<void> setDefaultCard(String uid, String cardId) async {
    await _clearDefaultCards(uid);
    await _db
        .collection('users')
        .doc(uid)
        .collection('paymentCards')
        .doc(cardId)
        .update({'isDefault': true});
  }

  Future<void> _clearDefaultCards(String uid) async {
    final snap = await _db
        .collection('users')
        .doc(uid)
        .collection('paymentCards')
        .where('isDefault', isEqualTo: true)
        .get();
    for (final doc in snap.docs) {
      await doc.reference.update({'isDefault': false});
    }
  }
}
