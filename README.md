# 🐶 EdadCanina · Flutter paso a paso

App didáctica para el módulo **Programación Multimedia y Dispositivos Móviles (PMDM)** de 2.º DAM.
Calcula la edad "humana" de un perro (edad × 7) y se construye **paso a paso**, desde una app vacía hasta una arquitectura **MVC** con tests.

Es la versión Flutter de *EdadCanina / EdadCaninaMVC* (Java + XML).

## 🧰 Paso 0 · Preparación previa (Android Studio + Flutter)

Hazlo **una sola vez** antes del `paso-1`. Las instrucciones son para **Windows**; en macOS y Linux los pasos son equivalentes (cambian las rutas y el `PATH`).
Fuente: documentación oficial de Flutter ([instalación manual](https://docs.flutter.dev/install/manual) y [configuración de Android](https://docs.flutter.dev/platform-integration/android/setup)).

### 1 · Requisitos

| Necesitas | Detalle |
|---|---|
| **Git para Windows** | <https://git-scm.com/downloads/win>. Flutter lo necesita, y tú también para moverte entre los tags. |
| **Flutter SDK** (canal *stable*) | Versión reciente: este proyecto exige **Dart ≥ 3.14** (`sdk: ^3.14.0` en `pubspec.yaml`). El SDK de Dart viene **incluido** en Flutter. |
| **Android Studio** (última estable) | Con los plugins **Flutter** y **Dart**. Trae su propio JDK, así que **no hace falta instalar Java aparte** (el proyecto compila con Java 17). |
| **Android SDK** | API Level **36** y las *SDK Tools* que se indican abajo. |
| **Emulador (AVD) o móvil físico** | El emulador necesita la **virtualización activada** en la BIOS (Intel VT-x / AMD-V). |
| **Espacio y RAM** | Calcula varios GB para el SDK, las imágenes del emulador y Gradle. Con 8 GB de RAM va justo; mejor 16 GB. |

### 2 · Instalar el SDK de Flutter

1. Descarga el `.zip` **stable** para Windows desde el [archivo del SDK](https://docs.flutter.dev/install/archive).
2. Descomprímelo en **`%USERPROFILE%\develop`** (es decir, `C:\Users\<tu_usuario>\develop\flutter`).
   ⚠️ **Nunca** en una ruta con **espacios** o caracteres especiales (`Mis documentos`, `Programación`…) ni en una que pida permisos de administrador (`C:\Program Files`).
   ```powershell
   Expand-Archive -Path "$env:USERPROFILE\Downloads\flutter_windows_X.Y.Z-stable.zip" -DestinationPath "$env:USERPROFILE\develop"
   ```
3. Añade Flutter al **`PATH`**: tecla **Windows** › busca *"variables de entorno"* › **Editar las variables de entorno de esta cuenta** › variable **`Path`** › **Nuevo**:
   ```
   %USERPROFILE%\develop\flutter\bin
   ```
   Súbela arriba del todo con **Subir** y acepta.
4. **Cierra y vuelve a abrir** todas las terminales y Android Studio (si no, no ven el nuevo `PATH`) y comprueba:
   ```powershell
   flutter --version
   dart --version
   ```

### 3 · Configurar Android Studio

1. **Plugins:** *File › Settings › Plugins › Marketplace* (o *Plugins* en la pantalla de bienvenida) › busca **Flutter** › *Install*. Instala también **Dart** (lo propone solo). Reinicia el IDE.
2. **SDK de Android:** *Tools › SDK Manager* (o *More Actions › SDK Manager*):
   - Pestaña **SDK Platforms**: marca la primera entrada con **API Level 36**.
   - Pestaña **SDK Tools**: marca **Android SDK Build-Tools**, **Android SDK Command-line Tools**, **Android Emulator**, **Android SDK Platform-Tools**, **CMake** y **NDK (Side by side)**.
   - *Apply* › *OK*.
3. **Ruta del SDK de Flutter:** *File › Settings › Languages & Frameworks › Flutter* › **Flutter SDK path** = `C:\Users\<tu_usuario>\develop\flutter`.
4. **Licencias de Android** (en una terminal):
   ```powershell
   flutter doctor --android-licenses
   ```
   Responde `y` a todo hasta ver `All SDK package licenses accepted.`
5. **Diagnóstico:**
   ```powershell
   flutter doctor
   ```
   Deben salir en verde ✓ **Flutter**, **Android toolchain** y **Android Studio**. Los avisos de *Chrome*, *Visual Studio* o *Windows* no afectan a este proyecto.

### 4 · Crear el emulador (AVD)

1. *Tools › Device Manager* › **＋ Create Virtual Device**.
2. *Phone* › elige un modelo **Pixel** › *Next*.
3. Imagen de sistema **x86_64** con **API 36** (descárgala si hace falta) › *Next*.
4. En *Additional settings › Emulated Performance*, **Graphics acceleration** = una opción con **Hardware**.
5. *Finish* y arráncalo con ▶. Comprueba que Flutter lo ve:
   ```powershell
   flutter devices
   ```
   Debe aparecer un dispositivo con plataforma **android**.

> 📱 **Móvil físico (opcional):** activa las *Opciones de desarrollador* y la **Depuración USB**, conéctalo y acepta la huella del PC. En Windows puede hacer falta el driver USB del fabricante.

### 5 · Preparar **este** proyecto

1. **Clonar:** en Android Studio, *File › New › Project from Version Control* › URL `https://github.com/juanGMedac/edad_canina_flutter.git`. O por terminal:
   ```powershell
   cd $env:USERPROFILE\AndroidStudioProjects
   git clone https://github.com/juanGMedac/edad_canina_flutter.git
   ```
   y después *File › Open* sobre la carpeta `edad_canina_flutter`.
2. **Dependencias:** cuando el IDE muestre el aviso *"Pub get has not been run"*, pulsa **Get dependencies**, o en la terminal del IDE:
   ```powershell
   flutter pub get
   ```
   Descarga, entre otros, **`material_ui`**, el paquete de widgets Material que usa el proyecto (ver paso 1).
3. **Configuración de ejecución:** en la barra superior elige el emulador y la configuración **`main.dart`** (⚠️ **no** `edad_canina_flutter_android`).
4. **Primera ejecución:** ▶ Run. La primera compilación descarga **Gradle** y tarda varios minutos. Es normal; las siguientes son rápidas.
5. **Comprobación final:**
   ```powershell
   flutter analyze   # debe decir: No issues found!
   flutter test      # debe decir: All tests passed!
   ```
   Si ambos pasan, tu entorno está listo. Vuelve al paso que quieras con `git checkout paso-N` (ver *Cómo usar este repositorio*).

### ⚠️ Problemas frecuentes al preparar el entorno

| Síntoma | Solución |
|---|---|
| `flutter` no se reconoce como comando | El `PATH` no está bien o no has reabierto la terminal/IDE. Revisa el paso 2.3. |
| Falta `flutter.bat` en `bin` tras descomprimir | El antivirus lo ha puesto en cuarentena. Marca la carpeta del SDK como de confianza y descomprime de nuevo. |
| `flutter doctor`: *Android license status unknown* | Ejecuta `flutter doctor --android-licenses`. |
| `flutter doctor`: *cmdline-tools component is missing* | Instala **Android SDK Command-line Tools** en el SDK Manager. |
| Android Studio no ofrece *New Flutter Project* ni reconoce `.dart` | Falta el plugin **Flutter**, o no está configurada la ruta del SDK (paso 3.3). |
| `The current Dart SDK version is X… requires SDK version ^3.14.0` | Tu Flutter es antiguo. Actualízalo con `flutter upgrade`. |
| El emulador no arranca o va muy lento | Activa la virtualización en la BIOS y usa una imagen **x86_64** con aceleración por **Hardware**. |
| Errores raros de Gradle en la primera compilación | Comprueba la conexión, espera a que termine la descarga y prueba `flutter clean` y luego `flutter pub get`. |

---

## Cómo usar este repositorio

Cada paso es un **commit etiquetado** (`paso-1`, `paso-2`, …). Este README es **acumulativo**: cada paso añade su sección.

- **En GitHub:** desplegable de ramas › pestaña **Tags** › elige `paso-N`.
- **En local:**
  ```bash
  git clone https://github.com/juanGMedac/edad_canina_flutter.git
  cd edad_canina_flutter
  git checkout paso-N      # ver el proyecto tal como estaba en ese paso
  flutter pub get
  git checkout main        # volver al final
  ```
- **Ver qué cambió entre dos pasos:** `git diff paso-3 paso-4`
- **Solo el código de un archivo:** `git diff paso-3 paso-4 -- lib/main.dart`

> ¿Aún no tienes el entorno? Sigue antes el apartado **[Paso 0 · Preparación previa](#-paso-0--preparación-previa-android-studio--flutter)**.

## Índice de pasos

| Tag | Paso | Concepto clave |
|---|---|---|
| `paso-1` | Proyecto creado | Estructura de un proyecto Flutter, Hot Reload |
| `paso-2` | Limpieza: app vacía EdadCanina | `StatelessWidget`, `MaterialApp`, `Scaffold` |
| `paso-3` | Interfaz v1 | `TextField`, `ElevatedButton`, `Text`, `Column` |
| `paso-4` | Lógica del cálculo | `StatefulWidget`, `setState` |
| `paso-5` | Validación (v2) | `Form`, `validator`, *null safety* |
| `paso-6` | MVC: modelo | Clase `Perro`, getters, `static` |
| `paso-7` | MVC: controlador | Separar la lógica de la vista |
| `paso-8` | MVC: vista y `main` | Varios archivos e `import` entre ellos |
| `paso-9` | Tests | `flutter test`, tests unitarios y de widget |

---

## Paso 1 · Proyecto creado

### 🎯 Objetivo
Crear un proyecto Flutter vacío, ejecutarlo en el emulador y conocer su estructura.

### 🛠️ Qué se ha hecho
1. **Android Studio › New Flutter Project › Flutter**, con estos datos:
   - *Project name:* `edad_canina_flutter` (en Dart: **minúsculas y guiones bajos**)
   - *Organization:* `com.medac`, así que el identificador de la app es `com.medac.edad_canina_flutter`
   - *Platforms:* solo **Android**
2. Se ejecuta la app de ejemplo (un **contador**) con la configuración de ejecución **`main.dart`**.

> Equivalente por terminal: `flutter create --org com.medac --platforms android edad_canina_flutter`

### 📁 Estructura generada

| Carpeta / archivo | Para qué sirve | Equivalente en Android Java |
|---|---|---|
| `lib/main.dart` | **Todo nuestro código Dart** (de momento, un solo archivo) | `MainActivity.java` + `res/layout` |
| `pubspec.yaml` | Nombre, versión y **dependencias** del proyecto | `build.gradle` |
| `android/` | "Envoltorio" nativo que genera Flutter. **No lo tocamos.** | El proyecto Android entero |
| `test/` | Tests automáticos | `src/test` |
| `analysis_options.yaml` | Reglas del analizador de código (*lints*) | Lint de Android Studio |

### 💡 Conceptos
- En Flutter **todo es un widget**, y la interfaz se escribe **en código Dart, sin XML**.
- Los widgets de Material Design (`MaterialApp`, `Scaffold`, botones…) vienen del paquete **`material_ui`**, que aparece en `pubspec.yaml` como dependencia:
  ```dart
  import 'package:material_ui/material_ui.dart';
  ```
  ⚠️ En tutoriales antiguos verás `import 'package:flutter/material.dart';`. Ese `import` está **obsoleto** (sale tachado). Para migrar un proyecto antiguo: `dart fix --apply --code=migrate_design_widgets`.
- **Hot Reload (⚡ / Ctrl + S):** aplica los cambios en caliente **sin perder el estado**.
- **Hot Restart (🔄):** reinicia la app desde cero.

### ✅ Cómo probarlo
1. Elige el emulador y la configuración **`main.dart`** (⚠️ no `…_android`).
2. ▶ Run. Debe aparecer el contador, y el número sube al pulsar **+**.
3. Prueba el Hot Reload: cambia `Colors.deepPurple` por `Colors.brown` y guarda. El color cambia y **el contador se conserva**. *(Deshaz el cambio después.)*

### ⚠️ Errores frecuentes
- **"Please select Android SDK":** estás usando la configuración `…_android`. Cambia a **`main.dart`**.
- **`adb: failed to install … Broken pipe (32)` / "App failed to start":** el emulador se ha quedado colgado. **Device Manager › ⋮ › Cold Boot Now**, espera a la pantalla de inicio y vuelve a ejecutar.
- **El emulador "desaparece":** **View › Tool Windows › Running Devices** y luego *View Mode › Dock Pinned*.
- **La primera compilación tarda varios minutos** (Gradle). Es normal.

---

## Paso 2 · Limpieza: app vacía EdadCanina

### 🎯 Objetivo
Eliminar el contador de ejemplo y dejar el esqueleto de la app: tema, barra superior y un cuerpo provisional.

### 🛠️ Qué se ha hecho
- `lib/main.dart` **reescrito desde cero**:
  - `MyApp` → **`EdadCaninaApp`**: tema marrón (`Colors.brown`), título y sin la etiqueta DEBUG.
  - `MyHomePage` (con estado) → **`PantallaPrincipal`**, que de momento es un **`StatelessWidget`** con `Scaffold`, `AppBar` y un texto centrado.
- Eliminado `test/widget_test.dart`, que probaba el contador. Los tests vuelven en el paso 9.

### 💡 Conceptos

| Widget / palabra | Qué es | Equivalente en Android Java |
|---|---|---|
| `StatelessWidget` | Widget **sin estado**: se pinta y no cambia por sí solo | Un layout estático |
| `build()` | Método que **devuelve la interfaz** (el árbol de widgets) | El XML del layout |
| `MaterialApp` | Raíz de la app: tema, título y pantalla inicial (`home`) | `AndroidManifest` + `themes.xml` |
| `Scaffold` | Estructura de una pantalla: `appBar`, `body`… | El layout raíz de la `Activity` |
| `AppBar` | Barra superior con el título | `Toolbar` / `ActionBar` |
| `Center` | Centra a su hijo | `android:layout_gravity="center"` |
| `const` | El widget **no cambia nunca**; Flutter lo crea una vez y lo reutiliza | `static final` |
| `Theme.of(context)` | Lee el tema definido en `MaterialApp` | `?attr/colorPrimary` |

**Árbol de widgets de este paso:**
```
EdadCaninaApp
└── MaterialApp
    └── PantallaPrincipal
        └── Scaffold
            ├── AppBar → Text('EdadCanina')
            └── Center → Text('Aquí irá la calculadora 🐶')
```

### ✅ Cómo probarlo
▶ Run (o 🔄 Hot Restart). Debe aparecer la barra **EdadCanina** y el texto centrado, sin la etiqueta DEBUG.

### ⚠️ Errores frecuentes
- **Guardo y no cambia nada:** al cambiar la clase raíz (`MyApp` → `EdadCaninaApp`), el Hot Reload no basta. Usa **Hot Restart (🔄)**.
- **`test/widget_test.dart` en rojo:** sigue buscando `MyApp`. Bórralo.

---

## Paso 3 · Interfaz v1 (sin lógica)

### 🎯 Objetivo
Construir la interfaz de la calculadora (campo, botón y resultado) **sin lógica**, igual que se diseña el layout antes de programar la `Activity`.

### 🛠️ Qué se ha hecho
- En `PantallaPrincipal.build()`, el `Center` provisional se sustituye por:
  - `Padding` → `Column` con: `TextField` + `SizedBox` + `ElevatedButton` + `SizedBox` + `Text`.
- El botón tiene un `onPressed` **vacío**: se pulsa, pero no hace nada.
- `EdadCaninaApp` y `main()` **no cambian**.

### 💡 Conceptos: de XML a widgets

| Flutter | Android XML | Notas |
|---|---|---|
| `Column` | `LinearLayout` vertical | `Row` sería el horizontal |
| `crossAxisAlignment: stretch` | `layout_width="match_parent"` en los hijos | |
| `Padding` + `EdgeInsets.all(16)` | `android:padding="16dp"` | |
| `SizedBox(height: 16)` | `layout_marginTop="16dp"` | Un hueco "invisible" |
| `TextField` | `EditText` | |
| `keyboardType: TextInputType.number` | `android:inputType="number"` | |
| `InputDecoration(labelText: …)` | `android:hint` / `TextInputLayout` | |
| `ElevatedButton` + `onPressed` | `Button` + `android:onClick` | Con `onPressed: null`, el botón sale **deshabilitado** |
| `Text` + `style` | `TextView` + `textAppearance` | |

**Árbol de widgets de `PantallaPrincipal`:**
```
Scaffold
├── AppBar → Text('EdadCanina')
└── Padding
    └── Column
        ├── TextField
        ├── SizedBox
        ├── ElevatedButton → Text('Calcular')
        ├── SizedBox
        └── Text('El resultado aparecerá aquí')
```

💡 **Una propiedad `child` admite un solo widget y `children` admite una lista.** Así se va formando el árbol.

### ✅ Cómo probarlo
- Ctrl + S (**Hot Reload** basta: solo cambia `build()`).
- El campo muestra el teclado numérico y el botón se pulsa sin hacer nada.

### ⚠️ Errores frecuentes
- **"Invalid constant value" o subrayado rojo en `const`:** un widget `const` no puede contener nada que cambie. Por eso `ElevatedButton` **no** lleva `const` (su `onPressed` es una función) y `Text` con `Theme.of(context)` tampoco.
- **Paréntesis y comas:** termina cada widget con `,`. Así **Ctrl + Alt + L** (formatear) lo indenta bien y los errores se ven antes.

---

## Paso 4 · Lógica del cálculo (`StatefulWidget` + `setState`)

### 🎯 Objetivo
Que el botón lea la edad, calcule `edad × 7` y muestre el resultado. La pantalla necesita **estado** (un dato que cambia), así que pasa a ser `StatefulWidget`.

⚠️ **Todavía sin validación, a propósito:** con el campo vacío la app lanza un `FormatException`. Ese fallo motiva el paso 5.

### 🛠️ Qué se ha hecho
- `PantallaPrincipal` pasa de `StatelessWidget` a **`StatefulWidget`** + **`_PantallaPrincipalState`**.
  *(Atajo del IDE: Alt + Intro sobre `StatelessWidget` › **Convert to StatefulWidget**.)*
- Nuevos miembros en el `State`:
  - `_campoEdad`: un `TextEditingController` conectado al `TextField` con `controller:`.
  - `_resultado`: el texto que se muestra.
  - `_calcular()`: lee el texto, lo convierte con `int.parse`, multiplica por 7 y llama a **`setState`**.
  - `dispose()`: libera el controlador.
- El botón llama a `_calcular` y el `Text` muestra `_resultado`.

### 💡 Conceptos

| Flutter | Qué hace | Equivalente en Android Java |
|---|---|---|
| `StatefulWidget` + `State` | Widget con datos que cambian. El widget es "la ficha" y el `State`, "la memoria" | La `Activity` y sus atributos |
| `setState(() { … })` | Cambia datos **y repinta** la pantalla (vuelve a llamar a `build()`) | `textView.setText(...)` o `binding.set...()` |
| `TextEditingController` | Lee o escribe el contenido de un `TextField` | `editText.getText().toString()` |
| `int.parse(texto)` | Texto → entero. **Lanza `FormatException`** si no es un número | `Integer.parseInt()` → `NumberFormatException` |
| `'… $edadHumana …'` | Interpolación: mete una variable en un texto | `"…" + edadHumana + "…"` |
| `_nombre` | El guion bajo hace el miembro **privado** a su archivo | `private` |
| `dispose()` | Se ejecuta al destruir la pantalla | `onDestroy()` |

🔑 **Idea clave:** en Flutter **no se modifica la interfaz directamente**. Se cambia el **dato** con `setState` y Flutter **vuelve a pintar** la pantalla a partir de él (programación **declarativa**). En Java hacíamos lo contrario: `textView.setText(...)` (programación **imperativa**).

### ✅ Cómo probarlo
🔄 Hot Restart (al pasar de *Stateless* a *Stateful* conviene reiniciar).

| Entrada | Resultado |
|---|---|
| `3` | Tu perro tiene 21 años humanos |
| `10` | Tu perro tiene 70 años humanos |
| *(vacío)* o `abc` | ❌ `FormatException` en la consola. **Fallo esperado**: lo arreglamos en el paso 5 |

### ⚠️ Errores frecuentes
- **Pulso y no cambia el texto:** has cambiado `_resultado` **fuera** de `setState`. El dato cambia, pero Flutter no se entera y no repinta.
- **`onPressed: _calcular()` con paréntesis:** así se **ejecuta** el método al construir la pantalla, en vez de **pasárselo** al botón. Tiene que ir **sin paréntesis**.
- **El depurador se para en el `FormatException`:** pulsa **F9** (Resume) para continuar.

---

## Paso 5 · Validación (v2)

### 🎯 Objetivo
Que la app **no falle nunca** y muestre un mensaje de error **debajo del campo** (como `editText.setError(...)` en Java) cuando:
- el campo está vacío;
- lo escrito no es un número entero;
- la edad es menor o igual que 0.

### 🛠️ Qué se ha hecho
- La `Column` se envuelve en un **`Form`** con una **`GlobalKey<FormState>`** (`_formKey`).
- `TextField` → **`TextFormField`**, con `validator: _validarEdad`.
- Nuevo método **`_validarEdad(String? valor)`**: devuelve `null` si todo va bien o el texto del error si no.
- `_calcular()` llama primero a **`_formKey.currentState!.validate()`**. Si falla, borra el resultado y sale. Si no, calcula como antes.

### 💡 Conceptos

| Flutter / Dart | Qué hace | Equivalente en Java |
|---|---|---|
| `Form` + `TextFormField` | Formulario y campo que **saben validarse** | `EditText` + tu método de validación |
| `validator` | Función: `null` = correcto; un `String` = mensaje de error | `if (...) editText.setError("...")` |
| `GlobalKey<FormState>` | "Mando a distancia" del formulario: `validate()`, `reset()`… | Guardar una referencia a la vista |
| `String?`, `int?` | El **`?`** indica que puede ser `null` (*null safety*) | En Java cualquier objeto podía ser `null` sin avisar |
| `currentState!` | El **`!`** afirma "no es `null`" (si lo fuera, la app falla) | Usar un objeto sin comprobar `null` |
| `int.tryParse` | Convierte y devuelve **`null` si no puede**, sin excepción | `try { parseInt } catch (NumberFormatException e)` |
| `trim()` | Quita espacios al principio y al final | `trim()` |

🔑 **Idea clave:** con `tryParse` **evitamos** la excepción en vez de capturarla. El `parse` de `_calcular()` ya es seguro, porque solo se ejecuta si el `validator` ha dado el visto bueno.

### ✅ Cómo probarlo
Para escribir letras, usa el **teclado del PC** con el cursor en el campo.

| Entrada | Resultado esperado |
|---|---|
| *(vacío)* | Error: *Introduce la edad del perro* |
| `abc` | Error: *La edad debe ser un número entero* |
| `3.5` | Error: *La edad debe ser un número entero* |
| `0` | Error: *La edad debe ser mayor que 0* |
| `-2` | Error: *La edad debe ser mayor que 0* |
| `3` | *Tu perro tiene 21 años humanos* (y el error desaparece) |

✅ **Ya no aparece ningún `FormatException` en la consola.**

### ⚠️ Errores frecuentes
- **"The argument type … can't be assigned":** el `validator` debe recibir `String?` y devolver `String?`. Revisa los `?`.
- **No sale el error rojo:** el `TextField` tiene que ser **`TextFormField`** y estar **dentro** del `Form`.
- **`Null check operator used on a null value`:** el `Form` no tiene `key: _formKey`.

---

## Paso 6 · MVC: el modelo `Perro`

### 🎯 Objetivo
Empezar a separar responsabilidades (patrón **MVC**, como en *EdadCaninaMVC*). Primero sacamos los **datos y las reglas de negocio** a una clase **modelo**, que **no sabe nada de pantallas**.

### 🛠️ Qué se ha hecho
- **Nuevo archivo `lib/model/perro.dart`** con la clase `Perro`:
  - `factorHumano = 7` (constante de clase);
  - `edad` (atributo `final`);
  - `edadHumana` (*getter*: `edad × 7`);
  - `esEdadValida(int)` (regla de negocio: `edad > 0`).
- En `lib/main.dart`:
  - nuevo `import 'package:edad_canina_flutter/model/perro.dart';`
  - `_validarEdad` usa `Perro.esEdadValida(edad)` en vez de `edad <= 0`;
  - `_calcular` crea un `Perro` y usa `perro.edadHumana` en vez de `edad * 7`.

### 💡 Conceptos

| Dart | Qué es | Equivalente en Java |
|---|---|---|
| `static const int factorHumano = 7;` | Constante de clase | `public static final int FACTOR_HUMANO = 7;` |
| `final int edad;` | Atributo que no cambia tras crear el objeto | `private final int edad;` |
| `Perro(this.edad);` | Constructor abreviado | `public Perro(int edad) { this.edad = edad; }` |
| `int get edadHumana => …` | *Getter*: se usa **sin paréntesis** (`perro.edadHumana`) | `public int getEdadHumana() { … }` |
| `=>` | Función de **una sola expresión** | `{ return …; }` |
| `Perro(3)` | Crear un objeto (**`new` es opcional** en Dart) | `new Perro(3)` |
| `'${perro.edadHumana}'` | Interpolación de una **expresión**: llaves obligatorias | `"" + perro.getEdadHumana()` |
| `import 'package:edad_canina_flutter/…';` | Importar un archivo propio (`edad_canina_flutter` es el `name:` de `pubspec.yaml`) | `import com.medac.….Perro;` |

**Estructura:**
```
lib/
├── main.dart
└── model/
    └── perro.dart   ← NUEVO
```

🔑 **Idea clave:** `perro.dart` **no importa `material_ui`**. El modelo es Dart puro y se puede probar sin pantalla (lo haremos en el paso 9).

### ✅ Cómo probarlo
🔄 Hot Restart y repite las **6 pruebas del paso 5**: todo debe comportarse **exactamente igual**. Es una **refactorización**: cambia la organización del código, no el comportamiento.

### ⚠️ Errores frecuentes
- **"Target of URI doesn't exist":** el archivo no está en `lib/model/`, o el nombre del paquete del `import` no coincide con el `name:` de `pubspec.yaml`.
- **`perro.edadHumana()` con paréntesis:** es un *getter*, va **sin** paréntesis.

---

## Paso 7 · MVC: el controlador

### 🎯 Objetivo
Sacar de la pantalla la **lógica** (validar el texto y preparar el mensaje) a un **controlador**. La vista se queda solo con "pintar y avisar".

### 🛠️ Qué se ha hecho
- **Nuevo archivo `lib/controller/edad_canina_controller.dart`** con la clase `EdadCaninaController`:
  - `validarEdad(String? texto)`: la validación que antes era `_validarEdad` de la pantalla;
  - `calcular(String texto)`: crea el `Perro` y devuelve el texto *"Tu perro tiene … años humanos"*.
- En `lib/main.dart` (la pantalla):
  - el `import` del modelo se cambia por el del **controlador** (la vista ya no habla con el modelo);
  - nuevo atributo `_controller = EdadCaninaController()`;
  - **se elimina `_validarEdad`** y el `TextFormField` usa `validator: _controller.validarEdad`;
  - `_calcular()` solo valida el `Form` y hace `setState(() => _resultado = _controller.calcular(...))`.

### 💡 Conceptos

| Capa | Archivo | Responsabilidad | En *EdadCaninaMVC* (Java) |
|---|---|---|---|
| **Modelo** | `model/perro.dart` | Datos y reglas | `Perro.java` |
| **Controlador** | `controller/edad_canina_controller.dart` | Traduce texto ↔ modelo y prepara mensajes | El controlador |
| **Vista** | (de momento en `main.dart`) | Pinta widgets y delega | `MainActivity` + XML |

**Quién conoce a quién:**
```
Vista ──usa──▶ Controlador ──usa──▶ Modelo
(material_ui)   (Dart puro)          (Dart puro)
```

- `validator: _controller.validarEdad` pasa **el método** como valor (sin paréntesis). En Dart, las funciones son objetos.
- **Dos "controladores" distintos:** `_campoEdad` es un `TextEditingController` (de Flutter, para leer el campo) y `_controller` es **nuestro** controlador MVC. Mismo nombre, conceptos diferentes.

### ✅ Cómo probarlo
🔄 Hot Restart y repite las **6 pruebas del paso 5**: el comportamiento **no cambia**.

### ⚠️ Errores frecuentes
- **`validator: _controller.validarEdad()` con paréntesis:** lo ejecutaría una vez al construir la pantalla. Va **sin paréntesis**.
- **El controlador importa `material_ui`:** no hace falta. Si lo necesita, es que estamos metiendo interfaz donde no toca.

---

## Paso 8 · MVC: vista separada y `main` limpio

### 🎯 Objetivo
Completar el MVC: la **vista** se va a su propio archivo y `main.dart` queda **solo para arrancar** la app.

### 🛠️ Qué se ha hecho
- **Nuevo archivo `lib/view/pantalla_principal.dart`**: contiene `PantallaPrincipal` y `_PantallaPrincipalState` (movidas tal cual desde `main.dart`), con sus `import` (`material_ui` y el controlador).
- **`lib/main.dart` se reduce** a `main()` y `EdadCaninaApp`, e importa la vista:
  `import 'package:edad_canina_flutter/view/pantalla_principal.dart';`

**Estructura final (EdadCanina MVC):**
```
lib/
├── main.dart                              ← arranque y tema
├── model/
│   └── perro.dart                         ← MODELO
├── controller/
│   └── edad_canina_controller.dart        ← CONTROLADOR
└── view/
    └── pantalla_principal.dart            ← VISTA
```

### 💡 Conceptos
- **En Dart, la unidad de privacidad es el archivo**, no la clase: `_PantallaPrincipalState` es privada de `pantalla_principal.dart`. Por eso se mueve **junto con** `PantallaPrincipal`.
- **Cada archivo importa solo lo que usa:**

| Archivo | Importa |
|---|---|
| `main.dart` | `material_ui` + la vista |
| `view/pantalla_principal.dart` | `material_ui` + el controlador |
| `controller/edad_canina_controller.dart` | el modelo |
| `model/perro.dart` | nada |

- **Comparación con Java:** en *EdadCaninaMVC*, la vista eran **dos piezas** (`MainActivity.java` + `activity_main.xml`). En Flutter es **una sola**, porque la interfaz es código.

### ✅ Cómo probarlo
🔄 Hot Restart y las **6 pruebas del paso 5**: todo igual. Además, el panel **Dart Analysis** no debe mostrar errores.

### ⚠️ Errores frecuentes
- **"The function 'PantallaPrincipal' isn't defined"** en `main.dart`: falta el `import` de la vista.
- **"Undefined class 'EdadCaninaController'"** en la vista: el `import` del controlador se ha quedado en `main.dart` en vez de moverse.
- **Atajo útil:** con el cursor sobre la clase, **F6 (Move)** la lleva a otro archivo y corrige los `import`.

---

## Paso 9 · Tests

### 🎯 Objetivo
Comprobar **automáticamente** que la app funciona. Gracias al MVC, el modelo y el controlador se prueban **sin emulador ni pantalla**.

### 🛠️ Qué se ha hecho
- **`test/model/perro_test.dart`**: tests unitarios de `Perro` (`edadHumana`, `esEdadValida`).
- **`test/controller/edad_canina_controller_test.dart`**: tests unitarios de `validarEdad` (vacío, `null`, `abc`, `3.5`, `0`, `-2`, válidos) y de `calcular`.
- **`test/widget_test.dart`**: test de **widget** que monta la app en memoria, escribe en el campo y pulsa **Calcular**.

La carpeta `test/` **imita** la estructura de `lib/`.

### 💡 Conceptos

| `flutter_test` | Qué hace | Equivalente en JUnit (Java) |
|---|---|---|
| `test('descripción', () { … })` | Un test | Método con `@Test` |
| `group('nombre', () { … })` | Agrupa tests | Una clase de test |
| `expect(real, esperado)` | Comprueba un valor | `assertEquals(esperado, real)` ⚠️ **orden al revés** |
| `isTrue` / `isFalse` / `isNull` | *Matchers* | `assertTrue` / `assertFalse` / `assertNull` |
| `testWidgets` + `WidgetTester` | Test de **interfaz** sin emulador | Espresso (pero sin dispositivo) |
| `pumpWidget`, `enterText`, `tap`, `pump` | Montar, escribir, pulsar, repintar | `onView(...).perform(...)` |
| `find.text`, `find.byType` + `findsOneWidget` | Buscar widgets y comprobar que existen | `onView(withText(...)).check(...)` |
| `async` / `await` | Esperar a que termine una acción | — |

**Pirámide de tests:** muchos **unitarios** (rápidos, modelo y controlador) y pocos **de widget** (más lentos, interfaz).

### ✅ Cómo probarlo
- **Terminal:** `flutter test`. Al final debe decir **`All tests passed!`**.
- **Android Studio:** clic derecho sobre la carpeta `test` › **Run 'tests in test'**. Los tests verdes son los que pasan.
- **Experimento para clase:** cambia `factorHumano` a `8` en `perro.dart` y ejecuta `flutter test`. Varios tests fallan y te dicen **qué esperaban** y **qué obtuvieron**. Después, vuelve a `7`.

### ⚠️ Errores frecuentes
- **`expect` con el orden cambiado:** primero el valor **real** y después el **esperado**. Si lo inviertes, el mensaje de error confunde.
- **El test de widget no encuentra el texto del resultado:** falta `await tester.pump();` después del `tap`. Sin `pump`, la pantalla no se repinta.
- **Un test de widget no necesita el emulador:** `flutter test` se ejecuta en el PC.
