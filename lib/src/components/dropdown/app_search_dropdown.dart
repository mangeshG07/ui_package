import 'package:flutter/material.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ui_package/src/core/theme/app_colors.dart';
import 'package:ui_package/ui_package.dart';

/// A reusable dropdown search component for Flutter applications.
/// Supports preselected values, search functionality, validation, and custom height.
class DropdownSearchComponent<T> extends StatelessWidget {
  final T? preselectedValue;
  final String hintText;
  final String searchHintText;
  final bool showSearchBox;
  final double dropdownHeight;
  final List<T> items;
  final ValueChanged<T?> onChanged;
  final String? Function(T?)? validator;
  final String Function(T)? itemAsString;

  const DropdownSearchComponent({
    super.key,
    this.preselectedValue,
    this.showSearchBox = true,
    required this.hintText,
    required this.searchHintText,
    required this.items,
    required this.onChanged,
    required this.dropdownHeight,
    this.validator,
    this.itemAsString,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownSearch<T>(
      selectedItem: preselectedValue,
      compareFn: (item1, item2) => item1 == item2,
      validator: validator,
      textProps: TextProps(
        style: TextStyle(color: Colors.black, fontSize: 14.sp),
      ),
      decoratorProps: DropDownDecoratorProps(
        decoration: InputDecoration(
          labelText: hintText,
          labelStyle: TextStyle(fontSize: 12.sp, color: AppColors.grey500),
          filled: true,
          isDense: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8, // reduced height
          ),
          border: _borderStyle(),
          enabledBorder: _borderStyle(),
          focusedBorder: _borderStyle(),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.red),
          ),
        ),
      ),

      items: (filter, infiniteScrollProps) => items,
      itemAsString: itemAsString ?? (item) => item.toString(),

      popupProps: PopupProps.menu(
        fit: FlexFit.loose,
        constraints: BoxConstraints.tightFor(height: dropdownHeight),
        showSearchBox: showSearchBox,
        menuProps: const MenuProps(
          backgroundColor: Colors.white,
          color: Colors.black,
        ),
        itemBuilder: (context, item, isDisabled, isSelected) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Text(
              itemAsString?.call(item) ?? item.toString(),
              style: TextStyle(color: Colors.black, fontSize: 14.sp),
            ),
          );
        },
        searchFieldProps: TextFieldProps(
          style: TextStyle(color: Colors.black, fontSize: 14.sp),
          decoration: InputDecoration(
            fillColor: Colors.white,
            filled: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            border: _borderStyle(),
            hintText: searchHintText,
            hintStyle: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ),
      ),
      onSelected: onChanged,
    );
  }

  OutlineInputBorder _borderStyle() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(color: Colors.grey.shade300),
    );
  }
}
