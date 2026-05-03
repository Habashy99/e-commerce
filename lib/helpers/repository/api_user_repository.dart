import 'package:e_commerce/helpers/providers/api_user_provider.dart';
import 'package:e_commerce/model/user.dart';

class ApiUserRepository {
  final ApiUserProvider _apiUserProvider = ApiUserProvider();
  final UserMapper _userMapper = UserMapper();
  Future<UserModel?> fetchUser() async {
    final json = await _apiUserProvider.fetchUser();
    if (json == null) {
      return null;
    }
    return _userMapper.mapFromJson(json);
  }

  Future<UserModel?> fetchUserById(int id) async {
    final json = await _apiUserProvider.fetchUserById(id);
    if (json == null) {
      return null;
    }
    return _userMapper.mapFromJson(json);
  }
}

abstract interface class IUserMapper {
  UserModel mapFromJson(Map<String, dynamic> json);
}

class UserMapper extends IUserMapper {
  @override
  UserModel mapFromJson(Map<String, dynamic> json) {
    return UserModel.formJson(json);
  }
}
