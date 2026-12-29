import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/data/customer_home_dummy_data.dart';
import 'package:repair_connect/models/customer_home_models.dart';
import 'package:repair_connect/theme/theme_data.dart';

class CustomerHomePage extends StatefulWidget {
  const CustomerHomePage({super.key});

  @override
  State<CustomerHomePage> createState() => _CustomerHomePageState();
}

class _CustomerHomePageState extends State<CustomerHomePage> {
  CustomerHomeData get _data => customerHomeDummyData;

  void _showPlaceholder(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Container(
            color: AppColors.surface,
            child: SafeArea(
              bottom: false,
              child: SizedBox(
                height: 64,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _data.location.label,
                          style: const TextStyle(
                            color: AppColors.navy,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Notifications',
                        onPressed: () =>
                            _showPlaceholder('You have no new notifications.'),
                        icon: const _HomeAssetIcon(asset: 'bell.svg', size: 22),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildGreeting(),
                  const SizedBox(height: 18),
                  _buildSearch(),
                  const SizedBox(height: 16),
                  _buildCategories(),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 48,
                    child: FilledButton(
                      onPressed: () => _showPlaceholder(
                        'Repair requests are not connected yet.',
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const _HomeAssetIcon(asset: 'plus.svg', size: 18),
                          const SizedBox(width: 8),
                          const Text(
                            'New repair request',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _sectionHeading('Active repair'),
                  const SizedBox(height: 12),
                  _buildActiveRepairCard(_data.activeRepair),
                  const SizedBox(height: 16),
                  _sectionHeading('Quotes ready to compare'),
                  const SizedBox(height: 12),
                  _buildQuoteCard(_data.quoteSummary),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGreeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _formatDate(_data.snapshotAt),
          style: const TextStyle(
            color: AppColors.secondaryText,
            fontSize: 12,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Namaste, ${_data.customer.fullName} 👋',
          style: const TextStyle(
            color: AppColors.navy,
            fontSize: 26,
            height: 1.15,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Let’s get your day working again.',
          style: TextStyle(
            color: AppColors.secondaryText,
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildSearch() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Find your repair expert',
          style: TextStyle(
            color: AppColors.fieldText,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 7),
        SizedBox(
          height: 46,
          child: TextField(
            textInputAction: TextInputAction.search,
            onSubmitted: (query) {
              final trimmedQuery = query.trim();
              if (trimmedQuery.isNotEmpty) {
                _showPlaceholder('Search for "$trimmedQuery" is coming soon.');
              }
            },
            style: const TextStyle(color: AppColors.fieldText, fontSize: 14),
            decoration: const InputDecoration(
              hintText: 'Search services or technicians',
              contentPadding: EdgeInsets.symmetric(horizontal: 9, vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategories() {
    return Row(
      children: [
        for (var index = 0; index < _data.categories.length; index++) ...[
          if (index > 0) const SizedBox(width: 8),
          Expanded(
            child: _CategoryButton(
              category: _data.categories[index],
              onTap: () => _showPlaceholder(
                '${_data.categories[index].label} search is coming soon.',
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildActiveRepairCard(ActiveRepair repair) {
    final completionTime = _formatTime(repair.estimatedCompletionAt);

    return _HomeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  repair.id,
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 12,
                  ),
                ),
              ),
              _StatusBadge(label: repair.status),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            repair.deviceName,
            style: const TextStyle(
              color: AppColors.fieldText,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${repair.issue} · ${repair.service}',
            style: const TextStyle(
              color: AppColors.secondaryText,
              fontSize: 13,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          _RepairProgress(repair: repair),
          const SizedBox(height: 12),
          _TechnicianRow(
            technician: repair.technician,
            subtitle: 'Repair underway · Ready by $completionTime',
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 48,
            child: OutlinedButton(
              onPressed: () => _showPlaceholder(
                'Repair ${repair.id} tracking is not connected yet.',
              ),
              child: const Text('Track repair'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuoteCard(QuoteSummary quote) {
    final technician = quote.technician;

    return _HomeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _StatusBadge(label: '${quote.receivedCount} quotes received'),
          const SizedBox(height: 10),
          Text(
            quote.deviceName,
            style: const TextStyle(
              color: AppColors.fieldText,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${quote.issue} · ${quote.requestId}',
            style: const TextStyle(
              color: AppColors.secondaryText,
              fontSize: 13,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          _TechnicianRow(
            technician: technician,
            subtitle:
                '${technician.offerDetails} · ${technician.warrantyDays}-day warranty',
            avatarColor: AppColors.quoteAvatar,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Best value',
                  style: TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 13,
                  ),
                ),
              ),
              Text(
                '${quote.currency} ${_formatAmount(quote.bestValueAmount)}',
                style: const TextStyle(
                  color: AppColors.fieldText,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${quote.additionalQuoteCount} more quotes from '
            '${quote.currency} ${_formatAmount(quote.nextQuoteAmount)}',
            style: const TextStyle(
              color: AppColors.secondaryText,
              fontSize: 12,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 48,
            child: OutlinedButton(
              onPressed: () => _showPlaceholder(
                'Quotes for ${quote.requestId} are not connected yet.',
              ),
              child: const Text('Compare phone quotes'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeading(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.fieldText,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.4,
      ),
    );
  }
}

class _CategoryButton extends StatelessWidget {
  const _CategoryButton({required this.category, required this.onTap});

  final RepairCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final asset = switch (category.iconKey) {
      'laptop' => 'laptop.svg',
      'smartphone' => 'smartphone.svg',
      'refrigerator' => 'refrigerator.svg',
      'electrical' => 'electrical.svg',
      _ => 'laptop.svg',
    };

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 54,
            decoration: BoxDecoration(
              color: AppColors.selectedSurface,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: _HomeAssetIcon(asset: asset, size: 22),
          ),
          const SizedBox(height: 8),
          Text(
            category.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.fieldText, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _HomeCard extends StatelessWidget {
  const _HomeCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: AppColors.quoteShadow,
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.selectedSurface,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          height: 1.5,
        ),
      ),
    );
  }
}

class _RepairProgress extends StatelessWidget {
  const _RepairProgress({required this.repair});

  final ActiveRepair repair;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var step = 1; step <= repair.totalSteps; step++) ...[
          if (step > 1) const SizedBox(width: 5),
          Expanded(
            child: Container(
              height: 5,
              decoration: BoxDecoration(
                color: step <= repair.currentStep
                    ? AppColors.primary
                    : AppColors.border,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _TechnicianRow extends StatelessWidget {
  const _TechnicianRow({
    required this.technician,
    required this.subtitle,
    this.avatarColor = AppColors.selectedSurface,
  });

  final RepairTechnician technician;
  final String subtitle;
  final Color avatarColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(color: avatarColor, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text(
            technician.initials,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                technician.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.fieldText,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        if (technician.verified) ...[
          const SizedBox(width: 8),
          const _HomeAssetIcon(asset: 'badge_check.svg', size: 20),
        ],
      ],
    );
  }
}

class _HomeAssetIcon extends StatelessWidget {
  const _HomeAssetIcon({required this.asset, required this.size});

  final String asset;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/icons/customer_home/$asset',
      width: size,
      height: size,
    );
  }
}

String _formatDate(DateTime date) {
  const weekdays = [
    'MONDAY',
    'TUESDAY',
    'WEDNESDAY',
    'THURSDAY',
    'FRIDAY',
    'SATURDAY',
    'SUNDAY',
  ];
  const months = [
    'JANUARY',
    'FEBRUARY',
    'MARCH',
    'APRIL',
    'MAY',
    'JUNE',
    'JULY',
    'AUGUST',
    'SEPTEMBER',
    'OCTOBER',
    'NOVEMBER',
    'DECEMBER',
  ];

  return '${weekdays[date.weekday - 1]}, ${date.day} '
      '${months[date.month - 1]} ${date.year}';
}

String _formatTime(DateTime time) {
  return '${time.hour.toString().padLeft(2, '0')}:'
      '${time.minute.toString().padLeft(2, '0')}';
}

String _formatAmount(int amount) {
  return amount.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => ',',
  );
}
