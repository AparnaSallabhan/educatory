// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'dart:io';
import 'package:educatory/model/user_model.dart';
import 'package:educatory/utils/common_functions.dart';
import 'package:educatory/view/full_name_screen.dart';
import 'package:educatory/view/profile_screen.dart';
import 'package:educatory/view/verification_code_screen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/api_services.dart';

class AuthController with ChangeNotifier {
  TextEditingController emailController = TextEditingController();
  final TextEditingController pinController = TextEditingController();
  final FocusNode pinFocusNode = FocusNode();
  TextEditingController nameController = TextEditingController();

  final emailFormkey = GlobalKey<FormState>();
  final nameFormkey = GlobalKey<FormState>();

  bool _btnLoading = false;
  bool get btnLoading => _btnLoading;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  File? selectedImage;

  bool _imgUploading = false;
  bool get imgUploading => _imgUploading;

  UserModel? userData;

  int remainingSeconds = 0;
  Timer? _timer;

  bool get canResendOTP => remainingSeconds == 0;

  bool hasfetchedUser = false;

  startResendTimer({int seconds = 360}) {
    // 6 minutes
    remainingSeconds = seconds;

    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingSeconds == 0) {
        timer.cancel();
      } else {
        remainingSeconds--;
      }
      notifyListeners();
    });
  }

  void requestOTP(BuildContext context) async {
    try {
      _btnLoading = true;
      notifyListeners();

      final res = await ApiService.post(
        endpoint: "user/send-otp",
        body: {"email": emailController.text},
      );

      _btnLoading = false;
      notifyListeners();

      if (res["message"] != null) {
        _btnLoading = false;
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => VerificationCodeScreen()),
        );
        startResendTimer();
        notifyListeners();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to send OTP. Try again.")),
        );
      }
    } catch (e) {
      _btnLoading = false;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("ERROR : $e")));

      notifyListeners();
    }
  }

  void verifyOTP(BuildContext context) async {
    if (pinController.text.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter a valid 6-digit OTP")),
      );
      return;
    }

    try {
      _btnLoading = true;
      notifyListeners();

      final res = await ApiService.post(
        endpoint: "user/verify-otp",
        body: {"email": emailController.text, "otp": pinController.text},
      );

      _btnLoading = false;
      notifyListeners();

      if (res["token"] != null) {
        await CommonFunctions.saveToken(res["token"]);

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => FullNameScreen()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Invalid OTP. Try again.")),
        );
      }
    } catch (e) {
      _btnLoading = false;
      notifyListeners();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("ERROR : $e")));
    }
  }

  void addFullName(BuildContext context) async {
    try {
      _btnLoading = true;

      notifyListeners();

      final token = await CommonFunctions.getToken();

      final res = await ApiService.post(
        endpoint: "user/add-fullname",
        body: {"fullname": nameController.text.trim()},
        token: token,
      );

      _btnLoading = false;
      notifyListeners();

      if (res["fullname"] != null) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProfileScreen()),
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Failed to save name")));
      }
    } catch (e) {
      _btnLoading = false;
      notifyListeners();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("ERROR : $e")));
    }
  }

  Future<void> fetchUser(BuildContext context) async {
    if (hasfetchedUser) return;
    hasfetchedUser = true;
    try {
      final token = await CommonFunctions.getToken();

      final res = await ApiService.get(endpoint: "user/get-user", token: token);

      if (res["user"] != null) {
        userData = UserModel.fromJson(res["user"]);

        nameController.text = userData!.fullname;
        emailController.text = userData!.email;

        notifyListeners();
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("ERROR : $e")));
    }
  }

  Future<void> pickProfileImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      selectedImage = File(picked.path);
      notifyListeners();
    }
  }

  void addProfilePicture(BuildContext context) async {
    if (selectedImage == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("No image selected")));
      return;
    }
    try {
      _imgUploading = true;
      notifyListeners();

      final token = await CommonFunctions.getToken();

      final res = await ApiService.postMultipart(
        endpoint: "user/add-picture",
        filePath: selectedImage!.path,
        token: token!,
      );

      _imgUploading = false;
      notifyListeners();

      if (res["picture"] != null) {
        userData?.picture = res["picture"];
        notifyListeners();

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Profile picture updated")));
      }
    } catch (e) {
      _imgUploading = false;
      notifyListeners();
      print('::::::::::::::::::$e::::::::::::');

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("ERROR: $e")));
    }
  }
}
