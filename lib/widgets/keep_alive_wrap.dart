import 'package:flutter/material.dart';

class KeepAliveWrap extends StatefulWidget {
  const KeepAliveWrap({super.key, required this.child, this.keepAlive = true});

  final bool keepAlive;

  final Widget child;

  @override
  State<StatefulWidget> createState() => _KeepAliveWrapState();
}

class _KeepAliveWrapState extends State<KeepAliveWrap>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }

  @override
  void didUpdateWidget(covariant KeepAliveWrap oldWidget) {
    if (oldWidget.keepAlive != widget.keepAlive) {
      updateKeepAlive();
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  bool get wantKeepAlive => widget.keepAlive;
}
