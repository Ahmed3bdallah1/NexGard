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
        success: json['success'] as bool?,
        message: json['message']?.toString(),
        data: json['data'] == null
            ? null
            : Data.fromJson(Map<String, dynamic>.from(json['data'] as Map)),
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data?.toJson(),
      };
}

class Data {
  final UserModel? user;
  final String? token;
  final String? refreshToken;
  final OtpInfo? otp;
  final String? purpose;
  final String? verifiedAt;

  Data({
    this.user,
    this.token,
    this.refreshToken,
    this.otp,
    this.purpose,
    this.verifiedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    final token = json['accessToken']?.toString() ?? json['token']?.toString();

    UserModel? user;
    final userJson = json['user'] ?? json['patient'];
    if (userJson is Map) {
      user = UserModel.fromJson(Map<String, dynamic>.from(userJson));
    }

    OtpInfo? otp;
    if (json['otp'] is Map) {
      otp = OtpInfo.fromJson(Map<String, dynamic>.from(json['otp'] as Map));
    }

    return Data(
      user: user,
      token: token,
      refreshToken: json['refreshToken']?.toString(),
      otp: otp,
      purpose: json['purpose']?.toString(),
      verifiedAt: json['verifiedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'user': user?.toJson(),
        'token': token,
        'refreshToken': refreshToken,
        'otp': otp?.toJson(),
        'purpose': purpose,
        'verifiedAt': verifiedAt,
      };
}

class OtpInfo {
  final String? purpose;
  final String? expiresAt;

  const OtpInfo({this.purpose, this.expiresAt});

  factory OtpInfo.fromJson(Map<String, dynamic> json) => OtpInfo(
        purpose: json['purpose']?.toString(),
        expiresAt: json['expiresAt']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'purpose': purpose,
        'expiresAt': expiresAt,
      };
}

class UserModel {
  final String? id;
  final String? fullName;
  final String? email;
  final String? phone;
  final String? avatarUrl;
  final String? profileImage;
  final String? facebookLink;
  final String? instagramLink;
  final String? status;
  final String? emailVerifiedAt;
  final String? createdAt;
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
    this.fullName,
    this.email,
    this.phone,
    this.avatarUrl,
    this.profileImage,
    this.facebookLink,
    this.instagramLink,
    this.status,
    this.emailVerifiedAt,
    this.createdAt,
    this.isVerified,
    this.preferredLanguage,
    this.darkModeEnabled,
    this.identityNumber,
    this.dateOfBirth,
    this.gender,
    this.city,
    this.address,
  });

  String? get userId => id;

  UserModel copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phone,
    String? avatarUrl,
    String? profileImage,
    String? facebookLink,
    String? instagramLink,
    String? status,
    String? emailVerifiedAt,
    String? createdAt,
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
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      profileImage: profileImage ?? this.profileImage,
      facebookLink: facebookLink ?? this.facebookLink,
      instagramLink: instagramLink ?? this.instagramLink,
      status: status ?? this.status,
      emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
      createdAt: createdAt ?? this.createdAt,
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

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final profileImage = json['profileImage']?.toString();
    final status = json['status']?.toString();
    final emailVerifiedAt = json['emailVerifiedAt']?.toString();

    return UserModel(
      id: json['id']?.toString(),
      fullName: json['fullName']?.toString(),
      email: json['email']?.toString(),
      phone: json['phone']?.toString(),
      avatarUrl: profileImage ?? json['avatarUrl']?.toString(),
      profileImage: profileImage,
      facebookLink: json['facebookLink']?.toString(),
      instagramLink: json['instagramLink']?.toString(),
      status: status,
      emailVerifiedAt: emailVerifiedAt,
      createdAt: json['createdAt']?.toString(),
      isVerified: json['isVerified'] as bool? ??
          status == 'ACTIVE' ||
          emailVerifiedAt != null,
      preferredLanguage: json['preferredLanguage']?.toString(),
      darkModeEnabled: json['darkModeEnabled'] as bool?,
      identityNumber: json['identityNumber']?.toString(),
      dateOfBirth: json['dateOfBirth']?.toString(),
      gender: json['gender']?.toString(),
      city: json['city']?.toString(),
      address: json['address']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'fullName': fullName,
        'email': email,
        'phone': phone,
        'avatarUrl': avatarUrl,
        'profileImage': profileImage,
        'facebookLink': facebookLink,
        'instagramLink': instagramLink,
        'status': status,
        'emailVerifiedAt': emailVerifiedAt,
        'createdAt': createdAt,
        'isVerified': isVerified,
        'preferredLanguage': preferredLanguage,
        'darkModeEnabled': darkModeEnabled,
        'identityNumber': identityNumber,
        'dateOfBirth': dateOfBirth,
        'gender': gender,
        'city': city,
        'address': address,
      };
}
