import 'package:tik_tok_app/components/auto_refresh/refresh_change_notifier.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

///刷新组件
class AutoRefreshView extends StatefulWidget {
  final RefreshController controller;
  final RefreshChangeNotifier refreshListener;
  final Widget child;
  final bool enablePullDown;
  final bool enablePullUp;
  final Function()? onRefresh;
  final Function()? onLoading;

  AutoRefreshView(
      {required this.controller,
      required this.refreshListener,
      required this.child,
      this.enablePullDown = true,
      this.enablePullUp = true,
      this.onRefresh,
      this.onLoading});

  @override
  State<StatefulWidget> createState() => _AutoRefreshViewState();
}

class _AutoRefreshViewState extends State<AutoRefreshView> {
  @override
  void initState() {
    widget.refreshListener.addListener(() {
      var refresh = widget.refreshListener.value;
      RefreshChangeNotifier.dataComplete(widget.controller, refresh);
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      controller: widget.controller,
      enablePullDown: widget.enablePullDown,
      enablePullUp: widget.enablePullUp,
      header: const WaterDropHeader(),
      footer: const ClassicFooter(),
      onRefresh: widget.onRefresh,
      onLoading: widget.onLoading,
      child: widget.child,
    );
  }
}
