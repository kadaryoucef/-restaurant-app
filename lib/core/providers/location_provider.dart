import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserAddress {
  final String label; // Home, Work, etc.
  final String fullAddress;
  final double latitude;
  final double longitude;

  UserAddress({
    required this.label,
    required this.fullAddress,
    required this.latitude,
    required this.longitude,
  });
}

class LocationState {
  final UserAddress? currentAddress;
  final List<UserAddress> savedAddresses;
  final bool isLoading;

  LocationState({
    this.currentAddress,
    this.savedAddresses = const [],
    this.isLoading = false,
  });

  LocationState copyWith({
    UserAddress? currentAddress,
    List<UserAddress>? savedAddresses,
    bool? isLoading,
  }) {
    return LocationState(
      currentAddress: currentAddress ?? this.currentAddress,
      savedAddresses: savedAddresses ?? this.savedAddresses,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class LocationNotifier extends Notifier<LocationState> {
  @override
  LocationState build() {
    // Initial dummy data
    final defaultAddress = UserAddress(
      label: 'Home',
      fullAddress: 'شارع ديدوش مراد، الجزائر الوسطى، الجزائر',
      latitude: 36.7525,
      longitude: 3.04197,
    );
    
    return LocationState(
      currentAddress: defaultAddress,
      savedAddresses: [
        defaultAddress,
        UserAddress(
          label: 'Work',
          fullAddress: 'حي الباني، حيدرة، الجزائر',
          latitude: 36.7380,
          longitude: 3.0238,
        ),
      ],
    );
  }

  void setCurrentAddress(UserAddress address) {
    state = state.copyWith(currentAddress: address);
  }

  void addAddress(UserAddress address) {
    state = state.copyWith(savedAddresses: [...state.savedAddresses, address]);
  }

  // Simulation of finding current location
  Future<void> findCurrentLocation() async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 1)); // Mock delay
    
    final mockCurrent = UserAddress(
      label: 'Current Location',
      fullAddress: 'ساحة أول ماي، الجزائر',
      latitude: 36.7538,
      longitude: 3.0588,
    );
    
    state = state.copyWith(currentAddress: mockCurrent, isLoading: false);
  }
}

final locationProvider = NotifierProvider<LocationNotifier, LocationState>(() {
  return LocationNotifier();
});
