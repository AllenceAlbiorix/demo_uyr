import 'package:flutter/material.dart';

class CommonListView<T> extends StatelessWidget {
  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) contentBuilder;
  final EdgeInsetsGeometry padding;
  final void Function(T item, int index)? onTap;
  final ScrollController? scrollController;
  final bool showBottomLoader;

  const CommonListView({
    Key? key,
    required this.items,
    required this.contentBuilder,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    this.onTap,
    this.scrollController,
    this.showBottomLoader = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: padding,
      itemCount: items.length + (showBottomLoader ? 1 : 0),
      controller: scrollController,
      physics: const ClampingScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        if (index < items.length) {
          final item = items[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: InkWell(
              onTap: onTap != null ? () => onTap!(item, index) : null,
              borderRadius: BorderRadius.circular(12),
              child: Card(
                elevation: 0,
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: contentBuilder(context, item, index),
                ),
              ),
            ),
          );
        } else {
          // Pagination loader at bottom
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
      },
    );
  }
}
