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
| 0 | Base: cuentas, acceso e instalación | Un cambio en un móvil aparece en el otro | En curso |
| 1 | Ajustes | Se puede cambiar todo desde la app | Pendiente |
| 2 | Platos y recetas | El catálogo está cargado y revisado | Pendiente |
| 3 | Planificador | Sale una semana que convence | Pendiente |
| 4 | Vista semanal (diseño) | Se lee de un vistazo | Pendiente |
| 5 | Lista de la compra | Se hace una compra real con ella | Pendiente |
| 6 | Nevera e IA | Fase posterior | Aplazado |

## Pasos del módulo 0
- [x] Cuenta de GitHub y repositorio
- [x] Conexión con Claude (con permiso de escritura)
- [x] Proyecto en Supabase (URL y clave pública en config.js)
- [ ] Primera versión de la app (subida) y publicación en GitHub Pages
- [ ] Usuarios y sincronización probada en los dos móviles

## Lecciones técnicas
- En Supabase, cada tabla nueva necesita además de RLS un `grant ... to authenticated`; si no, la app recibe "permission denied for table". Incluirlo siempre en los scripts SQL.
