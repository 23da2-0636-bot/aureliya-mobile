import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../models/models.dart';
import '../../providers/cart_provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/user_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_widgets.dart';
import '../home/main_navigation.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _nameController = TextEditingController();
  final _streetController = TextEditingController();
  final _cityController = TextEditingController();
  final _zipController = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedPayment = 'Card';
  bool _saveAddress = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _prefillFromProfile());
  }

  void _prefillFromProfile() {
    final userProvider = context.read<UserProvider>();
    final address = userProvider.defaultAddress;
    if (address != null) {
      _nameController.text = address.fullName;
      _streetController.text = address.street;
      _cityController.text = address.city;
      _zipController.text = address.zipCode;
      _phoneController.text = address.phone;
    }
    final card = userProvider.defaultCard;
    if (card != null) {
      setState(() => _selectedPayment = '${card.type} •••• ${card.last4}');
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _streetController.dispose();
    _cityController.dispose();
    _zipController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (_nameController.text.isEmpty ||
        _streetController.text.isEmpty ||
        _cityController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all delivery details.')),
      );
      return;
    }

    final cart = context.read<CartProvider>();
    final orderProvider = context.read<OrderProvider>();
    final userProvider = context.read<UserProvider>();
    final uid = context.read<AuthProvider>().currentUserId ?? '';

    final address = Address(
      id: '',
      fullName: _nameController.text.trim(),
      street: _streetController.text.trim(),
      city: _cityController.text.trim(),
      state: '',
      zipCode: _zipController.text.trim(),
      country: 'Sri Lanka',
      phone: _phoneController.text.trim(),
      isDefault: _saveAddress,
    );

    final items = cart.itemsList
        .map(
          (ci) => OrderItem(
            productId: ci.product.id,
            productName: ci.product.name,
            imageUrl: ci.product.imageUrl,
            price: ci.product.price,
            quantity: ci.quantity,
            size: ci.selectedSize,
            color: ci.selectedColor,
          ),
        )
        .toList();

    final subtotal = cart.totalAmount;
    const shippingFee = 0.0;

    final order = AppOrder(
      id: '',
      userId: uid,
      items: items,
      subtotal: subtotal,
      shippingFee: shippingFee,
      total: subtotal + shippingFee,
      shippingAddress: address,
      paymentMethod: _selectedPayment,
    );

    // Save address to profile if requested
    if (_saveAddress && uid.isNotEmpty) {
      userProvider.addAddress(uid, address);
    }

    final orderId = await orderProvider.placeOrder(order);
    if (!mounted) return;

    if (orderId != null) {
      cart.clearCart();
      _showOrderSuccess(orderId);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(orderProvider.errorMessage ?? 'Order failed.'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }
  }

  void _showOrderSuccess(String orderId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle_outline,
                size: 80, color: AppColors.secondary),
            const SizedBox(height: 24),
            Text('Order Confirmed!',
                style: AppTheme.lightTheme.textTheme.displayMedium),
            const SizedBox(height: 8),
            Text(
              'Order #${orderId.substring(0, 8).toUpperCase()}',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.onSurfaceVariant,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Your order has been placed and will be delivered soon.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            AureliaButton(
              text: 'Back to Home',
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const MainNavigation()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final orderProvider = context.watch<OrderProvider>();
    final userProvider = context.watch<UserProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('CHECKOUT')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Auto-fill notice
              if (userProvider.defaultAddress != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: AppColors.secondary.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline,
                          size: 16, color: AppColors.secondary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Delivery details pre-filled from your saved address.',
                          style: TextStyle(
                              fontSize: 12, color: AppColors.secondary),
                        ),
                      ),
                    ],
                  ),
                ),

              const Text('SHIPPING ADDRESS',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      letterSpacing: 1)),
              const SizedBox(height: 16),
              TextField(
                controller: _nameController,
                decoration:
                    const InputDecoration(labelText: 'Full Name', hintText: 'Jane Doe'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _streetController,
                decoration: const InputDecoration(
                    labelText: 'Street Address', hintText: '123 Main Street'),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _cityController,
                      decoration:
                          const InputDecoration(labelText: 'City', hintText: 'Colombo'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      controller: _zipController,
                      decoration: const InputDecoration(
                          labelText: 'ZIP Code', hintText: '10100'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration:
                    const InputDecoration(labelText: 'Phone', hintText: '+94 77 123 4567'),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Checkbox(
                    value: _saveAddress,
                    activeColor: AppColors.secondary,
                    onChanged: (v) => setState(() => _saveAddress = v ?? false),
                  ),
                  const Text('Save to my profile', style: TextStyle(fontSize: 13)),
                ],
              ),
              const SizedBox(height: 28),

              const Text('PAYMENT METHOD',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      letterSpacing: 1)),
              const SizedBox(height: 16),
              _PaymentOption(
                icon: Icons.credit_card,
                label: 'Credit / Debit Card',
                isSelected: _selectedPayment == 'Card' ||
                    _selectedPayment.contains('••••'),
                onTap: () => setState(() => _selectedPayment = 'Card'),
              ),
              const SizedBox(height: 12),
              _PaymentOption(
                icon: Icons.account_balance_wallet_outlined,
                label: 'Cash on Delivery',
                isSelected: _selectedPayment == 'Cash on Delivery',
                onTap: () =>
                    setState(() => _selectedPayment = 'Cash on Delivery'),
              ),
              const SizedBox(height: 32),

              // Order Summary
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    ...cart.itemsList.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                '${item.product.name} x${item.quantity}',
                                style: const TextStyle(fontSize: 13),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              'Rs. ${item.total.toStringAsFixed(0)}',
                              style: const TextStyle(
                                  fontSize: 13, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Divider(),
                    _SummaryRow('Subtotal',
                        'Rs. ${cart.totalAmount.toStringAsFixed(0)}'),
                    const SizedBox(height: 8),
                    const _SummaryRow('Shipping', 'Free'),
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 12),
                    _SummaryRow(
                      'Total',
                      'Rs. ${cart.totalAmount.toStringAsFixed(0)}',
                      isBold: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              orderProvider.isPlacingOrder
                  ? const Center(child: CircularProgressIndicator())
                  : AureliaButton(text: 'Place Order', onPressed: _placeOrder),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentOption({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.white
              : AppColors.surfaceVariant.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(16),
          border: isSelected
              ? Border.all(color: AppColors.secondary, width: 2)
              : null,
        ),
        child: Row(
          children: [
            Icon(icon,
                color:
                    isSelected ? AppColors.secondary : AppColors.onSurfaceVariant),
            const SizedBox(width: 16),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
            const Spacer(),
            if (isSelected)
              const Icon(Icons.check_circle, color: AppColors.secondary),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _SummaryRow(this.label, this.value, {this.isBold = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        Text(value,
            style: TextStyle(
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                fontSize: isBold ? 18 : 14)),
      ],
    );
  }
}
