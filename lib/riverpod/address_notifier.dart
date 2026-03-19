import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/address_model.dart';

class AddressNotifier extends Notifier<List<Address>> {
  String? _userId;

  @override
  List<Address> build() => [];

  String _key(String uid) => 'sr_addresses_$uid';

  Future<void> loadForUser(String userId) async {
    _userId = userId;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key(userId));
      if (raw != null) {
        final list = jsonDecode(raw) as List<dynamic>;
        state = list
            .map((e) => Address.fromJson(e as Map<String, dynamic>))
            .toList();
        return;
      }
    } catch (_) {}
    state = [];
  }

  void clearForSession() {
    _userId = null;
    state = [];
  }

  Future<void> addAddress(Address address) async {
    // If this is the first address, make it default automatically
    final isFirst = state.isEmpty;
    final toAdd = isFirst ? address.copyWith(isDefault: true) : address;
    state = [...state, toAdd];
    await _save();
  }

  Future<void> updateAddress(Address updated) async {
    state = [
      for (final a in state) a.id == updated.id ? updated : a,
    ];
    await _save();
  }

  Future<void> deleteAddress(String id) async {
    final wasDefault = state.any((a) => a.id == id && a.isDefault);
    state = state.where((a) => a.id != id).toList();
    // If deleted address was default, promote the first remaining one
    if (wasDefault && state.isNotEmpty) {
      state = [
        state.first.copyWith(isDefault: true),
        ...state.skip(1),
      ];
    }
    await _save();
  }

  Future<void> setDefault(String id) async {
    state = [
      for (final a in state) a.copyWith(isDefault: a.id == id),
    ];
    await _save();
  }

  Future<void> _save() async {
    if (_userId == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(state.map((a) => a.toJson()).toList());
      await prefs.setString(_key(_userId!), encoded);
    } catch (_) {}
  }
}

final addressProvider = NotifierProvider<AddressNotifier, List<Address>>(
  AddressNotifier.new,
);
