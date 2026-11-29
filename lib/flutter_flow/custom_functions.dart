import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/auth/custom_auth/auth_util.dart';

String createAlphabetsForMultipleChoice(int index) {
  // return one alphabet based on the index
  if (index >= 0 && index < 26) {
    return String.fromCharCode(65 + index);
  } else {
    return '';
  }
}

int addOne(int num) {
  // add one to argument
  return num + 1;
}

DateTime addMinutesToDate(String minutes) {
  // convert minutes from string to date and then add the number of minutes to current date
  // Convert minutes from string to int
  int minutesInt = int.tryParse(minutes) ?? 0;

  // Get current date and time
  DateTime currentDate = DateTime.now();

  // Add the number of minutes to current date
  DateTime newDate = currentDate.add(Duration(minutes: minutesInt));

  return newDate;
}

String getAgeGroupFromBirthdate(int birthdateInMilliseconds) {
  // Calculate age
  final birthDate =
      DateTime.fromMillisecondsSinceEpoch(birthdateInMilliseconds);
  final currentDate = DateTime.now();
  int age = currentDate.year - birthDate.year;

  // Adjust age if the birthday hasn’t occurred yet this year
  if (currentDate.month < birthDate.month ||
      (currentDate.month == birthDate.month &&
          currentDate.day < birthDate.day)) {
    age--;
  }

  // Determine age group
  if (age < 11) return '<11';
  if (age < 18) return '11-17';
  if (age < 39) return '18-38';
  if (age < 64) return '39-64';
  return '>64';
}

String toLowecase(String text) {
  return text.toLowerCase();
}

DateTime convertIntToDate(int intDate) {
  // convert unix timestamp integer to date
  return DateTime.fromMillisecondsSinceEpoch(intDate * 1000);
}

String? getDayFromTabIndex(int tabIndex) {
  if (tabIndex == 0) return "월";
  if (tabIndex == 1) return "화";
  if (tabIndex == 2) return "수";
  if (tabIndex == 3) return "목";
  if (tabIndex == 4) return "금";
  if (tabIndex == 5) return "토";
  if (tabIndex == 6) return "일";
}

String translateDay(String day) {
  if (day == "monday") return "월요일";
  if (day == "tuesday") return "화요일";
  if (day == "wednesday") return "수요일";
  if (day == "thursday") return "금요일";
  if (day == "friday") return "토요일";
  if (day == "saturday") return "토요일";
  if (day == "sunday") return "일요일";
  return '';
}

String maskName(String name) {
  // after the first letter make the rest of the name as "*"
  if (name.isEmpty) {
    return name;
  }

  String firstLetter = name.substring(0, 1);
  String maskedName = firstLetter + '*' * (name.length - 1);

  return maskedName;
}

int convertDOBToAge(DateTime dob) {
  // convert dob to current age
  final now = DateTime.now();
  final age = now.year - dob.year;
  return age;
}

int countPoints(
  List<String> list,
  String? valueToCount,
) {
  int count = 0;
  for (String item in list) {
    if (item == valueToCount) {
      count++;
    }
  }
  return count;
}

double? referredFriendsPercentage(List<UsersRow>? users) {
  if (users == null || users.isEmpty) return 0.0;

  int numberOfUsers = users.length;
  double percentage =
      numberOfUsers / 3.0; // Division by 3.0 to ensure a decimal result

  if (numberOfUsers >= 3) {
    return 1.0;
  } else {
    return percentage;
  }
}

List<String> allKoreanCities() {
  // return all the cities in korea (서울특별시, 부산광역시, etc).
  return [
    '서울특별시',
    '부산광역시',
    '대구광역시',
    '인천광역시',
    '광주광역시',
    '대전광역시',
    '울산광역시',
    '세종특별자치시',
    '경기도',
    '강원도',
    '충청북도',
    '충청남도',
    '전라북도',
    '전라남도',
    '경상북도',
    '경상남도',
    '제주특별자치도',
  ];
}

List<String> allKoreanRegions(String city) {
  final Map<String, List<String>> koreanRegions = {
    '서울특별시': [
      '강남구',
      '강동구',
      '강북구',
      '강서구',
      '관악구',
      '광진구',
      '구로구',
      '금천구',
      '노원구',
      '도봉구',
      '동대문구',
      '동작구',
      '마포구',
      '서대문구',
      '서초구',
      '성동구',
      '성북구',
      '송파구',
      '양천구',
      '영등포구',
      '용산구',
      '은평구',
      '종로구',
      '중구',
      '중랑구'
    ],
    '부산광역시': [
      '강서구',
      '금정구',
      '기장군',
      '남구',
      '동구',
      '동래구',
      '부산진구',
      '북구',
      '사상구',
      '사하구',
      '서구',
      '수영구',
      '연제구',
      '영도구',
      '중구',
      '해운대구'
    ],
    '대구광역시': ['남구', '달서구', '달성군', '동구', '북구', '서구', '수성구', '중구'],
    '인천광역시': [
      '강화군',
      '계양구',
      '미추홀구',
      '남동구',
      '동구',
      '부평구',
      '서구',
      '연수구',
      '옹진군',
      '중구'
    ],
    '광주광역시': ['광산구', '남구', '동구', '북구', '서구'],
    '대전광역시': ['대덕구', '동구', '서구', '유성구', '중구'],
    '울산광역시': ['남구', '동구', '북구', '울주군', '중구'],
    '세종특별자치시': ['세종시'],
    '경기도': [
      '가평군',
      '고양시',
      '과천시',
      '광명시',
      '광주시',
      '구리시',
      '군포시',
      '김포시',
      '남양주시',
      '동두천시',
      '부천시',
      '성남시',
      '수원시',
      '시흥시',
      '안산시',
      '안성시',
      '안양시',
      '양주시',
      '양평군',
      '여주시',
      '연천군',
      '오산시',
      '용인시',
      '의왕시',
      '의정부시',
      '이천시',
      '파주시',
      '평택시',
      '포천시',
      '하남시',
      '화성시'
    ],
    '강원도': [
      '강릉시',
      '고성군',
      '동해시',
      '삼척시',
      '속초시',
      '양구군',
      '양양군',
      '영월군',
      '원주시',
      '인제군',
      '정선군',
      '철원군',
      '춘천시',
      '태백시',
      '평창군',
      '홍천군',
      '화천군',
      '횡성군'
    ],
    '충청북도': [
      '괴산군',
      '단양군',
      '보은군',
      '영동군',
      '옥천군',
      '음성군',
      '제천시',
      '증평군',
      '진천군',
      '청주시',
      '충주시'
    ],
    '충청남도': [
      '계룡시',
      '공주시',
      '금산군',
      '논산시',
      '당진시',
      '보령시',
      '부여군',
      '서산시',
      '서천군',
      '아산시',
      '예산군',
      '천안시',
      '청양군',
      '태안군',
      '홍성군'
    ],
    '전라북도': [
      '고창군',
      '군산시',
      '김제시',
      '남원시',
      '무주군',
      '부안군',
      '순창군',
      '완주군',
      '익산시',
      '임실군',
      '장수군',
      '전주시',
      '정읍시',
      '진안군'
    ],
    '전라남도': [
      '강진군',
      '고흥군',
      '곡성군',
      '광양시',
      '구례군',
      '나주시',
      '담양군',
      '목포시',
      '무안군',
      '보성군',
      '순천시',
      '신안군',
      '여수시',
      '영광군',
      '영암군',
      '완도군',
      '장성군',
      '장흥군',
      '진도군',
      '함평군',
      '해남군',
      '화순군'
    ],
    '경상북도': [
      '경산시',
      '경주시',
      '고령군',
      '구미시',
      '군위군',
      '김천시',
      '문경시',
      '봉화군',
      '상주시',
      '성주군',
      '안동시',
      '영덕군',
      '영양군',
      '영주시',
      '영천시',
      '예천군',
      '울릉군',
      '울진군',
      '의성군',
      '청도군',
      '청송군',
      '칠곡군',
      '포항시'
    ],
    '경상남도': [
      '거제시',
      '거창군',
      '고성군',
      '김해시',
      '남해군',
      '밀양시',
      '사천시',
      '산청군',
      '양산시',
      '의령군',
      '진주시',
      '창녕군',
      '창원시',
      '통영시',
      '하동군',
      '함안군',
      '함양군',
      '합천군'
    ],
    '제주특별자치도': ['서귀포시', '제주시'],
  };

  return koreanRegions[city] ?? [];
}

List<int> generateEmptyList(int length) {
  return List.generate(length, (index) => index);
}

int stringToInt(String text) {
  return int.parse(text);
}

String koreanWordBreak(String text) {
  final RegExp emoji = RegExp(
      r'(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])');
  String fullText = '';

  List<String> words = text.split(' ');
  for (var i = 0; i < words.length; i++) {
    fullText += emoji.hasMatch(words[i])
        ? words[i]
        : words[i]
            .replaceAllMapped(RegExp(r'(\S)(?=\S)'), (m) => '${m[1]}\u200D');
    if (i < words.length - 1) fullText += ' ';
  }
  return fullText;
}

double computeForSpecificPersonalityProbability(
  int aPoints,
  int bPoints,
  int cPoints,
  int dPoints,
  int ePoints,
  int fPoints,
  SpecificPersonalityRow specificPersonality,
) {
  double aOrBProbability = 0.0;
  double cOrDProbability = 0.0;
  double eOrFProbability = 0.0;

  if (specificPersonality.aOrB == 'A') {
    aOrBProbability = (aPoints / (aPoints + bPoints));
  } else {
    aOrBProbability = bPoints / (aPoints + bPoints);
  }

  if (specificPersonality.cOrD == 'C') {
    cOrDProbability = cPoints / (cPoints + dPoints);
  } else {
    cOrDProbability = dPoints / (cPoints + dPoints);
  }

  if (specificPersonality.eOrF == 'E') {
    eOrFProbability = ePoints / (ePoints + fPoints);
  } else {
    eOrFProbability = fPoints / (ePoints + fPoints);
  }

  return (aOrBProbability + cOrDProbability + eOrFProbability) / 3;
}

String generateNewReferralCode(String nameOrId) {
  final initial = ((nameOrId) as String).substring(0, 2);

  final random1 = math.Random().nextInt(9000) + 1000;
  final random2 = math.Random().nextInt(9000) + 1000;
  final referralCode = '$initial-$random1-$random2'.toUpperCase();

  return referralCode;
}

dynamic returnJson() {
  // return this as a json {"button":[{"name": "시작하기", "linkTypeName":"메시지전달", "linkMo":"https://maja-med.flutterflow.app/onboarding", "linkPc":"https://maja-med.flutterflow.app/onboarding"}]}
  return {
    "button": [
      {
        "name": "시작하기",
        "linkTypeName": "웹링크",
        "linkType": "WL",
        "linkMo": "https://maja-med.flutterflow.app/onboarding",
        "linkPc": "https://maja-med.flutterflow.app/onboarding"
      }
    ]
  };
}

double percentTillPremium(
  int? completedReferrals,
  int? total,
) {
  // return the completedReferral divdied by total. if the total is 0 make sure it is a number not Nan. make sure that if completedReferrals is greater than 3 then it should just return 100% or 1
  if (completedReferrals == null || total == null || total == 0) {
    return 0.0;
  }

  if (completedReferrals > 3) {
    return 1.0;
  }

  double percent = completedReferrals / total;
  return percent;
}

int calculateOffset(
  int currentRowIndex,
  int totalItems,
  bool isNext,
) {
  const int rowsPerPage = 35;

  // For previous page, if already at start, stay there
  if (!isNext && currentRowIndex <= 0) {
    return 0;
  }

  // For next page, if we're at or past the last complete page, stay there
  if (isNext && currentRowIndex >= totalItems - rowsPerPage) {
    return totalItems - rowsPerPage >= 0 ? totalItems - rowsPerPage : 0;
  }

  // Calculate new offset
  return isNext ? currentRowIndex + rowsPerPage : currentRowIndex - rowsPerPage;
}

DateTime? toUtc(DateTime? localDateTime) {
  if (localDateTime == null) return null;

  return localDateTime.toUtc();
}

bool reportShow(
  bool noSurveysTaken,
  String id,
  String personalityId,
) {
  if (noSurveysTaken == false || noSurveysTaken == null) {
    if (id != null || personalityId != null) {
      return true;
    }
  }
  return false;
}

bool isGreaterThanFifteen(String? text) {
  // return true if the length of the text is greater than 15 and is not null
  if (text != null && text.length > 15) {
    return true;
  } else {
    return false;
  }
}

DateTime getFirstDayOfYear(int year) {
  return DateTime(year, 1, 1);
}

int getYearInYYYY(DateTime dateVal) {
  return dateVal.year;
}
