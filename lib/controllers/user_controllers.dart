import '../services/user_services.dart';

class UserController {
  Future<void> saveOrUpdateUser({
    required String name,
    required String gender,
    required int age,
    required double height,
    required double weight,
    required List<String> disease,
  }) async {

    final userId = await UserService.getUserId();

    print("=================================");
    print("USER ID = $userId");
    print("LIST DISEASE:");
    print(disease);

    final diseaseString = disease.join(",");

    print("STRING DISEASE:");
    print(diseaseString);
    print("=================================");

    // BELUM ADA USER
    if (userId == null || userId.isEmpty) {
      print("SAVE USER");

      await UserService.saveUser(
        name: name,
        gender: gender,
        age: age,
        height: height,
        weight: weight,
        disease: diseaseString,
      );

      print("SAVE SUCCESS");
      return;
    }

    // SUDAH ADA USER
    print("UPDATE USER");

    await UserService.updateUser(
      userId: userId,
      name: name,
      gender: gender,
      age: age,
      height: height,
      weight: weight,
      disease: diseaseString,
    );

    print("UPDATE SUCCESS");
  }
}