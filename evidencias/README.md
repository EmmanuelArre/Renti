# Evidencias del proyecto Renti

Aquí juntamos todo lo que respalda el desarrollo de Renti: cómo lo publicamos, cómo se ve cada pantalla por rol, las pruebas con usuarios, los resultados de la encuesta, la carta de nuestra clienta, su video y el video donde explicamos cómo funciona y cómo está programada la app. Somos estudiantes de la Universidad Tecnológica del Norte de Guanajuato (UTNG) y hicimos la app para la materia Desarrollo de Aplicaciones Móviles.

Integrantes: Luis Fernando Campuzano Hernández y José Emmanuel Arredondo Escalante.
Docente analista y revisor: Anastacio Rodríguez García.
Clienta: Loreto Torres Quezada, en representación de los arrendadores de viviendas en Dolores Hidalgo.

## Enlaces

- Página de descarga: https://emmanuelarre.github.io/Renti/
- Versión web (iPhone y navegador): https://renti-56440.firebaseapp.com/
- APK de Android: https://github.com/EmmanuelArre/Renti/releases/latest/download/renti.apk
- Video de cómo funciona y cómo está programada la app: https://youtu.be/jQyIpQLCgp0
- Formulario de la prueba de usabilidad: https://docs.google.com/forms/d/e/1FAIpQLSfzkuRWBrnqC6mAqW05LUFn19h1Vu4kjMSqAWVksM18KjR50A/viewform
- Hoja con las respuestas: https://docs.google.com/spreadsheets/d/1s8Ob5DujuoeJuqOrrtoeu4Y9WzHPPdfOYtWl4PDoOXw/edit?usp=sharing

## Contenido de la carpeta

```
evidencias/
  01-proceso/
    capturas/          pasos de publicación en GitHub Pages, Firebase y el release del APK
    icono/             logo e icono de la app
    presentacion/      presentación del código y su guion
  02-pantallas/
    comun/             inicio de sesión, crear cuenta y completar perfil
    estudiante/        pantallas del estudiante
    arrendador/        pantallas del arrendador
    administrador/     pantallas del administrador
  03-pruebas-con-usuarios/   fotos de estudiantes probando la app
  04-encuesta/               preguntas, respuestas y resultados de la prueba de usabilidad
  05-carta-del-cliente/      carta firmada por la clienta
  06-video-de-la-clienta/    video de la clienta
```

## 1. Proceso de publicación

Subimos el proyecto a GitHub, publicamos la página de descarga con GitHub Pages y desplegamos la versión web en Firebase Hosting, para que también abra en Safari. El APK se publica como release de GitHub.

| Captura | Qué muestra |
|---|---|
| ![](01-proceso/capturas/01-error-google-iphone.jpg) | Error de Google en iPhone antes de usar Firebase Hosting |
| ![](01-proceso/capturas/02-firebase-configuracion.jpg) | Configuración del proyecto en Firebase |
| ![](01-proceso/capturas/03-github-pages-configuracion.jpg) | Configuración de GitHub Pages |
| ![](01-proceso/capturas/04-github-pages-origen.jpg) | Origen de GitHub Pages |
| ![](01-proceso/capturas/05-github-actions-publicado.jpg) | Flujo de GitHub Actions publicado sin errores |
| ![](01-proceso/capturas/06-repositorio-archivos.jpg) | Archivos del repositorio |
| ![](01-proceso/capturas/07-descarga-apk-error-404.jpg) | Error 404 del APK antes de crear el release |
| ![](01-proceso/capturas/08-crear-release-apk.jpg) | Pantalla para crear el release |

Icono de la app, con el mismo logo de la casita que usa la interfaz:

![Icono de Renti](01-proceso/icono/icono-renti-vista.png)

La presentación explicando el código está en `01-proceso/presentacion/`, junto con el guion que leemos al exponerla.

## 2. Pantallas por rol

### Comunes a los tres roles

| Inicio de sesión | Crear cuenta | Completar perfil y elegir rol |
|---|---|---|
| ![](02-pantallas/comun/01-inicio-de-sesion.jpg) | ![](02-pantallas/comun/02-crear-cuenta-validaciones.jpg) | ![](02-pantallas/comun/03-completar-perfil-elegir-rol.jpg) |

### Estudiante (arrendatario)

El estudiante busca, filtra, guarda favoritos, envía solicitudes de renta y chatea con el arrendador.

| Inicio | Explorar y recomendados | Detalle de propiedad | Búsqueda sin resultados |
|---|---|---|---|
| ![](02-pantallas/estudiante/01-inicio.jpg) | ![](02-pantallas/estudiante/02-explorar-recomendados.jpg) | ![](02-pantallas/estudiante/03-detalle-propiedad.jpg) | ![](02-pantallas/estudiante/04-busqueda-sin-resultados.jpg) |

### Arrendador

El arrendador publica propiedades con fotos, precio y servicios, y responde las solicitudes.

| Panel | Mis propiedades | Publicar propiedad | Enviada a revisión |
|---|---|---|---|
| ![](02-pantallas/arrendador/01-panel.jpg) | ![](02-pantallas/arrendador/02-mis-propiedades.jpg) | ![](02-pantallas/arrendador/03-publicar-propiedad.jpg) | ![](02-pantallas/arrendador/04-propiedad-enviada-a-revision.jpg) |

### Administrador

El administrador aprueba o rechaza publicaciones, suspende cuentas y atiende reportes. Su cuenta solo se crea desde la consola de Firebase.

| Panel | Panel con publicación por revisar |
|---|---|
| ![](02-pantallas/administrador/01-panel.jpg) | ![](02-pantallas/administrador/02-panel-con-publicacion-por-revisar.jpg) |

Faltan capturas de otras pantallas, como mis rentas, el chat, los favoritos y la moderación de reportes. Varias se ven en las fotos de las pruebas con usuarios (sección 3).

## 3. Pruebas con usuarios

El 8 de diciembre de 2026 estudiantes de la UTNG probaron la app en sus teléfonos mientras uno de nosotros les aplicaba el formulario. Estas son las fotos de esas pruebas.

![Prueba con usuario 1](03-pruebas-con-usuarios/prueba-01.jpg)
![Prueba con usuario 2](03-pruebas-con-usuarios/prueba-02.jpg)
![Prueba con usuario 3](03-pruebas-con-usuarios/prueba-03.jpg)
![Prueba con usuario 4](03-pruebas-con-usuarios/prueba-04.jpg)
![Prueba con usuario 5](03-pruebas-con-usuarios/prueba-05.jpg)
![Prueba con usuario 6](03-pruebas-con-usuarios/prueba-06.jpg)
![Prueba con usuario 7](03-pruebas-con-usuarios/prueba-07.jpg)
![Prueba con usuario 8](03-pruebas-con-usuarios/prueba-08.jpg)
![Prueba con usuario 9](03-pruebas-con-usuarios/prueba-09.jpg)
![Prueba con usuario 10](03-pruebas-con-usuarios/prueba-10.jpg)
![Prueba con usuario 11](03-pruebas-con-usuarios/prueba-11.jpg)
![Prueba con usuario 12](03-pruebas-con-usuarios/prueba-12.jpg)
![Prueba con usuario 13](03-pruebas-con-usuarios/prueba-13.jpg)
![Prueba con usuario 14](03-pruebas-con-usuarios/prueba-14.jpg)
![Prueba con usuario 15](03-pruebas-con-usuarios/prueba-15.jpg)
![Prueba con usuario 16](03-pruebas-con-usuarios/prueba-16.jpg)
![Prueba con usuario 17](03-pruebas-con-usuarios/prueba-17.jpg)
![Prueba con usuario 18](03-pruebas-con-usuarios/prueba-18.jpg)
![Prueba con usuario 19](03-pruebas-con-usuarios/prueba-19.jpg)
![Prueba con usuario 20](03-pruebas-con-usuarios/prueba-20.jpg)

## 4. Prueba de usabilidad

Cada participante contestó el formulario después de usar la app. Las capturas de las preguntas y de las respuestas están en `04-encuesta/`, y el archivo `respuestas-anonimizadas.csv` trae todas las respuestas con los nombres reemplazados por P01 a P17.

![Preguntas del formulario](04-encuesta/captura-preguntas.jpg)

![Respuestas del formulario](04-encuesta/captura-respuestas.jpg)

### Resultados

Participaron 17 estudiantes, 16 con Android y 1 con iPhone. Todos probaron el rol de estudiante.

- Calificación general promedio: 9.5 de 10.
- Probabilidad de recomendar la app, promedio: 9.3 de 10.
- 14 de 17 no encontraron errores, 1 encontró uno menor y 2 reportaron uno que les impidió terminar una tarea. El formulario no pidió describirlos y no tenemos el detalle.

Facilidad de las tareas (Fácil o Muy fácil):

| Tarea | Favorable | Muy difícil |
|---|---|---|
| Registrarme y verificar mi correo | 12 de 17 (71 %) | 2 |
| Buscar una propiedad y usar los filtros (precio, tipo, servicios) | 13 de 17 (76 %) | 2 |
| Ubicar propiedades en el mapa | 12 de 17 (71 %) | 2 |
| Ver el detalle y las fotos de una propiedad | 13 de 16 (81 %) | 2 |
| Guardar una propiedad en favoritos | 13 de 16 (81 %) | 2 |
| Elegir duración y enviar una solicitud de renta | 13 de 17 (76 %) | 2 |
| Revisar el resumen y método de pago | 12 de 17 (71 %) | 2 |
| Enviar un mensaje al arrendador por chat | 13 de 17 (76 %) | 2 |
| Consultar “Mis rentas” y notificaciones | 12 de 17 (71 %) | 2 |

Opinión sobre la app (De acuerdo o Totalmente de acuerdo):

| Afirmación | De acuerdo | En desacuerdo |
|---|---|---|
| La app es fácil de usar | 13 de 17 (76 %) | 4 |
| Entendí cómo moverme entre pantallas sin ayuda | 12 de 17 (71 %) | 4 |
| El diseño (colores, letras, íconos) es agradable | 10 de 17 (59 %) | 4 |
| La información de las propiedades es clara y suficiente | 12 de 17 (71 %) | 5 |
| La app respondió rápido y sin cerrarse | 12 de 17 (71 %) | 4 |
| Me sentiría seguro(a) rentando o publicando con Renti | 12 de 17 (71 %) | 4 |
| Usaría Renti para buscar o publicar una vivienda | 11 de 17 (65 %) | 4 |

Dos participantes marcaron "Muy difícil" en todas las tareas y cuatro marcaron "Totalmente en desacuerdo" en todas las afirmaciones, aunque dieron entre 8 y 10 de calificación general. Es posible que hayan entendido al revés la escala. No los quitamos del conteo para no alterar los resultados, pero hay que leer esos porcentajes con esa reserva.

Lo que más gustó: la facilidad de uso, la interfaz sencilla y que está pensada para estudiantes. Lo que pidieron: más propiedades y más arrendadores, un filtro de precios, mejor tiempo de carga y poder apartar una renta.

Limitación: ninguna persona probó el rol de arrendador ni el de administrador, así que esas partes de la encuesta quedaron vacías.

## 5. Carta de la clienta

Loreto Torres Quezada, en representación de los arrendadores de viviendas en Dolores Hidalgo, firmó una carta de agradecimiento por la entrega de la app.

- [Carta en PDF](05-carta-del-cliente/carta-de-agradecimiento.pdf)

| Página 1 | Página 2 |
|---|---|
| ![](05-carta-del-cliente/carta-pagina-1.jpg) | ![](05-carta-del-cliente/carta-pagina-2.jpg) |

## 6. Videos

### Video de la clienta

La clienta probó la app desde su iPhone, en la versión web, con el rol de arrendador, y nos contó su experiencia. El archivo está en el repositorio: [video-clienta.mp4](06-video-de-la-clienta/video-clienta.mp4)

![Fotogramas del video](06-video-de-la-clienta/fotogramas.jpg)

### Video de cómo funciona y cómo está programada la app

Explicamos el funcionamiento de Renti y su código, parte por parte: https://youtu.be/jQyIpQLCgp0


## Pendientes conocidos

- Los pagos son simulados: la app solo registra el método elegido.
- El mapa es una ilustración, no usa ubicaciones reales.
- Los avisos llegan con la app abierta o en segundo plano, no con la app cerrada.
- La barra de búsqueda del inicio se desborda en algunos celulares.
- Falta probar con arrendadores y administradores.

## Cómo mantener esta documentación

Cada vez que haya una prueba, una versión o una pantalla nueva, metemos los archivos en la carpeta que corresponda y agregamos su línea en este README. Los comandos están al final de la entrega y sirven siempre: se corren desde la raíz del repositorio.
