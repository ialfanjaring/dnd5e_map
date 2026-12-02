# dnd5e_map

**Mesa de juego digital para Dungeons & Dragons 5.ª edición.** El Máster diseña mapas por casillas, crea una partida y comparte un código; los jugadores se unen desde su móvil u ordenador y todos ven el mismo tablero en tiempo real: fichas, criaturas, turnos, dados y chat.

Disponible para **Android**, **Windows** y **navegador web**, en español e inglés.

[![Última versión](https://img.shields.io/github/v/release/ialfanjaring/dnd5e_map?label=versi%C3%B3n)](https://github.com/ialfanjaring/dnd5e_map/releases/latest)
[![Flutter](https://img.shields.io/badge/Flutter-3.47-02569B?logo=flutter)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Auth%20%2B%20Firestore-FFCA28?logo=firebase)](https://firebase.google.com)

## Descargar y jugar

| Plataforma | Enlace |
| --- | --- |
| Web (sin instalar) | <https://ialfanjaring.github.io/dnd5e_map/app/> |
| Web con cabeceras de seguridad | <https://proyectodnd5e.web.app/app/> |
| Android (APK) | [Última versión](https://github.com/ialfanjaring/dnd5e_map/releases/latest) → `dnd5e_map.apk` |
| Windows (instalador) | [Última versión](https://github.com/ialfanjaring/dnd5e_map/releases/latest) → `dnd5e_map_setup.exe` |

Página de descargas: <https://ialfanjaring.github.io/dnd5e_map/>

## Funcionalidades

- **Cuentas**: registro con correo (verificación obligatoria y política de contraseñas) o con Google, y apodo público.
- **Contenido propio**: personajes, PNJ y criaturas, objetos y mapas, con datos de clases, razas, hechizos, monstruos y equipo del SRD 5.1.
- **Editor de mapas**: terrenos por casillas, hasta 8 escenas de tamaño independiente, puertas y escaleras numeradas que conectan escenas, zonas secretas.
- **Partidas en tiempo real**: código de invitación, sala del Máster, tablero compartido con zoom, entrada a partidas ya empezadas.
- **Combate**: iniciativa, turnos, lista de acciones con su explicación, movimiento trazado con contador de pies (muros, terreno difícil, casillas ocupadas), salvaciones contra muerte.
- **Control del Máster**: deshacer una acción o reiniciar el turno en combate requiere su aprobación; puede ocultar escenas y hacer tiradas ocultas.
- **Dados y chat**: historial de tiradas compartido; chat a todos, solo al Máster o del Máster a un jugador.
- **Ayuda**: libro de reglas consultable, manual para principiantes, glosario de abreviaturas y tutoriales guiados.
- **Idiomas y temas**: español e inglés, tema claro y oscuro.

### Plan gratuito

Cada usuario puede tener hasta **5 personajes, 20 PNJ o criaturas, 10 mapas y 3 partidas a la vez**. Las partidas **no caducan**: solo se borran cuando el Máster las termina. Los límites se aplican en las reglas de seguridad de Firestore, no solo en la app.

## Tecnologías

| Parte | Tecnología |
| --- | --- |
| App (Android, Windows, web) | Flutter / Dart |
| Usuarios | Firebase Authentication |
| Datos en tiempo real | Cloud Firestore + reglas de seguridad |
| Reglas del juego | [D&D 5e SRD API](https://www.dnd5eapi.co) (solo lectura) |
| Traducciones | `assets/data/srd_es.json`, incluido en la app |
| Login de Google en Windows | Cloudflare Worker (`worker/`) |
| Limpieza de partidas terminadas | Cloud Functions (`functions/`) |
| Compilación y publicación | GitHub Actions, GitHub Pages, Firebase Hosting, Inno Setup |

## Estructura del proyecto

```
lib/
  main.dart        Punto de entrada
  models/          Datos y reglas del juego (movimiento, terrenos, escenas…)
  services/        Acceso a Firebase y a la API (partidas, personajes, límites…)
  screens/         Pantallas
  widgets/         Componentes reutilizables (tablero, dados, chat…)
  i18n/            Traducciones de la interfaz (tr())
  settings/        Ajustes y temas
  security/        Política de contraseñas
assets/data/       Traducciones del SRD
test/              Pruebas unitarias
worker/            Cloudflare Worker (login de Google en Windows)
functions/         Cloud Function de limpieza
site/              Página de descargas
installer/         Script de Inno Setup (Windows)
firestore.rules    Reglas de seguridad de Firestore
firebase.json      Hosting con cabeceras de seguridad
```

## Ejecutar en local

Requisitos: [Flutter](https://docs.flutter.dev/get-started/install) (estable) y un proyecto de Firebase propio.

```bash
git clone https://github.com/ialfanjaring/dnd5e_map.git
cd dnd5e_map
flutter pub get
```

Los archivos de configuración de Firebase no están en el repositorio. Genera los tuyos con [FlutterFire CLI](https://firebase.flutter.dev/docs/cli/):

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Activa en tu proyecto de Firebase la autenticación por correo y Google, crea la base de datos de Firestore y despliega las reglas:

```bash
firebase deploy --only firestore:rules
```

Después:

```bash
flutter run -d windows   # o: -d chrome, o un dispositivo Android
```

## Pruebas

```bash
flutter analyze
flutter test
```

Las pruebas unitarias cubren el formato de las casillas y las escenas, el cálculo del movimiento, los modificadores y fórmulas de dados, y los límites del plan gratuito.

## Publicar una versión

Al subir una etiqueta que empiece por `v`, GitHub Actions compila el APK firmado, el instalador de Windows y la web, crea la Release y publica la web en GitHub Pages y en Firebase Hosting:

```bash
git tag v1.0.12
git push origin v1.0.12
```

Secretos necesarios en el repositorio: la clave de firma de Android y la cuenta de servicio de Firebase (`FIREBASE_SERVICE_ACCOUNT_PROYECTODND5E`). Los archivos de claves (`*.jks`, `key.properties`) nunca se suben al repositorio.

## Contenido del juego y licencia

Esta app usa contenido del **System Reference Document 5.1** («SRD 5.1») de Wizards of the Coast LLC, disponible en <https://dnd.wizards.com/resources/systems-reference-document>. El SRD 5.1 está publicado bajo la licencia Creative Commons Atribución 4.0 Internacional, disponible en <https://creativecommons.org/licenses/by/4.0/legalcode>.

dnd5e_map es un proyecto independiente y no está afiliado, patrocinado ni respaldado por Wizards of the Coast. *Dungeons & Dragons* y *D&D* son marcas registradas de Wizards of the Coast LLC.

## Autor

Iván Alfanjarín Gandía 
Proyecto Intermodular del ciclo de Desarrollo de Aplicaciones Multiplataforma (DAM), IES Segundo de Chomón (Teruel).
