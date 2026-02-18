import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/about_us_notifier.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/cached_image_widget.dart';

@RoutePage()
class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 30,
        automaticallyImplyLeading: true,
        title: Text(S.of(context).about_us),
      ),
      body: Consumer<AboutUsNotifier>(
        builder: (context, notifier, child) {
          if (!notifier.isLoading &&
              notifier.aboutUsResponse == null &&
              notifier.errorMessage == null) {
            Future.microtask(() => notifier.aboutUs());
          }

          if (notifier.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (notifier.errorMessage != null) {
            return Center(child: Text('Error: ${notifier.errorMessage}'));
          } else if (notifier.aboutUsResponse != null) {
            final aboutUs = notifier.aboutUsResponse!.aboutUS;
            final faq = notifier.aboutUsResponse!.faq;

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CachedImageWidget(
                      imageUrl: aboutUs?.aboutUsImageUrl,
                      height: context.mSize.height * 0.4,
                      width: context.mSize.width,
                      radius: 12,
                    ),
                    10.toVSB,
                    Text(
                      aboutUs?.title ?? "",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.primaryLightColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Center(
                      child: Html(
                        data: aboutUs?.description ?? "",
                        style: {
                          'p': Style(
                            margin: Margins.only(top: 0.0, bottom: 0.0),
                          )
                        },
                      ),
                    ),
                    20.toVSB,
                    Text(
                      "FAQ",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.primaryLightColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    20.toVSB,
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: faq?.length ?? 0,
                      separatorBuilder: (_, __) => Divider(
                        color: AppColors.inputBorderColor.withOpacity(0.5),
                      ),
                      itemBuilder: (context, index) {
                        final faqs = faq![index];
                        return Theme(
                          data: Theme.of(context).copyWith(
                            dividerColor: Colors.transparent, // hide default line
                          ),
                          child: _CustomFaqTile(
                            question: faqs.question ?? "",
                            answer: faqs.answer ?? "",
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
class _CustomFaqTile extends StatelessWidget {
  final String question;
  final String answer;
  final ValueNotifier<bool> _isExpanded = ValueNotifier(false);

  _CustomFaqTile({
    super.key,
    required this.question,
    required this.answer,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _isExpanded,
      builder: (context, expanded, _) {
        return ExpansionTile(
          onExpansionChanged: (value) {
            _isExpanded.value = value;
          },
          trailing: Text(
            expanded ? "–" : "+",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.primaryLightColor,
              fontSize: 22,
            ),
          ),
          title: Text(
            question,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.primaryLightColor,
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Text(
                answer,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.normal,
                  color: AppColors.primaryTextColour,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

