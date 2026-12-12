# Instituto Quimera 3D · v23 — Modo de supervisión y Sótano 01

## 1. Regla de Firestore (obligatoria para el modo de supervisión)

La llave del autenticador de cada cuenta se guarda en la colección `supervision`. Solo la misma cuenta puede leerla, y solo si es una de las dos autorizadas.

En **Firebase Console → Firestore Database → Reglas**, agrega este bloque **dentro** de `match /databases/{database}/documents { … }`, junto a tus reglas actuales (no borres las de `visitantes`):

```
match /supervision/{uid} {
  allow read, write: if request.auth != null
    && request.auth.uid == uid
    && request.auth.token.email in ['dr.cerezo@hotmail.com', 'kemamialma@hotmail.com'];
}
```

Lo más sencillo es copiar completo el archivo **Firebase_reglas_Firestore.txt** de este paquete, que ya incluye este bloque junto con tus reglas actuales. Pégalo en lugar de las reglas existentes y pulsa **Publicar**.

## 2. Cómo se activa

1. Inicia sesión con una de las dos cuentas autorizadas.
2. En el **vestíbulo central**, acércate a un elevador cerrado. Cuando aparezca «ENTER · TOMAR EL ELEVADOR», pulsa **Enter cinco veces** en menos de 4 segundos. En pantalla táctil, toca el elevador cinco veces.
3. **La primera vez** con cada cuenta aparece «Vincula tu autenticador».
   - Escanea el QR con Microsoft Authenticator o Google Authenticator. También puedes escribir la clave manual.
   - Escribe el código de 6 dígitos que muestre la app.
   - Cada cuenta (la tuya y la de Tere) se vincula una sola vez, con su propio teléfono.
4. **Las siguientes veces** solo te pedirá el código de 6 dígitos.
5. Después aparece el **Encrypting PIN Pad**.
   - Captura los cinco renglones. Cambia de teclado con **0-9** o **ᚠ** (Fehu, la primera runa del Futhark).
   - Cada renglón se comprueba al completarse: verde si es correcto, rojo si no lo es.
   - Si un renglón queda en rojo, la siguiente tecla lo reinicia.

Con cualquier otra cuenta, o sin sesión, las cinco pulsaciones no hacen nada visible.

**Si pierdes el teléfono:** borra el documento `supervision/<uid>` en Firestore. La siguiente vez se te pedirá vincular de nuevo.

## 3. Qué hace el modo de supervisión

- **Duración:** habilita los elevadores durante la sesión del navegador. Se desactiva al cerrar la pestaña.
- **Exploración:** no cambia tu porcentaje de exploración ni los cristales.
- **Primer piso:** al llegar en este modo no se activa la cinemática del último cuarzo.

## 4. Elevadores (vistos desde la entrada del sendero)

- **Derecha:** solo sube al **primer piso**.
- **Izquierda:** solo baja al **Sótano 01**. Está reservado a las dos cuentas autorizadas y no requiere el modo de supervisión. Cualquier otra cuenta ve «acceso reservado».

## 5. Sótano 01 · El corazón del Instituto (etapa 1)

- **Al salir del elevador:**
  1. Das un par de pasos y miras alrededor.
  2. Tu mirada encuentra el bote vikingo.
  3. Caminas hasta él y subes.
  4. Levas el ancla y sueltas la amarra.
  5. La corriente empieza a llevar el bote.
- **La travesía:** atraviesa la caverna hasta la boca del túnel del fondo. Después regresas al muelle.
- **Narración:** sube tu grabación como `audio/SOTANO_01_TERE.mp3`. Se reproduce al iniciar la cinemática.
- **Calidad visual y sonora:** agua física con dos capas de oleaje y reflejos, cáusticas bioluminiscentes, rayos de luz desde grietas del techo, niebla baja que corre con el río, cuarzos iridiscentes que pulsan, chispas de colores, gotas que caen de las estalactitas con sus anillos en el agua, estela de espuma del bote, franjas de cine durante las cinemáticas y resplandor (bloom) reforzado. El sonido envolvente incluye la corriente del río, el zumbido grave de los cristales, los goteos con eco de caverna y el crujir de la madera del bote.
- **Etapa 2 (pendiente):** el túnel, la parte posterior del castillo, la capilla de mampostería, el bosque, la cascada, el árbol cortado para amarrar el bote y el sendero de fuegos fatuos azules.
