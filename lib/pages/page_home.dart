import 'package:flutter/material.dart';
import 'package:i18n_extension/i18n_extension.dart';
import 'package:provider/provider.dart';

import 'package:curriculo/localization/localization_home.i18n.dart';
import 'package:curriculo/providers/provider_theme.dart';
import 'package:curriculo/pages/page_about.dart';
import 'package:curriculo/pages/page_resume.dart';
import 'package:curriculo/pages/page_portfolio.dart';

class PageHome extends StatefulWidget {
  const PageHome({super.key});

  @override
  State<PageHome> createState() => _PageHomeState();
}

class _PageHomeState extends State<PageHome>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (mounted && !_tabController.indexIsChanging) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    final locale = I18n.of(context).locale;
    final labels = ["Currículo".i18n, "Portfólio".i18n, "Sobre".i18n];
    final showActions = MediaQuery.sizeOf(context).width > 370;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 64,
        titleSpacing: 0,
        centerTitle: false,
        title: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 860),
            child: Row(
              children: [
                for (var index = 0; index < labels.length; index++)
                  Padding(
                    padding: const EdgeInsets.only(right: 2),
                    child: TextButton(
                      onPressed: () {
                        _tabController.animateTo(index);
                        setState(() {});
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: _tabController.index == index
                            ? Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest
                            : Colors.transparent,
                        foregroundColor: _tabController.index == index
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).colorScheme.onSurface,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        labels[index],
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                if (showActions) ...[
                  const Spacer(),
                  IconButton(
                    constraints: const BoxConstraints.tightFor(width: 40),
                    padding: EdgeInsets.zero,
                    tooltip: locale.languageCode == 'pt'
                        ? 'Switch to English'
                        : 'Mudar para português',
                    onPressed: () {
                      I18n.of(
                        context,
                      ).locale = locale == const Locale('pt', 'BR')
                          ? const Locale('en', 'US')
                          : const Locale('pt', 'BR');
                      setState(() {});
                    },
                    icon: const Icon(Icons.language),
                  ),
                  IconButton(
                    constraints: const BoxConstraints.tightFor(width: 40),
                    padding: EdgeInsets.zero,
                    tooltip: themeNotifier.getText(),
                    onPressed: themeNotifier.toggleTheme,
                    icon: Icon(themeNotifier.getThemeIcon()),
                  ),
                ],
              ],
            ),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [PageResume(), PagePortfolio(), PageAbout()],
      ),
    );
  }
}
