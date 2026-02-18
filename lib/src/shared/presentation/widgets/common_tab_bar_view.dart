import 'package:flutter/material.dart';

import '../../../core/utils/constant/app_constants.dart';

class CommonTabBarView extends StatefulWidget {
  final List<String> tabs;
  final List<AppointmentStatus> statuses;
  final List<Widget> tabViews;
  // appBarTitle is no longer needed as the parent will provide the AppBar.
  // final String? appBarTitle;
  final void Function(AppointmentStatus status)? onTap;
  final String? selectedStatus; // coming from Notifier

  const CommonTabBarView({
    super.key,
    required this.tabs,
    required this.statuses,
    required this.tabViews,
    // this.appBarTitle,
    this.onTap,
    this.selectedStatus,
  });

  @override
  State<CommonTabBarView> createState() => _CommonTabBarViewState();
}

class _CommonTabBarViewState extends State<CommonTabBarView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    final initialIndex = _getStatusIndex(widget.selectedStatus);
    _tabController = TabController(
      length: widget.tabs.length,
      vsync: this,
      initialIndex: initialIndex,
    );
    _tabController.addListener(_handleSwipeNavigation);
  }


  @override
  void didUpdateWidget(covariant CommonTabBarView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedStatus != null &&
        widget.selectedStatus != oldWidget.selectedStatus) {
      final newIndex = _getStatusIndex(widget.selectedStatus);
      if (newIndex != _tabController.index) {
        _tabController.animateTo(newIndex);
      }
    }
  }

  void _handleSwipeNavigation() {
    if (!_tabController.indexIsChanging) {
      final status = widget.statuses[_tabController.index];
      widget.onTap?.call(status);
    }
  }


  int _getStatusIndex(String? statusName) {
    if (statusName == null) return 0;
    final index =
    widget.statuses.indexWhere((status) => status.name == statusName);
    return index != -1 ? index : 0;
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleSwipeNavigation);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        TabBar(
          controller: _tabController,
          isScrollable: true,

          tabs: widget.tabs.map((tab) => Tab(text: tab)).toList(),
          onTap: (index) {
            final status = widget.statuses[index];
            widget.onTap?.call(status);
          },
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: widget.tabViews,
          ),
        ),
      ],
    );
  }
}
