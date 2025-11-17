import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:latihan_api/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginController extends GetxController {
  var isLoading = false.obs;

  Future<void> loginApi(String username, String password) async {
    isLoading.value = true;
    final url = Uri.parse('https://mediadwi.com/api/latihan/login');

    try {
      final response = await http.post(
        url,
        body: {'username': username, 'password': password},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['status'] == true) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', data['token']);

          Get.snackbar("Berhasil", "Login sukses!");
          Get.offAllNamed(AppRoutes.main);
        } else {
          Get.snackbar("Gagal", data['message']);
        }
      } else {
        Get.snackbar("Error", "Server error");
      }
    } catch (e) {
      Get.snackbar("Error", "Kesalahan: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signInWithGoogle() async {
    isLoading.value = true;

    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        isLoading.value = false;
        return;
      }

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: googleAuth.accessToken,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', googleAuth.accessToken ?? "");

      Get.snackbar("Success", "Login Google berhasil!");
      Get.offAllNamed(AppRoutes.main);
    } catch (e) {
      Get.snackbar("Error", "Login Google gagal: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
