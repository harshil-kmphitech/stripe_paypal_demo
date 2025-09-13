import 'package:stripe_demo/app/utils/app_utils.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';

class AppValidations {
  AppValidations._();

  // static String? commonValidation(String? value, String labelName) {
  //   if (value == null || value.trim().isEmpty) {
  //     return "${AppStrings.T.please} ${AppStrings.T.enter} $labelName";
  //   }
  //   return null;
  // }

  static String? commonValidationWithoutEnter(String? value, String labelName) {
    if (value == null || value.trim().isEmpty) {
      return "Please $labelName";
    }
    return null;
  }

  // static String? priceValidation(String? value, String labelName) {
  //   if (value == null || value.trim().isEmpty) {
  //     return "${AppStrings.T.please} ${AppStrings.T.enter} $labelName";
  //   }
  //   double amount = double.tryParse(value) ?? 0;

  //   if (amount <= 0) {
  //     return "${AppStrings.T.please} ${AppStrings.T.enter} ${AppStrings.T.valid} $labelName";
  //   }
  //   return null;
  // }

  // static String? setPinValidation(String? value, String labelName) {
  //   if (value == null || value.trim().isEmpty) {
  //     return "${AppStrings.T.please} $labelName";
  //   }
  //   if (value.trim().length < 4) {
  //     return AppStrings.T.pinMustBe4CharactersLong;
  //   }
  //   return null;
  // }

  // static String? commonQuestionCheckBoxValidation(
  //     RxList<String>? value, String labelName) {
  //   if (value == null || value.isEmpty) {
  //     return "${AppStrings.T.please} $labelName";
  //   }
  //   return null;
  // }

  static String? commonQuestionRadioValidation(
      RxString? value, String labelName) {
    if (value == null || value.isEmpty) {
      return "Please $labelName";
    }
    return null;
  }

  static String? emailValidation(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter a email address";
    }
    if (!value.isEmail) return "Please enter a valid email address";
    return null;
  }

  static String? passwordValidation(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter a password";
    }
    if (!AppUtils.passwordValidator(value)) {
      return "Password must be more than 8 characters long including lower case, upper case, number and a special character";
    }
    return null;
  }

  // static String? confirmPasswordValidation(
  //     String? value, String otherPasswordValue) {
  //   if (value == null || value.trim().isEmpty) {
  //     return AppStrings.T.pleaseEnterConfirmPassword;
  //   }
  //   if (!AppUtils.passwordValidator(value)) {
  //     return AppStrings.T
  //         .passwordMustBeMoreThan8CharactersLongIncludingLowerCaseUpperCaseNumberAndASpecialCharacter;
  //   }
  //   if (otherPasswordValue.trim().isEmpty) return null;
  //   if (otherPasswordValue != value) {
  //     return AppStrings.T.passwordAndConfirmPasswordDoesNotMatch;
  //   }
  //   return null;
  // }

  // static String? passwordNewValidation(String? value) {
  //   if (value == null || value.trim().isEmpty) {
  //     return AppStrings.T.pleaseEnterNewPassword;
  //   }
  //   if (!AppUtils.passwordValidator(value)) {
  //     return AppStrings.T
  //         .passwordMustBeMoreThan8CharactersLongIncludingLowerCaseUpperCaseNumberAndASpecialCharacter;
  //   }
  //   return null;
  // }

  // static String? passwordCurrentValidation(String? value) {
  //   if (value == null || value.isEmpty) {
  //     return AppStrings.T.pleaseEnterCurrentPassword;
  //   }
  //   if (!AppUtils.passwordValidator(value)) {
  //     return AppStrings.T
  //         .passwordMustBeMoreThan8CharactersLongIncludingLowerCaseUpperCaseNumberAndASpecialCharacter;
  //   }
  //   return null;
  // }

  // static String? confirmNewPasswordValidation(
  //     String? value, String otherPasswordValue) {
  //   if (value == null || value.trim().isEmpty) {
  //     return AppStrings.T.pleaseEnterConfirmNewPassword;
  //   }
  //   if (!AppUtils.passwordValidator(value)) {
  //     return AppStrings.T
  //         .passwordMustBeMoreThan8CharactersLongIncludingLowerCaseUpperCaseNumberAndASpecialCharacter;
  //   }
  //   if (otherPasswordValue.trim().isEmpty) return null;
  //   if (otherPasswordValue != value) {
  //     return AppStrings.T.newPasswordAndConfirmNewPasswordDoesNotMatch;
  //   }
  //   return null;
  // }

  // static String? subjectValidation(String? value) {
  //   if (value == null || value.trim().isEmpty) {
  //     return AppStrings.T.pleaseEnterSubject;
  //   }
  //   return null;
  // }

  // static String? messageValidation(String? value) {
  //   if (value == null || value.trim().isEmpty) {
  //     return AppStrings.T.pleaseEnterMessage;
  //   }
  //   return null;
  // }

  // static String? reasonValidation(String? value) {
  //   if (value == null || value.trim().isEmpty) {
  //     return AppStrings.T.pleaseTypeHere;
  //   }
  //   return null;
  // }

  // static String? otpValidation(String? value) {
  //   if (value == null || value.trim().isEmpty) {
  //     return AppStrings.T.pleaseEnterVerificationCode;
  //   }
  //   if (value.trim().length < 4) {
  //     return AppStrings.T.verificationCodeMustBe4CharactersLong;
  //   }
  //   return null;
  // }

  // static String? pinValidation(String? value) {
  //   if (value == null || value.trim().isEmpty) {
  //     return AppStrings.T.pleaseEnterPin;
  //   }
  //   if (value.trim().length < 4) {
  //     return AppStrings.T.pinMustBe4CharactersLong;
  //   }
  //   return null;
  // }

  static String? phoneNumberValidation(String phone, int length) {
    if (phone.trim().isEmpty) {
      return "Please enter phone number";
    } else if (phone.length < length) {
      return "Please enter valid phone number";
    } else {
      return null;
    }
  }

  // static String? endDateValidation(
  //     String? value, String labelName, String startDate) {
  //   if (value == null || value.trim().isEmpty) {
  //     return "${AppStrings.T.please} $labelName";
  //   }
  //   if (startDate.isEmpty) {
  //     return "${AppStrings.T.please} ${AppStrings.T.selectStartDate.toLowerCase()} ${AppStrings.T.first}";
  //   }
  //   final endDate = DateFormat('MMM d, yyyy').parse(value);
  //   final startDatetime = DateFormat('MMM d, yyyy').parse(startDate);
  //   if (endDate.isBefore(startDatetime)) {
  //     return AppStrings.T.endDateShouldBeAfterStartDate;
  //   }

  //   if (endDate.isAtSameMomentAs(startDatetime)) {
  //     return AppStrings.T.endDateShouldNotBeTheSameAsStartDate;
  //   }
  //   return null;
  // }

  // static String? validateDiscount(String? value, String labelName) {
  //   if (value == null || value.trim().isEmpty) {
  //     return '${AppStrings.T.please} $labelName';
  //   }

  //   final discount = double.tryParse(value.trim());
  //   if (discount == null) {
  //     return "${AppStrings.T.please} ${AppStrings.T.enter} ${AppStrings.T.valid} ${AppStrings.T.discount.toLowerCase()}";
  //   }

  //   if (discount < 0 || discount > 100) {
  //     return AppStrings.T.discountMustBeBetween0To100;
  //   }

  //   return null; // valid
  // }

  static String? amountValidation(String? value, String labelName) {
    if (value == null || value.isEmpty) {
      return "Please $labelName";
    }
    final RegExp regex = RegExp(r'^\d+(\.\d{1,2})?$');

    if (!regex.hasMatch(value)) {
      return "Please enter a valid amount";
    } else {
      double amount = double.tryParse(value) ?? 0;

      if (amount <= 0) {
        return "Please enter a valid amount";
      }
    }

    return null;
  }

  static String? validateIdentityNumber(String? value, String labelName) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter identity number";
    }
    final regex = RegExp(r'^[A-Za-z0-9\-]{4,20}$');
    if (!regex.hasMatch(value)) {
      return "Please enter a valid identity number";
    }
    return null;
  }

  static String? validatePostalCode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter postal code";
    }
    final regex = RegExp(r'^[A-Za-z0-9\s\-]{3,10}$');
    if (!regex.hasMatch(value)) {
      return "Please enter a valid postal code";
    }
    return null;
  }

  static String? validateBankAccountNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter bank account number";
    }
    final regex = RegExp(r'^[0-9]{6,20}$');
    if (!regex.hasMatch(value)) {
      return "Please enter a valid bank account number";
    }
    return null;
  }

  static String? validateRoutingNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter routing number";
    }
    // final regex = RegExp(r'^[0-9]{5,12}$');
    // if (!regex.hasMatch(value)) {
    //   return 'Please enter a valid routing number';
    // }
    return null;
  }
}
