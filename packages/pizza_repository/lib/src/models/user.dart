import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pizza_repository/src/entities/entities.dart';

export 'user.dart';

class MyUser {
  String userId;
  String email;
  String name;
  bool hasActiveCart;

  MyUser(
      {required this.userId,
      required this.email,
      required this.name,
      required this.hasActiveCart});

  static final empty =
      MyUser(userId: "", email: "", name: "", hasActiveCart: false);

  MyUserEntity toEntity() {
    return MyUserEntity(
        userId: userId, email: email, name: name, hasActiveCart: hasActiveCart);
  }

  static MyUser fromEntity(MyUserEntity entity) {
    return MyUser(
        userId: empty.userId,
        email: empty.email,
        name: empty.name,
        hasActiveCart: empty.hasActiveCart);
  }

  @override
  String toString() {
    return "MyUser: $userId, $email ,$name,,$hasActiveCart";
  }
}
