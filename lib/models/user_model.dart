// To parse this JSON data, do
//
//     final userAuthResponseModel = userAuthResponseModelFromJson(jsonString);

import 'dart:convert';

UserAuthResponseModel userAuthResponseModelFromJson(String str) =>
    UserAuthResponseModel.fromJson(json.decode(str));

String userAuthResponseModelToJson(UserAuthResponseModel data) =>
    json.encode(data.toJson());

class UserAuthResponseModel {
  final bool? success;
  final String? message;
  final Data? data;

  UserAuthResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory UserAuthResponseModel.fromJson(Map<String, dynamic> json) =>
      UserAuthResponseModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  final UserModel? user;
  final String? token;
  final String? refreshToken;

  Data({
    this.user,
    this.token,
    this.refreshToken,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    if (json["accessToken"] != null || json["patient"] != null) {
      return Data(
        user: json["patient"] == null
            ? null
            : UserModel.fromJson(json["patient"]),
        token: json["accessToken"]?.toString(),
        refreshToken: json["refreshToken"]?.toString(),
      );
    }
    if (json["token"] != null || json["user"] != null) {
      return Data(
        user: json["user"] == null ? null : UserModel.fromJson(json["user"]),
        token: json["token"]?.toString(),
        refreshToken: json["refreshToken"]?.toString(),
      );
    }
    return Data(
      user: UserModel.fromJson(json),
      token: null,
      refreshToken: null,
    );
  }

  Map<String, dynamic> toJson() => {
        "user": user?.toJson(),
        "token": token,
        "refreshToken": refreshToken,
      };
}

class UserModel {
  final int? id;
  final int? userId;
  final String? fullName;
  final String? email;
  final String? phone;
  final String? avatarUrl;
  final bool? isVerified;
  final String? preferredLanguage;
  final bool? darkModeEnabled;
  final String? identityNumber;
  final String? dateOfBirth;
  final String? gender;
  final String? city;
  final String? address;

  UserModel({
    this.id,
    this.userId,
    this.fullName,
    this.email,
    this.phone,
    this.avatarUrl,
    this.isVerified,
    this.preferredLanguage,
    this.darkModeEnabled,
    this.identityNumber,
    this.dateOfBirth,
    this.gender,
    this.city,
    this.address,
  });

  UserModel copyWith({
    int? id,
    int? userId,
    String? fullName,
    String? email,
    String? phone,
    String? avatarUrl,
    bool? isVerified,
    String? preferredLanguage,
    bool? darkModeEnabled,
    String? identityNumber,
    String? dateOfBirth,
    String? gender,
    String? city,
    String? address,
  }) {
    return UserModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isVerified: isVerified ?? this.isVerified,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
      identityNumber: identityNumber ?? this.identityNumber,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      city: city ?? this.city,
      address: address ?? this.address,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json["id"] is int ? json["id"] as int : int.tryParse('${json["id"]}'),
        userId: json["userId"] is int
            ? json["userId"] as int
            : int.tryParse('${json["userId"]}'),
        fullName: json["fullName"]?.toString(),
        email: json["email"]?.toString(),
        phone: json["phone"]?.toString(),
        avatarUrl: json["avatarUrl"]?.toString(),
        isVerified: json["isVerified"] as bool?,
        preferredLanguage: json["preferredLanguage"]?.toString(),
        darkModeEnabled: json["darkModeEnabled"] as bool?,
        identityNumber: json["identityNumber"]?.toString(),
        dateOfBirth: json["dateOfBirth"]?.toString(),
        gender: json["gender"]?.toString(),
        city: json["city"]?.toString(),
        address: json["address"]?.toString(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "fullName": fullName,
        "email": email,
        "phone": phone,
        "avatarUrl": avatarUrl,
        "isVerified": isVerified,
        "preferredLanguage": preferredLanguage,
        "darkModeEnabled": darkModeEnabled,
        "identityNumber": identityNumber,
        "dateOfBirth": dateOfBirth,
        "gender": gender,
        "city": city,
        "address": address,
      };
}

class PreAuthResponseModel {
  final String message;
  final int debugCode;
  final PreAuthUser data;

  PreAuthResponseModel({
    required this.message,
    required this.debugCode,
    required this.data,
  });

  factory PreAuthResponseModel.fromJson(Map<String, dynamic> json) {
    return PreAuthResponseModel(
      message: json['message'] ?? '',
      debugCode: json['debug_code'] ?? 0,
      data: PreAuthUser.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "message": message,
      "debug_code": debugCode,
      "data": data.toJson(),
    };
  }
}

class PreAuthUser {
  final int id;
  final String uuid;
  final String name;
  final String phone;
  final int status;
  final int code;
  final String createdAt;
  final String updatedAt;
  final String profilePictureUrl;

  PreAuthUser({
    required this.id,
    required this.uuid,
    required this.name,
    required this.phone,
    required this.status,
    required this.code,
    required this.createdAt,
    required this.updatedAt,
    required this.profilePictureUrl,
  });

  factory PreAuthUser.fromJson(Map<String, dynamic> json) {
    return PreAuthUser(
      id: json['id'] ?? 0,
      uuid: json['uuid'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      status: json['status'] ?? 0,
      code: json['code'] ?? 0,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      profilePictureUrl: json['profile_picture_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "uuid": uuid,
      "name": name,
      "phone": phone,
      "status": status,
      "code": code,
      "created_at": createdAt,
      "updated_at": updatedAt,
      "profile_picture_url": profilePictureUrl,
    };
  }
}
