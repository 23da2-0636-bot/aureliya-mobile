import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../models/models.dart';
import '../../providers/auth_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/custom_widgets.dart';

class PaymentMethodsScreen extends StatelessWidget {
  const PaymentMethodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final uid = context.read<AuthProvider>().currentUserId ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('PAYMENT METHODS'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add Card',
            onPressed: () => _showAddCardDialog(context, uid),
          ),
        ],
      ),
      body: userProvider.paymentCards.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.credit_card_off_outlined,
                      size: 64, color: AppColors.surfaceVariant),
                  const SizedBox(height: 16),
                  const Text('No saved cards',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Add a payment card to speed up checkout.',
                      style: TextStyle(fontSize: 13)),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: 200,
                    child: AureliaButton(
                      text: 'Add Card',
                      onPressed: () => _showAddCardDialog(context, uid),
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: userProvider.paymentCards.length,
              itemBuilder: (context, index) {
                final card = userProvider.paymentCards[index];
                return _CardTile(
                  card: card,
                  onDelete: () => userProvider.deletePaymentCard(uid, card.id),
                  onSetDefault: () =>
                      userProvider.setDefaultCard(uid, card.id),
                );
              },
            ),
    );
  }

  void _showAddCardDialog(BuildContext context, String uid) {
    final holderCtrl = TextEditingController();
    final numberCtrl = TextEditingController();
    final expiryCtrl = TextEditingController();
    String selectedType = 'Visa';
    bool isDefault = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 24,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('ADD NEW CARD',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        letterSpacing: 1)),
                const SizedBox(height: 20),
                TextField(
                  controller: holderCtrl,
                  decoration:
                      const InputDecoration(labelText: 'Cardholder Name'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: numberCtrl,
                  keyboardType: TextInputType.number,
                  maxLength: 16,
                  decoration: const InputDecoration(
                    labelText: 'Card Number',
                    hintText: '•••• •••• •••• 1234',
                    counterText: '',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: expiryCtrl,
                        decoration:
                            const InputDecoration(labelText: 'Expiry (MM/YY)'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: selectedType,
                        decoration: const InputDecoration(labelText: 'Type'),
                        items: ['Visa', 'Mastercard', 'Amex']
                            .map((t) => DropdownMenuItem(
                                value: t, child: Text(t)))
                            .toList(),
                        onChanged: (v) =>
                            setModal(() => selectedType = v ?? 'Visa'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Checkbox(
                      value: isDefault,
                      activeColor: AppColors.secondary,
                      onChanged: (v) =>
                          setModal(() => isDefault = v ?? false),
                    ),
                    const Text('Set as default card'),
                  ],
                ),
                const SizedBox(height: 16),
                AureliaButton(
                  text: 'Save Card',
                  onPressed: () async {
                    final num = numberCtrl.text.trim();
                    if (holderCtrl.text.isEmpty || num.length < 4) return;
                    final card = PaymentCard(
                      id: '',
                      last4: num.length >= 4
                          ? num.substring(num.length - 4)
                          : num,
                      holderName: holderCtrl.text.trim(),
                      expiry: expiryCtrl.text.trim(),
                      type: selectedType,
                      isDefault: isDefault,
                    );
                    await context
                        .read<UserProvider>()
                        .addPaymentCard(uid, card);
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CardTile extends StatelessWidget {
  final PaymentCard card;
  final VoidCallback onDelete;
  final VoidCallback onSetDefault;

  const _CardTile({
    required this.card,
    required this.onDelete,
    required this.onSetDefault,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: card.type == 'Visa'
              ? [const Color(0xFF1A1C1C), const Color(0xFF3D3535)]
              : card.type == 'Mastercard'
                  ? [const Color(0xFF6D5151), const Color(0xFF3D2E2E)]
                  : [const Color(0xFF2C3E50), const Color(0xFF34495E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: card.isDefault
            ? Border.all(color: AppColors.secondary, width: 2)
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  card.type,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    letterSpacing: 2,
                  ),
                ),
                if (card.isDefault)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text('DEFAULT',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              card.maskedNumber,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w300),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('CARDHOLDER',
                        style: TextStyle(
                            color: Colors.white54,
                            fontSize: 9,
                            letterSpacing: 1)),
                    Text(card.holderName,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('EXPIRES',
                        style: TextStyle(
                            color: Colors.white54,
                            fontSize: 9,
                            letterSpacing: 1)),
                    Text(card.expiry,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
                Row(
                  children: [
                    if (!card.isDefault)
                      IconButton(
                        icon: const Icon(Icons.star_border,
                            color: Colors.white70, size: 20),
                        tooltip: 'Set as default',
                        onPressed: onSetDefault,
                      ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline,
                          color: Colors.redAccent, size: 20),
                      onPressed: () async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text('Remove Card?'),
                            actions: [
                              TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text('Cancel')),
                              TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, true),
                                  child: const Text('Remove',
                                      style:
                                          TextStyle(color: Colors.red))),
                            ],
                          ),
                        );
                        if (confirm == true) onDelete();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
