import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/articles_screen_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/widgets/articles_screen_helper.dart';

final ArticlesScreenHelper articleHelper = ArticlesScreenHelper();

@RoutePage()
class ArticlesScreen extends StatelessWidget {
  const ArticlesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ArticlesNotifier(),
      child: Scaffold(
        appBar: AppBar(
          leadingWidth: 30,
          automaticallyImplyLeading: true,
          title: Text(S.of(context).articles),
        ),
        body: Consumer<ArticlesNotifier>(
          builder: (context, notifier, child) {
            if (!notifier.isLoading &&
                notifier.aboutUsResponse == null &&
                notifier.errorMessage == null) {
              Future.microtask(() => notifier.fetchArticles());
            }

            if (notifier.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (notifier.errorMessage != null) {
              return Center(child: Text(notifier.errorMessage!));
            }

            if (notifier.aboutUsResponse == null) {
              return const Center(child: Text("No articles found"));
            }

            final response = notifier.aboutUsResponse!;
            final articles = response.blog ?? [];

            notifier.initialize(articles.length);

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...List.generate(articles.length, (index) {
                    return Consumer<ArticlesNotifier>(
                      builder: (context, provider, _) {
                        final article = articles[index];
                        final isExpanded = provider.isExpanded(index);

                        return articleHelper.buildArticleCard(
                          article,
                          context,
                          isExpanded,
                          provider,
                          index,
                        );
                      },
                    );
                  }),
                 /* 10.toVSB,
                  Text(
                    "Latest Post",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  10.toVSB,*/

            /*      ...List.generate(articles.length, (index) {
                    return Consumer<ArticlesNotifier>(
                      builder: (context, provider, _) {
                        final article = articles[index];
                        final isExpanded = provider.isExpanded(index);

                        return articleHelper.buildArticleCard(
                          article,
                          context,
                          isExpanded,
                          provider,
                          index,
                        );
                      },
                    );
                  }),*/
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
