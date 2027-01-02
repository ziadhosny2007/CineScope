import 'package:cinema_scope/core/di/service_locator.dart';
import 'package:cinema_scope/core/helper/context_extension.dart';
import 'package:cinema_scope/features/details/presentation/view/screens/details.dart';
import 'package:cinema_scope/features/watchList/domain/entities/media_item.dart';
import 'package:cinema_scope/features/watchList/presentation/view/widget/movie_card.dart';
import 'package:cinema_scope/features/watchList/presentation/view/widget/sort_sheet.dart';
import 'package:cinema_scope/features/watchList/presentation/view_model/watch_list_cubit.dart';
import 'package:cinema_scope/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:skeletonizer/skeletonizer.dart';

class WatchList extends StatelessWidget {
  const WatchList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => serviceLocator<WatchlistCubit>()..load(),
      child: const _WatchListView(),
    );
  }
}

class _WatchListView extends StatelessWidget {
  const _WatchListView();

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                l10n.yourLibrary,
                style: context.theme.textTheme.titleMedium?.copyWith(
                  fontSize: 30.sp,
                ),
              ),
              12.verticalSpace,
              Text(
                l10n.goodFilmsSaved,
                style: context.theme.textTheme.titleSmall?.copyWith(
                  fontSize: 14.sp,
                ),
              ),
              25.verticalSpace,
              BlocBuilder<WatchlistCubit, WatchlistState>(
                builder: (context, state) => switch (state) {
                  WatchlistLoading() => const _LoadingList(),
                  WatchlistError() => Center(
                      child: TextButton(
                        onPressed: context.read<WatchlistCubit>().load,
                        child: Text(
                          '${l10n.somethingWentWrong} ${l10n.retry}',
                        ),
                      ),
                    ),
                  WatchlistLoaded() => _LibraryContent(state: state),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LibraryContent extends StatelessWidget {
  const _LibraryContent({required this.state});

  final WatchlistLoaded state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<WatchlistCubit>();
    final items = state.items; // sort once per build

    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          spacing: 12.w,
          children: [
            for (final type in ListType.values)
              Expanded(
                child: CategoryChip(
                  label:
                      "${_label(context, type)} · ${state.lists[type]!.length}",
                  isSelected: state.selected == type,
                  onTap: () => cubit.select(type),
                ),
              ),
          ],
        ),
        20.verticalSpace,
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Text(state.sort.label, style: context.theme.textTheme.titleSmall),
            IconButton.filled(
              onPressed: () async {
                final sort = await showSortSheet(context, state.sort);
                if (sort != null && !cubit.isClosed) cubit.sortBy(sort);
              },
              style: IconButton.styleFrom(
                backgroundColor: context.theme.hoverColor,
                foregroundColor: context.theme.unselectedWidgetColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              icon: const Icon(Icons.tune),
            ),
          ],
        ),
        15.verticalSpace,
        if (items.isEmpty)
          Center(child: Text(S.of(context).nothingHereYet))
        else ...[
          SlidableAutoCloseBehavior(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              separatorBuilder: (_, _) => 12.verticalSpace,
              itemBuilder: (context, index) => _item(context, items[index]),
            ),
          ),
          16.verticalSpace,
          Text(
            S.of(context).swipeToRemoveHint,
            style: TextStyle(
              fontSize: 12.sp,
              color: context.theme.unselectedWidgetColor,
            ),
          ),
        ],
      ],
    );
  }

  Widget _item(BuildContext context, MediaItem item) {
    return Slidable(
      key: ValueKey('${state.selected.name}_${item.docId}'),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: 0.25,
        children: [
          CustomSlidableAction(
            onPressed: (_) => _remove(context, item),
            backgroundColor: Colors.transparent,
            padding: EdgeInsetsDirectional.only(start: 10.w)
                .resolve(Directionality.of(context)),
            child: Container(
              alignment: .center,
              decoration: BoxDecoration(
                color: const Color(0xFFFF8E93),
                borderRadius: BorderRadius.circular(18.r),
              ),
              child: Text(
                S.of(context).remove,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12.sp,
                  fontWeight: .bold,
                ),
              ),
            ),
          ),
        ],
      ),
      child: MovieCard(
        title: item.title,
        year: item.year,
        genre: item.genre,
        rating: item.rating,
        posterUrl: "https://image.tmdb.org/t/p/w500${item.posterPath}",
        isSaved: true,
        onViewDetails: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => Details(
              id: item.id,
              isMovie: item.mediaType == 'movie',
            ),
          ),
        ),
        onBookmark: () => _remove(context, item),
      ),
    );
  }

  Future<void> _remove(BuildContext context, MediaItem item) async {
    final messenger = ScaffoldMessenger.of(context);
    final errorText = S.of(context).couldNotRemove;

    if (!await context.read<WatchlistCubit>().remove(item)) {
      messenger.showSnackBar(SnackBar(content: Text(errorText)));
    }
  }

  String _label(BuildContext context, ListType type) => switch (type) {
        ListType.toWatch => S.of(context).toWatch,
        ListType.watched => S.of(context).watched,
        ListType.favorites => S.of(context).favorites,
      };
}

class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36.h,
        alignment: .center,
        decoration: BoxDecoration(
          color: isSelected
              ? context.theme.highlightColor
              : context.theme.hoverColor,
          borderRadius: BorderRadius.circular(18.r),
        ),
        child: Text(
          label,
          maxLines: 1,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: .bold,
            color: isSelected
                ? context.theme.secondaryHeaderColor
                : context.theme.unselectedWidgetColor,
          ),
        ),
      ),
    );
  }
}

class _LoadingList extends StatelessWidget {
  const _LoadingList();

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: Column(
        spacing: 12.h,
        children: List.generate(
          3,
          (_) => const MovieCard(
            title: "Movie title here",
            year: "2025",
            genre: "Genre",
            rating: 0,
            posterUrl: "",
          ),
        ),
      ),
    );
  }
}