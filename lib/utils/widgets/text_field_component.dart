import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../config/theme/theme.dart';
import '../enums/enums.dart';






class CustomTextField extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? errorText;
  final bool obscureText;
  final Widget? trailing;
  final VoidCallback? onTrailingTap;
  final Widget? leading;
  final VoidCallback? onLeadingTap;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onSubmitted;
  final TextInputAction? textInputAction;

  final Color borderColor;
  final Color focusedBorderColor;
  final Color labelColor;
  final Color hintColor;
  final Color textColor;
  final Color trailingColor;
  final Color leadingColor;
  final Color bgColor;

  final double labelSize;
  final double hintSize;
  final double textSize;

  final bool enabled;

  /// Completely disables the field when false
  final bool isEnabled;

  final ValidationType validationType;
  final String? validationMessage;
  final int? minLength;
  final int? maxLength;
  final String? Function(String?)? customValidator;

  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;

  final int minLines;
  final int maxLines;

  final double? height;

  const CustomTextField({
    super.key,
    this.label,
    this.hint,
    this.errorText,
    this.obscureText = false,
    this.trailing,
    this.onTrailingTap,
    this.leading,
    this.onLeadingTap,
    this.controller,
    this.keyboardType,
    this.inputFormatters,
    this.borderColor = AppColors.gray,
    this.focusedBorderColor = AppColors.colorPrimary,
    this.labelColor = Colors.black,
    this.hintColor = Colors.grey,
    this.textColor = Colors.black,
    this.trailingColor = Colors.black,
    this.leadingColor = Colors.black,
    this.bgColor = Colors.white,
    this.labelSize = 14,
    this.hintSize = 14,
    this.textSize = 16,
    this.enabled = true,
    this.isEnabled = true,
    this.validationType = ValidationType.none,
    this.validationMessage,
    this.minLength,
    this.maxLength,
    this.customValidator,
    this.onChanged,
    this.focusNode,
    this.minLines = 1,
    this.maxLines = 1,
    this.onSubmitted,
    this.height = 65,
    this.textInputAction,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.obscureText;
  }

  String? _validate(String? value) {
    switch (widget.validationType) {
      case ValidationType.required:
        if (value == null || value.trim().isEmpty) {
          return widget.validationMessage ??
              "${widget.label ?? "This field"} is required";
        }
        break;
      case ValidationType.email:
        final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
        if (value == null || !emailRegex.hasMatch(value.trim())) {
          return widget.validationMessage ?? "Enter a valid email address";
        }
        break;
      case ValidationType.phone:
        final phoneRegex = RegExp(r'^[6-9]\d{9}$');
        if (value == null || !phoneRegex.hasMatch(value.trim())) {
          return widget.validationMessage ??
              "Enter a valid 10 digit phone number";
        }
        break;
      case ValidationType.minLength:
        if (widget.minLength != null &&
            (value == null || value.length < widget.minLength!)) {
          return widget.validationMessage ??
              "Must be at least ${widget.minLength} characters";
        }
        break;
      case ValidationType.maxLength:
        if (widget.maxLength != null &&
            (value != null && value.length > widget.maxLength!)) {
          return widget.validationMessage ??
              "Must not exceed ${widget.maxLength} characters";
        }
        break;
      case ValidationType.custom:
        if (widget.customValidator != null) {
          return widget.customValidator!(value);
        }
        break;
      case ValidationType.none:
      default:
        return null;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return FormField<String>(

      validator: _validate,
      initialValue: widget.controller?.text,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      builder: (FormFieldState<String> field) {
        EdgeInsets contentPadding = widget.height != null
            ? EdgeInsets.symmetric(
          vertical: (widget.height! - widget.textSize) / 2 - 8,
          horizontal: 12,
        )
            : const EdgeInsets.symmetric(vertical: 12, horizontal: 12);

        if (widget.trailing != null || widget.obscureText) {
          contentPadding = contentPadding.copyWith(right: 0);
        }
        // This is the error text that will be displayed
        final String? displayedError = widget.errorText ?? field.errorText;

        return Container(
          decoration: BoxDecoration(
            color: widget.isEnabled ? widget.bgColor : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(5.0),
          ),
          child: Stack(
            alignment: Alignment.centerRight,
            children: [
              AbsorbPointer(
                absorbing: !widget.isEnabled,
                child: TextFormField(

                  focusNode: widget.focusNode,
                  controller: widget.controller,
                  obscureText: _obscure,
                  keyboardType: widget.keyboardType ??
                      (widget.maxLines > 1
                          ? TextInputType.multiline
                          : TextInputType.text),
                  inputFormatters: widget.inputFormatters,
                  enabled: widget.enabled && widget.isEnabled,
                  onFieldSubmitted: widget.isEnabled ? widget.onSubmitted : null,
                  textInputAction: widget.textInputAction,
                  style: TextStyle(
                    color:  widget.textColor,
                    fontSize: widget.textSize,
                  ),
                  minLines: widget.minLines,
                  maxLines: widget.obscureText ? 1 : widget.maxLines,
                  onChanged: widget.isEnabled
                      ? (value) {
                    field.didChange(value);
                    widget.onChanged?.call(value);
                  }
                      : null,
                  decoration: InputDecoration(
                    contentPadding: contentPadding.copyWith(right: 40), // spacing for trailing
                    labelText: widget.label,
                    labelStyle: TextStyle(
                      color: widget.labelColor,
                      fontSize: widget.labelSize,
                    ),
                    hintText: widget.hint,
                    hintStyle: TextStyle(
                      color: widget.isEnabled ? widget.hintColor : Colors.grey,
                      fontSize: widget.hintSize,
                    ),
                    errorText: displayedError,
                    prefixIcon: widget.leading != null
                        ? GestureDetector(
                      onTap: widget.isEnabled ? widget.onLeadingTap : null,
                      child: IconTheme(
                        data: IconThemeData(color: widget.leadingColor),
                        child: widget.leading!,
                      ),
                    )
                        : null,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: field.hasError ? Colors.red : widget.borderColor,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: field.hasError
                            ? Colors.red
                            : widget.focusedBorderColor,
                        width: 1,
                      ),
                    ),
                    errorBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red),
                    ),
                    focusedErrorBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red, width: 1),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderSide:
                      BorderSide(color: widget.borderColor.withOpacity(0.5)),
                    ),
                  ),
                ),
              ),


              if (widget.trailing != null)
                Positioned(
                  right: 0,
                  top: 0,
                  bottom: 0,
                  child: GestureDetector(
                    onTap: widget.onTrailingTap,
                    behavior: HitTestBehavior.opaque,
                    child: widget.trailing!,
                  ),
                ),


              if (widget.obscureText)
                Positioned(
                  right: widget.trailing != null ? 40 : 0,
                  top: 0,
                  bottom: 0,
                  child: IconButton(
                    icon: Icon(
                      _obscure ? Icons.visibility_off : Icons.visibility,
                      color: widget.hintColor,
                    ),
                    onPressed: widget.isEnabled
                        ? () => setState(() => _obscure = !_obscure)
                        : null,
                  ),
                ),
            ],
          ),
        );

      },
    );
  }
}
