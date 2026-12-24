import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Details extends StatefulWidget {
  const Details({super.key});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  bool toWatch = true, watched = false, saved = true, expanded = false;
  bool bookmarked = false;

  // ألوان من AppTheme، وموجودة في كل الثيمات
  ThemeData get _theme => Theme.of(context);
  Color get _bg => _theme.scaffoldBackgroundColor;
  Color get _card => _theme.hoverColor;
  Color get _accent => _theme.highlightColor;
  Color get _onAccent => _theme.secondaryHeaderColor;
  Color get _soft => _theme.canvasColor;
  Color get _muted => _theme.unselectedWidgetColor;
  Color get _text => _theme.textTheme.titleMedium!.color!;

  TextStyle _t(double size,
          {Color? color,
          FontWeight weight = FontWeight.w400,
          double? height}) =>
      TextStyle(
          fontSize: size.sp,
          color: color ?? _text,
          fontWeight: weight,
          height: height);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: ThemeData.estimateBrightnessForColor(_bg) == Brightness.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: _bg,
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            _appBar(),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 0),
              sliver: SliverList.list(children: _info()),
            ),
            _title('Cast'),
            SliverToBoxAdapter(child: _cast()),
            SliverToBoxAdapter(child: _crew()),
            _title('Similar movies'),
            SliverToBoxAdapter(child: _similar()),
            SliverToBoxAdapter(child: SizedBox(height: 32.h)),
          ],
        ),
      ),
    );
  }

  Widget _appBar() {
    return SliverAppBar(
      stretch: true,
      pinned: true,
      expandedHeight: 270.h,
      backgroundColor: _bg,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      leadingWidth: 68.w,
      leading: Padding(
        padding: EdgeInsets.only(left: 24.w),
        child: Center(
          child: _iconButton(
              Icons.arrow_back_ios_new, () => Navigator.maybePop(context)),
        ),
      ),
      actions: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
          decoration: BoxDecoration(
              color: _bg, borderRadius: BorderRadius.circular(10.r)),
          child: Text('Library', style: _t(13)),
        ),
        SizedBox(width: 12.w),
        _iconButton(bookmarked ? Icons.bookmark : Icons.bookmark_border,
            () => setState(() => bookmarked = !bookmarked)),
        SizedBox(width: 24.w),
      ],
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        background: Stack(
          fit: StackFit.expand,
          children: [
            _image('assets/images/o1.jpg'),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    _bg.withValues(alpha: 0),
                    _bg.withValues(alpha: 0),
                    _bg
                  ],
                  stops: const [0, 0.55, 1],
                ),
              ),
            ),
            Positioned(
              left: 24.w,
              bottom: 16.h,
              child: Text('FEATURED FILM',
                  style: _t(11, weight: FontWeight.w700)),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _info() => [
        Text('Beyond the Dunes', style: _t(28, weight: FontWeight.w800)),
        SizedBox(height: 10.h),
        Text('2025  •  2h 18m  •  PG-13', style: _t(13, color: _muted)),
        SizedBox(height: 14.h),
        Row(children: [
          Icon(Icons.star_border_rounded, color: _accent, size: 20.r),
          SizedBox(width: 6.w),
          Text('8.8', style: _t(16, weight: FontWeight.w700)),
          Text(' / 10  •  2.4k ratings', style: _t(12, color: _muted)),
        ]),
        SizedBox(height: 10.h),
        Text('Sci-fi  |  Adventure', style: _t(12, color: _accent)),
        SizedBox(height: 20.h),
        FilledButton(
          onPressed: () {},
          style: FilledButton.styleFrom(
            backgroundColor: _accent,
            foregroundColor: _onAccent,
            minimumSize: Size(double.infinity, 50.h),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r)),
          ),
          child: Text('Watch trailer',
              style: _t(14, color: _onAccent, weight: FontWeight.w700)),
        ),
        SizedBox(height: 12.h),
        Row(children: [
          Expanded(
              flex: 4,
              child: _chip(toWatch ? '✓ To watch' : 'To watch', toWatch,
                  () => setState(() => toWatch = !toWatch))),
          SizedBox(width: 10.w),
          Expanded(
              flex: 4,
              child: _chip(watched ? '✓ Watched' : 'Watched', watched,
                  () => setState(() => watched = !watched))),
          SizedBox(width: 10.w),
          Expanded(
              flex: 3,
              child: _chip(saved ? '♥ Saved' : '♡ Save', saved,
                  () => setState(() => saved = !saved))),
        ]),
        SizedBox(height: 26.h),
        Text('The story', style: _t(18, weight: FontWeight.w700)),
        SizedBox(height: 10.h),
        Text(
          'On a world shaped by shifting sands, a young traveler follows '
          'a mysterious signal that could change the future of humanity.',
          maxLines: expanded ? null : 3,
          overflow: expanded ? null : TextOverflow.ellipsis,
          style: _t(13, color: _muted, height: 1.6),
        ),
        SizedBox(height: 14.h),
        GestureDetector(
          onTap: () => setState(() => expanded = !expanded),
          child: Text(expanded ? 'Show less' : 'Read more',
              style: _t(13, color: _accent, weight: FontWeight.w600)),
        ),
      ];

  Widget _title(String text) => SliverPadding(
        padding: EdgeInsets.fromLTRB(24.w, 26.h, 24.w, 14.h),
        sliver: SliverToBoxAdapter(
            child: Text(text, style: _t(18, weight: FontWeight.w700))),
      );

  Widget _cast() {
    const cast = [
      ('Mira Solis', 'As the traveler', 'assets/images/c1.jpg'),
      ('Jonah Reed', 'Supporting cast', 'assets/images/c2.jpg'),
      ('Aya Chen', 'Supporting cast', 'assets/images/c3.jpg'),
    ];
    return _threeColumns(cast, 112.h);
  }

  Widget _similar() {
    const movies = [
      ('Neon Afterglow', '2025 · Thriller', 'assets/images/m1.jpg'),
      ('The Last Orbit', '2024 · Sci-fi', 'assets/images/m2.jpg'),
      ('Silent Tide', '2025 · Mystery', 'assets/images/m3.jpg'),
    ];
    return _threeColumns(movies, 150.h);
  }

  Widget _threeColumns(List<(String, String, String)> items, double height) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, (name, sub, img)) in items.indexed) ...[
            if (i > 0) SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: SizedBox(
                        height: height,
                        width: double.infinity,
                        child: _image(img)),
                  ),
                  SizedBox(height: 8.h),
                  Text(name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: _t(12, weight: FontWeight.w600)),
                  SizedBox(height: 3.h),
                  Text(sub, maxLines: 1, style: _t(10, color: _muted)),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _crew() {
    Widget item(String label, String value) => Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: _t(9, color: _muted)),
              SizedBox(height: 5.h),
              Text(value, style: _t(13)),
            ],
          ),
        );
    return Container(
      margin: EdgeInsets.fromLTRB(24.w, 18.h, 24.w, 0),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
          color: _card, borderRadius: BorderRadius.circular(12.r)),
      child: Row(children: [
        item('DIRECTOR', 'Lena Rivers'),
        item('LANGUAGE', 'English'),
      ]),
    );
  }

  Widget _chip(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? _soft : _card,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child:
            Text(label, style: _t(12, color: active ? _accent : _text)),
      ),
    );
  }

  Widget _iconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44.r,
        width: 44.r,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: _bg, borderRadius: BorderRadius.circular(14.r)),
        child: Icon(icon, color: _text, size: 18.r),
      ),
    );
  }

  Widget _image(String path) => Image.asset(
        path,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => ColoredBox(color: _card),
      );
}