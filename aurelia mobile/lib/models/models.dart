import 'package:cloud_firestore/cloud_firestore.dart';

// ─── Category ────────────────────────────────────────────────────────────────
class Category {
  final String id;
  final String name;
  final String imageUrl;
  final int order;

  Category({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.order = 0,
  });

  factory Category.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Category(
      id: doc.id,
      name: data['name'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      order: data['order'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'imageUrl': imageUrl,
        'order': order,
      };
}

// ─── Product ──────────────────────────────────────────────────────────────────
class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String categoryId;
  final List<String> sizes;
  final List<String> colors;
  final double rating;
  final int stockCount;
  final bool isAvailable;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.categoryId,
    this.sizes = const ['S', 'M', 'L', 'XL'],
    this.colors = const ['#000000', '#FFFFFF', '#6D5151'],
    this.rating = 4.5,
    this.stockCount = 50,
    this.isAvailable = true,
  });

  factory Product.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Product(
      id: doc.id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
      categoryId: data['categoryId'] ?? '',
      sizes: List<String>.from(data['sizes'] ?? ['S', 'M', 'L', 'XL']),
      colors: List<String>.from(data['colors'] ?? ['#000000', '#FFFFFF']),
      rating: (data['rating'] ?? 4.5).toDouble(),
      stockCount: data['stockCount'] ?? 50,
      isAvailable: data['isAvailable'] ?? true,
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'description': description,
        'price': price,
        'imageUrl': imageUrl,
        'categoryId': categoryId,
        'sizes': sizes,
        'colors': colors,
        'rating': rating,
        'stockCount': stockCount,
        'isAvailable': isAvailable,
      };
}

// ─── CartItem ─────────────────────────────────────────────────────────────────
class CartItem {
  final String id;
  final Product product;
  int quantity;
  String? selectedSize;
  String? selectedColor;

  CartItem({
    required this.id,
    required this.product,
    this.quantity = 1,
    this.selectedSize,
    this.selectedColor,
  });

  double get total => product.price * quantity;
}

// ─── OrderItem ────────────────────────────────────────────────────────────────
class OrderItem {
  final String productId;
  final String productName;
  final String imageUrl;
  final double price;
  final int quantity;
  final String? size;
  final String? color;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.imageUrl,
    required this.price,
    required this.quantity,
    this.size,
    this.color,
  });

  double get total => price * quantity;

  factory OrderItem.fromMap(Map<String, dynamic> data) => OrderItem(
        productId: data['productId'] ?? '',
        productName: data['productName'] ?? '',
        imageUrl: data['imageUrl'] ?? '',
        price: (data['price'] ?? 0).toDouble(),
        quantity: data['quantity'] ?? 1,
        size: data['size'],
        color: data['color'],
      );

  Map<String, dynamic> toMap() => {
        'productId': productId,
        'productName': productName,
        'imageUrl': imageUrl,
        'price': price,
        'quantity': quantity,
        'size': size,
        'color': color,
      };
}

// ─── Address ──────────────────────────────────────────────────────────────────
class Address {
  final String id;
  final String fullName;
  final String street;
  final String city;
  final String state;
  final String zipCode;
  final String country;
  final String phone;
  final bool isDefault;

  Address({
    required this.id,
    required this.fullName,
    required this.street,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.country,
    required this.phone,
    this.isDefault = false,
  });

  factory Address.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Address(
      id: doc.id,
      fullName: data['fullName'] ?? '',
      street: data['street'] ?? '',
      city: data['city'] ?? '',
      state: data['state'] ?? '',
      zipCode: data['zipCode'] ?? '',
      country: data['country'] ?? 'Sri Lanka',
      phone: data['phone'] ?? '',
      isDefault: data['isDefault'] ?? false,
    );
  }

  factory Address.fromMap(Map<String, dynamic> data, {String id = ''}) =>
      Address(
        id: id,
        fullName: data['fullName'] ?? '',
        street: data['street'] ?? '',
        city: data['city'] ?? '',
        state: data['state'] ?? '',
        zipCode: data['zipCode'] ?? '',
        country: data['country'] ?? 'Sri Lanka',
        phone: data['phone'] ?? '',
        isDefault: data['isDefault'] ?? false,
      );

  Map<String, dynamic> toMap() => {
        'fullName': fullName,
        'street': street,
        'city': city,
        'state': state,
        'zipCode': zipCode,
        'country': country,
        'phone': phone,
        'isDefault': isDefault,
      };

  String get displayAddress => '$street, $city, $state $zipCode, $country';
}

// ─── PaymentCard ──────────────────────────────────────────────────────────────
class PaymentCard {
  final String id;
  final String last4;
  final String holderName;
  final String expiry;
  final String type; // Visa / Mastercard
  final bool isDefault;

  PaymentCard({
    required this.id,
    required this.last4,
    required this.holderName,
    required this.expiry,
    required this.type,
    this.isDefault = false,
  });

  factory PaymentCard.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PaymentCard(
      id: doc.id,
      last4: data['last4'] ?? '',
      holderName: data['holderName'] ?? '',
      expiry: data['expiry'] ?? '',
      type: data['type'] ?? 'Visa',
      isDefault: data['isDefault'] ?? false,
    );
  }

  Map<String, dynamic> toMap() => {
        'last4': last4,
        'holderName': holderName,
        'expiry': expiry,
        'type': type,
        'isDefault': isDefault,
      };

  String get maskedNumber => '**** **** **** $last4';
}

// ─── UserProfile ──────────────────────────────────────────────────────────────
class UserProfile {
  final String uid;
  final String name;
  final String email;
  final String phone;
  final String photoUrl;
  final DateTime? createdAt;

  UserProfile({
    required this.uid,
    required this.name,
    required this.email,
    this.phone = '',
    this.photoUrl = '',
    this.createdAt,
  });

  factory UserProfile.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserProfile(
      uid: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      photoUrl: data['photoUrl'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'email': email,
        'phone': phone,
        'photoUrl': photoUrl,
        'createdAt': createdAt != null
            ? Timestamp.fromDate(createdAt!)
            : FieldValue.serverTimestamp(),
      };
}

// ─── Order ────────────────────────────────────────────────────────────────────
class AppOrder {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final double subtotal;
  final double shippingFee;
  final double total;
  final Address shippingAddress;
  final String paymentMethod;
  final String status; // pending / confirmed / shipped / delivered
  final DateTime? createdAt;

  AppOrder({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.shippingFee,
    required this.total,
    required this.shippingAddress,
    required this.paymentMethod,
    this.status = 'confirmed',
    this.createdAt,
  });

  factory AppOrder.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final itemsList = (data['items'] as List<dynamic>? ?? [])
        .map((i) => OrderItem.fromMap(i as Map<String, dynamic>))
        .toList();
    return AppOrder(
      id: doc.id,
      userId: data['userId'] ?? '',
      items: itemsList,
      subtotal: (data['subtotal'] ?? 0).toDouble(),
      shippingFee: (data['shippingFee'] ?? 0).toDouble(),
      total: (data['total'] ?? 0).toDouble(),
      shippingAddress: Address.fromMap(
        data['shippingAddress'] as Map<String, dynamic>? ?? {},
      ),
      paymentMethod: data['paymentMethod'] ?? 'Card',
      status: data['status'] ?? 'confirmed',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'items': items.map((i) => i.toMap()).toList(),
        'subtotal': subtotal,
        'shippingFee': shippingFee,
        'total': total,
        'shippingAddress': shippingAddress.toMap(),
        'paymentMethod': paymentMethod,
        'status': status,
        'createdAt': FieldValue.serverTimestamp(),
      };
}
