import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import 'flutter_flow/request_manager.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/api_requests/api_manager.dart';
import 'backend/supabase/supabase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'dart:convert';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      if (prefs.containsKey('ff_CurrentUser')) {
        try {
          final serializedData = prefs.getString('ff_CurrentUser') ?? '{}';
          _CurrentUser =
              CurrentUserStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _referralCode = prefs.getString('ff_referralCode') ?? _referralCode;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  CurrentUserStruct _CurrentUser = CurrentUserStruct.fromSerializableMap(
      jsonDecode('{\"birthdate\":\"1162799940000\",\"gender\":\"Female\"}'));
  CurrentUserStruct get CurrentUser => _CurrentUser;
  set CurrentUser(CurrentUserStruct value) {
    _CurrentUser = value;
    prefs.setString('ff_CurrentUser', value.serialize());
  }

  void updateCurrentUserStruct(Function(CurrentUserStruct) updateFn) {
    updateFn(_CurrentUser);
    prefs.setString('ff_CurrentUser', _CurrentUser.serialize());
  }

  int _generalPersonalityId = 2;
  int get generalPersonalityId => _generalPersonalityId;
  set generalPersonalityId(int value) {
    _generalPersonalityId = value;
  }

  int _specificPersonalityId = 1;
  int get specificPersonalityId => _specificPersonalityId;
  set specificPersonalityId(int value) {
    _specificPersonalityId = value;
  }

  PointsStruct _dashboardPoints = PointsStruct.fromSerializableMap(jsonDecode(
      '{\"A_han\":\"0\",\"B_yeol\":\"0\",\"C_jo\":\"0\",\"D_seub\":\"0\",\"AC_han_taeyang\":\"0\",\"AC_jo_soEum\":\"0\",\"AD_han_taeEum\":\"0\",\"AD_seub_soEum\":\"0\",\"BC_yeol_taeyang\":\"0\",\"BC_jo_soyang\":\"0\",\"BD_yeol_taeEum\":\"0\",\"BD_seub_soyang\":\"0\"}'));
  PointsStruct get dashboardPoints => _dashboardPoints;
  set dashboardPoints(PointsStruct value) {
    _dashboardPoints = value;
  }

  void updateDashboardPointsStruct(Function(PointsStruct) updateFn) {
    updateFn(_dashboardPoints);
  }

  int _specificPersonalityE = 0;
  int get specificPersonalityE => _specificPersonalityE;
  set specificPersonalityE(int value) {
    _specificPersonalityE = value;
  }

  int _specificPersonalityF = 0;
  int get specificPersonalityF => _specificPersonalityF;
  set specificPersonalityF(int value) {
    _specificPersonalityF = value;
  }

  List<dynamic> _storeFilters = [
    jsonDecode('{\"text\":\"20대\",\"value\":20}'),
    jsonDecode('{\"text\":\"30대\",\"value\":30}'),
    jsonDecode('{\"text\":\"40대\",\"value\":40}')
  ];
  List<dynamic> get storeFilters => _storeFilters;
  set storeFilters(List<dynamic> value) {
    _storeFilters = value;
  }

  void addToStoreFilters(dynamic value) {
    storeFilters.add(value);
  }

  void removeFromStoreFilters(dynamic value) {
    storeFilters.remove(value);
  }

  void removeAtIndexFromStoreFilters(int index) {
    storeFilters.removeAt(index);
  }

  void updateStoreFiltersAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    storeFilters[index] = updateFn(_storeFilters[index]);
  }

  void insertAtIndexInStoreFilters(int index, dynamic value) {
    storeFilters.insert(index, value);
  }

  String _referralCode = '';
  String get referralCode => _referralCode;
  set referralCode(String value) {
    _referralCode = value;
    prefs.setString('ff_referralCode', value);
  }

  final _surveyQueryManager = FutureRequestManager<List<SurveysRow>>();
  Future<List<SurveysRow>> surveyQuery({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<List<SurveysRow>> Function() requestFn,
  }) =>
      _surveyQueryManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearSurveyQueryCache() => _surveyQueryManager.clear();
  void clearSurveyQueryCacheKey(String? uniqueKey) =>
      _surveyQueryManager.clearRequest(uniqueKey);
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
