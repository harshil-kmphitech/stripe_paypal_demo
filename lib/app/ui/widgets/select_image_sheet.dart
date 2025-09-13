import 'dart:math';

import 'package:stripe_demo/app/utils/app_utils.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';

class UploadImageSheet extends StatelessWidget {
  const UploadImageSheet({
    super.key,
    this.onCameraPressed,
    this.onGalleryPressed,
    required this.isCameraSelected,
  });
  final void Function()? onCameraPressed;
  final void Function()? onGalleryPressed;
  final RxBool isCameraSelected;

  @override
  Widget build(BuildContext context) {
    return AppSheet(
        backgroundColor: Colors.white,
        title: 'Select Option',
        children: [
          Text(
            'Select Option',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16),
          Divider(
            color: Colors.grey,
            height: 1,
          ),
          SizedBox(height: 22),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Obx(() {
              return Row(
                children: [
                  CommonImageTile(
                    onTap: onCameraPressed,
                    context: context,
                    image: 'Assets.svg.cameraWhite',
                    title: 'Camera',
                    isSelected: isCameraSelected.value,
                  ),
                  SizedBox(width: 20),
                  CommonImageTile(
                    onTap: onGalleryPressed,
                    context: context,
                    image: 'Assets.svg.gallery',
                    title: 'Gallery',
                    isSelected: !isCameraSelected.value,
                  ),
                ],
              );
            }),
          )
        ]);
  }
}

class AppSheet extends BottomSheet {
  AppSheet(
      {super.key,
      super.backgroundColor = Colors.white,
      super.shape = const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      Widget? child,
      List<Widget>? children,
      double space = 16,
      super.enableDrag = false,
      bool removePadding = false,
      bool isPadding = true,
      required String title})
      : super(
          onClosing: () {},
          builder: (context) {
            var widget = SingleChildScrollView(
              clipBehavior: Clip.none,
              padding: EdgeInsets.zero,
              child: child ??
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: space),
                      if (children != null)
                        Padding(
                            padding: isPadding
                                ? EdgeInsets.all(16)
                                : EdgeInsets.zero,
                            child: Column(
                              children: [...children],
                            )),
                      if (!removePadding)
                        SizedBox(
                          height:
                              max(8, AppUtils.getBottomPadding(context) + 20),
                        ),
                    ],
                  ),
            );
            return widget;
          },
        );
}

class CommonImageTile extends StatelessWidget {
  const CommonImageTile(
      {super.key,
      required this.image,
      required this.title,
      required this.context,
      this.onTap,
      required this.isSelected});
  final String image;
  final String title;
  final BuildContext context;
  final void Function()? onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AbsorbPointer(
          child: SizedBox(
              height: 120,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOutCubic,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: isSelected ? Border.all(color: Colors.blue) : null,
                    color: Colors.grey),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // SizedBox.square(
                    //   dimension: 50,
                    //   child: DecoratedBox(
                    //     decoration: BoxDecoration(
                    //         shape: BoxShape.circle,
                    //         color: isSelected
                    //             ? Colors.blue
                    //             : Colors.white),
                    //     child: Center(
                    //       child: ImageView(
                    //         imagePath: image,
                    //         height: 24,
                    //         width: 24,
                    //         color: isSelected
                    //             ? Colors.white
                    //             : Colors.grey,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    SizedBox(height: 6),
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    )
                  ],
                ),
              )),
        ),
      ),
    );
  }
}
