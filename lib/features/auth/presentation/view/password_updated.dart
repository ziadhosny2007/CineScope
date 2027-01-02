
import 'package:cinema_scope/core/routes/app_router.dart';
import 'package:cinema_scope/core/widget/btn.dart';
import 'package:cinema_scope/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';


class PasswordUpdated extends StatefulWidget {
  const PasswordUpdated({super.key});

  @override
  State<PasswordUpdated> createState() => _PasswordUpdatedState();
}

class _PasswordUpdatedState extends State<PasswordUpdated> {
  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
          child: Column(
            crossAxisAlignment: .center,
            mainAxisAlignment: .center,
            children: [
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
                        Icons.done,
                        color: Theme.of(context).highlightColor,
                        size: 32,
                      ),
                    ),
                  ),
                  50.verticalSpace,
                  Text(
                    s.youAreAllSet,
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(fontSize: 32.sp),
                  ),
                  17.verticalSpace,
                  SizedBox(
                    width: 300,
                    child: Text(
                      s.passwordUpdatedDescription,
                      textAlign: .center,
                      style: Theme.of(
                        context,
                      ).textTheme.titleSmall?.copyWith(fontSize: 14.sp),
                    ),
                  ),
                  5.verticalSpace,
                ],
              ),
            ],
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
              mainAxisAlignment: .spaceAround,
              children: [
                Btn(
                  title: s.backToLogIn,
                  onPressed: () {
                    context.go(AppRouter.login);
                  },
                ),
                5.verticalSpace,
                Text(
                  s.secureAccountEndlessStories,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontSize: 10.sp),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
