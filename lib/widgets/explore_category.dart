import 'package:flutter/material.dart';

class ExploreCategory extends StatelessWidget {
  final String exploreTitle;
  final bool isSelected;
  final Function(bool) onSelected;
  const ExploreCategory({
    super.key,
    required this.exploreTitle,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 93,
      child: ChoiceChip(
        
        showCheckmark: false,
        label: Text(exploreTitle),
        selected: isSelected,
        onSelected: onSelected,
        selectedColor: Color(0xffe9eefa),
        disabledColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(56),
        ),
        labelStyle: TextStyle(
          color: Colors.black,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
    // Container(
    //   width: 93,
    //   height: 32,
    //   decoration: BoxDecoration(
    //     color: titleColor,
    //     border: Border.all(width: 1, color: Colors.grey),
    //     borderRadius: BorderRadius.circular(56),
    //   ),
    //   child: Center(
    //     child: Text(
    //       widget.title,
    //       style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
    //     ),
    //   ),
    // );
  }
}
