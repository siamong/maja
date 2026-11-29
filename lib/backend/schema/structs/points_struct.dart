// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PointsStruct extends BaseStruct {
  PointsStruct({
    int? aHan,
    int? bYeol,
    int? cJo,
    int? dSeub,
    int? ePoints,
    int? fPoints,
    int? aCHanTaeyang,
    int? aCJoSoEum,
    int? aDHanTaeEum,
    int? aDSeubSoEum,
    int? bCYeolTaeyang,
    int? bCJoSoyang,
    int? bDYeolTaeEum,
    int? bDSeubSoyang,
  })  : _aHan = aHan,
        _bYeol = bYeol,
        _cJo = cJo,
        _dSeub = dSeub,
        _ePoints = ePoints,
        _fPoints = fPoints,
        _aCHanTaeyang = aCHanTaeyang,
        _aCJoSoEum = aCJoSoEum,
        _aDHanTaeEum = aDHanTaeEum,
        _aDSeubSoEum = aDSeubSoEum,
        _bCYeolTaeyang = bCYeolTaeyang,
        _bCJoSoyang = bCJoSoyang,
        _bDYeolTaeEum = bDYeolTaeEum,
        _bDSeubSoyang = bDSeubSoyang;

  // "A_han" field.
  int? _aHan;
  int get aHan => _aHan ?? 0;
  set aHan(int? val) => _aHan = val;

  void incrementAHan(int amount) => aHan = aHan + amount;

  bool hasAHan() => _aHan != null;

  // "B_yeol" field.
  int? _bYeol;
  int get bYeol => _bYeol ?? 0;
  set bYeol(int? val) => _bYeol = val;

  void incrementBYeol(int amount) => bYeol = bYeol + amount;

  bool hasBYeol() => _bYeol != null;

  // "C_jo" field.
  int? _cJo;
  int get cJo => _cJo ?? 0;
  set cJo(int? val) => _cJo = val;

  void incrementCJo(int amount) => cJo = cJo + amount;

  bool hasCJo() => _cJo != null;

  // "D_seub" field.
  int? _dSeub;
  int get dSeub => _dSeub ?? 0;
  set dSeub(int? val) => _dSeub = val;

  void incrementDSeub(int amount) => dSeub = dSeub + amount;

  bool hasDSeub() => _dSeub != null;

  // "E_points" field.
  int? _ePoints;
  int get ePoints => _ePoints ?? 0;
  set ePoints(int? val) => _ePoints = val;

  void incrementEPoints(int amount) => ePoints = ePoints + amount;

  bool hasEPoints() => _ePoints != null;

  // "F_points" field.
  int? _fPoints;
  int get fPoints => _fPoints ?? 0;
  set fPoints(int? val) => _fPoints = val;

  void incrementFPoints(int amount) => fPoints = fPoints + amount;

  bool hasFPoints() => _fPoints != null;

  // "AC_han_taeyang" field.
  int? _aCHanTaeyang;
  int get aCHanTaeyang => _aCHanTaeyang ?? 0;
  set aCHanTaeyang(int? val) => _aCHanTaeyang = val;

  void incrementACHanTaeyang(int amount) =>
      aCHanTaeyang = aCHanTaeyang + amount;

  bool hasACHanTaeyang() => _aCHanTaeyang != null;

  // "AC_jo_soEum" field.
  int? _aCJoSoEum;
  int get aCJoSoEum => _aCJoSoEum ?? 0;
  set aCJoSoEum(int? val) => _aCJoSoEum = val;

  void incrementACJoSoEum(int amount) => aCJoSoEum = aCJoSoEum + amount;

  bool hasACJoSoEum() => _aCJoSoEum != null;

  // "AD_han_taeEum" field.
  int? _aDHanTaeEum;
  int get aDHanTaeEum => _aDHanTaeEum ?? 0;
  set aDHanTaeEum(int? val) => _aDHanTaeEum = val;

  void incrementADHanTaeEum(int amount) => aDHanTaeEum = aDHanTaeEum + amount;

  bool hasADHanTaeEum() => _aDHanTaeEum != null;

  // "AD_seub_soEum" field.
  int? _aDSeubSoEum;
  int get aDSeubSoEum => _aDSeubSoEum ?? 0;
  set aDSeubSoEum(int? val) => _aDSeubSoEum = val;

  void incrementADSeubSoEum(int amount) => aDSeubSoEum = aDSeubSoEum + amount;

  bool hasADSeubSoEum() => _aDSeubSoEum != null;

  // "BC_yeol_taeyang" field.
  int? _bCYeolTaeyang;
  int get bCYeolTaeyang => _bCYeolTaeyang ?? 0;
  set bCYeolTaeyang(int? val) => _bCYeolTaeyang = val;

  void incrementBCYeolTaeyang(int amount) =>
      bCYeolTaeyang = bCYeolTaeyang + amount;

  bool hasBCYeolTaeyang() => _bCYeolTaeyang != null;

  // "BC_jo_soyang" field.
  int? _bCJoSoyang;
  int get bCJoSoyang => _bCJoSoyang ?? 0;
  set bCJoSoyang(int? val) => _bCJoSoyang = val;

  void incrementBCJoSoyang(int amount) => bCJoSoyang = bCJoSoyang + amount;

  bool hasBCJoSoyang() => _bCJoSoyang != null;

  // "BD_yeol_taeEum" field.
  int? _bDYeolTaeEum;
  int get bDYeolTaeEum => _bDYeolTaeEum ?? 0;
  set bDYeolTaeEum(int? val) => _bDYeolTaeEum = val;

  void incrementBDYeolTaeEum(int amount) =>
      bDYeolTaeEum = bDYeolTaeEum + amount;

  bool hasBDYeolTaeEum() => _bDYeolTaeEum != null;

  // "BD_seub_soyang" field.
  int? _bDSeubSoyang;
  int get bDSeubSoyang => _bDSeubSoyang ?? 0;
  set bDSeubSoyang(int? val) => _bDSeubSoyang = val;

  void incrementBDSeubSoyang(int amount) =>
      bDSeubSoyang = bDSeubSoyang + amount;

  bool hasBDSeubSoyang() => _bDSeubSoyang != null;

  static PointsStruct fromMap(Map<String, dynamic> data) => PointsStruct(
        aHan: castToType<int>(data['A_han']),
        bYeol: castToType<int>(data['B_yeol']),
        cJo: castToType<int>(data['C_jo']),
        dSeub: castToType<int>(data['D_seub']),
        ePoints: castToType<int>(data['E_points']),
        fPoints: castToType<int>(data['F_points']),
        aCHanTaeyang: castToType<int>(data['AC_han_taeyang']),
        aCJoSoEum: castToType<int>(data['AC_jo_soEum']),
        aDHanTaeEum: castToType<int>(data['AD_han_taeEum']),
        aDSeubSoEum: castToType<int>(data['AD_seub_soEum']),
        bCYeolTaeyang: castToType<int>(data['BC_yeol_taeyang']),
        bCJoSoyang: castToType<int>(data['BC_jo_soyang']),
        bDYeolTaeEum: castToType<int>(data['BD_yeol_taeEum']),
        bDSeubSoyang: castToType<int>(data['BD_seub_soyang']),
      );

  static PointsStruct? maybeFromMap(dynamic data) =>
      data is Map ? PointsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'A_han': _aHan,
        'B_yeol': _bYeol,
        'C_jo': _cJo,
        'D_seub': _dSeub,
        'E_points': _ePoints,
        'F_points': _fPoints,
        'AC_han_taeyang': _aCHanTaeyang,
        'AC_jo_soEum': _aCJoSoEum,
        'AD_han_taeEum': _aDHanTaeEum,
        'AD_seub_soEum': _aDSeubSoEum,
        'BC_yeol_taeyang': _bCYeolTaeyang,
        'BC_jo_soyang': _bCJoSoyang,
        'BD_yeol_taeEum': _bDYeolTaeEum,
        'BD_seub_soyang': _bDSeubSoyang,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'A_han': serializeParam(
          _aHan,
          ParamType.int,
        ),
        'B_yeol': serializeParam(
          _bYeol,
          ParamType.int,
        ),
        'C_jo': serializeParam(
          _cJo,
          ParamType.int,
        ),
        'D_seub': serializeParam(
          _dSeub,
          ParamType.int,
        ),
        'E_points': serializeParam(
          _ePoints,
          ParamType.int,
        ),
        'F_points': serializeParam(
          _fPoints,
          ParamType.int,
        ),
        'AC_han_taeyang': serializeParam(
          _aCHanTaeyang,
          ParamType.int,
        ),
        'AC_jo_soEum': serializeParam(
          _aCJoSoEum,
          ParamType.int,
        ),
        'AD_han_taeEum': serializeParam(
          _aDHanTaeEum,
          ParamType.int,
        ),
        'AD_seub_soEum': serializeParam(
          _aDSeubSoEum,
          ParamType.int,
        ),
        'BC_yeol_taeyang': serializeParam(
          _bCYeolTaeyang,
          ParamType.int,
        ),
        'BC_jo_soyang': serializeParam(
          _bCJoSoyang,
          ParamType.int,
        ),
        'BD_yeol_taeEum': serializeParam(
          _bDYeolTaeEum,
          ParamType.int,
        ),
        'BD_seub_soyang': serializeParam(
          _bDSeubSoyang,
          ParamType.int,
        ),
      }.withoutNulls;

  static PointsStruct fromSerializableMap(Map<String, dynamic> data) =>
      PointsStruct(
        aHan: deserializeParam(
          data['A_han'],
          ParamType.int,
          false,
        ),
        bYeol: deserializeParam(
          data['B_yeol'],
          ParamType.int,
          false,
        ),
        cJo: deserializeParam(
          data['C_jo'],
          ParamType.int,
          false,
        ),
        dSeub: deserializeParam(
          data['D_seub'],
          ParamType.int,
          false,
        ),
        ePoints: deserializeParam(
          data['E_points'],
          ParamType.int,
          false,
        ),
        fPoints: deserializeParam(
          data['F_points'],
          ParamType.int,
          false,
        ),
        aCHanTaeyang: deserializeParam(
          data['AC_han_taeyang'],
          ParamType.int,
          false,
        ),
        aCJoSoEum: deserializeParam(
          data['AC_jo_soEum'],
          ParamType.int,
          false,
        ),
        aDHanTaeEum: deserializeParam(
          data['AD_han_taeEum'],
          ParamType.int,
          false,
        ),
        aDSeubSoEum: deserializeParam(
          data['AD_seub_soEum'],
          ParamType.int,
          false,
        ),
        bCYeolTaeyang: deserializeParam(
          data['BC_yeol_taeyang'],
          ParamType.int,
          false,
        ),
        bCJoSoyang: deserializeParam(
          data['BC_jo_soyang'],
          ParamType.int,
          false,
        ),
        bDYeolTaeEum: deserializeParam(
          data['BD_yeol_taeEum'],
          ParamType.int,
          false,
        ),
        bDSeubSoyang: deserializeParam(
          data['BD_seub_soyang'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'PointsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PointsStruct &&
        aHan == other.aHan &&
        bYeol == other.bYeol &&
        cJo == other.cJo &&
        dSeub == other.dSeub &&
        ePoints == other.ePoints &&
        fPoints == other.fPoints &&
        aCHanTaeyang == other.aCHanTaeyang &&
        aCJoSoEum == other.aCJoSoEum &&
        aDHanTaeEum == other.aDHanTaeEum &&
        aDSeubSoEum == other.aDSeubSoEum &&
        bCYeolTaeyang == other.bCYeolTaeyang &&
        bCJoSoyang == other.bCJoSoyang &&
        bDYeolTaeEum == other.bDYeolTaeEum &&
        bDSeubSoyang == other.bDSeubSoyang;
  }

  @override
  int get hashCode => const ListEquality().hash([
        aHan,
        bYeol,
        cJo,
        dSeub,
        ePoints,
        fPoints,
        aCHanTaeyang,
        aCJoSoEum,
        aDHanTaeEum,
        aDSeubSoEum,
        bCYeolTaeyang,
        bCJoSoyang,
        bDYeolTaeEum,
        bDSeubSoyang
      ]);
}

PointsStruct createPointsStruct({
  int? aHan,
  int? bYeol,
  int? cJo,
  int? dSeub,
  int? ePoints,
  int? fPoints,
  int? aCHanTaeyang,
  int? aCJoSoEum,
  int? aDHanTaeEum,
  int? aDSeubSoEum,
  int? bCYeolTaeyang,
  int? bCJoSoyang,
  int? bDYeolTaeEum,
  int? bDSeubSoyang,
}) =>
    PointsStruct(
      aHan: aHan,
      bYeol: bYeol,
      cJo: cJo,
      dSeub: dSeub,
      ePoints: ePoints,
      fPoints: fPoints,
      aCHanTaeyang: aCHanTaeyang,
      aCJoSoEum: aCJoSoEum,
      aDHanTaeEum: aDHanTaeEum,
      aDSeubSoEum: aDSeubSoEum,
      bCYeolTaeyang: bCYeolTaeyang,
      bCJoSoyang: bCJoSoyang,
      bDYeolTaeEum: bDYeolTaeEum,
      bDSeubSoyang: bDSeubSoyang,
    );
