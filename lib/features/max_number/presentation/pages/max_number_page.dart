import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:max_number_app/features/max_number/presentation/cubit/max_number_cubit.dart';
import 'package:max_number_app/features/max_number/presentation/widgets/number_input_widget.dart';

// La página es un StatelessWidget ya que la gestión de estado la maneja el Cubit
class MaxNumberPage extends StatelessWidget {
  const MaxNumberPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtenemos una instancia del Cubit para llamar a sus métodos
    final cubit = context.read<MaxNumberCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mayor de 3 Números'),
        centerTitle: true,
      ),
      // BlocBuilder escucha los cambios de estado (MaxNumberState) y reconstruye solo su subárbol.
      body: BlocBuilder<MaxNumberCubit, MaxNumberState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Widgets modulares de entrada reutilizando NumberInputWidget
                  NumberInputWidget(label: 'Número A', id: 'A', cubit: cubit),
                  NumberInputWidget(label: 'Número B', id: 'B', cubit: cubit),
                  NumberInputWidget(label: 'Número C', id: 'C', cubit: cubit),

                  const SizedBox(height: 30),

                  // Botón para ejecutar el cálculo
                  ElevatedButton(
                    onPressed: cubit.calculateMax,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Calcular Número Mayor', style: TextStyle(fontSize: 18)),
                  ),

                  const SizedBox(height: 40),
                  
                  // Contenedor para mostrar el resultado (actualizado por el BlocBuilder)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      // Usamos un color del esquema de Material 3 basado en el primaryColor
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Resultado:',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          // Muestra el resultado o un mensaje de error/inicial
                          state.max != null 
                              ? 'El número mayor es: ${state.max}'
                              : (state.error != null ? 'Error: ${state.error}' : 'Ingrese 3 números y presione Calcular.'),
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
