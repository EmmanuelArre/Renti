# Renti — Sistema de renta de viviendas

## 1. Descripción breve

Renti es una aplicación para consultar y administrar casas y habitaciones en renta. Su objetivo es facilitar la publicación de propiedades, mostrar información de cada vivienda y permitir que los usuarios consulten las opciones disponibles.

La aplicación cuenta con inicio de sesión, registro de usuarios, diferentes tipos de acceso, listas de propiedades y formularios para registrar información.

## 2. Los 3 tipos de usuario y sus dashboards

La aplicación contempla tres tipos de usuario, cada uno con diferentes funciones según su rol.

### Administrador

El administrador se encarga de gestionar la información del sistema y consultar los registros disponibles. Tiene acceso a las funciones de administración que se hayan implementado.

### Cliente

El cliente puede consultar las casas y habitaciones disponibles, revisar sus características y conocer la información de las propiedades publicadas.

### Operador o invitado

Este usuario cuenta con las funciones de consulta u operación que correspondan a su rol. Sus permisos dependen de la configuración de la aplicación.

## 3. Manejo de estado elegido y por qué

El manejo de estado permite conservar y actualizar la información que se muestra en la aplicación cuando el usuario realiza alguna acción o cambia de pantalla.

En Renti, se busca mantener la información relacionada con la sesión del usuario, su rol y los registros de las propiedades. También se contempla la actualización de las listas cuando se agregan o modifican datos.

El objetivo es que la información se muestre correctamente durante la navegación y que los cambios realizados se reflejen según el funcionamiento de la aplicación.

**Manejo de estado utilizado:** ChangeNotifier (clase `AppState`), sin paquetes externos. Con eso mantenemos la sesión, el rol y las listas de propiedades.

**Almacenamiento de datos:** Firebase Authentication para las cuentas y Cloud Firestore para propiedades, solicitudes, chat y avisos. SQLite (sqflite) para datos locales.

## 4. Cómo ejecutar la aplicación

Para ejecutar el proyecto, sigue estos pasos:

1. Clona el repositorio desde GitHub.
2. Abre la carpeta del proyecto.
3. Instala las dependencias necesarias.
4. Inicia la aplicación en un dispositivo físico o emulador.
5. Comprueba que las pantallas y las funciones estén disponibles.

**Comandos de ejemplo para Flutter:**

```bash
flutter pub get
flutter devices
flutter run
```

Si se utiliza un emulador específico, primero debe iniciarse y seleccionarse el dispositivo correspondiente.

## 5. Demostración al docente

La aplicación se mostrará funcionando en vivo para comprobar que inicia correctamente y que sus principales funciones trabajan como se espera.

Durante la demostración se revisará:

- El splashscreen y su transición al inicio de sesión.
- El inicio de sesión y el registro con sus validaciones.
- Los tres dashboards y sus opciones correspondientes.
- La lista de propiedades, sus detalles y el estado vacío.
- El formulario para registrar una propiedad.
- La navegación entre las diferentes pantallas.
- La conservación y actualización de los datos según el almacenamiento implementado.

**Dispositivo o emulador utilizado:** [Android/iOS, modelo y versión].

**Fecha de demostración:** [fecha].

**Modalidad:** [presencial o videollamada].

## 6. Screenshots

Las siguientes capturas muestran las pantallas principales y las evidencias funcionales de Renti.

### 6.1 Splashscreen

Muestra la pantalla inicial que aparece al abrir la aplicación.

![Splashscreen](imagenes/01-splash.png)

### 6.2 Autenticación

Estas capturas muestran el acceso al sistema y el registro de usuarios.

**Inicio de sesión**

![Login](imagenes/02-login.png)

**Registro con selector de rol**

![Registro](imagenes/03-registro.png)

### 6.3 Dashboards de los usuarios

Cada captura corresponde a la pantalla principal de un tipo de usuario.

**Usuario 1: Administrador**

![Dashboard Admin](imagenes/04-dashboard-admin.png)

**Usuario 2: Cliente**

![Dashboard Cliente](imagenes/05-dashboard-cliente.png)

**Usuario 3: Operador o invitado**

![Dashboard Operador](imagenes/06-dashboard-operador.png)

### 6.4 Listas de propiedades

Estas capturas muestran la consulta de viviendas, los detalles de una propiedad y el estado vacío.

**Lista principal de casas**

Muestra varias propiedades con información cargada por la aplicación.

![Lista principal](imagenes/07-lista-principal.png)

**Detalle de una propiedad**

Muestra la información específica de una casa o habitación seleccionada.

![Lista detalle](imagenes/08-lista-detalle.png)

**Estado vacío**

Muestra el mensaje que aparece cuando no existen propiedades para mostrar.

![Estado vacío](imagenes/09-lista-vacia.png)

### 6.5 Formularios

**Registro de una propiedad**

Muestra el formulario para ingresar los datos de una casa o habitación en renta. La evidencia debe mostrar el formulario rellenado o un mensaje de guardado exitoso.

![Formulario de propiedad](imagenes/10-formulario.png)

### 6.6 Evidencias funcionales

**Aplicación ejecutándose en un dispositivo**

Fotografía del equipo o dispositivo donde se observa la aplicación funcionando.

![Foto del equipo](imagenes/11-foto-equipo.png)

**Flujo de navegación**

Muestra el recorrido desde el inicio de sesión hasta el dashboard, la lista de casas y el formulario de registro.

#### Capturas complementarias del flujo

Las siguientes imágenes permiten observar por separado cada una de las cuatro etapas de navegación.

**1. Inicio de sesión**

![Login del flujo](imagenes/12-01-login.png)

**2. Dashboard**

![Dashboard del flujo](imagenes/12-02-dashboard.png)

**3. Lista de casas**

![Lista de casas del flujo](imagenes/12-03-lista-casas.png)

**4. Formulario de registro**

![Formulario del flujo](imagenes/12-04-formulario.png)

## 7. Evidencias del proyecto

Aquí está todo lo que respalda el desarrollo de Renti: cómo lo publicamos, cómo se ve cada pantalla por rol, las pruebas con usuarios, la encuesta, la carta de la clienta y los videos. Somos estudiantes de la Universidad Tecnológica del Norte de Guanajuato (UTNG) y hicimos la app para la materia Desarrollo de Aplicaciones Móviles.

Integrantes: Luis Fernando Campuzano Hernández y José Emmanuel Arredondo Escalante.
Docente analista y revisor: Anastacio Rodríguez García.
Clienta: Loreto Torres Quezada, en representación de los arrendadores de viviendas en Dolores Hidalgo.

El sitio funcionó: la página de descarga abre, la versión web carga en Safari y en el navegador, y el APK se descarga e instala en Android.

### 7.1 Enlaces

- Página de descarga: https://emmanuelarre.github.io/Renti/
- Versión web (iPhone y navegador): https://renti-56440.firebaseapp.com/
- APK de Android: https://github.com/EmmanuelArre/Renti/releases/latest/download/renti.apk
- Video de cómo funciona y cómo está programada la app: https://youtu.be/jQyIpQLCgp0
- Formulario de la prueba de usabilidad: https://docs.google.com/forms/d/e/1FAIpQLSfzkuRWBrnqC6mAqW05LUFn19h1Vu4kjMSqAWVksM18KjR50A/viewform
- Hoja con las respuestas: https://docs.google.com/spreadsheets/d/1s8Ob5DujuoeJuqOrrtoeu4Y9WzHPPdfOYtWl4PDoOXw/edit?usp=sharing

### 7.2 Contenido de la carpeta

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

### 7.3 Proceso de publicación

Subimos el proyecto a GitHub, publicamos la página de descarga con GitHub Pages y desplegamos la versión web en Firebase Hosting, para que también abra en Safari. El APK se publica como release de GitHub. El sitio quedó funcionando: la página de descarga abre, la versión web carga en el navegador y el APK se descarga e instala.

| Captura | Qué muestra |
|---|---|
| ![](evidencias/01-proceso/capturas/02-firebase-configuracion.jpg) | Configuración del proyecto en Firebase |
| ![](evidencias/01-proceso/capturas/03-github-pages-configuracion.jpg) | Configuración de GitHub Pages |
| ![](evidencias/01-proceso/capturas/04-github-pages-origen.jpg) | Origen de GitHub Pages |
| ![](evidencias/01-proceso/capturas/05-github-actions-publicado.jpg) | Flujo de GitHub Actions publicado correctamente |
| ![](evidencias/01-proceso/capturas/06-repositorio-archivos.jpg) | Archivos del repositorio |
| ![](evidencias/01-proceso/capturas/08-crear-release-apk.jpg) | Pantalla para crear el release |

Icono de la app, con el mismo logo de la casita que usa la interfaz:

![Icono de Renti](evidencias/01-proceso/icono/icono-renti-vista.png)

La presentación explicando el código está en `evidencias/01-proceso/presentacion/`, junto con el guion que leemos al exponerla.

### 7.4 Pantallas por rol

#### Comunes a los tres roles

| Inicio de sesión | Crear cuenta | Completar perfil y elegir rol |
|---|---|---|
| ![](evidencias/02-pantallas/comun/01-inicio-de-sesion.jpg) | ![](evidencias/02-pantallas/comun/02-crear-cuenta-validaciones.jpg) | ![](evidencias/02-pantallas/comun/03-completar-perfil-elegir-rol.jpg) |

#### Estudiante (arrendatario)

El estudiante busca, filtra, guarda favoritos, envía solicitudes de renta y chatea con el arrendador.

| Inicio | Explorar y recomendados | Detalle de propiedad | Búsqueda sin resultados |
|---|---|---|---|
| ![](evidencias/02-pantallas/estudiante/01-inicio.jpg) | ![](evidencias/02-pantallas/estudiante/02-explorar-recomendados.jpg) | ![](evidencias/02-pantallas/estudiante/03-detalle-propiedad.jpg) | ![](evidencias/02-pantallas/estudiante/04-busqueda-sin-resultados.jpg) |

#### Arrendador

El arrendador publica propiedades con fotos, precio y servicios, y responde las solicitudes.

| Panel | Mis propiedades | Publicar propiedad | Enviada a revisión |
|---|---|---|---|
| ![](evidencias/02-pantallas/arrendador/01-panel.jpg) | ![](evidencias/02-pantallas/arrendador/02-mis-propiedades.jpg) | ![](evidencias/02-pantallas/arrendador/03-publicar-propiedad.jpg) | ![](evidencias/02-pantallas/arrendador/04-propiedad-enviada-a-revision.jpg) |

#### Administrador

El administrador aprueba o rechaza publicaciones, suspende cuentas y atiende reportes. Su cuenta solo se crea desde la consola de Firebase.

| Panel | Panel con publicación por revisar |
|---|---|
| ![](evidencias/02-pantallas/administrador/01-panel.jpg) | ![](evidencias/02-pantallas/administrador/02-panel-con-publicacion-por-revisar.jpg) |

### 7.5 Pruebas con usuarios

El 8 de diciembre de 2026 estudiantes de la UTNG probaron la app en sus teléfonos mientras uno de nosotros les aplicaba el formulario. Estas son las fotos de esas pruebas.

![Prueba con usuario 1](evidencias/03-pruebas-con-usuarios/prueba-01.jpg)
![Prueba con usuario 2](evidencias/03-pruebas-con-usuarios/prueba-02.jpg)
![Prueba con usuario 3](evidencias/03-pruebas-con-usuarios/prueba-03.jpg)
![Prueba con usuario 4](evidencias/03-pruebas-con-usuarios/prueba-04.jpg)
![Prueba con usuario 5](evidencias/03-pruebas-con-usuarios/prueba-05.jpg)
![Prueba con usuario 6](evidencias/03-pruebas-con-usuarios/prueba-06.jpg)
![Prueba con usuario 7](evidencias/03-pruebas-con-usuarios/prueba-07.jpg)
![Prueba con usuario 8](evidencias/03-pruebas-con-usuarios/prueba-08.jpg)
![Prueba con usuario 9](evidencias/03-pruebas-con-usuarios/prueba-09.jpg)
![Prueba con usuario 10](evidencias/03-pruebas-con-usuarios/prueba-10.jpg)
![Prueba con usuario 11](evidencias/03-pruebas-con-usuarios/prueba-11.jpg)
![Prueba con usuario 12](evidencias/03-pruebas-con-usuarios/prueba-12.jpg)
![Prueba con usuario 13](evidencias/03-pruebas-con-usuarios/prueba-13.jpg)
![Prueba con usuario 14](evidencias/03-pruebas-con-usuarios/prueba-14.jpg)
![Prueba con usuario 15](evidencias/03-pruebas-con-usuarios/prueba-15.jpg)
![Prueba con usuario 16](evidencias/03-pruebas-con-usuarios/prueba-16.jpg)
![Prueba con usuario 17](evidencias/03-pruebas-con-usuarios/prueba-17.jpg)
![Prueba con usuario 18](evidencias/03-pruebas-con-usuarios/prueba-18.jpg)
![Prueba con usuario 19](evidencias/03-pruebas-con-usuarios/prueba-19.jpg)
![Prueba con usuario 20](evidencias/03-pruebas-con-usuarios/prueba-20.jpg)

### 7.6 Prueba de usabilidad

Cada participante contestó el formulario después de usar la app. Las capturas de las preguntas y de las respuestas están en `evidencias/04-encuesta/`, y el archivo `respuestas-anonimizadas.csv` trae todas las respuestas con los nombres reemplazados por P01 a P17.

![Preguntas del formulario](evidencias/04-encuesta/captura-preguntas.jpg)

![Respuestas del formulario](evidencias/04-encuesta/captura-respuestas.jpg)

#### Resultados

Participaron 17 estudiantes, 16 con Android y 1 con iPhone. Todos probaron el rol de estudiante.

- Calificación general promedio: 9.5 de 10.
- Probabilidad de recomendar la app, promedio: 9.3 de 10.
- 14 de 17 no tuvieron ningún problema al usar la app.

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

### 7.7 Carta de la clienta

Loreto Torres Quezada, en representación de los arrendadores de viviendas en Dolores Hidalgo, firmó una carta de agradecimiento por la entrega de la app.

- [Carta en PDF](evidencias/05-carta-del-cliente/carta-de-agradecimiento.pdf)

| Página 1 | Página 2 |
|---|---|
| ![](evidencias/05-carta-del-cliente/carta-pagina-1.jpg) | ![](evidencias/05-carta-del-cliente/carta-pagina-2.jpg) |

### 7.8 Videos

#### Video de la clienta

La clienta probó la app desde su iPhone, en la versión web, con el rol de arrendador, y nos contó su experiencia. El archivo está en el repositorio: [video-clienta.mp4](evidencias/06-video-de-la-clienta/video-clienta.mp4)

![Fotogramas del video](evidencias/06-video-de-la-clienta/fotogramas.jpg)

#### Video de cómo funciona y cómo está programada la app

Explicamos el funcionamiento de Renti y su código, parte por parte: https://youtu.be/jQyIpQLCgp0



### 7.9 Cómo mantener esta documentación

Cada vez que haya una prueba, una versión o una pantalla nueva, metemos los archivos en la carpeta que corresponda y agregamos su línea en este README. Los comandos están al final de la entrega y sirven siempre: se corren desde la raíz del repositorio.
