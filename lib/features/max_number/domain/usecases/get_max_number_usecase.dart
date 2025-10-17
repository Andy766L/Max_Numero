// El UseCase contiene la lógica de negocio pura.
// Su única responsabilidad es ejecutar la regla central.
class GetMaxNumberUseCase {
  
  /// Ejecuta la lógica para encontrar el mayor de tres números enteros.
  /// 
  /// Args:
  ///   a (int): Primer número.
  ///   b (int): Segundo número.
  ///   c (int): Tercer número.
  ///
  /// Returns:
  ///   int: El número con el mayor valor.
  int execute(int a, int b, int c) {
    // Primero, encontramos el mayor entre a y b.
    int maxAB = a > b ? a : b;
    
    // Luego, comparamos el resultado anterior con c para obtener el máximo final.
    return maxAB > c ? maxAB : c;
  }
}
