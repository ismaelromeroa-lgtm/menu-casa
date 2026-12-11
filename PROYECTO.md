# Proyecto menu-casa

> Documento de referencia. Leerlo al empezar cada conversación y actualizarlo al cerrar cada módulo.
> El repositorio es PÚBLICO: no guardar aquí nombres, datos personales, dietas ni claves secretas.

## Cómo trabajar
- El usuario no tiene experiencia técnica: guiarle paso a paso, en español, dando solo los pasos del momento.
- Avanzar por módulos. Cerrar cada uno tras probarlo en el móvil. Avisar de cuándo abrir un chat nuevo y dar el mensaje exacto para pegar.
- Usar el mínimo de plataformas.

## Infraestructura
- App web instalable en iPhone (añadir a pantalla de inicio). HTML, CSS y JavaScript sin paso de compilación.
- GitHub: código y publicación (GitHub Pages).
- Supabase: datos, acceso de las dos personas y sincronización. Datos protegidos con RLS.

## Requisitos
- Planificar solo comidas y cenas, de lunes a viernes. Dos personas, raciones de tamaño similar.
- Antes de generar: indicar qué comidas y cenas hay que planificar para cada persona (marcando las que se hacen fuera).
- Se cocinan justo las raciones planificadas. Un plato puede repartirse en varios días (máximo 5 días en nevera). Nunca se planifica congelar ni sobras.
- Cada plato se etiqueta como persona A, persona B o ambos. Pueden comer platos distintos el mismo día.
- Catálogo de platos propio, con notas, pasos y cantidades editables a mano.
- Variedad entre semanas.
- Fijar platos y rehacer el resto hasta cerrar el menú.
- Lista de la compra a partir del menú, descontando los básicos que siempre hay en casa.
- Máximo de cosas configurables (personas, raciones, electrodomésticos, básicos, reglas).
- Vista semanal sencilla, bonita y legible de un vistazo.
- Nevera e IA: fase posterior. Dejar preparada la infraestructura (tabla de nevera y función de servidor), sin desarrollarla ni generar costes.

## Módulos
| # | Módulo | Se cierra cuando | Estado |
|---|---|---|---|
| 0 | Base: cuentas, acceso e instalación | Un cambio en un móvil aparece en el otro | CERRADO |
| 1 | Ajustes | Se puede cambiar todo desde la app | CERRADO |
| 2 | Platos y recetas | El catálogo está cargado y revisado | EN CURSO |
| 3 | Planificador | Sale una semana que convence | Pendiente |
| 4 | Vista semanal (diseño) | Se lee de un vistazo | Pendiente |
| 5 | Lista de la compra | Se hace una compra real con ella | Pendiente |
| 6 | Nevera e IA | Fase posterior | Aplazado |

## Pasos del módulo 0
- [x] Cuenta de GitHub y repositorio
- [x] Conexión con Claude (con permiso de escritura)
- [x] Proyecto en Supabase (URL y clave pública en config.js)
- [x] Primera versión de la app y publicación en GitHub Pages
- [x] Usuarios (registro cerrado) y sincronización probada en los dos móviles

## Lecciones técnicas
- En Supabase, cada tabla nueva necesita además de RLS un `grant ... to authenticated`; si no, la app recibe "permission denied for table". Incluirlo siempre en los scripts SQL.

## Estado actual (2026-12-11)
- Módulos 0 y 1 cerrados. App publicada en GitHub Pages, instalada en los dos iPhone, login con email y contraseña, sincronización probada.
- Estructura: `index.html` (app), `config.js` (URL y clave pública de Supabase), `manifest.json`, `icons/`, `sql/` (scripts numerados que el usuario pega en Supabase > SQL Editor). Ejecutados: `00_base.sql`, `01_ajustes.sql`.
- La app tiene barra inferior con dos pestañas: "Semana" (vacía, para el módulo 3) y "Ajustes".
- La tabla de prueba `notas_prueba` ya está borrada.
- Flujo para cambios de base de datos: Claude escribe `sql/NN_nombre.sql` en el repo, el usuario lo copia desde GitHub (botón "Copy raw file") y lo ejecuta en Supabase.
- Flujo para cambios de código: Claude hace commit directo en `main`; GitHub Pages se actualiza en 1-2 minutos (recargar la app, cerrándola del todo).
- Antes de publicar, Claude prueba la app en un navegador simulado con un sustituto de Supabase en memoria.

## Datos de ajustes (módulo 1)
- `ajustes` (clave -> valor jsonb): `personas` {A,B} nombres; `raciones` {A,B} (1 = ración normal, pasos de 0,5); `dias` (lun..dom); `comidas` (comida, cena); `max_dias_nevera` (5); `max_veces_mismo_plato` (comidas o cenas por semana con el mismo plato, 3); `semanas_sin_repetir` (2).
- `electrodomesticos` (nombre, disponible), `basicos` (nombre), `reglas` (categoria, tipo min/max, veces por semana). Nombres únicos sin distinguir mayúsculas.
- Las categorías de `reglas` (Pescado, Legumbre, Carne roja...) deben coincidir con las etiquetas de categoría de los platos del módulo 2. En el módulo 3 se decide si "veces" cuenta comidas/cenas o platos cocinados.

## Módulo 2 (platos y recetas): alcance previsto
Catálogo propio de platos: nombre, para quién (A, B o ambos), categorías (las de las reglas), raciones que salen, días que aguanta en nevera, electrodomésticos que necesita, ingredientes con cantidad y unidad, pasos y notas. Alta, edición y borrado desde la app. Carga inicial del catálogo y revisión.

## Progreso del módulo 2 (2026-12-12)
- [x] `sql/02_platos.sql` ejecutado (tablas `platos` y `plato_ingredientes`, con RLS y grant).
- [x] Pestaña "Platos" en la app: lista con buscador, alta, edición y borrado (ingredientes con cantidad y unidad, pasos, notas, categorías, electrodomésticos, activo/oculto).
- [ ] Probar la pestaña en el móvil.
- [ ] Carga inicial del catálogo (mezcla: lista del usuario + propuestas; platos rápidos y normales, de menos de 60 min). Pendiente: el usuario pasa su lista de platos.
- [ ] Revisión del catálogo y cierre del módulo.
- Datos: `platos` (nombre, para A/B/ambos, categorias text[], raciones, dias_nevera 1-5, tiempo_min, electrodomesticos text[] con nombres, pasos, notas, activo); `plato_ingredientes` (plato_id, nombre, cantidad nullable = al gusto, unidad, orden).
