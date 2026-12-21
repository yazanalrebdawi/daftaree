import 'package:flutter/widgets.dart';

mixin PaginationScrollMixin<T extends StatefulWidget> on State<T> {
  final ScrollController paginationScrollController = ScrollController();

  double get paginationLoadThreshold => 0.9;

  @override
  void initState() {
    super.initState();
    paginationScrollController.addListener(_onPaginationScroll);
  }

  void _onPaginationScroll() {
    if (!_isNearBottom) return;
    onLoadMore();
  }

  bool get _isNearBottom {
    if (!paginationScrollController.hasClients) return false;
    final maxScroll = paginationScrollController.position.maxScrollExtent;
    if (maxScroll <= 0) return false;
    final currentScroll = paginationScrollController.offset;
    return currentScroll >= maxScroll * paginationLoadThreshold;
  }

  void onLoadMore();

  @override
  void dispose() {
    paginationScrollController
      ..removeListener(_onPaginationScroll)
      ..dispose();
    super.dispose();
  }
}
