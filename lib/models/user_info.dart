// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class UserInfo {
  final String username;
  final String password;
  UserInfo({
    required this.username,
    required this.password,
  });
  

  UserInfo copyWith({
    String? userName,
    String? userPassword,
  }) {
    return UserInfo(
      username: userName ?? this.username,
      password: userPassword ?? this.password,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'username': username,
      'password': password,
    };
  }

  factory UserInfo.fromMap(Map<String, dynamic> map) {
    return UserInfo(
      username: map['username'] as String,
      password: map['password'] as String,
    );
  }

}
