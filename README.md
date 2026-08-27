# Contexto Boliviano — Skill para Claude Code

Una skill especializada que **contextualiza automáticamente el asesoramiento** sobre negocios, emprendimiento, finanzas, importación, aduanas, tributación y marketing **en la realidad boliviana actual** — informalidad estructural, crisis cambiaria, conflictos sociales y reglas no escritas.

Diseñada para **Cochabamba** en particular, pero aplicable a todo Bolivia. Trae datos volatilidad marcada y lógica que no envejece.

---

## ¿Qué hace?

La skill te proporciona un **marco de referencia estratégico y operativo** que captura:

- **Macroeconomía:** crisis cambiaria (oficial vs. paralelo), inflación reprimida, diésel subvencionado.
- **Sociología:** viveza criolla, bloqueos de carreteras, regionalismos (collas, cambas, qhochalos, chaqueños) y la centralidad de la confianza personal.
- **Logística:** rutas, aranceles, corrupción aduanera, riesgos de bloqueo, contingencias realistas.
- **Tributación:** regímenes progresivos (RTS → Régimen General → SRL/SA), formalización sin matar el flujo de caja.
- **Marketing:** qué canales y tonos funcionan en cada región (WhatsApp es #1, Google Ads es casi inútil).
- **Sectores:** dónde hay oportunidades reales en Cochabamba (gastronomía, servicios digitales, e-commerce local, educación técnica).

**Ejemplo de uso:** le preguntás "costéame esta importación desde China" y automáticamente:
1. Te pide el dólar paralelo actual (no inventa un número).
2. Calcula con ese paralelo + 15-20% de contingencia.
3. Suma +5-10% de margen aduanero por imprevistos.
4. Incluye +10-15% de volatilidad en flete por diésel.
5. Te advierte sobre tiempos 30-50% más largos, riesgo de bloqueo, stock de seguridad.

---

## Instalación

### Opción 1: Descarga manual (para GitHub)

1. Descarga los archivos:
   ```
   contexto-boliviano/
   ├── SKILL.md
   └── references/
       └── datos-volatiles.md
   ```

2. Copia la carpeta a tu directorio de skills de Claude Code:
   - **Linux/Mac:** `~/.claude/skills/contexto-boliviano/`
   - **Windows:** `%USERPROFILE%\.claude\skills\contexto-boliviano\`

3. Reinicia Claude Code. La skill debería aparecer en `/skill-doctor` o al listar skills disponibles.

### Opción 2: Copia del repositorio

Si clonas el repo, el árbol será:

```
repo/
└── contexto-boliviano/
    ├── README.md              (este archivo)
    ├── DESCRIPCION.txt        (resumen corto)
    ├── SKILL.md               (la skill en sí)
    └── references/
        └── datos-volatiles.md (datos actualizables)
```

Copia solo la carpeta `contexto-boliviano/` a `~/.claude/skills/`.

---

## Uso

### Invocación manual

```bash
/contexto-boliviano
```

Esto carga la skill de forma explícita. Útil cuando quieres asegurar que está activa.

### Invocación automática

La skill se carga sola cuando mencionas:

- **Ubicaciones:** Bolivia, Cochabamba, CBBA, Santa Cruz, La Paz, El Alto, Tarija
- **Conceptos económicos:** dólar paralelo, tipo de cambio paralelo, aduana, importar a Bolivia
- **Instituciones y procesos:** SIN, SEPREC, NIT, RTS (Régimen Simplificado), agente despachante, bloqueo de carreteras
- **Léxico boliviano:** caserito, yapa, contrabando, bolivianos (Bs)
- **Acciones:** costear, presupuestar, fijar precios, importar mercadería, formalizar negocio, hacer marketing en Bolivia

También se auto-invoca si el contexto del proyecto es boliviano (ej. SMILE IMPORTER, negocios en Cochabamba) aunque no nombres el país explícitamente.

### Ejemplos de uso

#### Ejemplo 1: Costeo de importación

**Tú:**
> Necesito costear una importación de 100 unidades de un producto de China. El precio CIF es $500 USD. ¿Cuál es el costo final en Bs?

**Skill (automáticamente):**
1. Pregunta el dólar paralelo actual (no asume ningún número).
2. Busca la partida arancelaria NANDINA (te pide que verifiques o te da un rango).
3. Calcula: CIF × dólar paralelo + GA + IVA sobre (CIF+GA) + almacenaje + despachante.
4. Suma +5-10% "margen aduanero" por imprevistos.
5. Suma +10-15% logístico por volatilidad del diésel.
6. Incluye +15-20% como escenario de estrés (qué pasa si el paralelo sube).
7. Te advierte: tiempos de entrega 2-4 meses, riesgo de bloqueo, necesitas stock de 2-4 semanas de seguridad.

#### Ejemplo 2: Formalización de un negocio

**Tú:**
> Tengo una venta mensual de Bs 8,000. ¿Me conviene formalizarme? ¿Con qué régimen empiezo?

**Skill:**
1. Advierte que el Régimen General cobra IT (3% sobre ventas brutas) aun si pierdes dinero.
2. Recomienda **RTS (Régimen Simplificado)** primero — cuota fija mínima, mínima burocracia.
3. Te muestra la tabla de cuotas (📊 en datos-volatiles.md).
4. Te advierte cuándo migrar (cuando ventas superen Bs 184,000 o necesites facturar a corporativos).
5. Te explica Fase 1 (validación), Fase 2 (crecimiento), Fase 3 (consolidación).

#### Ejemplo 3: Marketing en Cochabamba

**Tú:**
> Tengo un restaurante en Cochabamba. ¿Cómo hago marketing?

**Skill:**
1. Ranking de canales: WhatsApp Business (★★★★★) > Facebook Marketplace (★★★★★) > TikTok (★★★★) > Instagram (★★★) > Radio (★★★) > Google Ads (★★).
2. Tono: énfasis en abundancia ("porción generosa", "más por menos"), calidad artesanal ("hecho con cariño"), cercanía ("somos de acá"), yapa y fiado.
3. La clave: boca a boca y "caseriteo" (trato personalizado a clientes habituales).
4. Evita: lenguaje corporativo frío, campañas "nacionales" sin adaptación regional.

#### Ejemplo 4: Análisis regional (Santa Cruz vs. Cochabamba)

**Tú:**
> ¿Hay diferencias culturales que debo saber si expando de Cochabamba a Santa Cruz?

**Skill:**
Tabla completa de las Cuatro Bolivias:
- **Cochabamba (Qhochalos):** comerciantes duros, responden a abundancia y boca a boca.
- **Santa Cruz (Cambas):** rápidos, modernos, valoran imagen y estatus. Motor económico.
- **La Paz/El Alto (Collas):** confianza lenta pero leal, tradición, precio justo.
- **Tarija (Chaqueños):** identidad propia, nicho con poder adquisitivo.

---

## Estructura de archivos

### SKILL.md (la regla)

Contiene:
- 8 reglas de oro operativas (Dólar Paralelo Primero, Logística Resiliente, Aduanas con Realismo, Marketing Localizado, Formalización Progresiva, Transparencia, Sensibilidad Cultural, Fuentes).
- Análisis sociológico (viveza criolla, bloqueos, regionalismos, confianza).
- Marco de importación, tributación y negocios.
- Estrategias para Cochabamba.

**No contiene números específicos** porque envejecen. Los punteros apuntan a `references/datos-volatiles.md`.

### references/datos-volatiles.md (los datos)

Contiene:
- Tipo de cambio oficial y paralelo (🔴 PREGUNTAR AL USUARIO para el paralelo).
- Indicadores demográficos del INE.
- Inflación, diésel, combustibles.
- Tasas de crédito.
- Estructura impositiva (GA, IVA 14.94%, almacenaje, despachante).
- Rutas logísticas.
- Regímenes tributarios (RTS, Régimen General, etc.).
- Umbrales (Bs 184,000).
- Instituciones (SIN, SEPREC, ANB, gobiernos municipales).

Cada dato lleva:
- **Volatilidad** (🔴 alta / 🟡 media / 🟢 baja).
- **Última verificación:** 2026-08-27.
- **Protocolo:** si tiene más de ~30 días, se advierte al usuario antes de usarlo.

---

## Protocolo de actualización

Si los datos cambian:

1. **Solo edita `references/datos-volatiles.md`**, nunca `SKILL.md`.
2. Actualiza la línea **Última verificación** arriba del archivo.
3. Cambia la fecha (hoy es 2026-08-27; si es 2026-09-30, actualiza).
4. Si sabes que un número es viejo (ej. el paralelo fue dado hace 2 meses), marca el dato con una nota.

La skill leerá automáticamente los nuevos valores. No hay que reiniciar.

---

## Requisitos

- **Claude Code** (cli, desktop, web app, o extensión IDE).
- Acceso a la carpeta `~/.claude/skills/` del sistema (permisos de escritura).
- No hay dependencias externas.

---

## Limitaciones conocidas

1. **El dólar paralelo no tiene fuente oficial.** La skill te **obliga** a preguntarlo. Si insistes en que calcule sin dártelo, marca el número como supuesto explícito.

2. **Las cifras envejecen.** La skill está diseñada para degradar elegantemente: si el archivo de datos tiene >30 días, avisa antes de calcular.

3. **Los regionalismos están en la skill, no son datos.** Las diferencias entre collas, cambas y qhochalos son estructurales, no cambian mes a mes.

4. **No reemplaza a un contador o abogado boliviano.** Es un asesor contextual. Para formalización o aduanas reales, necesitas profesionales locales.

---

## Casos de uso reales

- **Emprendedor que quiere vender en Cochabamba:** entiende mercado, márgenes, marketing.
- **Importador:** costea realista, no te sorprenden las aduanas.
- **Consultor/asesor:** tienes un marco para explicarle a clientes bolivianos por qué sus números no cierran (inflación real vs. oficial, tipo de cambio real vs. oficial).
- **Quien se formaliza:** decide cuándo y con qué régimen, evita sorpresas fiscales.
- **Quien expande regionalmente:** adapta tu estrategia a cada región.

---

## Contribuciones y feedback

Si encuentras datos desactualizados o tienes sugerencias:

1. Abre un issue con el dato específico, la fecha en que lo verificaste, y la fuente.
2. Propuestas de nuevas secciones (ej. logística hacia mercados MERCOSUR, análisis de costos de energía) son bienvenidas.
3. Correcciones a la sociología o referencias teóricas: menciona el autor o estudio.

---

## Licencia

Esta skill está bajo [especificar licencia — ej. MIT, CC-BY, etc.]. Úsala libremente, adapta a tu contexto, comparte con otros.

---

## Autor y mantenimiento

Creada: 2026-08-27.
Mantenedor: [tu nombre/equipo].
Última actualización de datos: 2026-08-27.

---

## Links útiles

- **INE (Instituto Nacional de Estadística):** ine.gob.bo
- **BCB (Banco Central de Bolivia):** bcb.gob.bo
- **SIN (Servicio de Impuestos Nacionales):** impuestos.gob.bo
- **Aduana Nacional:** aduana.gob.bo
- **Académicos bolivianos recomendados:**
  - Silvia Rivera Cusicanqui (sociología, colonialismo interno)
  - Félix Patzi (sociología política)
  - Luis Tapia (movimientos sociales)

---

## Changelog

### v2.0.0 (2026-08-27)
- Separación de datos (SKILL.md) de cifras volátiles (references/datos-volatiles.md).
- Adición de semáforo de volatilidad (🔴/🟡/🟢) en cada dato.
- Protocolo de actualización formalizado.
- Adición de "Regla 0: Datos frescos antes que memoria".

### v1.0.0 (2026-08-27)
- Lanzamiento inicial.
