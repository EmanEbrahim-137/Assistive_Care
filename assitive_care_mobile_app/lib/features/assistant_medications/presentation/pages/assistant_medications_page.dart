import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/app_router.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../bloc/assistant_medications_bloc.dart';
import '../bloc/nutrition_bloc.dart';
import 'nutrition_page.dart';

class AssistantMedicationsPage extends StatelessWidget {
  const AssistantMedicationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AssistantMedicationsBloc()..add(const AssistantMedicationsLoadData())),
        BlocProvider(create: (_) => NutritionBloc()..add(const NutritionLoadData())),
      ],
      child: const AssistantMedicationsView(),
    );
  }
}

class AssistantMedicationsView extends StatelessWidget {
  const AssistantMedicationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: const Text(
          'المساعد والأدوية',
          style: TextStyle(color: AppColors.textPrimary),
        ),
      ),
      body: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                children: [
                  _buildAssistantView(),
                  _buildMedicationsView(),
                  _buildNutritionView(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(context),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: AppColors.surface,
      child: const TabBar(
        indicatorColor: AppColors.primary,
        labelColor: AppColors.primary,
        unselectedLabelColor: AppColors.textSecondary,
        tabs: [
          Tab(text: 'المساعد'),
          Tab(text: 'الأدوية'),
          Tab(text: 'التغذية'),
        ],
      ),
    );
  }

  Widget _buildAssistantView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildChatHeader(),
          const SizedBox(height: 16),
          _buildChatMessages(),
          const SizedBox(height: 16),
          _buildSuggestedQuestions(),
          const SizedBox(height: 16),
          _buildChatInput(),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildChatHeader() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.primary,
              child: Icon(Icons.smart_toy, color: Colors.white),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'المساعد الذكي',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    'أعرف بيانات أحمد لليوم',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatMessages() {
    return Column(
      children: [
        _buildMessage('مرحباً سارة! أنا المساعد الذكي من AssistiveCare. أعرف بيانات أحمد لليوم، اسألني أي شيء!', true),
      ],
    );
  }

  Widget _buildMessage(String text, bool isAssistant) {
    return Align(
      alignment: isAssistant ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isAssistant ? AppColors.surface : AppColors.primary,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isAssistant ? AppColors.textPrimary : Colors.white,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildSuggestedQuestions() {
    final questions = [
      'كيف أهدئ أحمد أثناء نوبة الغضب؟',
      'نبض أحمد مرتفع، ماذا أفعل؟',
      'اقترح روتين نوم',
      'ما هو ملخص يوم أحمد اليوم؟',
      'أوصِ بكتاب',
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: questions.map((question) {
        return Chip(
          label: Text(
            question,
            style: const TextStyle(fontSize: 12),
          ),
          backgroundColor: AppColors.background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: AppColors.divider),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildChatInput() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'اكتب سؤالك هنا...',
                  border: InputBorder.none,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.send, color: AppColors.primary),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMedicationsView() {
    return BlocBuilder<AssistantMedicationsBloc, AssistantMedicationsState>(
      builder: (context, state) {
        if (state is AssistantMedicationsLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is AssistantMedicationsLoaded) {
          final medications = state.medications;
          final takenCount = medications.where((m) => m.isTaken).length;
          final totalCount = medications.length;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildCommitmentCard(takenCount, totalCount),
                const SizedBox(height: 16),
                ...medications.map((medication) => _buildMedicationCard(context, medication)),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    // TODO: Add medication
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('إضافة دواء'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                  ),
                ),
                const SizedBox(height: 80),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildCommitmentCard(int taken, int total) {
    final progress = taken / total;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'الالتزام اليوم',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  '$taken/$total',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: AppColors.divider,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMedicationCard(BuildContext context, dynamic medication) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: medication.isTaken ? AppColors.success.withOpacity(0.1) : AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            medication.isTaken ? Icons.check_circle : Icons.medication,
            color: medication.isTaken ? AppColors.success : AppColors.primary,
          ),
        ),
        title: Text(
          medication.name,
          style: TextStyle(
            decoration: medication.isTaken ? TextDecoration.lineThrough : null,
            color: medication.isTaken ? AppColors.textSecondary : AppColors.textPrimary,
          ),
        ),
        subtitle: Text('${medication.dosage} - ${medication.time}'),
        trailing: medication.isTaken
            ? null
            : ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  context.read<AssistantMedicationsBloc>().add(
                        AssistantMedicationsMarkTaken(medication.id),
                      );
                },
                child: const Text('تم'),
              ),
      ),
    );
  }

  Widget _buildNutritionView() {
    return const NutritionPage();
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return const AppBottomNavBar(
      currentTab: AppNavTab.monitoring,
      alertBadgeCount: 3,
    );
  }
}
