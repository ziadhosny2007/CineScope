import 'package:android_intent_plus/android_intent.dart';
import 'package:android_intent_plus/flag.dart';
import 'package:cinema_scope/core/routes/app_router.dart';
import 'package:cinema_scope/core/widget/btn.dart';
import 'package:cinema_scope/core/widget/dark_btn.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CheckInbox extends StatefulWidget {
  const CheckInbox({super.key, required this.email});
  final String email;
  @override
  State<CheckInbox> createState() => _CheckInboxState();
}

class _CheckInboxState extends State<CheckInbox> {
  Future<String?> sendResetLink(String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email.trim());

      return null;
    } on FirebaseAuthException catch (e) {
      return _errorMessage(e.code);
    } catch (_) {
      return 'Something went wrong. Please try again.';
    }
  }

  Future<void> _resend() async {
    if (isLoading) return;
    setState(() => isLoading = true);

    final error = await sendResetLink(widget.email);

    if (!mounted) return;
    setState(() => isLoading = false);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(error ?? 'Reset link sent again')));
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

  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                  crossAxisAlignment: .center,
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
                          Icons.mail_outline,
                          color: Theme.of(context).highlightColor,
                          size: 32,
                        ),
                      ),
                    ),
                    30.verticalSpace,
                    Text(
                      "Check your inbox",
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(fontSize: 28.sp),
                    ),
                    5.verticalSpace,
                    Text(
                      "We sent a password reset link to",
                      style: Theme.of(
                        context,
                      ).textTheme.titleSmall?.copyWith(fontSize: 14.sp),
                    ),
                    5.verticalSpace,

                    Text(
                      widget.email,
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(fontSize: 16.sp),
                    ),
                    5.verticalSpace,

                    Text(
                      textAlign: .center,
                      "Follow the link in your email to choose a new password. The link expires in 15 minutes.",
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
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          child: SizedBox(
            height: 200.h,
            child: Column(
              mainAxisSize: .min,
              children: [
                Btn(
                  title: "Open email",
                  onPressed: () async {
                    try {
                      const intent = AndroidIntent(
                        action: 'android.intent.action.MAIN',
                        category: 'android.intent.category.APP_EMAIL',
                        flags: [Flag.FLAG_ACTIVITY_NEW_TASK],
                      );
                      await intent.launch();
                    } catch (_) {
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('No email app found')),
                      );
                    }
                  },
                ),
                5.verticalSpace,

                TextButton(
                  onPressed: isLoading ? null : _resend,
                  child: isLoading
                      ? SizedBox(
                          width: 16.w,
                          height: 16.h,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          "Didn’t receive it? Resend email",
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                fontSize: 13.sp,
                                color: Theme.of(context).highlightColor,
                              ),
                        ),
                ),
                5.verticalSpace,
                DarkBtn(
                  title: "Back to log in",
                  onPressed: () {
                    context.go(AppRouter.login);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
