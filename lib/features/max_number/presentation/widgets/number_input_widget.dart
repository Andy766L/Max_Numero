import 'package:flutter/material.dart';
import 'package:max_number_app/features/max_number/presentation/cubit/max_number_cubit.dart';

// Widget modular para la entrada de un número
// Implementado como StatelessWidget para mantener la presentación separada de la lógica de estado.
class NumberInputWidget extends StatelessWidget {
  final String label;
  final String id; // Identificador ('A', 'B', 'C') para saber qué número actualizar
  final MaxNumberCubit cubit; // Referencia al Cubit para llamar a la función de actualización

  const NumberInputWidget({
    super.key,
    required this.label,
    required this.id,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        // Configuración para permitir solo números en el teclado
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          hintText: 'Ingrese número $id',
        ),
        // Se llama cada vez que el valor del campo cambia
        onChanged: (value) {
          // Usamos int.tryParse para asegurar que sea un entero (0 si no es un valor válido)
          final number = int.tryParse(value) ?? 0;
          // Llama al método del Cubit para actualizar el estado
          cubit.updateNumber(id, number);
        },
      ),
    );
  }
}
