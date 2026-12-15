# Activar el clima real del SMN (Puebla)

El juego hace que llueva, se nuble o salga el sol según el pronóstico del Servicio Meteorológico Nacional (SMN-Conagua). Una página web no puede leer el archivo del SMN directamente, porque pesa varios megas y viene comprimido. Por eso, una tarea automática de GitHub lo descarga cada hora y deja un archivo pequeño, `clima.json`, que el juego sí puede leer.

## 1. Sube las dos carpetas a tu repositorio `quimerac3.github.io`
Cópialas a la **raíz** del repositorio, al mismo nivel que el `index.html` principal:

```
quimerac3.github.io/
├── .github/
│   └── workflows/
│       └── clima-smn.yml      ← la tarea que corre cada hora
├── herramientas/
│   └── clima_smn.py           ← descarga el SMN y escribe clima.json
└── index.html
```

> **Nota:** en Windows, la carpeta `.github` empieza con punto. Si no la ves en el Explorador, activa **Vista → Mostrar → Elementos ocultos**. En GitHub Desktop sí aparece normalmente.

## 2. Da permiso de escritura a las tareas de GitHub
1. En la página del repositorio en GitHub, entra a **Settings**.
2. En el menú izquierdo, abre **Actions → General**.
3. Baja hasta **Workflow permissions**, elige **Read and write permissions** y presiona **Save**.

## 3. Córrela la primera vez
1. Entra a la pestaña **Actions** del repositorio.
2. Elige **«Clima SMN (Puebla)»** en la lista de la izquierda.
3. Presiona **Run workflow** y luego otra vez **Run workflow**.
4. Espera un minuto: debe aparecer `clima.json` en la raíz del repositorio. Desde ese momento se actualiza sola cada hora, a los 17 minutos.

## Cómo saber si funciona
- Abre `https://quimerac3.github.io/clima.json`. Debe mostrar algo como `"fuente": "SMN-Conagua", "desciel": "Medio nublado", ...`.
- En el juego, el reloj holográfico (**H** o **△/Y**) muestra la línea «Puebla · … · SMN».
- Si la tarea falla, por ejemplo porque el SMN no responde, `clima.json` no cambia y el juego usa Open-Meteo como respaldo. En el reloj verás «Open-Meteo» en lugar de «SMN».

## Para probar sin esperar
Agrega uno de estos parámetros a la dirección del juego (se pueden combinar con `&hora=17`):
- `?clima=lluvia`
- `?clima=nublado`
- `?clima=soleado`
