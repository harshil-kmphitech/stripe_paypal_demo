import 'package:stripe_demo/app/ui/widgets/custom_image_view.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';

class _SuffixIcon extends StatelessWidget {
  const _SuffixIcon({
    required this.showing,
  });

  final RxBool showing;

  @override
  Widget build(BuildContext context) {
    /// If you have to change the suffixIcon widget so you must have to be change you icon here.
    //   return ExcludeFocus(
    //     child: IconButton(
    //       icon: ImageView(
    //         imagePath: !showing.value ? Assets.svg.eye : Assets.svg.eyeSlash,
    //         // color: AppThemeColors.of(context).fieldHint,
    //       ),
    //       onPressed: showing.toggle,
    //     ),
    //   );
    // }
    return SizedBox.shrink();
  }
}

class TextInputField extends TextFormField {
  TextInputField({
    required InputType type,
    required String hintLabel,
    super.controller,
    super.key,
    super.textInputAction = TextInputAction.next,
    super.maxLines,
    super.minLines,
    super.maxLength,
    super.onTap,
    super.focusNode,
    InputDecoration? decoration,
    super.autovalidateMode = AutovalidateMode.onUserInteraction,
    super.validator,
    super.enabled,
    super.readOnly,
    super.expands,
    super.onChanged,
    super.onFieldSubmitted,
    TextStyle? hintStyle,
    RxBool? obscureText,
    TextInputType? keyboardType,
    Iterable<String>? autoFillHints,
    Widget? suffixIcon,
    Widget? prefixIcon,
    List<TextInputFormatter>? inputFormatters,
    Color? fillColor,
    bool? filled,
    bool? isSearchField,
    BoxConstraints? suffixIconConstraints,
    BoxConstraints? prefixIconConstraints,
    required BuildContext context,
  })  : assert(
          type != InputType.multiline ||
              textInputAction == TextInputAction.newline,
          'Make textInputAction = TextInputAction.newline',
        ),
        assert(
          (type != InputType.password &&
                  type != InputType.newPassword &&
                  type != InputType.confirmPassword) ||
              obscureText != null,
          'Make sure your providing obscureText and Wrap Obx on TextInputField',
        ),
        super(
          keyboardType: keyboardType ??
              switch (type) {
                InputType.name => TextInputType.name,
                InputType.text => TextInputType.text,
                InputType.email => TextInputType.emailAddress,
                InputType.password => TextInputType.visiblePassword,
                InputType.confirmPassword => TextInputType.visiblePassword,
                InputType.newPassword => TextInputType.visiblePassword,
                InputType.phoneNumber => TextInputType.phone,
                InputType.digits => TextInputType.number,
                InputType.decimalDigits =>
                  const TextInputType.numberWithOptions(decimal: true),
                InputType.multiline => TextInputType.multiline,
              },
          autofillHints: [
            if (autoFillHints != null) ...autoFillHints,
            switch (type) {
              InputType.name => AutofillHints.name,
              InputType.email => AutofillHints.email,
              InputType.password => AutofillHints.password,
              InputType.confirmPassword => AutofillHints.password,
              InputType.newPassword => AutofillHints.newPassword,
              InputType.phoneNumber => AutofillHints.telephoneNumber,
              _ => '',
            },
          ],
          inputFormatters: [
            if (inputFormatters != null) ...inputFormatters,
            if (type == InputType.digits)
              FilteringTextInputFormatter.digitsOnly,
            if (type == InputType.decimalDigits)
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
          ],
          obscureText: obscureText?.value ?? false,
          obscuringCharacter: '●',
          cursorColor: Colors.blue,
          style: TextStyle(
            color: readOnly ? Colors.grey : Colors.blue,
          ),
          onTapOutside: (event) {
            FocusScope.of(context).unfocus();
          },
          textCapitalization: type == InputType.email
              ? TextCapitalization.none
              : TextCapitalization.sentences,
          decoration: decoration ??
              InputDecoration(
                hintText: hintLabel,
                contentPadding: EdgeInsets.all(16),
                hintStyle: TextStyle(
                  color: Colors.grey,
                ),
                prefixIconConstraints: BoxConstraints.loose(
                  Size(82, 30),
                ),
                suffixIconConstraints: suffixIconConstraints ??
                    BoxConstraints.loose(const Size.square(50)),
                filled: filled ?? false,
                fillColor: fillColor ?? Colors.grey,
                border: OutlineInputBorder(
                    borderRadius: (filled ?? false)
                        ? BorderRadius.circular(10)
                        : BorderRadius.circular(12),
                    borderSide: (isSearchField ?? false)
                        ? BorderSide.none
                        : BorderSide(
                            color: (filled ?? false)
                                ? ((isSearchField ?? false)
                                    ? Colors.white
                                    : Colors.transparent)
                                : Colors.grey,
                            width: 1.2)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: (filled ?? false)
                        ? BorderRadius.circular(10)
                        : BorderRadius.circular(12),
                    borderSide: (isSearchField ?? false)
                        ? BorderSide.none
                        : BorderSide(
                            color: (isSearchField ?? false)
                                ? Colors.white
                                : Colors.blue,
                            width: 1.2)),
                enabledBorder: OutlineInputBorder(
                    borderRadius: (filled ?? false)
                        ? BorderRadius.circular(10)
                        : BorderRadius.circular(12),
                    borderSide: (isSearchField ?? false)
                        ? BorderSide.none
                        : BorderSide(
                            color: (filled ?? false)
                                ? ((isSearchField ?? false)
                                    ? Colors.white
                                    : Colors.transparent)
                                : Colors.grey,
                            width: 1.2)),
                disabledBorder: OutlineInputBorder(
                    borderRadius: (filled ?? false)
                        ? BorderRadius.circular(10)
                        : BorderRadius.circular(12),
                    borderSide: (isSearchField ?? false)
                        ? BorderSide.none
                        : BorderSide(
                            color: (filled ?? false)
                                ? ((isSearchField ?? false)
                                    ? Colors.white
                                    : Colors.transparent)
                                : Colors.grey,
                            width: 1.2)),
                errorStyle: TextStyle(color: Colors.red),
                errorBorder: OutlineInputBorder(
                    borderRadius: (filled ?? false)
                        ? BorderRadius.circular(10)
                        : BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.red, width: 1.2)),
                focusedErrorBorder: OutlineInputBorder(
                    borderRadius: (filled ?? false)
                        ? BorderRadius.circular(10)
                        : BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.red, width: 1.2)),
                errorMaxLines: 3,
                prefixIcon: prefixIcon,
                suffixIcon: suffixIcon is ImageView
                    ? Center(
                        child: SizedBox.square(
                          dimension: 24,
                          child: Center(
                            child: suffixIcon,
                          ),
                        ),
                      )
                    : suffixIcon ??
                        (obscureText == null
                            ? null
                            : Builder(
                                builder: (context) {
                                  if (type
                                      case InputType.email ||
                                          InputType.password) {}
                                  return _SuffixIcon(
                                    showing: obscureText,
                                  );
                                },
                              )),
              ),
        );

  Widget? prefixIcon(Widget? I, InputType type, int? maxLines) {
    if (I == null) return null;

    final isSvgIcon = I is ImageView;

    var prefixIcon = I;

    if (isSvgIcon) {
      prefixIcon = SizedBox.square(
        dimension: 24,
        child: prefixIcon,
      );
    }
    if (type == InputType.multiline) {
      prefixIcon = Align(
        alignment: Alignment.topCenter,
        heightFactor: (maxLines ?? 0).toDouble(),
        child: prefixIcon,
      );
    } else if (isSvgIcon) {
      prefixIcon = Center(
        child: prefixIcon,
      );
    }

    return prefixIcon;
  }

  BoxConstraints? prefixIconConstraints(bool isSvgIcon, InputType type) {
    if (type == InputType.phoneNumber) {
      return null;
    }

    if (isSvgIcon) {
      if (type == InputType.multiline) {
        return const BoxConstraints(maxWidth: 50);
      }

      return BoxConstraints.loose(
        const Size.square(66),
      );
    }
    if (type == InputType.multiline) {
      return BoxConstraints(
        maxWidth: 66,
      );
    } else {
      return BoxConstraints(maxWidth: 66, maxHeight: 56);
    }
  }
}

enum InputType {
  name,
  text,
  email,
  password,
  confirmPassword,
  newPassword,
  phoneNumber,
  digits,
  decimalDigits,
  multiline,
}
