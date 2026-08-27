# Datos volátiles — Bolivia

> **Última verificación: 2026-08-27**
>
> Este archivo contiene TODAS las cifras que envejecen. La lógica estratégica vive en `SKILL.md`.
> Si la fecha de arriba tiene más de ~30 días, advierte al usuario antes de usar estos números
> en cualquier cálculo, y ofrécele verificarlos.

## Cómo leer la columna "Volatilidad"

| Nivel | Significado | Acción |
|---|---|---|
| 🔴 Alta | Cambia en días o semanas | **Nunca lo cites de memoria.** Pregunta al usuario el valor de hoy |
| 🟡 Media | Cambia por normativa o coyuntura, varias veces al año | Cita el valor, pero advierte que debe verificarse |
| 🟢 Baja | Estructural, cambia cada varios años | Se puede citar con confianza razonable |

---

## A. Tipo de cambio USD/BOB

| Concepto | Valor | Volatilidad | Nota |
|---|---|---|---|
| Oficial (BCB) | 6.96 Bs/USD | 🟢 Baja | Fijo desde ~2011. Artificialmente sostenido |
| Paralelo | **PREGUNTAR AL USUARIO** | 🔴 Alta | Rango histórico reciente: ha superado 10, 12, 15 Bs y más según coyuntura y especulación |
| Brecha oficial-paralelo | Variable | 🔴 Alta | Es el indicador real de estrés cambiario |

**Causa estructural:** agotamiento de Reservas Internacionales Netas (RIN). El BCB no tiene dólares
suficientes para mantener la paridad. La escasez de divisas es estructural, no coyuntural.

**Nunca inventes el paralelo.** Si el usuario no lo da, pregúntaselo. Si insiste en que uses un
número sin dártelo, indica explícitamente que es un supuesto y márcalo en el cálculo.

### Registro de valores (actualiza aquí cuando el usuario te dé un dato)

| Fecha | Paralelo (Bs/USD) | Fuente |
|---|---|---|
| _(sin registros aún)_ | | |

---

## B. Indicadores demográficos y sociales (Proyecciones INE 2024-2026)

| Indicador | Valor | Volatilidad | Nota crítica |
|---|---|---|---|
| Población total | ~12.4 millones (2026 est.) | 🟢 Baja | Crecimiento desacelerándose |
| Desempleo urbano oficial | 4.1% – 4.8% | 🟡 Media | Cifra engañosa: ~80% de la fuerza laboral es informal. El "empleo" es mayoritariamente autoempleo de subsistencia |
| Informalidad laboral | ~80% | 🟢 Baja | El dato que realmente importa para dimensionar mercado |
| Tasa de fecundidad | 2.1 hijos/mujer | 🟢 Baja | Nivel de reemplazo alcanzado. Bolivia ya no es un país de explosión demográfica |
| Esperanza de vida | ~72 años | 🟢 Baja | Sistema de salud deficiente, alta mortalidad evitable, infraestructura hospitalaria precaria |
| Pobreza moderada | ~36-39% | 🟡 Media | Concentrada en áreas rurales y periurbanas |
| Acceso a internet | ~65-70% (móvil dominante) | 🟡 Media | Smartphone es la herramienta principal. La PC de escritorio es minoritaria |
| Alfabetismo | ~94% | 🟢 Baja | Pero el alfabetismo digital funcional es mucho menor |

---

## C. Inflación y combustibles

| Concepto | Valor | Volatilidad | Nota |
|---|---|---|---|
| Inflación oficial | ~3-4% | 🔴 Alta | Artificial: sostenida por controles de precios, subvenciones y tipo de cambio fijo |
| Inflación real percibida | Significativamente mayor | 🔴 Alta | Sobre todo en alimentos, construcción e insumos importados |
| Precio del diésel subvencionado | Verificar | 🔴 Alta | El gobierno retira gradualmente la subvención a grandes consumidores (transporte pesado, agroindustria) |
| Estado de las subvenciones | En retiro gradual | 🔴 Alta | Verificar normativa vigente antes de proyectar costos logísticos |

**Consecuencia operativa:** los costos de flete, logística y transporte están en aumento permanente
e impredecible.

---

## D. Sistema financiero y crédito

| Concepto | Valor | Volatilidad | Nota |
|---|---|---|---|
| Tasa efectiva de microcrédito | 15-25% anual | 🟡 Media | Más burocracia extrema y garantías desproporcionadas |
| Liquidez del sistema | Contraída | 🟡 Media | Bancos con normativas rígidas: cupos de cartera productiva y vivienda social |

---

## E. Importación — estructura impositiva

| Concepto | Tasa | Volatilidad | Base de cálculo |
|---|---|---|---|
| Gravamen Arancelario (GA) | 0% – 40% | 🟡 Media | Sobre valor CIF (según partida arancelaria NANDINA) |
| IVA de importación | 14.94% | 🟢 Baja | Sobre (CIF + GA) |
| Almacenaje (ALBO/DAB) | Variable | 🟡 Media | Por peso/volumen y días de permanencia |
| Agente despachante | ~1.5-3% del CIF | 🟢 Baja | Honorarios + gastos operativos |
| **Carga fiscal total efectiva** | **~25-60% sobre el CIF** | 🟡 Media | Depende de la partida y del tiempo en aduana |

> El GA depende de la partida NANDINA específica. Si el usuario no la conoce, no asumas una tasa:
> indícale que debe confirmarla con su agente despachante y presenta el costeo con un rango.

### Rutas logísticas (cualitativo — 🟢 estable)

| Ruta | Ventaja | Desventaja |
|---|---|---|
| Marítima vía Arica/Iquique (Chile) | Más económica para volúmenes grandes | Lenta (2-4 meses desde Asia). Sujeta a huelgas portuarias en Chile y bloqueos internos |
| Courier internacional (DHL/FedEx) | Rápida, segura, rastreable | Costos de desaduanización extremadamente altos. Inviable para mercadería a escala |
| Courier informal/económico | Más barato | Alto riesgo. Bolibox fue suspendida por la ATT. Otras agencias similares operan en zona gris legal |
| Terrestre desde Argentina/Brasil | Alternativa para ciertos productos | Aduanas fronterizas complicadas, contrabando generalizado compite con el importador formal |

---

## F. Regímenes tributarios y umbrales

| Régimen | Para quién | Carga fiscal | Volatilidad |
|---|---|---|---|
| Régimen General | Empresas medianas y grandes | IVA 13%, IT 3% s/ventas brutas, IUE 25% s/utilidades, RC-IVA (empleados) | 🟢 Baja |
| Régimen Simplificado (RTS) | Artesanos y comerciantes minoristas | Cuota fija bimestral: Bs 47 – Bs 200 según categoría | 🟡 Media |
| Régimen Integrado (RTI) | Transporte público | Cuota fija según vehículo | 🟡 Media |
| Régimen Agropecuario (RAU) | Productores agrícolas | Cuota fija por hectárea | 🟡 Media |

### Umbrales clave

| Umbral | Valor | Volatilidad | Uso |
|---|---|---|---|
| Migración RTS → Régimen General | Bs 184,000 / año en ventas | 🟡 Media | Verificar el monto vigente con el SIN antes de aconsejar la migración |
| Capital y categorías del RTS | Escalonado por categoría | 🟡 Media | Las categorías y cuotas se actualizan por resolución normativa |

### Instituciones (🟢 estable)

| Institución | Función | Realidad operativa |
|---|---|---|
| SIN (Servicio de Impuestos Nacionales) | Recaudación tributaria | Fiscalizaciones agresivas, sistema digital (SIAT) mejorado pero burocrático |
| SEPREC (Servicio Plurinacional de Registro de Comercio) | Registro de empresas | Trámite obligatorio para formalización. Relativamente eficiente |
| ANB (Aduana Nacional de Bolivia) | Control aduanero | Ver sección de corrupción aduanera en SKILL.md |
| Gobiernos Municipales | Licencias de funcionamiento, patentes | Varían enormemente según municipio. Algunos eficientes, otros kafkianos |

---

## Fuentes para actualizar

- **INE** (ine.gob.bo) — demografía, pobreza, empleo, inflación oficial
- **BCB** (bcb.gob.bo) — tipo de cambio oficial, RIN, reportes de inflación
- **SIN** (impuestos.gob.bo) — regímenes, cuotas del RTS, umbrales, normativa
- **Aduana Nacional** (aduana.gob.bo) — arancel NANDINA, tasas, procedimientos
- **Paralelo:** no tiene fuente oficial. Se obtiene de casas de cambio, grupos de WhatsApp/Facebook
  de compraventa, o preguntando directamente. **Siempre pídeselo al usuario.**
- **Analistas económicos bolivianos en redes sociales** — para lectura de coyuntura en tiempo real

## Protocolo de actualización

Cuando el usuario dé un dato nuevo (sobre todo el paralelo):

1. Regístralo en la tabla correspondiente con fecha y fuente.
2. Actualiza la línea **Última verificación** al inicio de este archivo.
3. Usa ese valor para el resto de la conversación.
