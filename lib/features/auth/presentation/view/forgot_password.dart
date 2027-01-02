import 'package:cinema_scope/core/helper/validator.dart';
import 'package:cinema_scope/core/widget/btn.dart';
import 'package:cinema_scope/core/widget/loading_btn.dart';
import 'package:cinema_scope/core/widget/textfield.dart';
import 'package:cinema_scope/generated/l10n.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

// أضف import ملف S من المسار الموجود عندك.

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
      return S.of(context).somethingWentWrong;
    }
  }

  String _errorMessage(String code) {
    final s = S.of(context);

    switch (code) {
      case 'invalid-email':
        return s.invalidEmail;
      case 'user-not-found':
        return s.userNotFound;
      case 'expired-action-code':
        return s.expiredActionCode;
      case 'invalid-action-code':
        return s.invalidActionCode;
      case 'weak-password':
        return s.weakPassword;
      case 'too-many-requests':
        return s.tooManyRequests;
      case 'network-request-failed':
        return s.networkRequestFailed;
      default:
        return s.somethingWentWrong;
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
    final s = S.of(context);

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
                          s.forgotYourPassword,
                          style: Theme.of(
                            context,
                          ).textTheme.titleMedium?.copyWith(fontSize: 32.sp),
                        ),
                      ),
                      5.verticalSpace,
                      Text(
                        s.forgotPasswordDescription,
                        style: Theme.of(
                          context,
                        ).textTheme.titleSmall?.copyWith(fontSize: 15.sp),
                      ),
                      25.verticalSpace,
                      Text(
                        s.emailAddress,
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
                              title: s.sendResetLink,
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
                            s.rememberYourPasswordLogin,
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