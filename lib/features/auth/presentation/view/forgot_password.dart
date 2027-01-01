import 'package:cinema_scope/core/helper/validator.dart';
import 'package:cinema_scope/core/widget/btn.dart';
import 'package:cinema_scope/core/widget/loading_btn.dart';
import 'package:cinema_scope/core/widget/textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  late TextEditingController email;
  bool _loading = false;
  Future<String?> sendResetLink(String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email.trim());
      setState(() {
        _loading = true;
      });
      context.push('/check-inbox?email=${Uri.encodeComponent(email)}');
      return null;
    } on FirebaseAuthException catch (e) {
      setState(() {
        _loading = false;
      });
      return _errorMessage(e.code);
    } catch (_) {
      setState(() {
        _loading = false;
      });
      return 'Something went wrong. Please try again.';
    }
  }

  String _errorMessage(String code) {
    switch (code) {
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-not-found':
        return 'No account found with this email.';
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

  @override
  void initState() {
    super.initState();
    email = TextEditingController();
  }

  @override
  void dispose() {
    email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
              child: Column(
                crossAxisAlignment: .center,
                children: [
                  GestureDetector(
                    onTap: () {
                      context.pop();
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
                  Column(
                    crossAxisAlignment: .start,
                    spacing: 10.h,
                    children: [
                      Center(
                        child: Container(
                          height: 85.h,
                          width: 80.w,
                          decoration: BoxDecoration(
                            color: Theme.of(context).canvasColor,
                            borderRadius: BorderRadius.circular(24.r),
                          ),
                          alignment: .center,
                          child: Icon(
                            Icons.lock_outline,
                            color: Theme.of(context).highlightColor,
                            size: 32,
                          ),
                        ),
                      ),
                      30.verticalSpace,
                      SizedBox(
                        width: 181.w,
                        child: Text(
                          "Forgot your password?",
                          style: Theme.of(
                            context,
                          ).textTheme.titleMedium?.copyWith(fontSize: 32.sp),
                        ),
                      ),
                      5.verticalSpace,
                      Text(
                        "No worries. Enter your email and we’ll send you a secure password reset link.",
                        style: Theme.of(
                          context,
                        ).textTheme.titleSmall?.copyWith(fontSize: 15.sp),
                      ),
                      25.verticalSpace,

                      Text(
                        "Email address",
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(fontSize: 13.sp),
                      ),
                      5.verticalSpace,
                      TextFiledWidget(
                        controller: email,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        hint: "you@example.com",
                        validator: Validators.email,
                        onFieldSubmitted: sendResetLink,
                      ),
                      15.verticalSpace,
                      _loading
                          ? LoadingBtn()
                          : Btn(
                              title: "Send reset link",
                              onPressed: () {
                                sendResetLink(email.text);
                              },
                            ),
                      15.verticalSpace,
                      Center(
                        child: TextButton(
                          onPressed: () {
                            context.pop();
                          },
                          child: Text(
                            "Remember your password?  Log in",
                            style: Theme.of(
                              context,
                            ).textTheme.titleSmall?.copyWith(fontSize: 15.sp),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
