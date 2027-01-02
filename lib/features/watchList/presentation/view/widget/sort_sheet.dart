import 'package:cinema_scope/core/helper/context_extension.dart';
import 'package:cinema_scope/features/watchList/presentation/view_model/watch_list_cubit.dart';
import 'package:cinema_scope/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<SortType?> showSortSheet(BuildContext context, SortType current) {
  var selected = current;

  return showModalBottomSheet<SortType>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: context.theme.scaffoldBackgroundColor,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 16.h),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            children: [
              Text(
                S.of(context).sortYourLibrary,
                style: context.theme.textTheme.titleMedium?.copyWith(
                  fontSize: 22.sp,
                ),
              ),
              8.verticalSpace,
              Text(
                S.of(context).keepMovieEasyToFind,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: context.theme.unselectedWidgetColor,
                ),
              ),
              16.verticalSpace,
              for (final sort in SortType.values)
                ListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: 6.w),
                  title: Text(sort.label, style: TextStyle(fontSize: 13.sp)),
                  trailing: selected == sort
                      ? Icon(
                          Icons.check,
                          size: 18.sp,
                          color: context.theme.highlightColor,
                        )
                      : null,
                  onTap: () => setState(() => selected = sort),
                ),
              16.verticalSpace,
              FilledButton(
                onPressed: () => Navigator.pop(context, selected),
                style: FilledButton.styleFrom(
                  backgroundColor: context.theme.highlightColor,
                  foregroundColor: context.theme.secondaryHeaderColor,
                  minimumSize: Size(double.infinity, 48.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(S.of(context).applySort),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}