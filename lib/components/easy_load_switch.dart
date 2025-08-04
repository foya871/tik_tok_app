import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:load_switch/load_switch.dart';

import '../assets/styles.dart';
import '../utils/color.dart';
import '../utils/enum.dart';

class EasyLoadSwitchController {
  LoadSwitchController? _loadSwitchController;
  late Future<bool> Function() _future;
  bool get value => _loadSwitchController?.value ?? false;
  bool get isLoading => _loadSwitchController?.isLoading ?? false;
  void toggleIfIdle() {
    if (isLoading) return;
    _loadSwitchController?.executeWithLoading(_future);
  }
}

class EasyLoadSwitch extends StatefulWidget {
  final Color? activeColor;
  final Color? activeThumbColor;
  final Color? inactiveColor;
  final Color? inactiveThumbColor;
  final Color? activeSpinColor;
  final Color? inactiveSpinColor;
  final double? spinStrokeWidth;
  final BorderRadiusGeometry? borderRadius;
  final BorderRadiusGeometry? thumbBorderRadius;
  final ValueCallback<bool>? onChange;
  final double? width;
  final double? height;
  final EasyLoadSwitchController? controller;

  final bool initValue;
  // 这个bool返回值表示操作成功，不表示switch的当前状态，也不表示switch要切换到的状态
  // 如果返回true，直接把switch的状态toggle
  // 如果返回false(或抛出异常), 那么认为操作失败，switch的状态不会改变
  final Future<bool> Function() futureGetter;
  const EasyLoadSwitch({
    super.key,
    required this.initValue,
    required this.futureGetter,
    this.activeColor,
    this.activeThumbColor,
    this.inactiveColor,
    this.inactiveThumbColor,
    this.borderRadius,
    this.thumbBorderRadius,
    this.activeSpinColor,
    this.inactiveSpinColor,
    this.spinStrokeWidth,
    this.onChange,
    this.width,
    this.height,
    this.controller,
  });

  @override
  State<EasyLoadSwitch> createState() => _EasyLoadSwitchState();
}

class _EasyLoadSwitchState extends State<EasyLoadSwitch> {
  late final LoadSwitchController loadSwitchController;
  late bool _value;

  @override
  void initState() {
    loadSwitchController = LoadSwitchController(
      initialValue: widget.initValue,
      isActive: true,
      isLoading: false,
    );
    _value = widget.initValue;
    widget.controller?._loadSwitchController = loadSwitchController;
    widget.controller?._future = _futureWrapper;
    super.initState();
  }

  @override
  void dispose() {
    loadSwitchController.dispose();
    widget.controller?._loadSwitchController = null;
    super.dispose();
  }

  // LoadSwitch 中future的返回值表示当前状态，这里做出封装
  Future<bool> _futureWrapper() async {
    final ok = await widget.futureGetter();
    if (ok) {
      _value = !_value; // toggle
    }
    return _value; // 当前值
  }

  @override
  Widget build(BuildContext context) => LoadSwitch(
        controller: loadSwitchController,
        future: _futureWrapper,
        width: widget.width ?? 60.w,
        height: widget.height ?? 24.w,
        onChange: (v) {
          widget.onChange?.call(v);
        },
        onTap: (_) {},
        switchDecoration: (value, isActive) => BoxDecoration(
          color: value ? widget.activeColor : widget.inactiveColor,
          borderRadius: widget.borderRadius ?? Styles.borderRadius.all(30.w),
          shape: BoxShape.rectangle,
        ),
        thumbDecoration: (value, isActive) => BoxDecoration(
          color: value ? widget.activeThumbColor : widget.inactiveThumbColor,
          borderRadius:
              widget.thumbBorderRadius ?? Styles.borderRadius.all(30.w),
          shape: BoxShape.rectangle,
        ),
        spinColor: (value) =>
            (value ? widget.activeSpinColor : widget.inactiveSpinColor) ??
            COLOR.loading,
        spinStrokeWidth: widget.spinStrokeWidth ?? 2,
      );
}
