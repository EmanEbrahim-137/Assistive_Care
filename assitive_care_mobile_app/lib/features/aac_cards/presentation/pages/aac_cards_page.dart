import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_surface_card.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/offline_stale_banner.dart';
import '../bloc/aac_cards_bloc.dart';

class AacCardsPage extends StatelessWidget {
  const AacCardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AacCardsBloc()..add(const AacCardsLoadData()),
      child: const AacCardsView(),
    );
  }
}

class AacCardsView extends StatefulWidget {
  const AacCardsView({super.key});

  @override
  State<AacCardsView> createState() => _AacCardsViewState();
}

class _AacCardsViewState extends State<AacCardsView> {
  int _watchCursorIndex = 0;

  String _getEmoji(String iconName) {
    switch (iconName) {
      case 'water':
        return '💧';
      case 'bathroom':
        return '🚻';
      case 'stop':
        return '🛑';
      case 'noise':
        return '🎧';
      case 'food':
        return '🍎';
      case 'hug':
        return '🤗';
      case 'play':
        return '🎮';
      case 'pain':
        return '🤕';
      case 'tired':
        return '😴';
      case 'no':
        return '👎';
      case 'yes':
        return '👍';
      case 'home':
        return '🏠';
      default:
        return '💬';
    }
  }

  Future<void> _showAddCardDialog(BuildContext context) async {
    final controller = TextEditingController();
    final newText = await showDialog<String>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('إضافة كارت تواصل جديد'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'اكتب نص الكارت...'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogCtx, controller.text.trim()),
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (newText != null && newText.isNotEmpty && context.mounted) {
      context.read<AacCardsBloc>().add(AacCardsAddCard(text: newText));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const AppTopBar(
            title: AppStrings.aacCardsTitle,
            showBackButton: true,
            bellBadgeCount: 3,
          ),
          Expanded(
            child: BlocConsumer<AacCardsBloc, AacCardsState>(
              listener: (context, state) {
                if (state is AacCardsLoaded && state.syncSuccess) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'تمت مزامنة ${state.selectedCards.length} كروت مع CareWatch v2 بنجاح',
                      ),
                      backgroundColor: AppColors.primary,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state is AacCardsLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                } else if (state is AacCardsLoaded) {
                  return _buildAacCardsContent(context, state);
                } else if (state is AacCardsError) {
                  return Center(
                    child: Text(
                      state.message,
                      style: const TextStyle(color: AppColors.error),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNavBar(
        currentTab: AppNavTab.home,
        alertBadgeCount: 3,
      ),
    );
  }

  Widget _buildAacCardsContent(BuildContext context, AacCardsLoaded state) {
    final selectedCards = state.selectedCards;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        children: [
          OfflineStaleBanner(
            isOffline: state.isOffline,
            isStale: state.isStale,
            lastUpdated: state.lastUpdated,
            onRetry: () =>
                context.read<AacCardsBloc>().add(const AacCardsLoadData()),
          ),
          AppSurfaceCard(
            borderRadius: 20,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'مكتبة الكروت',
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    AppStatusBadge(
                      label: '${state.selectedCardIds.length}/4 مختار',
                      backgroundColor: AppColors.mintSoft,
                      textColor: AppColors.mintText,
                      fontSize: 12,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.94,
                  ),
                  itemCount: state.cards.length,
                  itemBuilder: (context, index) =>
                      _buildAacTile(context, state, state.cards[index]),
                ),
                const SizedBox(height: 14),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: OutlinedButton.icon(
                    onPressed: () => _showAddCardDialog(context),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('كارت جديد'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.textPrimary,
                      side: const BorderSide(color: AppColors.divider),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildWatchPreviewCard(selectedCards),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: state.isSyncing
                  ? null
                  : () {
                      context.read<AacCardsBloc>().add(
                        const AacCardsSyncToWatch(),
                      );
                    },
              icon: state.isSyncing
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.watch_outlined, size: 19),
              label: const Text('مزامنة مع الساعة'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAacTile(
    BuildContext context,
    AacCardsLoaded state,
    AacCardModel card,
  ) {
    final selectionIndex = state.selectedCardIds.indexOf(card.id);
    final isSelected = selectionIndex != -1;

    return InkWell(
      onTap: () {
        if (!isSelected && state.selectedCardIds.length >= 4) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('يمكن اختيار 4 كروت كحد أقصى لشاشة الساعة'),
              behavior: SnackBarBehavior.floating,
            ),
          );
          return;
        }
        context.read<AacCardsBloc>().add(AacCardsToggleSelection(card.id));
      },
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.infoSoft : AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.secondary : AppColors.divider,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _getEmoji(card.iconName),
                      style: const TextStyle(fontSize: 28),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      card.text,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (isSelected)
              PositionedDirectional(
                top: 6,
                end: 6,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: AppColors.secondary,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '${selectionIndex + 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildWatchPreviewCard(List<AacCardModel> selectedCards) {
    final hasCards = selectedCards.isNotEmpty;
    final activeIndex = hasCards
        ? _watchCursorIndex.clamp(0, selectedCards.length - 1)
        : 0;
    final activeCard = hasCards ? selectedCards[activeIndex] : null;

    return AppSurfaceCard(
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            'معاينة شاشة الساعة',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            hasCards
                ? 'OLED 128×64 • الكارت الحالي ${activeIndex + 1}/${selectedCards.length}'
                : 'OLED 128×64 • غير لمسية',
            style: const TextStyle(
              fontSize: 12.5,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF101514),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF2B3431), width: 2),
            ),
            child: activeCard == null
                ? const SizedBox(
                    height: 86,
                    child: Center(
                      child: Text(
                        'اختر كروتاً لعرضها على الساعة',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ),
                  )
                : Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'الكارت الحالي ${activeIndex + 1}/${selectedCards.length}',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                            ),
                          ),
                          const Text(
                            'AAC',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _getEmoji(activeCard.iconName),
                        style: const TextStyle(fontSize: 30),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        activeCard.text,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: hasCards
                      ? () {
                          setState(() {
                            _watchCursorIndex =
                                (activeIndex - 1 + selectedCards.length) %
                                selectedCards.length;
                          });
                        }
                      : null,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('زر 1'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: activeCard != null
                      ? () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'تم إرسال كارت «${activeCard.text}» لولي الأمر',
                              ),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('زر 2 ✓'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: hasCards
                      ? () {
                          setState(() {
                            _watchCursorIndex =
                                (activeIndex + 1) % selectedCards.length;
                          });
                        }
                      : null,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('زر 3'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
