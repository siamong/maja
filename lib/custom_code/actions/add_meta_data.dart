// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/foundation.dart'; // For Platform.isWeb
import 'dart:html' as html; // For HTML manipulation (web platform)

Future<void> addMetaData(String pageName) async {
  // Define meta tag details for each page
  final metaTags = {
    'home': {
      'title': '나의 체질분석 - 마자',
      'description': 'AI와 체질 전문 한의사의 정성이 담긴 맞춤형 건강 솔루션',
      'keywords':
          '마자, 체질분석, 건강관리, 삶의질향상, 사상체질, 태양인, 소음인, 소양인, 태음인, 피곤, 스트레스해소, 다이어트, AI, 한의사, 건강솔루션',
      'author': '그린루트',
      'url': 'https://maja.kr',
    },
    // Additional pages here...
    'default': {
      'title': '나의 체질분석기 - 마자',
      'description': 'AI와 체질 전문 한의사의 정성이 담긴 맞춤형 건강 솔루션',
      'keywords':
          '마자, 체질분석, 건강관리, 삶의질향상, 사상체질, 태양인, 소음인, 소양인, 태음인, 피곤, 스트레스해소, 다이어트, AI, 한의사, 건강솔루션',
      'author': '그린루트',
      'url': 'https://maja.kr',
    },
  };

  // Retrieve meta tags for the specified page or fallback to 'default'
  final tags = metaTags[pageName] ?? metaTags['default'];

  // Set meta tags for the web platform (this will be skipped on mobile)
  if (kIsWeb) {
    // Set the page title
    html.document.title = tags!['title']!;

    // Helper function to set meta tags
    void _setMetaTag(String name, String content) {
      // Ensure the meta tag is added to the <head> section
      final metaTag = html.MetaElement()
        ..name = name
        ..content = content;

      // Check if the meta tag already exists, and update if so, or append new
      final existingTag = html.document.head!
          .querySelector('meta[name="$name"]') as html.MetaElement?;
      if (existingTag != null) {
        existingTag.content = content;
      } else {
        html.document.head!.append(metaTag);
      }
    }

    // Update meta tags for SEO and social sharing
    final metaElements = {
      'description': tags['description'],
      'keywords': tags['keywords'],
      'author': tags['author'],
      'og:title': tags['title'],
      'og:description': tags['description'],
      'og:url': tags['url'],
      'twitter:title': tags['title'],
      'twitter:description': tags['description'],
    };

    // Apply each meta tag dynamically
    metaElements.forEach((name, content) {
      if (content != null) {
        _setMetaTag(name, content);
      }
    });
  }
}
