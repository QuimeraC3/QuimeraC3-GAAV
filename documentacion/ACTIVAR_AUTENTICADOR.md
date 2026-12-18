# Activar la verificación en dos pasos (app de autenticación) · Instituto Quimera

El sitio, el portal y el Instituto 3D ya incluyen la invitación y el flujo completo. Para que funcione, falta habilitar el autenticador en Firebase una sola vez:

1. **Actualizar a Identity Platform.** Entra a la consola de Firebase, abre el proyecto **instituto-quimera** y ve a **Authentication → Configuración**. Elige **Actualizar a Firebase Authentication with Identity Platform**. Antes de confirmar, revisa las condiciones de tu plan.
2. **Habilitar el TOTP.** Abre **Google Cloud Shell** (el icono `>_` de console.cloud.google.com, con el proyecto instituto-quimera seleccionado) y ejecuta:

```bash
curl -X PATCH "https://identitytoolkit.googleapis.com/admin/v2/projects/instituto-quimera/config?updateMask=mfa" \
  -H "Authorization: Bearer $(gcloud auth print-access-token)" \
  -H "Content-Type: application/json" \
  -H "X-Goog-User-Project: instituto-quimera" \
  -d '{"mfa":{"providerConfigs":[{"state":"ENABLED","totpProviderConfig":{"adjacentIntervals":5}}]}}'
```

3. **Publicar.** Sube a GitHub el `index.html` del portal, el archivo `assets/qx-sitio.js` (lo usan las 100 páginas) y el `index.html` del Instituto 3D (v33).

Cómo funciona para el visitante:

- **Invitación opcional.** Tras iniciar sesión o crear su cuenta, se le invita a activar el autenticador. Puede elegir «Más tarde» (se le recordará en 7 días) o «No volver a preguntar».
- **Confirmación del correo.** Firebase exige el correo confirmado antes de activar el autenticador, así que el flujo envía el enlace de confirmación.
- **Vinculación.** Se muestra un código QR y la llave manual. El visitante la vincula con Google Authenticator, Microsoft Authenticator, Authy u otra app compatible y confirma con el código de 6 dígitos.
- **Inicio de sesión.** Desde entonces, cada vez que inicie sesión se le pedirá el código.
- **Desactivar.** Puede hacerlo con el botón «Verificación en dos pasos» de la ventana de su cuenta.
- **Antes del paso 2.** Mientras el autenticador no esté habilitado, «Activar ahora» avisa con amabilidad que aún no está disponible. No se rompe nada.

Nota: el código del Nivel S1 (cuentas de supervisión) sigue funcionando como hasta ahora, de forma independiente.
