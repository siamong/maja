// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CurrentUserStruct extends BaseStruct {
  CurrentUserStruct({
    String? name,
    String? phone,
    String? role,
    int? heightCm,
    int? weightKg,
    DateTime? birthdate,
    String? referralCode,
    String? gender,
    String? email,
    String? city,
    String? region,
  })  : _name = name,
        _phone = phone,
        _role = role,
        _heightCm = heightCm,
        _weightKg = weightKg,
        _birthdate = birthdate,
        _referralCode = referralCode,
        _gender = gender,
        _email = email,
        _city = city,
        _region = region;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "phone" field.
  String? _phone;
  String get phone => _phone ?? '';
  set phone(String? val) => _phone = val;

  bool hasPhone() => _phone != null;

  // "role" field.
  String? _role;
  String get role => _role ?? '';
  set role(String? val) => _role = val;

  bool hasRole() => _role != null;

  // "height_cm" field.
  int? _heightCm;
  int get heightCm => _heightCm ?? 0;
  set heightCm(int? val) => _heightCm = val;

  void incrementHeightCm(int amount) => heightCm = heightCm + amount;

  bool hasHeightCm() => _heightCm != null;

  // "weight_kg" field.
  int? _weightKg;
  int get weightKg => _weightKg ?? 0;
  set weightKg(int? val) => _weightKg = val;

  void incrementWeightKg(int amount) => weightKg = weightKg + amount;

  bool hasWeightKg() => _weightKg != null;

  // "birthdate" field.
  DateTime? _birthdate;
  DateTime? get birthdate => _birthdate;
  set birthdate(DateTime? val) => _birthdate = val;

  bool hasBirthdate() => _birthdate != null;

  // "referralCode" field.
  String? _referralCode;
  String get referralCode => _referralCode ?? '';
  set referralCode(String? val) => _referralCode = val;

  bool hasReferralCode() => _referralCode != null;

  // "gender" field.
  String? _gender;
  String get gender => _gender ?? '';
  set gender(String? val) => _gender = val;

  bool hasGender() => _gender != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  set city(String? val) => _city = val;

  bool hasCity() => _city != null;

  // "region" field.
  String? _region;
  String get region => _region ?? '';
  set region(String? val) => _region = val;

  bool hasRegion() => _region != null;

  static CurrentUserStruct fromMap(Map<String, dynamic> data) =>
      CurrentUserStruct(
        name: data['name'] as String?,
        phone: data['phone'] as String?,
        role: data['role'] as String?,
        heightCm: castToType<int>(data['height_cm']),
        weightKg: castToType<int>(data['weight_kg']),
        birthdate: data['birthdate'] as DateTime?,
        referralCode: data['referralCode'] as String?,
        gender: data['gender'] as String?,
        email: data['email'] as String?,
        city: data['city'] as String?,
        region: data['region'] as String?,
      );

  static CurrentUserStruct? maybeFromMap(dynamic data) => data is Map
      ? CurrentUserStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'phone': _phone,
        'role': _role,
        'height_cm': _heightCm,
        'weight_kg': _weightKg,
        'birthdate': _birthdate,
        'referralCode': _referralCode,
        'gender': _gender,
        'email': _email,
        'city': _city,
        'region': _region,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'phone': serializeParam(
          _phone,
          ParamType.String,
        ),
        'role': serializeParam(
          _role,
          ParamType.String,
        ),
        'height_cm': serializeParam(
          _heightCm,
          ParamType.int,
        ),
        'weight_kg': serializeParam(
          _weightKg,
          ParamType.int,
        ),
        'birthdate': serializeParam(
          _birthdate,
          ParamType.DateTime,
        ),
        'referralCode': serializeParam(
          _referralCode,
          ParamType.String,
        ),
        'gender': serializeParam(
          _gender,
          ParamType.String,
        ),
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
        'city': serializeParam(
          _city,
          ParamType.String,
        ),
        'region': serializeParam(
          _region,
          ParamType.String,
        ),
      }.withoutNulls;

  static CurrentUserStruct fromSerializableMap(Map<String, dynamic> data) =>
      CurrentUserStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        phone: deserializeParam(
          data['phone'],
          ParamType.String,
          false,
        ),
        role: deserializeParam(
          data['role'],
          ParamType.String,
          false,
        ),
        heightCm: deserializeParam(
          data['height_cm'],
          ParamType.int,
          false,
        ),
        weightKg: deserializeParam(
          data['weight_kg'],
          ParamType.int,
          false,
        ),
        birthdate: deserializeParam(
          data['birthdate'],
          ParamType.DateTime,
          false,
        ),
        referralCode: deserializeParam(
          data['referralCode'],
          ParamType.String,
          false,
        ),
        gender: deserializeParam(
          data['gender'],
          ParamType.String,
          false,
        ),
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
        city: deserializeParam(
          data['city'],
          ParamType.String,
          false,
        ),
        region: deserializeParam(
          data['region'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CurrentUserStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CurrentUserStruct &&
        name == other.name &&
        phone == other.phone &&
        role == other.role &&
        heightCm == other.heightCm &&
        weightKg == other.weightKg &&
        birthdate == other.birthdate &&
        referralCode == other.referralCode &&
        gender == other.gender &&
        email == other.email &&
        city == other.city &&
        region == other.region;
  }

  @override
  int get hashCode => const ListEquality().hash([
        name,
        phone,
        role,
        heightCm,
        weightKg,
        birthdate,
        referralCode,
        gender,
        email,
        city,
        region
      ]);
}

CurrentUserStruct createCurrentUserStruct({
  String? name,
  String? phone,
  String? role,
  int? heightCm,
  int? weightKg,
  DateTime? birthdate,
  String? referralCode,
  String? gender,
  String? email,
  String? city,
  String? region,
}) =>
    CurrentUserStruct(
      name: name,
      phone: phone,
      role: role,
      heightCm: heightCm,
      weightKg: weightKg,
      birthdate: birthdate,
      referralCode: referralCode,
      gender: gender,
      email: email,
      city: city,
      region: region,
    );
