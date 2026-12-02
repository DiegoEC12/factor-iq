# AVANCES — Integración Benchmark y Concesionarias

## Unificación de la web pública y acceso al dashboard

- [x] Se corrigió el reset del seed de MySQL para evitar `TRUNCATE` sobre tablas con claves foráneas; ahora la limpieza se hace en orden de dependencias con `DELETE` y reinicio de `AUTO_INCREMENT`.
- [x] Se consolidó la web corporativa y el dashboard de Maquinarias en la misma aplicación React, TypeScript y TanStack Start.
- [x] La ruta principal `/` muestra la web pública de Factor IQ; `/index.html` se mantiene como acceso compatible y redirige al inicio.
- [x] Se migraron las páginas públicas a rutas de la aplicación: Inicio, Nosotros, Servicios y Contacto.
- [x] Se conservaron las URLs públicas históricas bajo `/pages/*.html`, incluyendo `/pages/servicio_nube.html`, para evitar enlaces rotos durante el despliegue.
- [x] `/pages/servicio_nube.html` muestra el inicio de sesión; `/login` ofrece el mismo acceso mediante una URL moderna.
- [x] Se implementó una autenticación temporal del lado servidor con sesión mediante cookie `HttpOnly`, `SameSite=Lax` y expiración de ocho horas.
- [x] Se agregó `.env.example`; producción exige un `SESSION_SECRET` de al menos 32 caracteres y `.env` queda excluido del control de versiones.
- [x] Se usaron, solo mientras se conecta la base de datos, las credenciales de prueba heredadas: usuario `admMaqui` y contraseña `adm123`.
- [x] Al autenticarse correctamente, el usuario de Maquinarias es dirigido a `/maquinarias`.
- [x] Las rutas del dashboard (`/maquinarias`, Benchmark, Concesionarias e Indicadores) requieren una sesión válida y del cliente Maquinarias; sin ella redirigen al acceso de plataforma.
- [x] Los accesos antiguos `/benchmark`, `/concesionarias` e `/indicadores` redirigen a sus equivalentes protegidos dentro de `/maquinarias`.
- [x] El cierre de sesión elimina la sesión y devuelve al usuario a `/pages/servicio_nube.html`.
- [x] Validaciones realizadas: comprobación de TypeScript sin emisión y build de producción completados sin errores.
- [x] Corregida la separación cliente/servidor de autenticación: las funciones RPC se encuentran en `src/lib/auth.ts`, evitando el bloqueo de Vite al importar desde `src/server/` en rutas del navegador.
- [x] Revisión visual local realizada: portada pública y pantalla de acceso alineadas; inicio de sesión probado de extremo a extremo hasta el dashboard de Maquinarias.
- [x] Identidad visual separada: `icon-logo.png` se conserva para el módulo Maquinarias y su favicon; `Isotipo IQ.png` se muestra en el encabezado, pie y acceso de la web pública de Factor IQ.
- [x] El favicon cambia según el módulo activo: Factor IQ para la parte pública y el icono de Maquinarias dentro de `/maquinarias`.
- [x] Ajustada la vista de acceso: cabecera de altura estable, formulario de columna clara desde tablet y diseño de dos columnas solo en pantallas amplias para evitar cortes en laptop y tablet.
- [x] Logotipo público ajustado: solo el isotipo en móvil y solo el logotipo completo de Factor IQ desde tablet en adelante, con una altura máxima de `h-14`.
- [x] Configurado el destino de compilación para Vercel (`nitro.preset = vercel`) y añadida detección explícita de TanStack Start mediante `vercel.json`; corrige la salida previa dirigida a Cloudflare Workers.
- [x] Excluida la salida generada `.vercel/` para que Vercel compile desde el código fuente y no despliegue artefactos locales versionados.
- [x] Preparado despliegue dual: Vercel conserva su preset propio y GoDaddy compila con `node-server`, generando `.output/server/index.mjs` para `npm start`. Se añadió `GODADDY_DEPLOY.md` con los pasos de cPanel.
- [x] `npm start` ahora compila antes de iniciar, compatible con el flujo de GoDaddy Node.js Hosting (`npm install` seguido por `npm start`).

Pendiente para la siguiente fase:

- [ ] Reemplazar las credenciales temporales por usuarios, contraseñas con hash y sesiones respaldadas por MySQL.
- [ ] Configurar `SESSION_SECRET` como secreto de producción y el dominio de cookie cuando se despliegue en `factor-iq.com`.
- [ ] Incorporar roles, permisos y aislamiento de datos para nuevos clientes.

Fecha: (actualizar)

Resumen

- Base: proyecto `dashboardMaquinarias` usado como base.
- Objetivo: agregar módulos "Benchmark" y "Concesionarias" y dejar documentado el proceso.

Archivos añadidos

- `src/routes/benchmark.tsx` — nueva ruta de Benchmark (gráficos y descripción comparativa).
- `src/routes/concesionarias.tsx` — nueva ruta para ranking y drill-down por concesionaria.

Componentes y librerías reutilizadas

- `src/components/mystery/*` — `page-header`, `charts`, `primitives`, `app-sidebar` (ya integrados).
- `src/lib/mystery/*` — `calculations`, `dataset`, `filter-context`, `format`, `types` (ya integrados).

Próximos pasos / recomendaciones

1. Ejecutar instalación y levantar dev server:
   - `pnpm install` o `npm install`
   - `pnpm dev` o `npm run dev` (inicia Vite)
2. Verificar rutas en `routeTree.gen.ts` y regenerar si es necesario (TanStack Router file-routes).
3. Revisar assets y alias `@/` si hay errores de import (ajustar `tsconfig.json` / Vite).
4. Realizar pruebas manuales de navegación y filtros (abrir Benchmark y Concesionarias, probar filtrado y drill).

Notas

- Las páginas nuevas usan `useFilters()` para aplicar y navegar filtros. Al hacer click en una concesionaria se aplica el filtro de concesionaria.
- Documentar cambios adicionales que surjan durante la validación (errores runtime, assets faltantes).

Si quieres, continuo con:

- regenerar `routeTree.gen.ts` y probar `vite dev`.
- ajustar imports de assets/logo si aparece algún error.

Cambios recientes:

- Reemplazados los filtros en las páginas `Benchmark` y `Concesionarias` por un componente compacto de filtros (solo selects y botón "Limpiar filtros"). El `Resumen Ejecutivo` conserva la barra completa con logo y título.
- Eliminado el ítem "Hallazgos" del sidebar y redirigida la acción de abrir una evaluación al resumen ejecutivo.
- Eliminado el ítem "Hallazgos" del sidebar y redirigida la acción de abrir una evaluación al resumen ejecutivo.
- Eliminado el conjunto de selects de filtro embebidos en `PageHeader` (ahora el header solo muestra título y descripción). Las páginas usan ahora:

  - `Resumen Ejecutivo`: `FilterBar` (barra completa con logo y título)
  - `Benchmark` y `Concesionarias`: `CompactFilterControls` (solo selects + botón limpiar)

- `Concesionarias`: portada completa desde `insight-navigator-bk` — ranking, drill-down y panel analítico portados. El mapa de calor original fue reemplazado por el mapa usado en `Resumen Ejecutivo` (component `Heatmap` en `src/components/dash/Heatmap.tsx`), y las evaluaciones se adaptaron al formato esperado. `useFilters` se usa como fuente única de filtros. TypeScript checks pasan (`npx tsc --noEmit`).
- `Indicadores`: añadido módulo que agrupa los 12 indicadores, permite seleccionar un indicador para ver su desglose por local y muestra un sidebar con las preguntas que explican la nota (promedio y muestras). Colores de estado aplicados a los indicadores y a los locales (alto/medio/crítico). TypeScript checks pasan (`npx tsc --noEmit`).
- `Indicadores`: añadido módulo que agrupa los 12 indicadores, permite seleccionar un indicador para ver su desglose por local y muestra un sidebar con las preguntas que explican la nota (promedio y muestras). Se añadió `CompactFilterControls` para exponer los filtros globales aquí. Colores de estado aplicados a los indicadores y a los locales (óptimo ≥85%, observación 70–84%, crítico <70%). TypeScript checks pasan (`npx tsc --noEmit`).

Cambios transversales:

- Umbrales globales de estado actualizados en `src/lib/mystery/calculations.ts`: `ALTO = 0.85`, `MEDIO = 0.7` para alinear colores/semáforo en todos los módulos.

Prueba realizada: servidor dev iniciado en http://localhost:8081/ — verificar que los filtros compactos aparecen en `Benchmark` y `Concesionarias` y que el `Resumen Ejecutivo` mantiene su cabecera original.

- Corrección reciente del filtro de tipo de evaluación: se eliminó la coerción que forzaba `Ventas` al cargar y la conversión a selección simple. El selector queda en modo multi-select real con estado “Todas” por defecto, y la normalización deja preservar combinaciones válidas como `Ventas + Posventa`. Verificación: `coerceSingleTipoEvaluacion(['Ventas','Posventa'])` devuelve ambos valores y `npm run build` termina correctamente.

- Ajuste visual reciente: añadido mapeo en `src/styles.css` para las clases legacy `bg-alto|bg-medio|bg-bajo` y aliases `bg-success|bg-warning|bg-danger`, más selectores catch-all para variantes con sufijos (p. ej. `bg-danger/15`). Esto asegura que los progress bars y barras de resultado muestren los colores semáforo correctamente.
- `Indicadores`: reemplazado el listado de preguntas por los 12 indicadores del dataset. Cada indicador despliega los locales disponibles y su nota con progress bar y porcentaje.
- `Indicadores`: el aside ahora resume el indicador y local seleccionados, muestra la nota del indicador y separa las preguntas con menor resultado como puntos por mejorar y las de mayor resultado como fortalezas.
- `Indicadores`: la selección de un local ya no altera los filtros globales, conservando el contexto completo de indicadores y locales.
- Validación: `npx tsc --noEmit`, `npm run build` y ESLint aislado sobre `src/routes/indicadores.tsx` pasan correctamente. `npm run lint` global todavía reporta problemas de formato y advertencias preexistentes en otros archivos del proyecto.
- `Filtros globales`: convertidos Concesionaria, Marca, Ubicación, Indicador y Tipo de evaluación a selectores con checkboxes y selección múltiple.
- `Filtros globales`: la opción “Todas” selecciona o deselecciona el conjunto completo; el estado sin filtro se conserva como “todas” y las selecciones parciales muestran su cantidad.
- `Tipo de evaluación`: agregado con las opciones Venta, Callcenter, Seminuevos y Posventa. Las evaluaciones actuales se normalizan como Venta para preparar futuras importaciones.
- `Filtros globales`: la selección de varios indicadores filtra las evaluaciones que contienen cualquiera de esos indicadores y mantiene el cálculo de métricas existente.
- Validación de esta iteración: `npx tsc --noEmit`, `npm run build` y `npx prettier --check` pasan. ESLint dirigido conserva únicamente reglas `any` y una advertencia de Fast Refresh ya presentes en módulos existentes.
- Corrección de carga inicial: `EMPTY_FILTERS` en `src/lib/analytics.ts` vuelve a iniciar cada filtro en estado `Todas`, evitando que arrays vacíos oculten todos los datos del Resumen Ejecutivo. Al cargar la página se muestran nuevamente las métricas y las casillas aparecen marcadas.

## Cierre de tareas

- [x] Mostrar todos los datos del Resumen Ejecutivo al cargar la aplicación.
- [x] Dejar los filtros globales inicialmente en estado “Todas” con todas sus casillas marcadas.
- [x] Validar la corrección con TypeScript, diagnósticos del editor y build de producción.

## Importación Excel

- [x] Agregada la dependencia `xlsx` para leer workbooks en el navegador.
- [x] Creado `src/lib/excel-import.ts` como adaptador aislado Excel -> modelo interno.
- [x] El importador acepta encabezados normalizados en español o inglés y asigna `Venta` por defecto cuando falta el tipo de evaluación.
- [x] Agregado el control `Importar Excel` en la barra existente, sin cambiar la estructura visual de los módulos.
- [x] La carga reemplaza el dataset en memoria, actualiza filtros y recalcula el Resumen Ejecutivo.
- [x] Generado `src/data/mystery-shopping-imported.json` con el mismo formato lógico del dataset actual.
- [x] Procesado `Base_Mystery_Shopping_Consolidada (8).xlsx`: 42 evaluaciones, 434 filas de indicadores y 2494 preguntas.
- [x] Agregada la acción para restaurar el dataset original y quitar los datos importados de la sesión.
- [x] Validaciones ejecutadas: `npx tsc --noEmit`, `npx prettier --check`, `npm run data:excel` y `npm run build`.
- [x] Corrección en módulo de indicadores: discriminación única de indicadores por tipo de evaluación (`Call Center` 7 indicadores vs `Ventas/Seminuevos` 12 indicadores) evitando colisión y desfase de nombres y pesos.
- [x] Agregado botón de "Cerrar sesión" en la barra de navegación lateral (`AppSidebar`) con feedback "Cerrando sesión..." y redirección a `https://factor-iq.com/pages/servicio_nube.html`.
- [ ] Revisar visualmente los datos importados en cada ruta y definir el proveedor de base de datos.

Recomendación: mantener `mystery-shopping-imported.json` como snapshot reproducible de desarrollo y encapsular después la lectura de JSON, Excel y API detrás de un único proveedor de datos. Así la UI no dependerá del formato de origen y será posible auditar cada importación.

## Favicon público de Factor IQ

- [x] Reemplazado `public/favicon.png` por el isotipo de Factor IQ provisto para el sitio.
- [x] Configurado el cliente para conservar `/favicon.png` como URL estable en las rutas públicas; esto coincide con el favicon declarado en el HTML inicial y permite que los rastreadores lo descubran sin depender de JavaScript.
- [x] Conservado `icon-logo.png` únicamente para la experiencia interna de Maquinarias.
- [x] Verificado que el archivo público mide 48×48 px, formato admitido por Google.
- [!] `npm run lint` no pudo iniciarse por una instalación global rota de npm en el equipo (`npm-cli.js` no encontrado); no corresponde a un error del proyecto.

## Migración a Base de Datos MySQL y Arquitectura Multi-Tenant

## Refinamiento UI — Panel SuperAdmin Factor IQ

- [x] Reorganizada la interfaz de `/admin` con la misma estructura visual del portal Maquinarias: barra lateral clara, encabezado fijo, tarjetas de resumen y tablas sobre superficies blancas.
- [x] Aplicada la identidad de Factor IQ al panel administrativo: azul marino como color rector y coral como acento; se retiraron los acentos cian/violeta que no correspondían a la marca.
- [x] Ajuste final del tema light para `/admin`: la capa visual del panel usa ahora la paleta institucional de Factor IQ y el contraste claro del portal público, sin perder la estructura operativa del dashboard interno.
- [x] Revisión final de formularios y modales: drawers, wizard y ventanas de edición pasan a fondo blanco, labels oscuros y bordes claros para mantener legibilidad en light mode sin romper los bloques corporativos de marca.
- [x] Clarificados los módulos operativos: Clientes, Usuarios y accesos, Bitácora y Salud del sistema; las acciones rápidas ahora direccionan correctamente a la gestión de clientes o de accesos.
- [x] Actualizado `README.md` con alcance, módulos actuales y evolución sugerida del panel administrativo.
- [ ] Próxima iteración sugerida: filtros por fecha/cliente en bitácora, métricas temporales de uso y alertas configurables de operación.

- [x] **Detección y corrección de inconsistencias en scripts SQL (`database/`)**:
  - Se identificó que `evaluaciones` omitía el campo `tipo_evaluacion`, lo que rompía la segmentación en BD de las 22 evaluaciones de Ventas, 14 de Call Center y 6 de Seminuevos.
  - Se corrigió el catálogo truncado de `indicadores`: el seed previo contenía solo 12 registros mezclando Call Center con Ventas, perdiendo los indicadores 1..7 de Ventas (_Instalaciones y Ambiente General_, _Protocolo de atención_, etc.) y vinculando relaciones a indicadores erróneos.
  - Se actualizó `database/schema.sql` con `tipo_evaluacion` y `codigo` en `indicadores`, clave única compuesta `(proyecto_id, tipo_evaluacion, orden)` y `tipo_evaluacion` en `evaluaciones`.
- [x] **Generador reproducible de Seed SQL (`scripts/generate-sql-seed.cjs`)**:
  - Creado script que lee directamente `src/data/mystery-shopping-imported.json` (la fuente de verdad del dashboard).
  - Regenerado `database/seed_maquinarias.sql` con integridad relacional 100% verificada:
    - 1 cliente (`Maquinarias`)
    - 2 usuarios con hashes bcrypt operativos (`superadmin` con `admin123` y `admMaqui` con `adm123`)
    - 1 proyecto (`Mystery Shopping Maquinarias`)
    - 29 sucursales normalizadas
    - 19 indicadores (12 Ventas + 7 Call Center aislados por prefijo `IND_` y `IND_CAL_`)
    - 42 evaluaciones con su `tipo_evaluacion` real
    - 434 resultados en `evaluacion_indicadores`
    - 2,494 respuestas en `evaluacion_preguntas`
- [x] **Validación en MySQL Local (WAMP)**:
  - Se ejecutaron `schema.sql` y `seed_maquinarias.sql` en la base `factoriq` de MySQL 8.2 local.
  - Validada la integridad con consultas de verificación cruzada (`JOIN` de evaluaciones, indicadores y preguntas).
- [x] **Dependencias y Pool de Conexiones**:
  - Instalados `mysql2`, `bcryptjs` y `@types/bcryptjs`.
  - Corregido `src/lib/db.ts` con tipado estricto `exactOptionalPropertyTypes` y pool seguro para hosting compartido.
- [x] **Capa de Datos Híbrida (`src/lib/mystery/server-data.ts`)**:
  - Creada función de servidor `getMysteryShoppingDataFn` con consultas SQL dinámicas por cliente.
  - Implementado fallback automático y transparente a `mystery-shopping-imported.json` cuando `isDbEnabled()` sea falso o haya error de red, garantizando cero caídas.
  - Integrada la carga y rehidratación de datos en `src/routes/maquinarias.tsx`.
- [x] **Panel SuperAdmin (`src/routes/admin.tsx`)**:
  - Nueva ruta `/admin` protegida con `beforeLoad`: acceso exclusivo para usuarios con `rol === 'superadmin'`.
  - Panel visual de monitoreo: estado de MySQL, métricas relacionales (clientes, usuarios, proyectos, locales, evaluaciones, auditoría), directorio de clientes con enlaces directos a sus paneles, listado de usuarios con roles y visualizador de bitácora de auditoría.
- [x] **Validación de Compilación**:
  - `npx tsc --noEmit` completado con 0 errores.
  - `npm run build` ejecutado exitosamente generando el bundle Nitro para producción (`.output/server/index.mjs`).

## Implementación base del plan: operación central

- [x] Incorporado el módulo **Proyectos e importación**: tabla de estudios por empresa, alta de proyectos aislados y validación de Excel por hojas y encabezados existentes.
- [x] Incorporado el módulo **Soporte y tickets**: bandeja operativa, creación de tickets, prioridad y transición entre `abierto`, `en_analisis` y `resuelto`.
- [x] Añadidos controles de cabecera para perfil, estado de conexión, notificaciones y conmutador de tema mediante componentes accesibles de Radix UI.
- [x] Añadida la migración incremental `database/migrations/002_admin_operaciones.sql`; agrega roles de Editor Web y Soporte, tickets, comentarios y la estructura de contenidos web sin borrar datos.
- [x] Actualizado `database/schema.sql` para que instalaciones nuevas partan con el modelo ampliado.
- [!] La importación actual valida y conserva los datos en la sesión local. La persistencia masiva a MySQL y su aprobación editorial requieren definir la política de reemplazo/versionado del proyecto.
- [!] El modelo de CMS está preparado en base de datos, pero todavía no publica contenido en la landing: falta elegir los bloques editables y su flujo de revisión.
- [x] Validado con `npx tsc --noEmit` y `npm run build`.

## Acceso temporal del SuperAdmin en Vercel sin MySQL

- [x] Agregada la cuenta de respaldo `superadmin` / `admin123` al modo sin base de datos; crea una sesión con rol `superadmin` y redirige correctamente a `/admin`.
- [x] Conservado el acceso temporal existente `admMaqui` / `adm123` para el portal Maquinarias.
- [!] Vercel debe contar con `SESSION_SECRET` de mínimo 32 caracteres, incluso mientras MySQL no esté habilitado; las credenciales temporales deben reemplazarse antes de abrir el panel a usuarios finales.

## Importación segura e incremental de Mystery Shopping

- [x] Implementada la pantalla `/admin/importar` para el proyecto Maquinarias existente (`proyecto_id = 1`), independiente del wizard de alta de nuevas empresas.
- [x] La selección del Excel es una previsualización aislada: no escribe MySQL, no altera el dashboard y no persiste datos en `localStorage`.
- [x] La previsualización valida hojas, relaciones, códigos únicos del archivo, tipos (Ventas, Call Center, Seminuevos y Posventa), rango de puntajes/cumplimientos, fechas, asesor y referencias de indicadores/preguntas.
- [x] Se comparan códigos contra MySQL y se informa cuáles se insertarán y cuáles se omitirán; el servidor vuelve a verificar duplicados antes de escribir.
- [x] El guardado usa una transacción y solo crea evaluaciones nuevas, sucursales requeridas, indicadores por tipo y sus relaciones; ante cualquier fallo revierte toda la carga.
- [x] Eliminado el fallback silencioso del dashboard a JSON: MySQL es la fuente operativa y los estados sin conexión o sin registros se muestran explícitamente.
- [x] Extendidos los modelos compatibles con `fecha_evaluacion` y `asesor_evaluado`; el esquema de instalaciones nuevas ahora incluye `asesor_evaluado` e índice `(proyecto_id, tipo_evaluacion, fecha_evaluacion)`.
- [!] Antes de la primera importación, el módulo verifica el esquema real, la unicidad de `evaluaciones.codigo` y el proyecto `id = 1`; no habilita el guardado si alguna precondición falla.

## Corrección de Filtro Resumen Ejecutivo y Cálculo Posventa (Excel Import)

- [x] **Filtro Tipo de Evaluación**:
  - Se configuró como selección única (`singleSelect={true}`) sin opción "Todas" (`showAllOption={false}`), predeterminado a **Ventas**.
  - **Eliminación de la opción duplicada "Venta"**: Se identificó que valores vacíos o no definidos usaban fallback `"Venta"` en lugar de `"Ventas"`, y que la lista de opciones no normalizaba contra el catálogo canónico. Se estableció la lista canónica estricta `CANONICAL_TIPOS_EVALUACION` (`Call Center`, `Seminuevos`, `Ventas`, `Posventa`) y se actualizó `normalizeTipoEvaluacion` con fallback `"Ventas"`, impidiendo cualquier aparición de "Venta".
  - **Visualización clara en el botón trigger**: Se añadió `shortLabel="Tipo"` a `MultiFilterSelect.tsx` para evitar que el texto se trunque como `TI PO DE EVALUACI...`. Ahora el botón muestra de manera legible y destacada: **`TIPO: Ventas`** (o `Ventas` en pantallas pequeñas) y se actualiza inmediatamente al seleccionar cualquier canal, cerrando automáticamente el menú al elegir una opción.
  - **Sincronización reactiva del Dataset**: Se agregó `subscribeDataset` y control de versión en `filter-context.tsx` para que los filtros y el dataset reaccionen inmediatamente al cargar los datos desde MySQL.
- [x] **Causa de Posventa en 0%**: Al importar desde Excel (`safe-excel-import.ts` y `excel-import.ts`), `XLSX.utils.sheet_to_json` con `raw: false` entregaba strings formateados como `"71.35%"`. La conversión directa `Number("71.35%")` producía `NaN`, cayendo al fallback `0`.
- [x] **Corrección del Importador**:
  - Función `number()` mejorada para detectar strings con `%`, limpiar el símbolo y dividir entre 100 automáticamente.
  - Soporte de fechas en formato serial numérico de Excel en `toMysqlDate()`.
  - Actualización de pesos y nombres de indicadores en `admin.ts` con `ON DUPLICATE KEY UPDATE nombre = VALUES(nombre), peso = VALUES(peso)`.
- [x] **Reparación de Datos en MySQL**:
  - Se ejecutó script de reparación en la base local `factoriq`: se corrigieron los puntajes de las 41 evaluaciones importadas, pesos de 41 definiciones de indicadores y 436 registros de `evaluacion_indicadores`.
  - Posventa verificado con sus 3 evaluaciones: 55.00%, 63.82% y 71.35% (promedio general: **63.39%**).
  - Seminuevos: 12 evaluaciones (promedio: **35.14%**).
  - Call Center: 24 evaluaciones (promedio: **55.86%**).
  - Ventas: 44 evaluaciones (promedio: **51.47%**).
- [x] Validado con `npx tsc --noEmit` y `npm run build` sin errores.

## Módulo de Cuestionarios (Modificar y Cuestionarios Realizados)

- [x] **Submódulo Cuestionarios Realizados (`/maquinarias/cuestionarios/realizadas`)**:
  - **Corrección de visualización para Nuevos**: Se corrigió el loader y query de lectura en `questionnaire-data.ts`, permitiendo visualizar correctamente las respuestas de los 3 canales: **Nuevos** (4 encuestas), **Post Venta** (4 encuestas) y **Semi Nuevos** (2 encuestas).
  - **Filtro y búsqueda**: Se integró búsqueda rápida por correo, distrito, sede o puntaje NPS en la tabla de encuestas realizadas.
  - **Vista detallada de respuesta individual (`$respuestaId`)**: Mapeo completo de datos de identidad (correo, edad, sexo, distrito de residencia, distrito laboral, sede, motivo de visita) correlacionados con cada respuesta, preservando la estructura por bloques temáticos.
- [x] **Submódulo Modificar Cuestionarios (`/maquinarias/cuestionarios/modificar`)**:
  - **Alineación con el cuestionario real**: Se sincronizaron las preguntas, tipos de respuesta (`select`, `text`, `checks`, `scale`, `textarea`) y opciones con las encuestas operativas.
  - **Opciones de combobox restauradas**: Campos como **Edad** ahora reflejan sus opciones (`18-25`, `26-35`, `36-45`, `46-60`, `61 a más`) en lugar de opciones vacías, aplicable a Nuevos, Post Venta y Semi Nuevos.
  - **Estructura por bloques de Postventa**: Implementado ordenamiento canónico (`POSTVENTA_TEMPLATE_ORDER`) para que las 30 preguntas de Postventa agrupen correctamente los bloques de información general, instalaciones, atención asesor, servicio/entrega y experiencia.
- [x] **Migración y Limpieza de Base de Datos (`database/migrations/003_fix_questionnaire_data.sql`)**:
  - Eliminadas las preguntas 28-30 erróneamente insertadas en Nuevos y Seminuevos (exclusivas del flujo de Posventa).
  - Normalizados los tipos de respuesta y opciones en formato JSON para las 27 preguntas de Nuevos, 30 de Postventa y 27 de Seminuevos.
  - Script idempotente y probado en la base local `factoriq`.
- [x] **Cálculo de CSAT Promedio y NPS en Dashboard (`/maquinarias/cuestionarios`)**:
  - **Causa detectada**: El query SQL en `questionnaire-data.ts` filtraba códigos heredados inexistentes (`B4_P3` y `B4_P10`) y la función retornaba `null` para los KPIs globales.
  - **Corrección**: Se actualizaron las consultas para relacionar por orden de pregunta (`orden = 23` para CSAT de escala 1 a 5 y `orden = 26` para NPS de escala 0 a 10). Se integró la consulta agregada global (`csatPromedio` y `nps`) y el detalle por tarjeta de cuestionario.
  - **Visualización verificada**: Dashboard general muestra **CSAT Promedio: 4.5/5** y **NPS Promedio: 8.5/10** (sobre 10 personas evaluadas).
- [x] **Persistencia en tiempo real de nuevas encuestas**:
  - Implementada la server function `submitQuestionnaireResponseFn` en `src/lib/mystery/questionnaire-data.ts`.
  - Guarda atómicamente la cabecera en `cuestionario_respuestas` (respondente, sede, motivo, distritos, timestamp) y todos los ítems de respuesta en `cuestionario_respuesta_items` (texto, valor numérico para CSAT/NPS, arrays en JSON).
  - El botón "Finalizar" de la encuesta (`/maquinarias/cuestionarios/$tipo` y `/encuesta/$token`) ahora envía y confirma la inserción real en MySQL.
  - **Prueba End-to-End completada**: Se llenó y envió una encuesta real de prueba (`test.evaluacion@factoriq.test`), verificando que:
    1. Las métricas del dashboard se actualizaron inmediatamente: **Personas evaluadas subió de 10 a 11**, **CSAT promedio se recalculó a 4.55/5** y **NPS promedio a 8.64/10**.
    2. La nueva respuesta apareció al instante en `/maquinarias/cuestionarios/realizadas/nuevos` con su NPS `10.00`.
    3. La vista detallada (`/maquinarias/cuestionarios/realizadas/nuevos/97`) carga y presenta todas las respuestas completas por bloques.
- [x] **Navegación y Tipado Estricto**:
  - Enlaces de `app-sidebar.tsx` adaptados con parámetros tipados para TanStack Router (`params={{ tipo: "nuevos" }}`).
  - Resolución completa de requisitos TypeScript estrictos (`exactOptionalPropertyTypes`, `noUncheckedIndexedAccess`, `noPropertyAccessFromIndexSignature`).
  - Validación de compilación: `npx tsc --noEmit` **0 errores**, `npm run build` **exitoso**.
  - Verificación visual y funcional completada mediante navegador en sesión `admMaqui`.


### Sugerencias para Producción en GoDaddy

1. **Variables de Entorno en cPanel**:
   En el panel de GoDaddy Node.js Hosting, configurar:
   ```env
   DB_HOST=localhost
   DB_PORT=3306
   DB_NAME=factoriq
   DB_USER=usuario_cpanel
   DB_PASSWORD=password_cpanel
   SESSION_SECRET=generar_cadena_secreta_minimo_32_caracteres_produccion
   ```
2. **Importación inicial en GoDaddy**:
   En cPanel → phpMyAdmin (o terminal SSH):
   - Importar primero `database/schema.sql`.
   - Importar luego `database/seed_maquinarias.sql`.
3. **Credenciales iniciales**:
   - SuperAdmin: usuario `superadmin` / contraseña `admin123` (cambiar contraseña en producción).
   - Cliente Maquinarias: usuario `admMaqui` / contraseña `adm123`.
4. **Respaldo Automático**:
   Configurar una tarea cron en cPanel para ejecutar un volcado diario de la base `factoriq`:
   `mysqldump -u factoriq_user -p'password' factoriq > /home/user/backups/factoriq_$(date +\%F).sql`.

## Ajustes de UI — Resumen Ejecutivo

- [x] **Panel "Comentarios del evaluador" oculto** en `/maquinarias` (Resumen Ejecutivo): se comentó `<EvaluatorPanel />` en `src/routes/maquinarias/index.tsx` junto con su columna, y el grid pasó a una sola columna para que el contenido ocupe todo el ancho. El componente permanece en el código para poder reactivarlo.
- [x] **Rangos de color en la tarjeta "Puntaje global"** (`src/components/dash/KpiRow.tsx`): al desplegar el detalle, cada nivel (Alto / Medio / Crítico) muestra su rango junto al conteo de evaluaciones — Alto: > 70%, Medio: 50% - 70%, Crítico: < 50%.
- [x] **Rangos retirados del mapa de calor** (`src/components/dash/Heatmap.tsx`): la leyenda superior conserva los colores y ahora solo muestra las etiquetas Crítico / Medio / Alto, sin porcentajes.

## Ajustes de UI — Benchmark, Concesionarias, Indicadores y Resumen Ejecutivo

Fecha: 26 de noviembre de 2026

### Benchmark — mensaje comparativo con color dinámico

- [x] La frase *“Maquinarias se encuentra X puntos sobre/por debajo de la competencia”* ahora cambia **fondo y color de texto** según el signo de la brecha: verde cuando Maquinarias supera a la competencia, rojo cuando está por debajo y neutro cuando hay empate o no hay datos comparables.
- [x] El color se aplica tanto en la descripción del encabezado (`PageHeader`) como en el bloque principal del benchmark; `PageHeader.description` pasó a aceptar `ReactNode`.
- [x] Nuevas clases reutilizables en `src/styles.css`: `.benchmark-message--positive` y `.benchmark-message--negative` (fondo derivado del color semáforo con `color-mix`).

### Benchmark — filtros globales compartidos

- [x] Eliminado el bloque local *“Filtro de comparación VS”* y su estado independiente (`EMPTY_BENCHMARK_FILTERS`, filtros de competencia y lógica en cascada).
- [x] La página ahora consume `useFilters()` y `CompactFilterControls`, igual que Resumen Ejecutivo, Concesionarias e Indicadores: concesionaria, marca, ubicación, indicador y tipo de evaluación.
- [x] La selección realizada en Benchmark se conserva al navegar a los demás módulos y viceversa.
- [x] Se mantiene el ordenamiento del gráfico de mancuernas (brecha absoluta, ventaja Maquinarias, ventaja competencia, mayor/menor resultado) y las listas de brechas positivas/negativas.
- [x] Al abrir un indicador desde Benchmark ya no se inyectan filtros propios de la página.

### Concesionarias — recomendaciones en el panel flotante

- [x] Diagnosticado que la base `factoriq` trae `recomendaciones` en `NULL` para la mayoría de evaluaciones importadas (el Excel de origen no incluye esa columna en esos meses).
- [x] Agregada la función `recommendationsForEvaluation` en `src/lib/analytics.ts`: usa `recomendaciones` cuando existe y, si no, extrae las recomendaciones embebidas en el resumen de la visita (listas con `*` o frases de cierre con verbos de acción).
- [x] La pestaña **Recomendaciones** vuelve a mostrar contenido e indica *“Extraídas del resumen de la visita”* cuando el texto es derivado.
- [x] Si no hay resumen ni recomendaciones, se muestra un mensaje explícito en lugar de una tarjeta vacía.
- [x] La etiqueta de cada evaluación ahora incluye marca, ubicación, tipo de evaluación y mes para distinguir visitas repetidas.

### Indicadores — detalle agrupado por evaluación

- [x] El panel lateral agrupa las preguntas **por evaluación** del local, eliminando la duplicación que aparecía cuando una sede tenía más de una visita.
- [x] Agregado un selector compacto **“Evaluación X de Y”** con flechas anterior/siguiente; el puntaje del indicador y las preguntas se recalculan para la evaluación seleccionada.
- [x] El índice se reinicia al cambiar de indicador o local y el selector se oculta cuando solo existe una evaluación.

### Resumen Ejecutivo — tarjetas Mejor y Menor evaluación

- [x] Las tarjetas **“Mejor evaluación”** y **“Menor evaluación”** ya no despliegan el comentario/resumen del evaluador.
- [x] Al desplegarlas muestran los **3 indicadores más relevantes** de esa visita: *Fortalezas de la visita* (mayor cumplimiento) y *Oportunidades de la visita* (menor cumplimiento), con porcentaje y color semáforo.
- [x] Si la evaluación no tiene resultados por indicador, la tarjeta queda vacía: no muestra la flecha, no es clicable y no aparece texto de relleno.

### Resumen Ejecutivo — benchmark y panel del evaluador

- [x] **Benchmark general obedece los filtros en ambos lados**: se eliminó el cálculo que mantenía fijo el puntaje de Maquinarias y solo filtraba a la competencia. Ahora `BenchmarkPanel` recibe el mismo conjunto filtrado (`filterEvaluaciones`) que el resto del dashboard, de modo que Maquinarias, Competencia, brecha, conteo de visitas y brecha por indicador cambian juntos. También se retiraron los imports `EMPTY_FILTERS` y `MARCA_PROPIA` que solo servían a esa lógica.
- [x] **Panel “Comentarios del evaluador” sin pestañas**: al seleccionar un local en el ranking o en el mapa de calor, los indicadores de la visita se muestran directamente debajo del encabezado. Se eliminó la barra de pestañas (solo quedaba “Indicadores”) y el estado `tab`, por lo que ya no hace falta un clic adicional.
- [x] Se conserva el selector *“Evaluación X de Y”* para locales con varias visitas y el mensaje guía cuando no hay local seleccionado.

### Archivos modificados

- `src/routes/maquinarias/benchmark.tsx`
- `src/routes/maquinarias/concesionarias.tsx`
- `src/routes/maquinarias/indicadores.tsx`
- `src/routes/maquinarias/index.tsx`
- `src/components/dash/KpiRow.tsx`
- `src/components/dash/EvaluatorPanel.tsx`
- `src/components/mystery/page-header.tsx`
- `src/lib/analytics.ts`
- `src/styles.css`

### Validación

- [x] `npx tsc --noEmit` sin errores en los archivos modificados.
- [x] `npm run build` completado correctamente (salida Nitro).
- [x] ESLint y Prettier aplicados sobre los archivos tocados sin errores.

## Actualización — Importación por `origen_canal`, C y P y administración de BD

Fecha: 2 de diciembre de 2026

- [x] El importador `scripts/import-maquinarias-xlsx.cjs` utiliza exclusivamente la columna `origen_canal` del Excel para clasificar las evaluaciones.
- [x] Agregado el tipo canónico **C y P**, separado de **Postventa**, con normalización de `cyp` y códigos de indicadores `IND_CYP_XX`.
- [x] Reactivados y documentados los cinco tipos disponibles en los filtros: **Ventas**, **Call Center**, **Seminuevos**, **Postventa** y **C y P**.
- [x] Actualizado el importador seguro del navegador y la lógica administrativa para reconocer C y P sin degradarlo a Ventas o Postventa.
- [x] Regenerado `database/seed_maquinarias_from_excel_13.sql` a partir de `Base_Mystery_Shopping_Consolidada (13).xlsx`.
- [x] Conteos verificados: 66 Ventas, 34 Call Center, 18 Seminuevos, 15 Postventa y 5 C y P; 138 evaluaciones, 1,446 indicadores, 7,292 preguntas y 42 sucursales.
- [x] El SQL elimina primero los datos operativos del proyecto dentro de una transacción y conserva estructura, usuarios, permisos y accesos.
- [x] README actualizado con arquitectura operativa, administración de datos, procedimiento de importación, comandos y estado actual del proyecto.
- [x] Validado con `node --check`, ESLint dirigido y `npm run build` sin errores.

## Corrección de evaluación inválida — Call Center

Fecha: 2 de diciembre de 2026

- [x] Identificada como inválida la evaluación `EV_CAL_10_3DC61460BD7E`.
- [x] Creado `database/remove_invalid_evaluation_ev_cal_10_3dc61460bd7e.sql`, que elimina sus preguntas, resultados de indicadores y cabecera dentro de una transacción, conservando la estructura de la base.
- [x] Actualizado `scripts/import-maquinarias-xlsx.cjs` con una lista de exclusión permanente para evitar que la evaluación vuelva a importarse en futuras cargas.
- [x] Regenerado `database/seed_maquinarias_from_excel_13.sql`: 137 evaluaciones, 1,439 indicadores y 7,264 preguntas.
- [x] Validado el importador con `node --check` y ESLint.
