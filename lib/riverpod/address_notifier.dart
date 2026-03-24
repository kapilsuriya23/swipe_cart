import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api_client.dart';
import '../models/address_model.dart';

class AddressNotifier extends Notifier<List<Address>> {
  @override
  List<Address> build() => [];

  Future<void> loadForUser(String userId) async {
    try {
      final data = await ApiClient.get('/addresses');
      state = _parseAddresses(data);
    } catch (e) {
      print('[AddressNotifier] loadForUser error: $e');
      state = [];
    }
  }

  void clearForSession() => state = [];

  Future<void> _reload() async {
    final data = await ApiClient.get('/addresses');
    state = _parseAddresses(data);
  }

  Future<void> addAddress(Address address) async {
    try {
      await ApiClient.post('/addresses', _toBody(address));
      await _reload();
    } catch (e) {
      print('[AddressNotifier] addAddress error: $e');
      final isFirst = state.isEmpty;
      final toAdd = isFirst ? address.copyWith(isDefault: true) : address;
      state = [...state, toAdd];
    }
  }

  Future<void> updateAddress(Address address) async {
    try {
      await ApiClient.put('/addresses/${address.id}', _toBody(address));
      await _reload();
    } catch (e) {
      print('[AddressNotifier] updateAddress error: $e');
      state = [for (final a in state) a.id == address.id ? address : a];
    }
  }

  Future<void> deleteAddress(String id) async {
    try {
      await ApiClient.delete('/addresses/$id');
      await _reload();
    } catch (e) {
      print('[AddressNotifier] deleteAddress error: $e');
      final wasDefault = state.any((a) => a.id == id && a.isDefault);
      state = state.where((a) => a.id != id).toList();
      if (wasDefault && state.isNotEmpty) {
        state = [state.first.copyWith(isDefault: true), ...state.skip(1)];
      }
    }
  }

  Future<void> setDefault(String id) async {
    try {
      await ApiClient.patch('/addresses/$id/default');
      await _reload();
    } catch (e) {
      print('[AddressNotifier] setDefault error: $e');
      state = [for (final a in state) a.copyWith(isDefault: a.id == id)];
    }
  }

  Map<String, dynamic> _toBody(Address a) => {
        'label': a.label,
        'fullName': a.fullName,
        'phone': a.phone,
        'line1': a.line1,
        'line2': a.line2,
        'city': a.city,
        'state': a.state,
        'postalCode': a.postalCode,
        'country': a.country,
      };

  List<Address> _parseAddresses(Map<String, dynamic> data) {
    final list = data['addresses'] as List<dynamic>? ?? [];
    return list
        .map((e) => Address.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}

final addressProvider = NotifierProvider<AddressNotifier, List<Address>>(
  AddressNotifier.new,
);
