import '../models/user.dart';

class UserService {
  Future<List<User>> getUsers() async {
    await Future.delayed(const Duration(milliseconds: 400));

    return const [
      User(id: 1, name: 'Fatima wane', email: 'fatima473@gmail.com'),
      User(id: 2, name: 'Ablaye ba', email: 'ba02@gmail.com'),
      User(id: 3, name: 'moussa Ndiaye', email: 'moussa44@gmail.com'),
    ];
  }
}
