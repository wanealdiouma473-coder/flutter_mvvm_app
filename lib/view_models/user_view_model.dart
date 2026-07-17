import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/user_service.dart';

class UserViewState {
  final String title;
  final String message;
  final List<User> users;
  final bool isLoading;

  const UserViewState({
    required this.title,
    required this.message,
    this.users = const [],
    this.isLoading = false,
  });

  factory UserViewState.loading() => const UserViewState(
        title: 'Loading',
        message: 'Chargement des utilisateurs...',
        isLoading: true,
      );

  factory UserViewState.data(List<User> users) => UserViewState(
        title: 'Data',
        message: 'Données chargées avec succès.',
        users: users,
      );

  factory UserViewState.empty() => const UserViewState(
        title: 'Empty',
        message: 'Aucun utilisateur à afficher.',
      );

  factory UserViewState.error() => const UserViewState(
        title: 'Error',
        message: 'Erreur de chargement des utilisateurs.',
      );
}

class UserViewModel extends ChangeNotifier {
  final UserService _service = UserService();

  UserViewState _state = UserViewState.loading();

  UserViewState get state => _state;

  Future<void> loadUsers() async {
    _state = UserViewState.loading();
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 700));

    try {
      final users = await _service.getUsers();
      _state = users.isEmpty ? UserViewState.empty() : UserViewState.data(users);
    } catch (_) {
      _state = UserViewState.error();
    }

    notifyListeners();
  }

  Future<void> loadEmpty() async {
    _state = UserViewState.empty();
    notifyListeners();
  }

  Future<void> loadError() async {
    _state = UserViewState.error();
    notifyListeners();
  }
}
