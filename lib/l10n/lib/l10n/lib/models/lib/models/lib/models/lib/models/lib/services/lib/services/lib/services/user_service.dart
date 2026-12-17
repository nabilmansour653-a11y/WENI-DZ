
import '../models/user.dart';

class UserService {
  final List<WeniUser> _users = [];

  List<WeniUser> get allUsers => List.unmodifiable(_users);

  WeniUser? getUserById(String id) {
    for (final user in _users) {
      if (user.id == id) return user;
    }
    return null;
  }

  void addUser(WeniUser user) {
    final exists = _users.any((item) => item.id == user.id);

    if (!exists) {
      _users.add(user);
    }
  }

  bool updateUser(WeniUser updatedUser) {
    final index = _users.indexWhere(
      (user) => user.id == updatedUser.id,
    );

    if (index == -1) return false;

    _users[index] = updatedUser;
    return true;
  }

  bool removeUser(String id) {
    final index = _users.indexWhere((user) => user.id == id);

    if (index == -1) return false;

    _users.removeAt(index);
    return true;
  }
}
