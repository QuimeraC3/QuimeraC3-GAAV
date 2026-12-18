# Estructura del repositorio QuimeraC3-GAAV (v58)

```
index.html                 El Instituto Quimera 3D
clima.json                 Lo escribe cada hora la tarea del clima (no mover)
.github/workflows/         Tarea automática del clima SMN
herramientas/              Script del clima (clima_smn.py)
audio/                     Música, voces, narraciones y efectos (ver audio/LEEME.txt)
img/galeria/01-ecosistema … 08-banda-sonora   Obras de las ocho exposiciones de la Galería de Arte
img/identidad/             Emblema, icono y retratos de Dr. GizMOgwai
img/patlanaxolomeh/        Título del videojuego
modelos/                   Modelos 3D (.glb)
docs/                      PDFs del Área Formativa (los carga el Instituto)
video/                     Videos del Área Formativa (los carga el Instituto)
documentacion/             Guías, guiones, inventarios y LEEME (no los carga el Instituto)
```

- Para agregar una obra a la Galería, guarda la imagen en `img/galeria/<exposición>/`. Luego agrega su nombre a la lista de esa exposición y al mapa `ASSET` del index.html.
- Las rutas en el index usan exactamente estos nombres de carpeta. Si renombras una carpeta, avísale a Claude para actualizar el index.
