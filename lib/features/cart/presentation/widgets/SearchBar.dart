import 'package:cart/core/colors/AppColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class CustomSearchBar extends StatefulWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final String hintText;

  const CustomSearchBar({
    super.key,
    this.controller,
    this.onChanged,
    this.onClear,
    this.hintText = 'Search...',
  });

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = widget.controller ?? TextEditingController();
    
    _searchController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _searchController.dispose();
    }
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.all(12.r),
      child: Container(
        height: 50.h, // Responsive height
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(18.r), 
          border: Border.all(
            color: AppColors.secondaryColor,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w), 
        child: Row(
          children: [
            Icon(
              Icons.search,
              color: AppColors.secondaryColor,
              size: 22.r, 
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: widget.onChanged,
                style: TextStyle(
                  fontSize: 12.sp, 
                  color: Colors.black87,
                ),
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.secondaryColor,
                  ),
                  border: InputBorder.none,
                  isDense: true, 
                ),
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.clear,
                color: AppColors.secondaryColor,
                size: 22.r, 
              ),
              onPressed: () {
               _searchController.clear();
                  if (widget.onChanged != null) widget.onChanged!('');
                  if (widget.onClear != null) widget.onClear!();
              },
            ),
          ],
        ),
      ),
    );
  }
}