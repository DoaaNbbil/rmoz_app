class Validator {
  static String? validateEmail(String? val) {
    final RegExp emailRegex = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    );
    if (val == null) {
      return 'هذا الحقل مطلوب';
    } else if (val.trim().isEmpty) {
      return 'هذا الحقل مطلوب';
    } else if (emailRegex.hasMatch(val) == false) {
      return "أدخل بريدًا إلكترونيًا صالحًا";
    } else {
      return null;
    }
  }

  static String? validatePassword(String? val) {
    if (val == null) {
      return 'هذا الحقل مطلوب';
    } else if (val.isEmpty) {
      return 'هذا الحقل مطلوب';
    } else if (val.length < 8) {
      return "من فضلك يجب ان تكون كلمة المرور قوية";
    } else {
      return null;
    }
  }

  static String? validateConfirmPassword(String? val, String? password) {
    if (val == null || val.isEmpty) {
      return 'هذا الحقل مطلوب';
    } else if (val != password) {
      return 'نفس كلمة المرور';
    } else {
      return null;
    }
  }

  static String? validateUsername(String? val) {
    final RegExp usernameRegex = RegExp(r'^[a-zA-Z0-9,.-]+$');
    if (val == null) {
      return 'هذا الحقل مطلوب';
    } else if (val.isEmpty) {
      return 'هذا الحقل مطلوب';
    } else if (!usernameRegex.hasMatch(val)) {
      return 'أدخل اسم مستخدم صالحًا';
    } else {
      return null;
    }
  }

  static String? validateFullName(String? val) {
    if (val == null || val.isEmpty) {
      return 'هذا الحقل مطلوب';
    } else {
      return null;
    }
  }

  static String? validatePhoneNumber(String? val) {
    if (val == null) {
      return 'هذا الحقل مطلوب';
    } else if (int.tryParse(val.trim()) == null) {
      return 'enter numbers only';
    } else if (val.trim().length != 11) {
      return 'enter value must equal 11 digit';
    } else {
      return null;
    }
  }
}
