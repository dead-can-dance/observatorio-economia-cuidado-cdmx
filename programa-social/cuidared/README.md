# MatchAssist

Plataforma web y móvil que conecta a personas que necesitan cuidado con personas cuidadoras de su misma zona
y que **remunera el cuidado que hoy se hace sin pago**. Es el programa de innovación social del proyecto
integrador de 7.º semestre, Licenciatura en Ciencias de Datos para Negocios (UNRC), que forma parte del
[Observatorio de la economía del cuidado](https://github.com/dead-can-dance/observatorio-economia-cuidado-cdmx).

> Prototipo académico: las cuentas y los datos son de ejemplo y el pago es simulado.

> Antes se llamaba CuidaRed. El repositorio, la dirección publicada y el paquete interno conservan el nombre `cuidared` para no romper los enlaces.

## Pruébala en línea

| Qué | Dirección |
|---|---|
| **App (computadora y celular)** | https://karenitzelsanchez41-rgb.github.io/cuidared/ |
| Documentación interactiva de la API | https://cuidared-api.onrender.com/docs |
| Comprobación del servidor | https://cuidared-api.onrender.com/health |

Para probarla, crea una cuenta con datos inventados. Necesitas dos perfiles para ver el recorrido completo:
uno que *necesita cuidado* y otro que *puede cuidar* (usa una ventana de incógnito para tener ambas sesiones a la vez).

**Nota:** el servidor usa un plan gratuito que se duerme tras 15 minutos sin uso. La primera vez que se abre puede
tardar cerca de un minuto en responder; después funciona con normalidad.

## Qué hace

1. **Quien necesita cuidado** (y paga) publica una solicitud: tipo de cuidado, horario, zona y presupuesto por hora.
2. **Quien cuida** publica su servicio con su rango de tarifa por hora.
3. La app calcula la **coincidencia** (0 a 100) por tipo de cuidado, zona y precio, y explica *por qué coincide*.
4. Quien contrata **desliza** las tarjetas: a la derecha muestra interés, a la izquierda descarta.
5. Quien cuida **acepta** la solicitud; solo entonces se comparte el contacto.
6. Se da **seguimiento**: la persona cuidadora registra horas, quien contrata las confirma, se calcula el **pago simulado**
   (horas × tarifa acordada), y ambas hacen un check-in de seguridad y una evaluación de 1 a 5.

El enfoque es remunerar el cuidado no pagado; no es exclusivo para mujeres.

## Cómo está hecha

| Parte | Tecnología | Carpeta | Dónde está publicada |
|---|---|---|---|
| App | Flutter (web, Android, iOS) | `mobile/` | GitHub Pages |
| Servidor (API) | Python + FastAPI | `backend/` | Render |
| Base de datos | PostgreSQL | — | Neon |
| Pruebas automáticas | pytest + GitHub Actions | `backend/tests/` | GitHub |

Detalles de la publicación en [docs/06-despliegue.md](docs/06-despliegue.md).

## Ejecutarla en tu computadora

**Servidor y base de datos** (requiere Docker Desktop):

```bash
cp .env.example .env        # en Windows: copy .env.example .env
docker compose up --build
```
- Comprobación: http://localhost:8000/health
- Documentación interactiva de la API: http://localhost:8000/docs

**App** (requiere Flutter):

```bash
cd mobile
flutter pub get
flutter run -d chrome
```

Para apuntar la app a otro servidor: `flutter run -d chrome --dart-define=API_URL=https://mi-api.onrender.com`.

## Pruebas

```bash
cd backend
pip install -r requirements-dev.txt
pytest
```

Las pruebas también se ejecutan solas en GitHub Actions con cada cambio que se sube.

## Documentación

- [Instalación en Windows](docs/01-instalacion-windows.md)
- [Alcance y reglas del MVP](docs/00-alcance-mvp.md)
- [Modelo de datos y endpoints](docs/02-modelo-de-datos.md)
- [Matching, precio y deslizamiento](docs/03-matching.md)
- [App Flutter: pantallas, datos reales y de ejemplo](docs/04-app-flutter.md)
- [Seguimiento, horas y pago simulado](docs/05-seguimiento-horas-pago.md)
- [Publicación en internet](docs/06-despliegue.md)
- Evidencias de funcionamiento: [docs/evidencias](docs/evidencias/README.md)

## Estado

| Paso | Contenido | Estado |
|---|---|---|
| 1 | Alcance y repositorio | Hecho |
| 2 | Backend base: datos y autenticación | Hecho |
| 3 | Backend de matching y deslizamiento | Hecho |
| 4 | Backend de seguimiento, horas y pago simulado | Hecho |
| 5 | App Flutter base | Hecho |
| 6 | App Flutter, flujos principales | Hecho |
| 7 | Publicación en internet (URL pública) | Hecho |
| 8 | Documentación final y video de demostración | En curso |

## Limitaciones y trabajo futuro

Esto es un prototipo. Aún no incluye:

- verificación de identidad ni referencias de las personas cuidadoras;
- distancia en kilómetros ni filtros de accesibilidad (faltan datos reales que los respalden);
- chat dentro de la app ni notificaciones;
- check-in automático a los 7 días;
- pagos reales con un proveedor autorizado;
- un aviso de privacidad revisado por un especialista legal (el actual es un borrador).

También queda pendiente conectar la plataforma con el Observatorio, de modo que sus indicadores de brecha de
cuidado (por AGEB) alimenten los criterios de coincidencia.

## Equipo

Karen Itzel Sanchez Sanchez, a cargo del programa social (MatchAssist). El proyecto completo y el equipo del
Observatorio están en el [repositorio del Observatorio](https://github.com/dead-can-dance/observatorio-economia-cuidado-cdmx).

## Licencia

Proyecto académico. No tiene licencia para uso comercial.
