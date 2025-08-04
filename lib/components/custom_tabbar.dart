import 'package:flutter/material.dart';

class CustomTabBar extends StatefulWidget {
  final List<String> tabTitles;
  final List<Widget> tabPages;
  final Color selectedColor;
  final Color unselectedColor;
  final double borderRadius;
  final TextStyle selectedTextStyle;
  final TextStyle unselectedTextStyle;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final Decoration? tabBarDecoration;
  final double? tabBarHeight;

  const CustomTabBar({
    super.key,
    required this.tabTitles,
    required this.tabPages,
    this.selectedColor = Colors.blue,
    this.unselectedColor = Colors.transparent,
    this.borderRadius = 20,
    this.selectedTextStyle = const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w500,
    ),
    this.unselectedTextStyle = const TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.w500,
    ),
    this.margin,
    this.padding,
    this.tabBarHeight,
    this.tabBarDecoration,
  }) : assert(tabTitles.length == tabPages.length, '标题和页面数量必须一致');

  @override
  State<CustomTabBar> createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar> {
  late int _selectedIndex;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _selectedIndex = 0;
    _pageController = PageController();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.zero,
          margin: EdgeInsets.zero,
          decoration: widget.tabBarDecoration,
          height: widget.tabBarHeight,
          child: Row(
            children: List.generate(
              widget.tabTitles.length,
              (index) => _buildTabItem(index, widget.tabTitles[index]),
            ),
          ),
        ),
        Expanded(
          child: PageView(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _selectedIndex = index),
            children: widget.tabPages,
          ),
        ),
      ],
    );
  }

  Widget _buildTabItem(int index, String text) {
    final isSelected = _selectedIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => _handleTabTap(index),
        child: Container(
          margin: widget.margin ?? const EdgeInsets.all(0),
          constraints: widget.tabBarHeight != null
              ? BoxConstraints(
                  minHeight: widget.tabBarHeight!, // 保证最小高度
                  maxHeight: widget.tabBarHeight!,
                )
              : null,
          decoration: BoxDecoration(
            color: isSelected ? widget.selectedColor : widget.unselectedColor,
            borderRadius: BorderRadius.circular(widget.borderRadius),
          ),
          padding: widget.padding ?? const EdgeInsets.symmetric(vertical: 0),
          alignment: Alignment.center,
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: isSelected
                ? widget.selectedTextStyle
                : widget.unselectedTextStyle,
          ),
        ),
      ),
    );
  }

  void _handleTabTap(int index) {
    setState(() => _selectedIndex = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }
}
