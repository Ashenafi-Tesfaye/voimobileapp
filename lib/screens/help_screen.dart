import 'package:flutter/material.dart';
import '../theme.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header
          const Text(
            'Help & Support',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: AppTheme.navy,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Find answers to common questions and learn how to use the app effectively.',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.textColor.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 24),

          // Getting Started
          const _HelpSection(
            title: 'Getting Started',
            icon: Icons.play_circle_outline,
            items: [
              _HelpItem(
                question: 'How do I search for vehicles?',
                answer:
                    'Use the search bar on the Vehicles tab to search by license plate, owner name, vehicle model, or color. You can also use the filter chips to narrow down results by make, reason, or year.',
              ),
              _HelpItem(
                question: 'What do the reason badges mean?',
                answer:
                    'Reason badges indicate why a vehicle is flagged:\n• Amber Alert (Orange): Child abduction cases\n• Silver Alert (Gray): Missing seniors/cognitive impairment\n• Stolen (Red): Reported stolen vehicles\n• Arrest Warrant (Purple): Outstanding warrants',
              ),
              _HelpItem(
                question: 'How do I view vehicle details?',
                answer:
                    'Tap on any vehicle card to view detailed information including owner contact details, vehicle specifications, and last update time.',
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Features
          const _HelpSection(
            title: 'Features',
            icon: Icons.star_outline,
            items: [
              _HelpItem(
                question: 'Can I filter vehicles by multiple criteria?',
                answer:
                    'Yes! You can combine multiple filters (make, reason, year) with text search to find exactly what you\'re looking for. Use the "Clear filters" button to reset all filters.',
              ),
              _HelpItem(
                question: 'How often is the data updated?',
                answer:
                    'Vehicle data is updated in real-time. Pull down on any screen to refresh the data manually. The last update time is shown on each vehicle card.',
              ),
              _HelpItem(
                question: 'Can I contact vehicle owners?',
                answer:
                    'Yes, tap on a vehicle card to view details, then use the "Call Owner" button to call the owner\'s phone number directly.',
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Troubleshooting
          const _HelpSection(
            title: 'Troubleshooting',
            icon: Icons.build_outlined,
            items: [
              _HelpItem(
                question: 'What if I can\'t see any vehicles?',
                answer:
                    'Check your internet connection and try refreshing by pulling down on the screen. If the problem persists, ensure you have the proper permissions to access the data.',
              ),
              _HelpItem(
                question: 'Why am I getting login errors?',
                answer:
                    'Make sure you\'re using the correct credentials. The default login is username "test" and password "password". Contact your administrator if you need different credentials.',
              ),
              _HelpItem(
                question: 'The app is running slowly',
                answer:
                    'Try closing and reopening the app. If performance issues persist, check your device\'s available storage and clear the app cache if necessary.',
              ),
            ],
          ),

          const SizedBox(height: 32),

          // Contact section
          Card(
            color: AppTheme.navy.withOpacity(0.1),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.contact_support,
                        color: AppTheme.navy,
                        size: 24,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Need More Help?',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.navy,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'If you can\'t find the answer you\'re looking for, contact your system administrator or IT support team for assistance.',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textColor.withOpacity(0.8),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 16,
                        color: AppTheme.textColor.withOpacity(0.6),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'VOI Mobile v1.0.0',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.textColor.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HelpSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<_HelpItem> items;

  const _HelpSection({
    required this.title,
    required this.icon,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: AppTheme.navy, size: 24),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppTheme.navy,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...items.map((item) => _HelpItemWidget(item: item)),
      ],
    );
  }
}

class _HelpItem {
  final String question;
  final String answer;

  const _HelpItem({required this.question, required this.answer});
}

class _HelpItemWidget extends StatefulWidget {
  final _HelpItem item;

  const _HelpItemWidget({required this.item});

  @override
  State<_HelpItemWidget> createState() => _HelpItemWidgetState();
}

class _HelpItemWidgetState extends State<_HelpItemWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () {
          setState(() {
            _isExpanded = !_isExpanded;
          });
        },
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.item.question,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.textColor,
                      ),
                    ),
                  ),
                  Icon(
                    _isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: AppTheme.navy,
                  ),
                ],
              ),
              if (_isExpanded) ...[
                const SizedBox(height: 12),
                Text(
                  widget.item.answer,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.textColor.withOpacity(0.8),
                    height: 1.5,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
