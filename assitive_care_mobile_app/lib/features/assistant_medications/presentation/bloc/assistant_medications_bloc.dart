import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'assistant_medications_event.dart';
part 'assistant_medications_state.dart';

// part 'nutrition_bloc.dart';
// part 'nutrition_event.dart';
// part 'nutrition_state.dart';

class AssistantMedicationsBloc extends Bloc<AssistantMedicationsEvent, AssistantMedicationsState> {
  AssistantMedicationsBloc() : super(AssistantMedicationsInitial()) {
    on<AssistantMedicationsLoadData>(_onLoadData);
    on<AssistantMedicationsMarkTaken>(_onMarkTaken);
  }

  Future<void> _onLoadData(
    AssistantMedicationsLoadData event,
    Emitter<AssistantMedicationsState> emit,
  ) async {
    emit(AssistantMedicationsLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(AssistantMedicationsLoaded(
      medications: [
        Medication(
          id: '1',
          name: 'فيتامين د',
          dosage: '1000 IU',
          time: '8:00 ص',
          isTaken: true,
        ),
        Medication(
          id: '2',
          name: 'أوميجا 3',
          dosage: '1000mg',
          time: '1:00 م',
          isTaken: true,
        ),
        Medication(
          id: '3',
          name: 'ميلاتونين',
          dosage: '5mg',
          time: '8:30 م',
          isTaken: false,
        ),
        Medication(
          id: '4',
          name: 'شراب الحديد',
          dosage: '10ml',
          time: '9:00 م',
          isTaken: false,
        ),
      ],
    ));
  }

  Future<void> _onMarkTaken(
    AssistantMedicationsMarkTaken event,
    Emitter<AssistantMedicationsState> emit,
  ) async {
    if (state is AssistantMedicationsLoaded) {
      final currentState = state as AssistantMedicationsLoaded;
      final updatedMedications = currentState.medications.map((m) {
        if (m.id == event.medicationId) {
          return m.copyWith(isTaken: true);
        }
        return m;
      }).toList();
      emit(currentState.copyWith(medications: updatedMedications));
    }
  }
}

class Medication {
  final String id;
  final String name;
  final String dosage;
  final String time;
  final bool isTaken;

  Medication({
    required this.id,
    required this.name,
    required this.dosage,
    required this.time,
    required this.isTaken,
  });

  Medication copyWith({
    String? id,
    String? name,
    String? dosage,
    String? time,
    bool? isTaken,
  }) {
    return Medication(
      id: id ?? this.id,
      name: name ?? this.name,
      dosage: dosage ?? this.dosage,
      time: time ?? this.time,
      isTaken: isTaken ?? this.isTaken,
    );
  }
}
