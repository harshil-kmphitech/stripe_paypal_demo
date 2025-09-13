import 'package:dotted_border/dotted_border.dart';
import 'package:stripe_demo/app/ui/widgets/custom_image_view.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';

class CommonAnimatedUploadImageWidget extends StatelessWidget {
  const CommonAnimatedUploadImageWidget({super.key, required this.childWidget});
  final Widget childWidget;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.1),
            end: Offset.zero,
          ).animate(animation),
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
      child: childWidget,
    );
  }
}

class UploadImageWidget extends StatelessWidget {
  const UploadImageWidget(
      {super.key,
      this.dimension = 74,
      required this.onClose,
      required this.imagePath});
  final double dimension;
  final VoidCallback onClose;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: dimension,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 5,
            right: 5,
            child: DecoratedBox(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      width: 0.33, color: Colors.grey.withValues(alpha: 0.9))),
              child: Padding(
                padding: EdgeInsets.all(0.33),
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: ImageView(
                      imagePath: imagePath,
                      height: dimension - 4,
                      width: dimension - 4,
                      fit: BoxFit.cover,
                      isFile: true,
                    )),
              ),
            ),
          ),
          Positioned(
            top: 5,
            right: 5,
            child: GestureDetector(
              onTap: onClose,
              child: Icon(
                Icons.close,
                color: Colors.red,
              ),
            ),
          ),
          // Positioned(
          //   top: 5,
          //   bottom: 0,
          //   left: 0,
          //   right: 5,
          //   child: Center(
          //     child: IgnorePointer(
          //       child: SizedBox(
          //         height: 22,
          //         width: 22,
          //         child: DecoratedBox(
          //           decoration: BoxDecoration(
          //               shape: BoxShape.circle,
          //               color: Colors.black.withValues(alpha: 0.5)),
          //           child: Center(
          //             child: ImageView(
          //               imagePath: Assets.svg.eye,
          //               color: appColors.white,
          //               height: 14,
          //             ),
          //           ),
          //         ),
          //       ),
          //     ),
          //   ),
          // )
        ],
      ),
    );
  }
}

class CommonUploadImageWidget extends StatelessWidget {
  const CommonUploadImageWidget(
      {super.key,
      required this.onTap,
      this.borderColor,
      required this.height,
      required this.image,
      required this.title});
  final VoidCallback onTap;
  final Color? borderColor;
  final double height;
  final String image, title;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AbsorbPointer(
        child: DottedBorder(
          radius: Radius.circular(10),
          borderType: BorderType.RRect,
          color: borderColor ?? Colors.grey,
          strokeWidth: 1.2,
          dashPattern: [3, 3],
          child: SizedBox(
            height: height,
            width: Get.width,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ImageView(
                //   imagePath: image,
                // ),
                SizedBox(height: 6),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
