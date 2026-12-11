# CHAT PRIVADO — primera versión

## Qué incluye
- Pantalla para elegir alias.
- Acceso de demostración para crear o entrar a una sala.
- Interfaz de chat local para probar el diseño.
- Flujo de GitHub Actions para compilar un APK Android.

## Importante
Esta primera versión es solamente un prototipo visual. Los mensajes no viajan por Internet, el código de sala no se valida en un servidor y no existe todavía autenticación ni sincronización entre teléfonos. No la uses para conversaciones sensibles.

## Compilar desde GitHub usando solo el teléfono
1. Crea una cuenta en GitHub si aún no tienes una.
2. Crea un repositorio nuevo llamado `chat-privado`.
3. Sube el contenido de este ZIP al repositorio, conservando las carpetas.
4. Abre la pestaña **Actions** del repositorio.
5. Si GitHub solicita habilitar Actions, actívalo.
6. Ejecuta **Construir APK Android** con **Run workflow** (o espera a que termine el flujo al subir los archivos).
7. Abre la ejecución terminada y descarga el artefacto `chat-privado-apk`.
8. Dentro encontrarás `app-release.apk`.

## Siguiente etapa
Conectar Supabase con políticas de acceso por sala, códigos de invitación aleatorios, alias únicos por sala, moderación y mensajes en tiempo real.
