import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo({
    required this.title,
    required this.caption,
    required this.imageUrl,
  });
}

final slides = <SlideInfo>[
  SlideInfo(
    title: 'Search Food',
    caption:
        'Esse excepteur culpa officia veniam proident ullamco tempor. Officia laborum enim tempor duis laboris do sit mollit ad ut reprehenderit amet occaecat in. Culpa voluptate pariatur consectetur pariatur proident ut nulla.',
    imageUrl: 'assets/images/1.png',
  ),
  SlideInfo(
    title: 'Deliver Food',
    caption:
        'Ullamco nostrud ad fugiat adipisicing irure ex dolor do sunt dolore adipisicing. Ex mollit tempor ipsum ipsum qui sint veniam esse. Culpa proident amet dolore consectetur incididunt ea ullamco ad sit occaecat eiusmod. Consectetur deserunt magna in minim non dolor id elit enim enim ipsum occaecat.',
    imageUrl: 'assets/images/2.png',
  ),
  SlideInfo(
    title: 'Enjoy Food',
    caption:
        'Ullamco ex id anim sunt incididunt cillum elit ut pariatur sit aliquip dolor. Elit reprehenderit est fugiat consectetur voluptate. In dolor ut excepteur enim nulla ullamco ipsum minim commodo nulla quis reprehenderit voluptate ullamco. Eu sunt est eu duis est tempor nulla excepteur qui est elit. Incididunt sunt enim ex exercitation exercitation reprehenderit duis exercitation laborum sint. Aliqua velit cupidatat officia sint do occaecat ut. Et officia mollit cupidatat dolor fugiat.',
    imageUrl: 'assets/images/3.png',
  ),
];

class AppTutorialScreen extends StatefulWidget {
  static const String name = 'app_tutorial_screen';

  const AppTutorialScreen({super.key});

  @override
  State<AppTutorialScreen> createState() => _AppTutorialScreenState();
}

class _AppTutorialScreenState extends State<AppTutorialScreen> {
  final PageController pageController = PageController();
  bool endReach = false;

  @override
  void initState() {
    super.initState();

    pageController.addListener(() {
       final page =pageController.page ?? 0;
       if(!endReach && page >= (slides.length - 1.5)){
           endReach = true;
           setState(() {
           });
       }
    });
  }

 @override
 void dispose() {
   super.dispose();
 }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tutorial')),

      body: Stack(
        children: [
          PageView(
            controller: pageController,
            physics: BouncingScrollPhysics(),
            children: slides.map((slide) => _Slide(slide: slide)).toList(),
          ),

          Positioned(
            right: 20,
            top: 10,
            child: TextButton(
              onPressed: context.pop,
              child: const Text('Exit'),
            ),
          ),
          (endReach)
              ? Positioned(
                  bottom: 30,
                  right: 30,
                  child: FadeInRight(
                    from: 15,
                    delay: const Duration(seconds: 1),
                    child: FilledButton(
                      onPressed: () => context.pop(),
                      child: const Text('Start'),
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final SlideInfo slide;

  const _Slide({required this.slide});

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleLarge;
    final captionStyle = Theme.of(context).textTheme.bodySmall;

    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 30),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image(image: AssetImage(slide.imageUrl)),
            const SizedBox(height: 20),
            Text(slide.title, style: titleStyle),
            const SizedBox(height: 10),
            Text(slide.caption, style: captionStyle),
          ],
        ),
      ),
    );
  }
}
