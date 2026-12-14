import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_surface_card.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../bloc/assistant_medications_bloc.dart';
import '../bloc/nutrition_bloc.dart';

class AssistantMedicationsPage extends StatelessWidget {
  final int initialTabIndex;

  const AssistantMedicationsPage({
    super.key,
    this.initialTabIndex = 0,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AssistantMedicationsBloc()
            ..add(const AssistantMedicationsLoadData()),
        ),
        BlocProvider(
          create: (_) => NutritionBloc()..add(const NutritionLoadData()),
        ),
      ],
      child: AssistantMedicationsView(initialTabIndex: initialTabIndex),
    );
  }
}

class AssistantMedicationsView extends StatefulWidget {
  final int initialTabIndex;

  const AssistantMedicationsView({
    super.key,
    this.initialTabIndex = 0,
  });

  @override
  State<AssistantMedicationsView> createState() =>
      _AssistantMedicationsViewState();
}

class _AssistantMedicationsViewState extends State<AssistantMedicationsView> {
  late int _activeTab;
  final TextEditingController _controller = TextEditingController();
  final ScrollController _chatScrollController = ScrollController();

  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      text:
          'أهلاً سارة 👋 أنا مساعد AssistiveCare الذكي. بعرف بيانات أحمد النهارده (المؤشرات الحيوية، الأدوية، وخطة التغذية والماء)، اسألني أي حاجة.',
      isAssistant: true,
    ),
  ];

  static const _suggestedQuestions = [
    'إزاي أهدّي أحمد وقت نوبة غضب؟',
    'نبض أحمد عالي، أعمل إيه؟',
    'إيه خطة التغذية والوجبات النهارده؟',
    'اقترح روتين نوم',
    'إيه ملخص يوم أحمد النهارده؟',
  ];

  @override
  void initState() {
    super.initState();
    _activeTab = widget.initialTabIndex;
  }

  @override
  void dispose() {
    _controller.dispose();
    _chatScrollController.dispose();
    super.dispose();
  }

  void _sendMessage(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return;

    final nutritionState = context.read<NutritionBloc>().state;
    final reply = _buildAssistantReply(text, nutritionState);

    setState(() {
      _messages.add(_ChatMessage(text: text, isAssistant: false));
      _messages.add(reply);
    });
    _controller.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_chatScrollController.hasClients) {
        _chatScrollController.animateTo(
          _chatScrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  bool _containsAny(String text, List<String> keywords) {
    for (final k in keywords) {
      if (text.contains(k)) return true;
    }
    return false;
  }

  _ChatMessage _buildAssistantReply(
    String query,
    NutritionState nutritionState,
  ) {
    final nutrition =
        nutritionState is NutritionLoaded ? nutritionState : null;

    if (_containsAny(query, ['ماء', 'مياه', 'شرب', 'عطش', 'سوائل'])) {
      final waterText = nutrition != null
          ? 'أحمد شرب حتى الآن ${nutrition.waterIntake} من ${nutrition.waterTarget} أكواب ماء اليوم.'
          : 'الهدف اليومي الموصى به 8 أكواب ماء موزعة على اليوم.';
      return _ChatMessage(
        text:
            '$waterText تقديم الماء في كوب مفضل بأوقات ثابتة يساعد على تقليل التوتر الحسي. يمكنك تسجيل كوب ماء جديد مباشرة من البطاقة أدناه:',
        isAssistant: true,
        embedType: _ChatEmbedType.nutritionCard,
      );
    }

    if (_containsAny(query, [
      'تغذية',
      'وجب',
      'فطار',
      'إفطار',
      'غداء',
      'عشاء',
      'سناك',
      'خفيفة',
      'أكل',
      'طعام',
      'سعرات',
      'بروتين',
      'ألياف',
      'كربوهيدرات',
      'دهون',
      'عناصر',
    ])) {
      final calText = nutrition != null
          ? 'استهلك أحمد ${nutrition.dailyCalories} من أصل ${nutrition.targetCalories} سعرة حرارية، وشرب ${nutrition.waterIntake}/${nutrition.waterTarget} أكواب ماء.'
          : 'خطة اليوم متوازنة بين البروتين والألياف وتجنب السكريات السريعة.';
      return _ChatMessage(
        text:
            '$calText يفضّل تقديم الأطعمة بقوام واضح ومنفصل في الطبق وتقليل السكريات قبل النوم بساعتين. يمكنك متابعة وتسجيل وجبات اليوم هنا:',
        isAssistant: true,
        embedType: _ChatEmbedType.nutritionCard,
      );
    }

    if (_containsAny(query, ['حساسية', 'جلوتين', 'كازين', 'سكر', 'انتقائ'])) {
      return const _ChatMessage(
        text:
            'للأطفال ذوي الحساسية الحسية في الأكل: قدّمي الصنف الجديد بكمية صغيرة بجانب طعام مألوف دون ضغط، وتجنبي الألوان الصناعية والسكريات المضافة قبل المساء. أي حمية خاصة (مثل الخالية من الجلوتين أو الكازين) يجب أن تكون تحت إشراف طبيب التغذية.',
        isAssistant: true,
      );
    }

    if (_containsAny(query, ['غضب', 'نوبة'])) {
      return const _ChatMessage(
        text:
            'يفضّل تقليل الضوضاء المحيطة فوراً والانتقال لمكان هادئ، ثم استخدام كارت التواصل «كفاية / وقف» مع تفعيل التهدئة التدريجية من إعدادات التهدئة.',
        isAssistant: true,
      );
    }

    if (_containsAny(query, ['نبض'])) {
      return const _ChatMessage(
        text:
            'النبض الحالي 96 ن/د مع ضوضاء 78 dB. راقبي المؤشرات لعدة دقائق، وساعدي أحمد على التنفس البطيء وشرب رشفات من الماء في مكان هادئ.',
        isAssistant: true,
      );
    }

    if (_containsAny(query, ['نوم'])) {
      return const _ChatMessage(
        text:
            'روتين نوم مقترح: وجبة عشاء خفيفة قبل النوم بساعتين (مثل السمك والبطاطس)، تقليل الإضاءة والشاشات قبل النوم بساعة، جرعة الميلاتونين الساعة 8:30 م، ثم تشغيل التسجيل الصوتي الهادئ لمدة 15 دقيقة.',
        isAssistant: true,
      );
    }

    if (_containsAny(query, ['ملخص'])) {
      final mealDone = nutrition != null
          ? nutrition.meals.where((m) => m.isEaten).length
          : 2;
      final mealTotal = nutrition != null ? nutrition.meals.length : 4;
      final calText = nutrition != null
          ? '${nutrition.dailyCalories}/${nutrition.targetCalories} سعرة'
          : '900/1800 سعرة';
      final waterText = nutrition != null
          ? '${nutrition.waterIntake}/${nutrition.waterTarget} أكواب'
          : '4/8 أكواب';
      return _ChatMessage(
        text:
            'ملخص اليوم: 5,420 خطوة، متوسط النبض 78 ن/د، التزام الأدوية 2/4، التغذية $mealDone/$mealTotal وجبات ($calText) والماء $waterText.',
        isAssistant: true,
        embedType: _ChatEmbedType.nutritionCard,
      );
    }

    return const _ChatMessage(
      text:
          'يمكنني مساعدتك في تهدئة أحمد، متابعة النبض، روتين النوم، الأدوية، أو خطة التغذية والماء اليومية. اسأليني في أي وقت!',
      isAssistant: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const AppTopBar(
            title: 'المساعد والأدوية',
            showBackButton: true,
            bellBadgeCount: 3,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: _buildTabSelector(),
          ),
          Expanded(
            child: _activeTab == 0
                ? _buildAssistantTab()
                : _buildMedicationsTab(),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNavBar(
        currentTab: AppNavTab.more,
        alertBadgeCount: 3,
      ),
    );
  }

  Widget _buildTabSelector() {
    const labels = ['المساعد', 'الأدوية'];
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.sageSurface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: List.generate(labels.length, (index) {
          final isSelected = _activeTab == index;
          return Expanded(
            child: InkWell(
              onTap: () => setState(() => _activeTab = index),
              borderRadius: BorderRadius.circular(10),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.surface : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: isSelected
                      ? const [
                          BoxShadow(
                            color: AppColors.cardShadow,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  labels[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: isSelected
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
                    fontWeight:
                        isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildAssistantTab() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Column(
        children: [
          _buildMedicalDisclaimer(),
          const SizedBox(height: 10),
          Expanded(
            child: AppSurfaceCard(
              borderRadius: 20,
              padding: const EdgeInsets.all(14),
              child: ListView.builder(
                controller: _chatScrollController,
                itemCount: _messages.length,
                itemBuilder: (context, index) =>
                    _buildMessageBubble(_messages[index]),
              ),
            ),
          ),
          const SizedBox(height: 12),
          _buildSuggestedQuestions(),
          const SizedBox(height: 12),
          _buildChatInput(),
        ],
      ),
    );
  }

  Widget _buildMedicalDisclaimer() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.amberSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEBD9B3)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.medical_information_outlined,
            color: AppColors.warning,
            size: 18,
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'تنبيه طبي: المساعد الذكي يقدم إرشادات مساعدة للرعاية والتغذية اليومية ولا يُعد بديلًا عن استشارة الطبيب المختص.',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textPrimary,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(_ChatMessage message) {
    final isAssistant = message.isAssistant;
    return Align(
      alignment: isAssistant
          ? AlignmentDirectional.centerStart
          : AlignmentDirectional.centerEnd,
      child: Column(
        crossAxisAlignment:
            isAssistant ? CrossAxisAlignment.start : CrossAxisAlignment.end,
        children: [
          Container(
            constraints: const BoxConstraints(maxWidth: 300),
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: isAssistant ? AppColors.surface : AppColors.primary,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: Radius.circular(isAssistant ? 16 : 4),
                bottomRight: Radius.circular(isAssistant ? 4 : 16),
              ),
              border: isAssistant
                  ? Border.all(color: AppColors.dividerLight)
                  : null,
              boxShadow: const [
                BoxShadow(
                  color: AppColors.cardShadow,
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              message.text,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.5,
                color: isAssistant ? AppColors.textPrimary : Colors.white,
              ),
            ),
          ),
          if (message.embedType == _ChatEmbedType.nutritionCard)
            _buildInlineNutritionCard(),
        ],
      ),
    );
  }

  Widget _buildInlineNutritionCard() {
    return BlocBuilder<NutritionBloc, NutritionState>(
      builder: (context, state) {
        if (state is! NutritionLoaded) {
          return const SizedBox.shrink();
        }
        return Container(
          constraints: const BoxConstraints(maxWidth: 315),
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.sageSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.sageBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Flexible(
                    child: Text(
                      'التغذية والسوائل اليوم',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  AppStatusBadge(
                    label: '${state.dailyCalories}/${state.targetCalories} kcal',
                    backgroundColor: AppColors.surface,
                    textColor: AppColors.primaryDark,
                    fontSize: 11,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: state.caloriesProgress.clamp(0.0, 1.0),
                  minHeight: 6,
                  backgroundColor: AppColors.surface,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.water_drop_outlined,
                      color: AppColors.secondary,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'الماء: ${state.waterIntake}/${state.waterTarget} أكواب',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        context
                            .read<NutritionBloc>()
                            .add(const NutritionAddWater());
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: AppColors.infoSoft,
                        foregroundColor: AppColors.secondary,
                        minimumSize: Size.zero,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        '+ كوب ماء',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: state.nutrients.map((n) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${n.name}: ${n.current}/${n.target}${n.unit}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 10),
              ...state.meals.map((meal) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          meal.isEaten
                              ? Icons.check_circle_rounded
                              : Icons.restaurant_outlined,
                          size: 17,
                          color: meal.isEaten
                              ? AppColors.mintText
                              : AppColors.warning,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${meal.name} • ${meal.time}',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: meal.isEaten
                                      ? AppColors.textSecondary
                                      : AppColors.textPrimary,
                                  decoration: meal.isEaten
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              Text(
                                meal.items.join('، '),
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (!meal.isEaten)
                          InkWell(
                            onTap: () {
                              context
                                  .read<NutritionBloc>()
                                  .add(NutritionMarkMealEaten(meal.id));
                            },
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'تم',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSuggestedQuestions() {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: _suggestedQuestions.map((question) {
          return InkWell(
            onTap: () => _sendMessage(question),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.divider),
              ),
              child: Text(
                question,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildChatInput() {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.divider),
            ),
            child: TextField(
              controller: _controller,
              onSubmitted: _sendMessage,
              decoration: const InputDecoration(
                hintText: 'اكتب سؤالك عن الرعاية أو التغذية...',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        InkWell(
          onTap: () => _sendMessage(_controller.text),
          borderRadius: BorderRadius.circular(14),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.send_rounded,
              color: Colors.white,
              size: 21,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMedicationsTab() {
    return BlocBuilder<AssistantMedicationsBloc, AssistantMedicationsState>(
      builder: (context, state) {
        if (state is AssistantMedicationsLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        } else if (state is AssistantMedicationsLoaded) {
          final medications = state.medications;
          final takenCount = medications.where((m) => m.isTaken).length;
          final totalCount = medications.length;

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            child: Column(
              children: [
                _buildCommitmentCard(takenCount, totalCount),
                const SizedBox(height: 14),
                ...medications.map(
                  (medication) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _buildMedicationCard(context, medication),
                  ),
                ),
                const SizedBox(height: 4),
                _buildAddMedicationButton(context),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildCommitmentCard(int taken, int total) {
    final progress = total == 0 ? 0.0 : taken / total;
    return AppSurfaceCard(
      borderRadius: 18,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Flexible(
                child: Text(
                  'جدول الأدوية اليوم',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              AppStatusBadge(
                label: '$taken/$total',
                backgroundColor: AppColors.mintSoft,
                textColor: AppColors.mintText,
                fontSize: 13,
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              backgroundColor: AppColors.sageSurface,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicationCard(BuildContext context, Medication medication) {
    final isTaken = medication.isTaken;
    final iconBg = isTaken ? AppColors.sageSurface : AppColors.amberSoft;
    final iconColor = isTaken ? AppColors.primary : AppColors.warning;

    return AppSurfaceCard(
      borderRadius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Row(
        children: [
          AppIconBadge(
            icon: Icons.medication_outlined,
            backgroundColor: iconBg,
            iconColor: iconColor,
            size: 44,
            iconSize: 21,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  medication.name,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${_formatDosage(medication)} • ${medication.time}',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (isTaken)
            Container(
              width: 38,
              height: 34,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.divider),
              ),
              child: const Icon(
                Icons.check_rounded,
                size: 18,
                color: AppColors.textPrimary,
              ),
            )
          else
            ElevatedButton(
              onPressed: () {
                context
                    .read<AssistantMedicationsBloc>()
                    .add(AssistantMedicationsMarkTaken(medication.id));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                minimumSize: const Size(54, 34),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'تم',
                style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
              ),
            ),
        ],
      ),
    );
  }

  String _formatDosage(Medication medication) {
    switch (medication.name) {
      case 'فيتامين د':
        return 'قرص واحد';
      case 'أوميجا 3':
        return 'كبسولة';
      case 'ميلاتونين':
        return '1 مجم';
      case 'شراب الحديد':
        return '5 مل';
      default:
        return medication.dosage;
    }
  }

  Widget _buildAddMedicationButton(BuildContext context) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('سيتم فتح نموذج إضافة دواء جديد'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.surfaceMuted.withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.divider),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_rounded, color: AppColors.textPrimary, size: 20),
            SizedBox(width: 6),
            Text(
              'إضافة دواء',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _ChatEmbedType { none, nutritionCard }

class _ChatMessage {
  final String text;
  final bool isAssistant;
  final _ChatEmbedType embedType;

  const _ChatMessage({
    required this.text,
    required this.isAssistant,
    this.embedType = _ChatEmbedType.none,
  });
}
