import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserProfile {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String profileImg;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImg,
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    String? profileImg,
  }) {
    return UserProfile(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profileImg: profileImg ?? this.profileImg,
    );
  }
}

class AuthState {
  final UserProfile? user;
  final bool isLoading;
  final String? error;

  AuthState({this.user, this.isLoading = false, this.error});

  bool get isAuthenticated => user != null;

  AuthState copyWith({
    UserProfile? user,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    return AuthState();
  }

  Future<void> login(String phone, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    await Future.delayed(const Duration(seconds: 2)); // simulation

    if (phone == "0555555555" && password == "password") {
      state = state.copyWith(
        isLoading: false,
        user: UserProfile(
          id: '1',
          name: 'يوسف الجزائري',
          email: 'youcef@example.com',
          phone: "0555555555",
          profileImg: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=1000&auto=format&fit=crop',
        ),
      );
    } else {
      state = state.copyWith(isLoading: false, error: "رقم الهاتف أو كلمة المرور غير صحيحة");
    }
  }

  Future<void> register(String name, String phone, String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    await Future.delayed(const Duration(seconds: 2));

    state = state.copyWith(
      isLoading: false,
      user: UserProfile(
        id: '2',
        name: name,
        email: email,
        phone: phone,
        profileImg: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=1000&auto=format&fit=crop',
      ),
    );
  }

  void logout() {
    state = AuthState();
  }

  void updateProfile(UserProfile updatedUser) {
    state = state.copyWith(user: updatedUser);
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(() {
  return AuthNotifier();
});
