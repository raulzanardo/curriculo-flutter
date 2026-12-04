import 'package:flutter/material.dart';

class WidgetPortfolioItem extends StatefulWidget {
  final String image;
  final String title;
  final String body;
  final Widget portfolioPage;
  final Color backgroundColor;

  const WidgetPortfolioItem({
    super.key,
    required this.image,
    required this.title,
    required this.body,
    required this.backgroundColor,
    required this.portfolioPage,
  });

  @override
  State<WidgetPortfolioItem> createState() => _WidgetPortfolioItemState();
}

class _WidgetPortfolioItemState extends State<WidgetPortfolioItem> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final cardWidth = screenWidth < 600
        ? screenWidth - 40
        : (screenWidth - 60).clamp(0.0, 420.0).toDouble();
    final theme = Theme.of(context);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => widget.portfolioPage),
          );
        },
        child: SizedBox(
          width: cardWidth,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Material(
              color: theme.colorScheme.surfaceContainerLow,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Hero(
                    tag: widget.title,
                    child: Container(
                      height: 225,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: widget.backgroundColor,
                        image: DecorationImage(
                          fit: BoxFit.contain,
                          image: AssetImage(widget.image),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.body,
                          style: TextStyle(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
