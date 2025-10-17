import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:max_number_app/core/theme/theme_config.dart';
// Importamos el UseCase para inyectarlo en el Cubit
import 'package:max_number_app/features/max_number/domain/usecases/get_max_number_usecase.dart';
import 'package:max_number_app/features/max_number/presentation/cubit/max_number_cubit.dart';
import 'package:max_number_app/features/max_number/presentation/pages/max_number_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Instanciamos la dependencia de Dominio (UseCase).
    // Esto se hace aquí, fuera del Cubit, siguiendo el principio de Inversión de Dependencias.
    final getMaxNumberUseCase = GetMaxNumberUseCase();

    // 2. Usamos AppTheme.setup para aplicar el tema y ocultar el debug banner
    return AppTheme.setup(
      // 3. Usamos BlocProvider para inyectar el Cubit en el árbol de widgets.
      child: BlocProvider(
        // Le pasamos el UseCase al Cubit (Inyección de Dependencias manual)
        create: (context) => MaxNumberCubit(getMaxNumberUseCase: getMaxNumberUseCase),
        // La MaxNumberPage y sus hijos ahora pueden acceder al MaxNumberCubit.
        child: const MaxNumberPage(),
      ),
    );
  }
}
