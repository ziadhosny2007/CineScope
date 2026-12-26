import 'package:cinema_scope/core/helper/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SeeAll<C extends Cubit<S>, S> extends StatefulWidget {
  const SeeAll({
    super.key,
    required this.title,
    required this.cubit,
    required this.builder,
  });

  final String title;
  final C cubit;
  final Widget Function(BuildContext context, S state) builder;

  @override
  State<SeeAll<C, S>> createState() => _SeeAllState<C, S>();
}

class _SeeAllState<C extends Cubit<S>, S> extends State<SeeAll<C, S>> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider<C>(
      create: (_) => widget.cubit, // الصفحة بتملكه وتقفله
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            child: Column(
              crossAxisAlignment: .center,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(
                        Icons.arrow_back_ios,
                        color: context.theme.hintColor,
                        size: 28,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        widget.title,
                        textAlign: TextAlign.center,
                        style: context.theme.textTheme.titleMedium?.copyWith(
                          fontSize: 24.sp,
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 48,
                    ), // نفس عرض الزرار عشان العنوان يتوسّط
                  ],
                ),
                Expanded(child: BlocBuilder<C, S>(builder: widget.builder)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
