# Web en Firebase Hosting con cabeceras de seguridad

La web pasa a estar en `https://<tu-proyecto>.web.app/`:

- `/` → página de descargas (la carpeta `site/`)
- `/app/` → el juego (Flutter web)

GitHub Pages puede seguir funcionando igual; las dos webs conviven.

## 1. Añadir el bloque `hosting` a tu `firebase.json`

Abre el `firebase.json` de la raíz del proyecto (el que ya usas para subir
las reglas). Copia la parte `"hosting": { ... }` de `bloque_hosting.json` y
pégala al mismo nivel que `"firestore"`. Debe quedar parecido a esto:

```json
{
  "firestore": { "rules": "firestore.rules" },
  "hosting": { ...lo de bloque_hosting.json... }
}
```

Añade a `.gitignore`:

```
public_site/
```

## 2. Probarlo en una URL de prueba (sin tocar la web real)

En PowerShell, desde la carpeta del proyecto:

```powershell
flutter build web --release --base-href /app/
Remove-Item -Recurse -Force public_site -ErrorAction SilentlyContinue
New-Item -ItemType Directory public_site\app | Out-Null
Copy-Item -Recurse site\* public_site\
Copy-Item -Recurse build\web\* public_site\app\
firebase hosting:channel:deploy prueba
```

Te da una URL tipo `https://<proyecto>--prueba-xxxx.web.app`. Ábrela y prueba:

1. Entrar con correo y con Google.
2. Crear y abrir una partida, mover una ficha, tirar dados y abrir el Libro.
3. Pulsa F12 → pestaña **Consola**. Si sale algún error con
   «Content Security Policy» / «Refused to load» / «Refused to connect»,
   cópialo: indica qué dominio hay que añadir a la CSP.

## 3. Publicar la web real

```powershell
firebase deploy --only hosting
```

## 4. Que GitHub lo publique solo con cada etiqueta

El workflow ya tiene el trabajo `firebase-hosting`. Necesita dos datos en
GitHub (repositorio → Settings):

1. **Secrets and variables → Actions → Variables → New repository variable**
   - Nombre: `FIREBASE_PROJECT_ID`
   - Valor: el ID de tu proyecto (está en `.firebaserc` o en la consola de
     Firebase → Configuración del proyecto).
2. **Secrets and variables → Actions → Secrets → New repository secret**
   - Nombre: `FIREBASE_SERVICE_ACCOUNT`
   - Valor: el contenido completo del JSON de una cuenta de servicio:
     consola de Firebase → Configuración del proyecto → Cuentas de servicio →
     **Generar nueva clave privada**.

   ⚠️ Ese JSON es secreto: pégalo solo en el secreto de GitHub y borra el
   archivo descargado. No lo subas nunca al repositorio.

## 5. Comprobar

- En la consola de Firebase → Authentication → Configuración → **Dominios
  autorizados**, comprueba que está `<proyecto>.web.app` (normalmente se
  añade solo). Sin él no funciona el inicio de sesión con Google.
- Pasa otra vez el MDN HTTP Observatory con `<proyecto>.web.app`.
