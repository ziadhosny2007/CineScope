
import 'package:cinema_scope/core/routes/app_router.dart';
import 'package:cinema_scope/core/utlis.dart';
import 'package:cinema_scope/generated/l10n.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ApplyAction extends StatefulWidget {
  final String oobCode;

  const ApplyAction({super.key, required this.oobCode});

  @override
  State<ApplyAction> createState() => _ApplyActionState();
}

class _ApplyActionState extends State<ApplyAction> {
  @override
  void initState() {
    super.initState();
    _verify();
  }

  Future<void> _verify() async {
    try {
      await FirebaseAuth.instance.applyActionCode(widget.oobCode);
      await FirebaseAuth.instance.currentUser?.reload();

      if (!mounted) return;

      final verified =
          FirebaseAuth.instance.currentUser?.emailVerified ?? false;

      if (verified) {
        context.go(AppRouter.appSection);
      } else {
        Utlis.showMessage(
          S.of(context).emailVerifiedPleaseLogin,
          context,
        );
        context.go(AppRouter.login);
      }
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      Utlis.showMessage(
        e.code == 'expired-action-code' ||
                e.code == 'invalid-action-code'
            ? S.of(context).verificationLinkExpired
            : S.of(context).verificationFailed,
        context,
      );

      context.go(AppRouter.verifyEmail);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
