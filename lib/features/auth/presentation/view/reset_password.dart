import 'package:cinema_scope/core/routes/app_router.dart';
import 'package:cinema_scope/core/helper/validator.dart';
import 'package:cinema_scope/core/widget/btn.dart';
import 'package:cinema_scope/core/widget/loading_btn.dart';
import 'package:cinema_scope/core/widget/textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ResetPassword extends StatefulWidget {
  final String oobCode;
  const ResetPassword({super.key, required this.oobCode});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  late TextEditingController password;
  late TextEditingController cPassword;
  List<bool> flage = [false, false, false, false];

  int passwordStrength = 0;
  String passwordStrengthText = '';

  final _formKey = GlobalKey<FormState>();
  bool _checking = true; // checking the oobCode
  bool _loading = false; // saving the new password
  String? _codeError;
  bool hasNumber = false;
  bool hasUppercase = false;
  bool hasLowercase = false;
  bool hasSpecialChar = false;
  bool hasMinLength = false;
  @override
  void initState() {
    super.initState();

    password = TextEditingController();
    cPassword = TextEditingController();
    password.addListener(() {
      final text = password.text;

      hasNumber = RegExp(r'[0-9]').hasMatch(text);
      hasUppercase = RegExp(r'[A-Z]').hasMatch(text);
      hasLowercase = RegExp(r'[a-z]').hasMatch(text);
      hasSpecialChar = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(text);
      hasMinLength = text.length >= 8;

      final conditions = [
        hasLowercase,
        hasUppercase,
        hasNumber,
        hasMinLength,
        hasSpecialChar,
      ];

      final completedConditions = conditions.where((e) => e).length;

      setState(() {
        passwordStrength = (completedConditions * 4 / 5).ceil();

        flage = List.generate(4, (index) => index < passwordStrength);

        if (text.isEmpty) {
          passwordStrengthText = '';
        } else if (passwordStrength <= 1) {
          passwordStrengthText = 'Weak';
        } else if (passwordStrength == 2) {
          passwordStrengthText = 'Fair';
        } else if (passwordStrength == 3) {
          passwordStrengthText = 'Medium';
        } else {
          passwordStrengthText = 'Strong';
        }
      });
    });

    _checkCode();
  }

  String _errorMessage(String code) {
    switch (code) {
      case 'expired-action-code':
        return 'This link has expired. Please request a new one.';
      case 'invalid-action-code':
        return 'This link is invalid or has already been used.';
      case 'weak-password':
        return 'The password is too weak. Please choose a stronger one.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'network-request-failed':
        return 'Network error. Please check your internet connection.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }

  /// Checks that the oobCode from the email link is valid.
  /// Returns null if valid, or an error message if not.
  Future<String?> verifyCode(String oobCode) async {
    try {
      await FirebaseAuth.instance.verifyPasswordResetCode(oobCode);
      return null;
    } on FirebaseAuthException catch (e) {
      return _errorMessage(e.code);
    } catch (_) {
      return 'Something went wrong. Please try again.';
    }
  }

  /// Sets the new password using the oobCode.
  /// Returns null on success, or an error message on failure.
  Future<String?> setNewPassword(String oobCode, String newPassword) async {
    try {
      await FirebaseAuth.instance.confirmPasswordReset(
        code: oobCode,
        newPassword: newPassword,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return _errorMessage(e.code);
    } catch (_) {
      return 'Something went wrong. Please try again.';
    }
  }

  Future<void> _checkCode() async {
    if (widget.oobCode.isEmpty) {
      setState(() {
        _codeError = 'This link is invalid. Please request a new one.';
        _checking = false;
      });
      return;
    }

    final error = await verifyCode(widget.oobCode);
    if (!mounted) return;
    setState(() {
      _codeError = error;
      _checking = false;
    });
  }

  Future<void> _update() async {
    if (_loading) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);
    final error = await setNewPassword(widget.oobCode, password.text);
    if (!mounted) return;
    setState(() => _loading = false);

    if (error == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password changed successfully')),
      );
      context.go(AppRouter.passwordUpdated); // change to your login route
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
    }
  }

  @override
  void dispose() {
    password.dispose();
    cPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 1) Checking the code
    if (_checking) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // 2) Code is invalid or expired
    if (_codeError != null) {
      return GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),

        child: Scaffold(
          body: SafeArea(
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _codeError!,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    16.verticalSpace,
                    Btn(
                      title: "Back to login",
                      onPressed: () => context.go('/login'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    // 3) Code is valid: show the form
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.go('/login'); // change to your login route
                      },
                      child: Container(
                        height: 44.h,
                        width: 44.w,
                        decoration: BoxDecoration(
                          color: Theme.of(context).hoverColor,
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        alignment: .center,
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          color: Theme.of(context).hintColor,
                          size: 24,
                        ),
                      ),
                    ),
                    80.verticalSpace,
                    Text(
                      "A fresh start.",
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(fontSize: 32.sp),
                    ),
                    5.verticalSpace,
                    SizedBox(
                      width: 300.w,
                      child: Text(
                        "Choose a strong password to keep your account safe.",
                        style: Theme.of(
                          context,
                        ).textTheme.titleSmall?.copyWith(fontSize: 15.sp),
                      ),
                    ),
                    50.verticalSpace,
                    Text(
                      "Password",
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(fontSize: 13.sp),
                    ),
                    5.verticalSpace,
                    TextFiledWidget(
                      controller: password,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.next,
                      hint: "••••••••••••",
                      validator: Validators.newPassword,
                      isSecure: true,
                    ),
                    15.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: List.generate(4, (index) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          width: 78.w,
                          height: 4.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(2.r),
                            color: flage[index]
                                ? Theme.of(context).indicatorColor
                                : Theme.of(context).disabledColor,
                          ),
                        );
                      }),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 8.h),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: Text(
                          passwordStrengthText,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: passwordStrength <= 1
                                ? Colors.red
                                : passwordStrength == 2
                                ? Colors.orange
                                : passwordStrength == 3
                                ? Colors.amber
                                : Colors.green,
                          ),
                        ),
                      ),
                    ),
                    35.verticalSpace,
                    Text(
                      "Confirm Password",
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(fontSize: 13.sp),
                    ),
                    5.verticalSpace,
                    TextFiledWidget(
                      controller: cPassword,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.done,
                      hint: "••••••••••••",
                      validator: Validators.confirmPassword(password),
                      isSecure: true,
                    ),
                    8.verticalSpace,
                    Row(
                      spacing: 4.w,
                      children: [
                        ?hasMinLength
                            ? Icon(
                                Icons.done,
                                color: Theme.of(context).indicatorColor,
                              )
                            : null,
                        Text(
                          "At least 8 characters",
                          style: Theme.of(
                            context,
                          ).textTheme.titleSmall?.copyWith(fontSize: 12.sp),
                        ),
                      ],
                    ),
                    8.verticalSpace,

                    Row(
                      spacing: 4.w,
                      children: [
                        ?(hasNumber && hasSpecialChar)
                            ? Icon(
                                Icons.done,
                                color: Theme.of(context).indicatorColor,
                              )
                            : null,
                        Text(
                          "A number and a special character",
                          style: Theme.of(
                            context,
                          ).textTheme.titleSmall?.copyWith(fontSize: 12.sp),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisSize: .min,
              mainAxisAlignment: .start,
              crossAxisAlignment: .center,
              children: [
                _loading
                    ? LoadingBtn()
                    : Btn(title: "Update password", onPressed: _update),
                80.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
