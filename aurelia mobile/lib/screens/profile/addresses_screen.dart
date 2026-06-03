import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../models/models.dart';
import '../../providers/auth_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/custom_widgets.dart';

class AddressesScreen extends StatelessWidget {
  const AddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final uid = context.read<AuthProvider>().currentUserId ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('SHIPPING ADDRESSES'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add Address',
            onPressed: () => _showAddressDialog(context, uid),
          ),
        ],
      ),
      body: userProvider.addresses.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_off_outlined,
                      size: 64, color: AppColors.surfaceVariant),
                  const SizedBox(height: 16),
                  const Text('No saved addresses',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Add a delivery address to get started.',
                      style: TextStyle(fontSize: 13)),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: 200,
                    child: AureliaButton(
                      text: 'Add Address',
                      onPressed: () => _showAddressDialog(context, uid),
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: userProvider.addresses.length,
              itemBuilder: (context, index) {
                final addr = userProvider.addresses[index];
                return _AddressCard(
                  address: addr,
                  uid: uid,
                  onDelete: () => userProvider.deleteAddress(uid, addr.id),
                  onSetDefault: () => userProvider.updateAddress(
                      uid, addr.id, {'isDefault': true}),
                );
              },
            ),
    );
  }

  void _showAddressDialog(BuildContext context, String uid) {
    final nameCtrl = TextEditingController();
    final streetCtrl = TextEditingController();
    final cityCtrl = TextEditingController();
    final stateCtrl = TextEditingController();
    final zipCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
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
                const Text('ADD NEW ADDRESS',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        letterSpacing: 1)),
                const SizedBox(height: 20),
                TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Full Name')),
                const SizedBox(height: 12),
                TextField(
                    controller: streetCtrl,
                    decoration:
                        const InputDecoration(labelText: 'Street Address')),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                        child: TextField(
                            controller: cityCtrl,
                            decoration:
                                const InputDecoration(labelText: 'City'))),
                    const SizedBox(width: 12),
                    Expanded(
                        child: TextField(
                            controller: stateCtrl,
                            decoration:
                                const InputDecoration(labelText: 'State'))),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                        child: TextField(
                            controller: zipCtrl,
                            decoration:
                                const InputDecoration(labelText: 'ZIP Code'))),
                    const SizedBox(width: 12),
                    Expanded(
                        child: TextField(
                            controller: phoneCtrl,
                            keyboardType: TextInputType.phone,
                            decoration:
                                const InputDecoration(labelText: 'Phone'))),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Checkbox(
                      value: isDefault,
                      activeColor: AppColors.secondary,
                      onChanged: (v) => setModal(() => isDefault = v ?? false),
                    ),
                    const Text('Set as default address'),
                  ],
                ),
                const SizedBox(height: 16),
                AureliaButton(
                  text: 'Save Address',
                  onPressed: () async {
                    if (nameCtrl.text.isEmpty || streetCtrl.text.isEmpty) {
                      return;
                    }
                    final address = Address(
                      id: '',
                      fullName: nameCtrl.text.trim(),
                      street: streetCtrl.text.trim(),
                      city: cityCtrl.text.trim(),
                      state: stateCtrl.text.trim(),
                      zipCode: zipCtrl.text.trim(),
                      country: 'Sri Lanka',
                      phone: phoneCtrl.text.trim(),
                      isDefault: isDefault,
                    );
                    await context
                        .read<UserProvider>()
                        .addAddress(uid, address);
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

class _AddressCard extends StatelessWidget {
  final Address address;
  final String uid;
  final VoidCallback onDelete;
  final VoidCallback onSetDefault;

  const _AddressCard({
    required this.address,
    required this.uid,
    required this.onDelete,
    required this.onSetDefault,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: address.isDefault
              ? AppColors.secondary
              : AppColors.surfaceVariant,
          width: address.isDefault ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on, color: AppColors.secondary, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  address.fullName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              if (address.isDefault)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'DEFAULT',
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: AppColors.secondary),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(address.displayAddress,
              style: const TextStyle(fontSize: 13, height: 1.5)),
          if (address.phone.isNotEmpty)
            Text(address.phone,
                style: TextStyle(
                    fontSize: 12, color: AppColors.onSurfaceVariant)),
          const SizedBox(height: 16),
          Row(
            children: [
              if (!address.isDefault)
                TextButton(
                  onPressed: onSetDefault,
                  child: const Text('Set as Default'),
                ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.delete_outline,
                    color: Colors.red, size: 20),
                onPressed: () async {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Delete Address?'),
                      actions: [
                        TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text('Cancel')),
                        TextButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text('Delete',
                                style: TextStyle(color: Colors.red))),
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
    );
  }
}
