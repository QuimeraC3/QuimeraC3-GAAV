# Reinicio del historial de QuimeraC3-GAAV

**Antes de empezar**
1. Aplique la **v75** con su organizador y haga **Commit** y **Push** en GitHub Desktop.
2. Cierre GitHub Desktop.

**Reinicio**
3. Haga doble clic en **REINICIAR_HISTORIAL_QuimeraC3-GAAV.bat**.

**Qué hace, en orden**
- Revisa que no haya cambios sin Commit y que GitHub no tenga commits que su computadora no tenga.
- Revisa que dentro del repositorio no haya archivos privados (`github-recovery-codes`, `PRIVADO_no_subir`, `paquete_privado.json`) y que ningún archivo de texto contenga los correos, el nombre completo de Tere ni las fechas del Recuerdo mayor. Si encuentra algo, se detiene **sin cambiar nada** y le dice qué archivo es.
- Le pide escribir **REINICIAR** para confirmar.
- Copia el repositorio completo, con todo su historial, a `GitHub Repositories\QuimeraC3-GAAV_respaldo_historial_<fecha>`. Esa copia queda solo en su computadora.
- Crea una historia nueva de **un solo commit** con los archivos de hoy y la sube a GitHub con *force push*.

**Después**
- Abra GitHub Desktop. Si le muestra algún aviso sobre la rama, elija **Pull**. Nunca combine (*merge*) con la historia vieja.
- Si la subida falla por credenciales, instale **Git for Windows** (git-scm.com, con las opciones por omisión). Luego, dentro de la carpeta del repositorio, escriba `git push --force origin main`. Se abrirá el navegador para iniciar sesión en GitHub.
- GitHub puede conservar por un tiempo, en su caché, las páginas de los commits viejos si alguien tiene el enlace exacto. Para borrarlas del todo se puede pedir a GitHub Support que haga una limpieza (*cached views / garbage collection*) del repositorio.
