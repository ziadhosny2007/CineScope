
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinema_scope/core/di/service_locator.dart';
import 'package:cinema_scope/features/details/domain/entities/person_details_entity.dart';
import 'package:cinema_scope/features/details/presentation/view_model/person/person_details_cubit.dart';
import 'package:cinema_scope/features/home/presentation/view/widget/item_widget.dart';
import 'package:cinema_scope/features/profile/presentation/cubit/settings_cubit.dart';
import 'package:cinema_scope/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

// أضف Import ملف SettingsCubit هنا.

class PersonDetailsView extends StatefulWidget {
  const PersonDetailsView({super.key, required this.personId});

  final int personId;

  @override
  State<PersonDetailsView> createState() => _PersonDetailsViewState();
}

class _PersonDetailsViewState extends State<PersonDetailsView> {
  S get _l10n => S.of(context);

  ThemeData get _theme => Theme.of(context);

  Color get _bg => _theme.scaffoldBackgroundColor;
  Color get _card => _theme.hoverColor;
  Color get _accent => _theme.highlightColor;
  Color get _onAccent => _theme.secondaryHeaderColor;
  Color get _soft => _theme.canvasColor;
  Color get _muted => _theme.unselectedWidgetColor;
  Color get _text => _theme.textTheme.titleMedium!.color!;

  String _getApiLanguage(String languageCode) {
    return languageCode == 'ar' ? 'ar-SA' : 'en-US';
  }

  String get _currentApiLanguage {
    final languageCode = context
        .read<SettingsCubit>()
        .state
        .locale
        .languageCode;

    return _getApiLanguage(languageCode);
  }

  TextStyle _t(
    double size, {
    Color? color,
    FontWeight weight = FontWeight.w400,
    double? height,
  }) {
    return TextStyle(
      fontSize: size.sp,
      color: color ?? _text,
      fontWeight: weight,
      height: height,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: ThemeData.estimateBrightnessForColor(_bg) == Brightness.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: BlocProvider(
        create: (context) {
          final language = _getApiLanguage(
            context.read<SettingsCubit>().state.locale.languageCode,
          );

          return serviceLocator<PersonDetailsCubit>()
            ..getPersonDetails(
              widget.personId,
              language: language,
            );
        },
        child: BlocListener<SettingsCubit, SettingsState>(
          listenWhen: (previous, current) =>
              previous.locale.languageCode != current.locale.languageCode,
          listener: (context, state) {
            final language = _getApiLanguage(
              state.locale.languageCode,
            );

            context.read<PersonDetailsCubit>().getPersonDetails(
              widget.personId,
              language: language,
            );
          },
          child: BlocBuilder<PersonDetailsCubit, PersonDetailsState>(
            builder: (context, state) {
              if (state is PersonDetailsSuccess) {
                return PersonDetailsContent(
                  key: ValueKey(widget.personId),
                  person: state.person,
                );
              }

              if (state is PersonDetailsError) {
                return _error(
                  state.message,
                  () => context.read<PersonDetailsCubit>().getPersonDetails(
                    widget.personId,
                    language: _currentApiLanguage,
                  ),
                );
              }

              return _loading();
            },
          ),
        ),
      ),
    );
  }

  // =========================================================
  // LOADING
  // =========================================================

  Widget _loading() {
    Widget bone(double width, double height, [double radius = 8]) {
      return Bone(
        width: width,
        height: height,
        borderRadius: BorderRadius.circular(radius.r),
      );
    }

    final topInset = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          Skeletonizer.zone(
            effect: ShimmerEffect(baseColor: _card, highlightColor: _soft),
            child: ListView(
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                bone(double.infinity, 280.h + topInset, 0),
                Padding(
                  padding: EdgeInsets.fromLTRB(24.w, 20.h, 24.w, 24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bone(220.w, 26.h, 12),
                      SizedBox(height: 12.h),
                      bone(140.w, 13.h),
                      SizedBox(height: 22.h),
                      Row(
                        children: [
                          Expanded(child: bone(80.w, 48.h, 10)),
                          SizedBox(width: 12.w),
                          Expanded(child: bone(80.w, 48.h, 10)),
                          SizedBox(width: 12.w),
                          Expanded(child: bone(80.w, 48.h, 10)),
                        ],
                      ),
                      SizedBox(height: 26.h),
                      bone(180.w, 20.h),
                      SizedBox(height: 20.h),
                      ...List.generate(
                        5,
                        (index) => Padding(
                          padding: EdgeInsets.only(bottom: 16.h),
                          child: Row(
                            children: [
                              bone(90.w, 12.h),
                              SizedBox(width: 16.w),
                              bone(130.w, 12.h),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      bone(110.w, 20.h),
                      SizedBox(height: 18.h),
                      bone(double.infinity, 12.h),
                      SizedBox(height: 10.h),
                      bone(double.infinity, 12.h),
                      SizedBox(height: 10.h),
                      bone(220.w, 12.h),
                      SizedBox(height: 28.h),
                      bone(130.w, 20.h),
                      SizedBox(height: 18.h),
                      Row(
                        children: [
                          Expanded(child: bone(double.infinity, 38.h, 10)),
                          SizedBox(width: 8.w),
                          Expanded(child: bone(double.infinity, 38.h, 10)),
                          SizedBox(width: 8.w),
                          Expanded(child: bone(double.infinity, 38.h, 10)),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 6,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 10.w,
                          mainAxisSpacing: 14.h,
                          childAspectRatio: 0.56,
                        ),
                        itemBuilder: (_, __) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: bone(
                                  double.infinity,
                                  double.infinity,
                                  12,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              bone(90.w, 12.h),
                              SizedBox(height: 6.h),
                              bone(55.w, 10.h),
                            ],
                          );
                        },
                      ),
                      SizedBox(height: 24.h),
                      Text(
                        _l10n.loadingPersonDetails,
                        style: _t(11, color: _muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsetsDirectional.only(start: 16.w, top: 8.h),
              child: _backButton(),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // ERROR
  // =========================================================

  Widget _error(String message, VoidCallback onRetry) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.error_outline, color: _accent, size: 48.r),
                    SizedBox(height: 16.h),
                    Text(
                      _l10n.somethingWentWrong,
                      style: _t(18, weight: FontWeight.w700),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: _t(13, color: _muted, height: 1.5),
                    ),
                    SizedBox(height: 24.h),
                    FilledButton(
                      onPressed: onRetry,
                      style: FilledButton.styleFrom(
                        backgroundColor: _accent,
                        foregroundColor: _onAccent,
                      ),
                      child: Text(_l10n.tryAgain),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.only(start: 16.w, top: 8.h),
              child: _backButton(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _backButton() {
    return IconButton(
      onPressed: () => Navigator.maybePop(context),
      icon: Icon(Icons.arrow_back_ios_new, color: _text, size: 18.r),
    );
  }
}

// =============================================================
// CREDIT FILTER
// =============================================================

enum CreditFilter { all, cast, crew }

// =============================================================
// PERSON DETAILS CONTENT
// =============================================================

class PersonDetailsContent extends StatefulWidget {
  const PersonDetailsContent({super.key, required this.person});

  final PersonDetailsEntity person;

  @override
  State<PersonDetailsContent> createState() => _PersonDetailsContentState();
}

class _PersonDetailsContentState extends State<PersonDetailsContent> {
  static const String _imageBaseUrl = 'https://image.tmdb.org/t/p/';

  CreditFilter _filter = CreditFilter.all;
  bool _showFullBiography = false;

  late List<PersonCreditEntity> _allCredits;
  late List<PersonCreditEntity> _visibleCredits;

  @override
  void initState() {
    super.initState();

    _allCredits = _buildAllCredits();
    _updateVisibleCredits();
  }

  @override
  void didUpdateWidget(covariant PersonDetailsContent oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.person != widget.person) {
      _allCredits = _buildAllCredits();
      _updateVisibleCredits();
    }
  }

  // =========================================================
  // COLORS
  // =========================================================

  S get _l10n => S.of(context);

  ThemeData get _theme => Theme.of(context);

  Color get _bg => _theme.scaffoldBackgroundColor;
  Color get _card => _theme.hoverColor;
  Color get _accent => _theme.highlightColor;
  Color get _onAccent => _theme.secondaryHeaderColor;
  Color get _soft => _theme.canvasColor;
  Color get _muted => _theme.unselectedWidgetColor;
  Color get _text => _theme.textTheme.titleMedium!.color!;

  PersonDetailsEntity get person => widget.person;

  TextStyle _t(
    double size, {
    Color? color,
    FontWeight weight = FontWeight.w400,
    double? height,
  }) {
    return TextStyle(
      fontSize: size.sp,
      color: color ?? _text,
      fontWeight: weight,
      height: height,
    );
  }

  // =========================================================
  // CREDITS OPTIMIZATION
  // =========================================================

  List<PersonCreditEntity> _buildAllCredits() {
    final uniqueCredits = <String, PersonCreditEntity>{};

    for (final credit in [
      ...person.combinedCredits.cast,
      ...person.combinedCredits.crew,
    ]) {
      uniqueCredits['${credit.mediaType}_${credit.id}'] = credit;
    }

    final result = uniqueCredits.values.toList()
      ..sort((a, b) => b.voteAverage.compareTo(a.voteAverage));

    return result;
  }

  void _updateVisibleCredits() {
    switch (_filter) {
      case CreditFilter.all:
        _visibleCredits = _allCredits;
        break;

      case CreditFilter.cast:
        _visibleCredits = person.combinedCredits.cast;
        break;

      case CreditFilter.crew:
        _visibleCredits = person.combinedCredits.crew;
        break;
    }
  }

  void _changeFilter(CreditFilter filter) {
    if (_filter == filter) return;

    setState(() {
      _filter = filter;
      _updateVisibleCredits();
    });
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        cacheExtent: 350.h,
        slivers: [
          _personAppBar(),
          SliverToBoxAdapter(child: _personOverview()),
          SliverToBoxAdapter(child: _personalInformation()),
          _biography(),
          _filmographyHeader(),
          _creditsGrid(),
          SliverToBoxAdapter(child: SizedBox(height: 35.h)),
        ],
      ),
    );
  }

  // =========================================================
  // PERSON APP BAR
  // =========================================================

  Widget _personAppBar() {
    return SliverAppBar(
      stretch: true,
      pinned: true,
      expandedHeight: 320.h,
      backgroundColor: _bg,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      leadingWidth: 68.w,
      leading: Padding(
        padding: EdgeInsetsDirectional.only(start: 16.w),
        child: Center(
          child: _iconButton(
            Icons.arrow_back_ios_new,
            () => Navigator.maybePop(context),
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [
          StretchMode.zoomBackground,
          StretchMode.blurBackground,
        ],
        background: Stack(
          fit: StackFit.expand,
          children: [
            _networkImage(
              person.profilePath,
              size: 'w780',
              memCacheWidth: 1000,
              fallbackIcon: Icons.person_outline_rounded,
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    _bg.withValues(alpha: 0),
                    _bg.withValues(alpha: 0.15),
                    _bg,
                  ],
                  stops: const [0, 0.55, 1],
                ),
              ),
            ),
            Positioned(
              left: 24.w,
              right: 24.w,
              bottom: 18.h,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    person.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: _t(25, color: Colors.white, weight: FontWeight.w800),
                  ),
                  SizedBox(height: 7.h),
                  Text(
                    person.knownForDepartment.isNotEmpty
                        ? person.knownForDepartment
                        : _l10n.unknownDepartment,
                    style: _t(
                      12,
                      color: Colors.white70,
                      weight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // PERSON OVERVIEW
  // =========================================================

  Widget _personOverview() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
      child: Container(
        padding: EdgeInsets.all(15.r),
        decoration: BoxDecoration(
          color: _card,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Row(
          children: [
            Expanded(
              child: _overviewItem(
                icon: Icons.trending_up_rounded,
                title: _l10n.popularity,
                value: person.popularity.toStringAsFixed(1),
              ),
            ),
            _verticalDivider(),
            Expanded(
              child: _overviewItem(
                icon: Icons.movie_creation_outlined,
                title: _l10n.credits,
                value: '${_allCredits.length}',
              ),
            ),
            _verticalDivider(),
            Expanded(
              child: _overviewItem(
                icon: Icons.work_outline_rounded,
                title: _l10n.department,
                value: person.knownForDepartment.isEmpty
                    ? _l10n.unknown
                    : person.knownForDepartment,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _overviewItem({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, color: _accent, size: 21.r),
        SizedBox(height: 8.h),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: _t(13, weight: FontWeight.w700),
        ),
        SizedBox(height: 4.h),
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: _t(10, color: _muted),
        ),
      ],
    );
  }

  Widget _verticalDivider() {
    return Container(
      width: 1,
      height: 48.h,
      color: _soft.withValues(alpha: 0.4),
    );
  }

  // =========================================================
  // PERSONAL INFORMATION
  // =========================================================

  Widget _personalInformation() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
      child: _sectionContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle(
              _l10n.personalInformation,
              icon: Icons.person_outline_rounded,
            ),
            SizedBox(height: 18.h),
            _informationRow(_l10n.birthday, person.birthday ?? _l10n.unknown),
            _informationRow(_l10n.deathday, person.deathday ?? '—'),
            _informationRow(
              _l10n.placeOfBirth,
              person.placeOfBirth ?? _l10n.unknown,
            ),
            _informationRow(_l10n.gender, _genderName(person.gender)),
            _informationRow(_l10n.department, person.knownForDepartment),
            _informationRow(_l10n.imdbId, person.imdbId ?? '—'),
            if (person.alsoKnownAs.isNotEmpty) ...[
              SizedBox(height: 8.h),
              Text(_l10n.alsoKnownAs, style: _t(12, color: _muted)),
              SizedBox(height: 10.h),
              Wrap(
                spacing: 7.w,
                runSpacing: 7.h,
                children: person.alsoKnownAs.map((name) {
                  return Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 7.h,
                    ),
                    decoration: BoxDecoration(
                      color: _bg,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(color: _soft.withValues(alpha: 0.2)),
                    ),
                    child: Text(name, style: _t(10)),
                  );
                }).toList(),
              ),
            ],
            if (person.homepage != null && person.homepage!.isNotEmpty) ...[
              SizedBox(height: 15.h),
              _informationRow(_l10n.homepage, person.homepage!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _informationRow(String title, String value) {
    if (value.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 105.w,
            child: Text(title, style: _t(11, color: _muted)),
          ),
          Expanded(
            child: Text(value, style: _t(11, weight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }

  String _genderName(int gender) {
    switch (gender) {
      case 1:
        return _l10n.female;
      case 2:
        return _l10n.male;
      case 3:
        return _l10n.nonBinary;
      default:
        return _l10n.notSpecified;
    }
  }

  // =========================================================
  // BIOGRAPHY
  // =========================================================

  Widget _biography() {
    if (person.biography.trim().isEmpty) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }

    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
        child: _sectionContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle(_l10n.biography, icon: Icons.menu_book_rounded),
              SizedBox(height: 13.h),
              Text(
                _showFullBiography || person.biography.length <= 300
                    ? person.biography
                    : '${person.biography.substring(0, 300)}...',
                style: _t(12, color: _muted, height: 1.8),
              ),
              if (person.biography.length > 300)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton(
                    onPressed: () {
                      setState(() {
                        _showFullBiography = !_showFullBiography;
                      });
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      foregroundColor: _accent,
                    ),
                    child: Text(
                      _showFullBiography ? _l10n.showLess : _l10n.readMore,
                      style: _t(12, color: _accent, weight: FontWeight.w700),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // =========================================================
  // FILMOGRAPHY HEADER
  // =========================================================

  Widget _filmographyHeader() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 25.h, 16.w, 14.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle(
              _l10n.filmography,
              icon: Icons.local_movies_outlined,
            ),
            SizedBox(height: 15.h),
            Row(
              children: [
                _filterButton(_l10n.all, CreditFilter.all),
                SizedBox(width: 8.w),
                _filterButton(_l10n.acting, CreditFilter.cast),
                SizedBox(width: 8.w),
                _filterButton(_l10n.crew, CreditFilter.crew),
              ],
            ),
            SizedBox(height: 12.h),
            Text(
              _l10n.titlesCount(_visibleCredits.length),
              style: _t(11, color: _muted),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterButton(String title, CreditFilter filter) {
    final selected = _filter == filter;

    return Expanded(
      child: GestureDetector(
        onTap: () => _changeFilter(filter),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(vertical: 10.h),
          decoration: BoxDecoration(
            color: selected ? _accent : _card,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: selected ? _accent : _soft.withValues(alpha: 0.2),
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: _t(
              11,
              color: selected ? _onAccent : _muted,
              weight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  // =========================================================
  // CREDITS GRID - LAZY BUILDING + NAVIGATION
  // =========================================================

  Widget _creditsGrid() {
    if (_visibleCredits.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 35.h),
          child: Column(
            children: [
              Icon(Icons.movie_filter_outlined, color: _muted, size: 45.r),
              SizedBox(height: 12.h),
              Text(_l10n.noCredits, style: _t(13, color: _muted)),
            ],
          ),
        ),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final credit = _visibleCredits[index];

            final role = credit.character.isNotEmpty
                ? credit.character
                : credit.job.isNotEmpty
                    ? credit.job
                    : credit.department;

            return ItemWidget(
              key: ValueKey('${credit.mediaType}_${credit.id}'),
              imageUrl: credit.posterPath,
              rate: credit.voteAverage,
              name: credit.displayTitle,
              date: _getYear(credit.displayDate),
              id: credit.id,
              isMovie: credit.mediaType == 'movie',
              isGrid: true,
              subtitle: role.isNotEmpty ? role : null,
            );
          },
          childCount: _visibleCredits.length,
          addAutomaticKeepAlives: false,
          addRepaintBoundaries: true,
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10.w,
          mainAxisSpacing: 16.h,
          childAspectRatio: 0.50,
        ),
      ),
    );
  }

  String _getYear(String date) {
    if (date.isEmpty) return _l10n.unknown;

    return date.length >= 4 ? date.substring(0, 4) : _l10n.unknown;
  }

  // =========================================================
  // CACHED NETWORK IMAGE
  // =========================================================

  Widget _networkImage(
    String? path, {
    String size = 'w500',
    int? memCacheWidth,
    IconData fallbackIcon = Icons.image_not_supported_outlined,
  }) {
    if (path == null || path.trim().isEmpty) {
      return _imageFallback(fallbackIcon);
    }

    return CachedNetworkImage(
      imageUrl: '$_imageBaseUrl$size$path',
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.cover,
      memCacheWidth: memCacheWidth,
      fadeInDuration: const Duration(milliseconds: 200),
      fadeOutDuration: const Duration(milliseconds: 100),
      placeholder: (context, url) {
        return ColoredBox(
          color: _card,
          child: Skeletonizer(
            enabled: true,
            effect: ShimmerEffect(baseColor: _card, highlightColor: _soft),
            child: const Bone(
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        );
      },
      errorWidget: (context, url, error) {
        return _imageFallback(fallbackIcon);
      },
    );
  }

  Widget _imageFallback(IconData icon) {
    return ColoredBox(
      color: _card,
      child: Center(
        child: Icon(icon, color: _muted, size: 40.r),
      ),
    );
  }

  // =========================================================
  // REUSABLE WIDGETS
  // =========================================================

  Widget _sectionContainer({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: _soft.withValues(alpha: 0.15)),
      ),
      child: child,
    );
  }

  Widget _sectionTitle(String title, {required IconData icon}) {
    return Row(
      children: [
        Icon(icon, color: _accent, size: 19.r),
        SizedBox(width: 9.w),
        Text(title, style: _t(16, weight: FontWeight.w700)),
      ],
    );
  }

  Widget _iconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 42.r,
        width: 42.r,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: _bg.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(13.r),
        ),
        child: Icon(icon, color: _text, size: 18.r),
      ),
    );
  }
}
