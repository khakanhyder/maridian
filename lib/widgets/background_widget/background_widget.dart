import 'package:meridian/utils/imports.dart';

class LoginBackGroundWidget extends StatelessWidget {
  const LoginBackGroundWidget({
    super.key,
    this.title,
    this.description,
    this.image,
    this.showBackButton = true,
    this.children,
  });
  final String? title;
  final String? description;
  final String? image;
  final bool showBackButton;
  final List<Widget>? children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Column(
        children: [
          (MediaQuery.of(context).padding.top + 12).spaceY,
          Row(
            children: [
              28.spaceX,
              if (showBackButton) ...[
                GestureDetector(
                  onTap: context.pop,
                  child: SvgPicture.asset('assets/auth/arrow-back.svg'),
                ),
                32.spaceX,
              ],
              Text(
                title ?? '--',
                style: context.style18W500.copyWith(color: Colors.white),
              ),
            ],
          ),
          16.spaceY,
          Expanded(
            child: SizedBox(
              width: context.kWidth,
              child: Card(
                margin: 0.padAll,
                color: Colors.white,
                shape: ContinuousRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: Padding(
                  padding: 32.padAll,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Text(description ?? '--', style: context.style16W400),
                        if (image != null) ...[
                          Padding(
                            padding: 48.padY,
                            child: SvgPicture.asset(image!),
                          ),
                        ],
                        ...children ?? [],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HomeBackGroundWidget extends StatelessWidget {
  const HomeBackGroundWidget({
    super.key,
    this.headingIcon,
    required this.formChild,
    this.showBackButton = true,
    this.isLocalImage = false,
    this.title = '',
    this.headingText,
    this.heightFromTop,
    this.headingIconHeight,
    this.heightOfForm = 289,
    this.isCautionScreen = false,
    this.onTapBackutton,
    this.onTapHeadingIcon,
    this.action,
  });
  final String? headingIcon;
  final String? headingText;
  final bool isLocalImage;
  final double? headingIconHeight;
  final String title;
  final Widget formChild;
  final bool showBackButton;
  final double? heightFromTop;
  final double heightOfForm;
  final bool isCautionScreen;
  final void Function()? onTapBackutton;
  final void Function()? onTapHeadingIcon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.gradient),
        child: Column(
          children: [
            (MediaQuery.of(context).padding.top + 8).spaceY,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (showBackButton) AppBackButton(onTap: onTapBackutton),
                (context.kWidth <= 290
                        ? 16
                        : context.kWidth > 290 && context.kWidth < 340
                        ? 20
                        : 28)
                    .spaceX,
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    textAlign: showBackButton
                        ? TextAlign.start
                        : TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: context.style20W400.copyWith(
                      color: Colors.white,
                      fontSize: context.kWidth <= 290
                          ? 16
                          : context.kWidth > 290 && context.kWidth < 340
                          ? 18
                          : 20,
                    ),
                  ),
                ),
                action ??
                    GestureDetector(
                      onTap: () => AppRouter.pushAndPopUntilHome(
                        context,
                        const HomeScreen(),
                      ),
                      child: SvgPicture.asset(
                        'assets/home/dashboard.svg',
                        fit: BoxFit.scaleDown,
                        color: Colors.white,
                        height: 32,
                      ),
                    ),
                12.spaceX,
              ],
            ),
            12.spaceY,
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 8.spaceY,
                    if (headingIcon != null) ...[
                      20.spaceY,
                      Align(
                        alignment: Alignment.center,
                        child: GestureDetector(
                          onTap: onTapHeadingIcon,
                          child: Stack(
                            children: [
                              isLocalImage
                                  ? LocalImageWidget(
                                      url: headingIcon!,
                                      size: 100,
                                    )
                                  : ImageWidget(size: 100, url: headingIcon),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: SvgPicture.asset(
                                  'assets/home/edit-icon.svg',
                                  fit: BoxFit.scaleDown,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                    if (headingText != null)
                      Center(
                        child: Text(
                          headingText!,
                          textAlign: TextAlign.center,
                          style: context.style24W600.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    0.spaceY,
                    Expanded(child: formChild),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
