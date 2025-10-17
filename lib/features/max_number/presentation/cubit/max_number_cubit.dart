import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
// Importamos el UseCase de la capa de Dominio (la única dependencia permitida)
import 'package:max_number_app/features/max_number/domain/usecases/get_max_number_usecase.dart'; 

// ----------------------------------------------------
// STATE DEFINITION (Definición del estado inmutable)
// ----------------------------------------------------
@immutable
class MaxNumberState {
  final int numberA;
  final int numberB;
  final int numberC;
  final int? max; // El resultado (puede ser nulo antes del cálculo)
  final String? error; // Mensajes de error

  const MaxNumberState({
    required this.numberA,
    required this.numberB,
    required this.numberC,
    this.max,
    this.error,
  });

  // Método copyWith para crear un nuevo estado inmutable con cambios específicos
  MaxNumberState copyWith({
    int? numberA,
    int? numberB,
    int? numberC,
    int? max,
    String? error,
  }) {
    return MaxNumberState(
      numberA: numberA ?? this.numberA,
      numberB: numberB ?? this.numberB,
      numberC: numberC ?? this.numberC,
      max: max, 
      error: error,
    );
  }
}


// ----------------------------------------------------
// CUBIT IMPLEMENTATION (Lógica de gestión de estado)
// ----------------------------------------------------
class MaxNumberCubit extends Cubit<MaxNumberState> {
  // Referencia al UseCase inyectado
  final GetMaxNumberUseCase _getMaxNumberUseCase;

  MaxNumberCubit({required GetMaxNumberUseCase getMaxNumberUseCase})
      : _getMaxNumberUseCase = getMaxNumberUseCase,
        // Estado inicial de la aplicación
        super(const MaxNumberState(
          numberA: 0, 
          numberB: 0, 
          numberC: 0, 
          max: null, 
          error: null
        ));

  /// Actualiza uno de los números (A, B o C) en el estado.
  void updateNumber(String id, int value) {
    MaxNumberState newState = state;
    switch (id) {
      case 'A':
        newState = state.copyWith(numberA: value);
        break;
      case 'B':
        newState = state.copyWith(numberB: value);
        break;
      case 'C':
        newState = state.copyWith(numberC: value);
        break;
      default:
        return;
    }
    // Limpiamos el resultado anterior al cambiar un valor, forzando un nuevo cálculo
    emit(newState.copyWith(max: null, error: null));
  }

  /// Llama al UseCase para calcular el número mayor y actualiza el estado.
  void calculateMax() {
    try {
      // 1. Invoca la lógica de negocio (UseCase) con los datos del estado actual.
      final maxResult = _getMaxNumberUseCase.execute(
        state.numberA,
        state.numberB,
        state.numberC,
      );
      // 2. Emite el nuevo estado con el resultado.
      emit(state.copyWith(max: maxResult, error: null));
    } catch (e) {
      // Manejo de errores básico
      emit(state.copyWith(error: 'An unexpected error occurred during calculation.'));
    }
  }
}
