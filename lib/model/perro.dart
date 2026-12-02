// Modelo ==> datos y reglas de negocio; NO importa nada de la interfaz
class Perro {
  // static const ==> constante de clase (como static final en Java)
  static const int factorHumano = 7;

  // final ==> no cambia una vez creado el objeto
  final int edad;

  // constructor abreviado ==> asigna el parámetro al atributo (this.edad = edad)
  Perro(this.edad);

  // getter ==> se usa como un atributo: perro.edadHumana (sin paréntesis)
  int get edadHumana => edad * factorHumano;

  // regla de negocio ==> ¿es válida esta edad?
  static bool esEdadValida(int edad) => edad > 0;
}
