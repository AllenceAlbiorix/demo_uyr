import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';

class CommonExpandedCard extends StatefulWidget {
  final Widget title;
  final Widget content;
  final bool initiallyExpanded;
  final EdgeInsets margin;
  final EdgeInsets padding;
  final EdgeInsets headerPadding;

  const CommonExpandedCard({
    super.key,
    required this.title,
    required this.content,
    this.initiallyExpanded = false,
    this.margin = const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    this.padding = const EdgeInsets.all(16),
    this.headerPadding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),

  });

  @override
  State<CommonExpandedCard> createState() => _CommonExpandedCardState();
}

class _CommonExpandedCardState extends State<CommonExpandedCard> {
  late bool isExpanded;

  @override
  void initState() {
    super.initState();
    isExpanded = widget.initiallyExpanded;
  }

  void toggleExpanded() => setState(() => isExpanded = !isExpanded);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: widget.margin,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with primary color
          InkWell(
            onTap: toggleExpanded,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primaryLightColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              padding: widget.headerPadding,
              child: Row(
                children: [
                  Expanded(
                    child: DefaultTextStyle.merge(
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                      child: widget.title,
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ),
          // Content area
          if (isExpanded)
            Padding(
              padding: widget.padding,
              child: widget.content,
            ),
        ],
      ),
    );
  }
}