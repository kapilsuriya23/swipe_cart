import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_theme.dart';
import '../models/address_model.dart';
import '../riverpod/address_notifier.dart';

// ── Main screen ───────────────────────────────────────────────────────────────

class AddressScreen extends ConsumerWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final addresses = ref.watch(addressProvider);
    final defaultAddr = addresses.where((a) => a.isDefault).toList();
    final otherAddrs = addresses.where((a) => !a.isDefault).toList();

    return Scaffold(
      backgroundColor: AppTheme.black,
      appBar: AppBar(
        backgroundColor: AppTheme.black,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppTheme.white),
        title: Text('Addresses',
            style: GoogleFonts.dmSans(
                color: AppTheme.white,
                fontSize: 20,
                fontWeight: FontWeight.w700)),
        actions: [
          TextButton.icon(
            onPressed: () => _openForm(context, null),
            icon: const Icon(Icons.add, color: AppTheme.white, size: 18),
            label: Text('Add Address',
                style: GoogleFonts.dmSans(
                    color: AppTheme.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600)),
          ),
        ],
      ),
      body: addresses.isEmpty
          ? _buildEmpty(context)
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                // ── Default Address section ──────────────────────────
                if (defaultAddr.isNotEmpty) ...[
                  _sectionLabel('Default Address'),
                  const SizedBox(height: 10),
                  _AddressCard(
                    address: defaultAddr.first,
                    isDefault: true,
                    onEdit: () => _openForm(context, defaultAddr.first),
                    onDelete: () =>
                        _confirmDelete(context, ref, defaultAddr.first),
                    onSetDefault: null, // already default
                  ),
                  const SizedBox(height: 24),
                ],

                // ── All Address section ──────────────────────────────
                if (otherAddrs.isNotEmpty) ...[
                  _sectionLabel('All Address'),
                  const SizedBox(height: 10),
                  ...otherAddrs.map((a) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _AddressCard(
                          address: a,
                          isDefault: false,
                          onEdit: () => _openForm(context, a),
                          onDelete: () => _confirmDelete(context, ref, a),
                          onSetDefault: () => ref
                              .read(addressProvider.notifier)
                              .setDefault(a.id),
                        ),
                      )),
                ],
              ],
            ),
    );
  }

  Widget _sectionLabel(String text) {
    return Text(text,
        style: GoogleFonts.dmSans(
            color: AppTheme.white, fontSize: 16, fontWeight: FontWeight.w700));
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('📍', style: TextStyle(fontSize: 56)),
          const SizedBox(height: 16),
          Text('No addresses saved',
              style: GoogleFonts.dmSans(
                  color: AppTheme.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Add a delivery address to get started',
              style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 13)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => _openForm(context, null),
            child: const Text('Add Address'),
          ),
        ],
      ),
    );
  }

  void _openForm(BuildContext context, Address? existing) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddressFormScreen(existing: existing)),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref, Address address) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.darkGrey,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Delete Address?',
            style: GoogleFonts.dmSans(
                color: AppTheme.white, fontWeight: FontWeight.w700)),
        content: Text('This address will be permanently removed.',
            style: GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 14)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                Text('Cancel', style: GoogleFonts.dmSans(color: AppTheme.grey)),
          ),
          TextButton(
            onPressed: () {
              ref.read(addressProvider.notifier).deleteAddress(address.id);
              Navigator.pop(ctx);
            },
            child: Text('Delete',
                style: GoogleFonts.dmSans(
                    color: AppTheme.wishlistColor,
                    fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

// ── Address card ──────────────────────────────────────────────────────────────

class _AddressCard extends StatelessWidget {
  final Address address;
  final bool isDefault;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback? onSetDefault;

  const _AddressCard({
    required this.address,
    required this.isDefault,
    required this.onEdit,
    required this.onDelete,
    required this.onSetDefault,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkGrey,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDefault
              ? AppTheme.white.withValues(alpha: 0.35)
              : AppTheme.cardBorder,
          width: isDefault ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // DEFAULT badge
                if (isDefault) ...[
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.cartColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text('DEFAULT',
                        style: GoogleFonts.dmMono(
                            color: AppTheme.black,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1)),
                  ),
                  const SizedBox(height: 10),
                ],

                // Name
                Text(address.fullName,
                    style: GoogleFonts.dmSans(
                        color: AppTheme.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),

                // Full address
                Text(address.singleLine,
                    style: GoogleFonts.dmSans(
                        color: AppTheme.grey, fontSize: 13, height: 1.5)),
                const SizedBox(height: 6),

                // Phone
                RichText(
                  text: TextSpan(
                    style:
                        GoogleFonts.dmSans(color: AppTheme.grey, fontSize: 13),
                    children: [
                      const TextSpan(text: 'Phone : '),
                      TextSpan(
                        text: address.phone,
                        style: GoogleFonts.dmSans(
                            color: AppTheme.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Divider + action row ───────────────────────────────────
          const Divider(color: AppTheme.cardBorder, height: 1),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                // Delete
                GestureDetector(
                  onTap: onDelete,
                  child: Text('Delete',
                      style: GoogleFonts.dmSans(
                          color: AppTheme.wishlistColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600)),
                ),
                const SizedBox(width: 20),

                // Edit
                GestureDetector(
                  onTap: onEdit,
                  child: Text('Edit',
                      style: GoogleFonts.dmSans(
                          color: AppTheme.cartColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600)),
                ),

                // Mark default (only for non-default)
                if (onSetDefault != null) ...[
                  const SizedBox(width: 20),
                  GestureDetector(
                    onTap: onSetDefault,
                    child: Text('Mark default',
                        style: GoogleFonts.dmSans(
                            color: Colors.lightBlue,
                            fontSize: 14,
                            fontWeight: FontWeight.w600)),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Add / Edit form ───────────────────────────────────────────────────────────

class AddressFormScreen extends ConsumerStatefulWidget {
  final Address? existing;
  const AddressFormScreen({super.key, this.existing});

  @override
  ConsumerState<AddressFormScreen> createState() => _AddressFormScreenState();
}

class _AddressFormScreenState extends ConsumerState<AddressFormScreen> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _line1Ctrl = TextEditingController();
  final _line2Ctrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _stateCtrl = TextEditingController();
  final _postalCtrl = TextEditingController();
  final _countryCtrl = TextEditingController();

  bool _isSaving = false;
  String? _error;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final a = widget.existing;
    if (a != null) {
      _nameCtrl.text = a.fullName;
      _phoneCtrl.text = a.phone;
      _line1Ctrl.text = a.line1;
      _line2Ctrl.text = a.line2;
      _cityCtrl.text = a.city;
      _stateCtrl.text = a.state;
      _postalCtrl.text = a.postalCode;
      _countryCtrl.text = a.country;
    }
  }

  @override
  void dispose() {
    for (final c in [
      _nameCtrl,
      _phoneCtrl,
      _line1Ctrl,
      _line2Ctrl,
      _cityCtrl,
      _stateCtrl,
      _postalCtrl,
      _countryCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final name = _nameCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    final line1 = _line1Ctrl.text.trim();
    final city = _cityCtrl.text.trim();
    final state = _stateCtrl.text.trim();
    final postal = _postalCtrl.text.trim();
    final country = _countryCtrl.text.trim();

    if ([name, phone, line1, city, state, postal, country]
        .any((v) => v.isEmpty)) {
      setState(() => _error = 'Please fill in all required fields.');
      return;
    }

    setState(() {
      _isSaving = true;
      _error = null;
    });

    final address = Address(
      id: _isEditing
          ? widget.existing!.id
          : DateTime.now().millisecondsSinceEpoch.toString(),
      label: _isEditing ? widget.existing!.label : 'Home',
      fullName: name,
      phone: phone,
      line1: line1,
      line2: _line2Ctrl.text.trim(),
      city: city,
      state: state,
      postalCode: postal,
      country: country,
      isDefault: _isEditing ? widget.existing!.isDefault : false,
    );

    if (_isEditing) {
      await ref.read(addressProvider.notifier).updateAddress(address);
    } else {
      await ref.read(addressProvider.notifier).addAddress(address);
    }

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      appBar: AppBar(
        backgroundColor: AppTheme.black,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppTheme.white),
        title: Text(_isEditing ? 'Edit Address' : 'New Address',
            style: GoogleFonts.dmSans(
                color: AppTheme.white,
                fontSize: 20,
                fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_error != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.wishlistColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: AppTheme.wishlistColor.withValues(alpha: 0.4)),
                ),
                child: Text(_error!,
                    style: GoogleFonts.dmSans(
                        color: AppTheme.wishlistColor, fontSize: 13)),
              ),
              const SizedBox(height: 16),
            ],
            _Field(ctrl: _nameCtrl, label: 'Full Name'),
            _Field(
                ctrl: _phoneCtrl,
                label: 'Phone Number',
                type: TextInputType.phone),
            _Field(ctrl: _line1Ctrl, label: 'Address Line 1'),
            _Field(ctrl: _line2Ctrl, label: 'Address Line 2 (optional)'),
            _Field(ctrl: _cityCtrl, label: 'City'),
            _Field(ctrl: _stateCtrl, label: 'State / Province'),
            _Field(
                ctrl: _postalCtrl,
                label: 'Postal Code',
                type: TextInputType.number),
            _Field(ctrl: _countryCtrl, label: 'Country'),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  disabledBackgroundColor: AppTheme.grey,
                ),
                child: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: AppTheme.black))
                    : Text(_isEditing ? 'Save Changes' : 'Add Address',
                        style: GoogleFonts.dmSans(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.black)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Reusable form field ───────────────────────────────────────────────────────

class _Field extends StatelessWidget {
  final TextEditingController ctrl;
  final String label;
  final TextInputType type;

  const _Field({
    required this.ctrl,
    required this.label,
    this.type = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: GoogleFonts.dmMono(
                  color: AppTheme.grey, fontSize: 11, letterSpacing: 1.5)),
          const SizedBox(height: 6),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.darkGrey,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.cardBorder),
            ),
            child: TextField(
              controller: ctrl,
              keyboardType: type,
              style: GoogleFonts.dmSans(color: AppTheme.white, fontSize: 15),
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
