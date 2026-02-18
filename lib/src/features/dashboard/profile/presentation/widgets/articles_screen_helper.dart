import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/about_us_response.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/articles_screen_notifier.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/cached_image_widget.dart';

class ArticlesScreenHelper {
  Widget buildArticleCard(Blog article, BuildContext context,
      bool isExpanded, ArticlesNotifier provider, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child:   CachedImageWidget(
              imageUrl: article.blogImageUrl,
              )),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(article.title??"",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.primaryLightColor,
                        fontWeight: FontWeight.bold)),
                8.toVSB,

                // Date & Author
                Row(
                  children: [
                    const Icon(Icons.calendar_today,
                        size: 14, color: AppColors.primaryLightColor),
                    const SizedBox(width: 4),
                    Text(Helper.formatDate(article.createdAt??""),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color:  AppColors.primaryLightColor,
                            )),
                    const Spacer(),
                    const Icon(Icons.person,
                        size: 14, color:  AppColors.primaryLightColor),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text("Author: ${article.authorName}",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(color: AppColors.primaryLightColor)),
                    ),
                  ],
                ),

                Html(
                  data: isExpanded
                      ? (article.description ?? "")
                      : ((article.description ?? "").length > 150
                      ? "${(article.description ?? "").substring(0, 150)}..."
                      : (article.description ?? "")),
                  style: {
                    "body": Style(
                      fontWeight: FontWeight.normal,
                      color: AppColors.primaryTextColour,
                      margin: Margins.zero,
                      padding: HtmlPaddings.zero,
                      textAlign: TextAlign.start,
                    ),
                    "p": Style(
                      margin: Margins.only(top: 8, bottom: 8),
                      padding: HtmlPaddings.only(left: 16), // indent paragraph start
                      color: AppColors.primaryTextColour,
                      textAlign: TextAlign.start,
                    ),
                    "ul": Style(
                      listStyleType: ListStyleType.none, // remove bullets
                      margin: Margins.zero,
                      padding: HtmlPaddings.only(left: 16),
                    ),
                    "ol": Style(
                      listStyleType: ListStyleType.none, // remove numbers
                      margin: Margins.zero,
                      padding: HtmlPaddings.only(left: 16),
                    ),
                    "li": Style(
                      color: AppColors.primaryTextColour,
                      textAlign: TextAlign.start,
                      margin: Margins.zero,
                      padding: HtmlPaddings.zero,
                    ),
                  },

                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: TextButton(
                    onPressed: () => provider.toggleExpand(index),
                    child: Text(
                      isExpanded
                          ? S.of(context).read_less
                          : S.of(context).read_more,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColors.primaryLightColor,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildLatestCard(Blog article, BuildContext context,
      bool isExpanded, ArticlesNotifier provider, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
              borderRadius:
              const BorderRadius.vertical(top: Radius.circular(16)),
              child:   CachedImageWidget(
                imageUrl: article.blogImageUrl,
              )),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(article.title??"",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.primaryLightColor,
                        fontWeight: FontWeight.bold)),
                8.toVSB,

                // Date & Author
                Row(
                  children: [
                    const Icon(Icons.calendar_today,
                        size: 14, color: AppColors.primaryLightColor),
                    const SizedBox(width: 4),
                    Text(Helper.formatDate(article.createdAt??""),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color:  AppColors.primaryLightColor,
                        )),
                    const Spacer(),
                    const Icon(Icons.person,
                        size: 14, color:  AppColors.primaryLightColor),
                    const SizedBox(width: 4),
                    Text("Author: ${article.authorName}",
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall
                            ?.copyWith(color: AppColors.primaryLightColor)),
                  ],
                ),

                Html(
                  data: isExpanded
                      ? (article.description ?? "")
                      : ((article.description ?? "").length > 150
                      ? "${(article.description ?? "").substring(0, 150)}..."
                      : (article.description ?? "")),
                ),

                Align(
                  alignment: Alignment.bottomRight,
                  child: TextButton(
                    onPressed: () => provider.toggleExpand(index),
                    child: Text(
                      isExpanded
                          ? S.of(context).read_less
                          : S.of(context).read_more,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColors.primaryLightColor,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
