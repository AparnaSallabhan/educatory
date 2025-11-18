import 'package:educatory/model/course_model.dart';
import 'package:educatory/model/material_model.dart';
import 'package:educatory/model/subject_model.dart';
import 'package:educatory/utils/common_functions.dart';
import 'package:flutter/material.dart';

import '../services/api_services.dart';

class HomeScreenController with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  List<SubjectModel> subjects = [];
  String bannerImage = '';
  List<Course> courses = [];
  List<MaterialModel> materials = [];

  loadData() async {
    isLoading = true;
    notifyListeners();
    try {
      final token = await CommonFunctions.getToken();
      if (token == null || token.isEmpty) throw "No token found";

      List<Future> futures = [
        fetchSubjects(token),
        fetchBanner(token),
        fetchCourses(token),
        fetchMaterials(token),
      ];

      await Future.wait(futures);

      isLoading = false;
      notifyListeners();
    } catch (e) {
      print('ERRROR LOADING DATA : $e');
    }
  }

  fetchSubjects(String token) async {
    try {
      final res = await ApiService.get(endpoint: "data/subjects", token: token);

      if (res['data'] != null) {
        subjects = (res['data'] as List)
            .map((json) => SubjectModel.fromJson(json))
            .toList();
        notifyListeners();
      }
    } catch (e) {
      print("Error fetching subjects: $e");
    }
  }

  fetchBanner(String token) async {
    try {
      final res = await ApiService.get(endpoint: "data/banner", token: token);

      if (res['data'] != null) {
        bannerImage = res['data'];
        notifyListeners();
      }
    } catch (e) {
      print("Error fetching banner: $e");
    }
  }

  fetchCourses(String token) async {
    try {
      final res = await ApiService.get(endpoint: "data/courses", token: token);

      if (res['data'] != null) {
        courses = (res['data'] as List)
            .map((json) => Course.fromJson(json))
            .toList();
        notifyListeners();
      }
    } catch (e) {
      print("Error fetching courses: $e");
    }
  }

  fetchMaterials(String token) async {
    try {
      final token = await CommonFunctions.getToken();
      final res = await ApiService.get(
        endpoint: "data/materials",
        token: token,
      );

      if (res['data'] != null) {
        materials = (res['data'] as List)
            .map((json) => MaterialModel.fromJson(json))
            .toList();
        notifyListeners();
      }
    } catch (e) {
      print("Error fetching materials: $e");
    }
  }
}
