# Contribuyendo a Contexto Boliviano

¡Gracias por querer contribuir! Hay varias formas de hacerlo.

## Tipos de contribuciones

### 1. Reportar datos desactualizados

**Caso:** El tipo de cambio paralelo está viejo, el precio del diésel cambió, o una tasa impositiva se modificó.

**Cómo:**
1. Abre un issue llamado: `[DATO] Paralelo a X Bs/USD (2026-09-15)` o `[DATO] RTS cuota cambió a Z Bs`
2. Incluye:
   - El dato específico que cambió
   - La fecha en que lo verificaste
   - La fuente (link a INE, BCB, SIN, o la fuente que tengas)
   - El valor nuevo

**Ejemplos:**
```
[DATO] Dólar paralelo sube a 11.50 Bs/USD
Fecha: 2026-09-15
Fuente: Mi contacto en casa de cambio + confirmado en grupos FB de CBBA
```

```
[DATO] Cuota RTS actualizada (resolución SIN 2026-09)
Fecha: 2026-09-10
Fuente: https://impuestos.gob.bo/...
Categoría 1: Bs X (era Bs Y)
```

### 2. Sugerir nuevas secciones

**Caso:** Falta un tema importante, ej. "cómo contratar empleados formalmente", "conflictos laborales en Bolivia", "exportación desde Bolivia".

**Cómo:**
1. Abre un issue: `[SUGERENCIA] Agregar sección de Recursos Humanos`
2. Explica por qué es importante
3. Si tienes material o fuentes, comparte

**Ejemplo:**
```
[SUGERENCIA] Agregar sección: Relación laboral y seguridad social

Bolivia tiene reglas específicas para contratación. Muchos emprendedores
no saben que el seguro de salud (SUMI/SFP) es obligatorio, que el descuento
del IVA en facturas es automático, etc.

Referencias: Código Laboral, normativa SUMI, estatutos de SEFP.
¿Podríamos agregar una sección sobre esto?
```

### 3. Correcciones a la lógica estratégica

**Caso:** Una de las 8 reglas no tiene sentido, o hay un error conceptual.

**Cómo:**
1. Abre un issue: `[LOGICA] La Regla 4 (Marketing) tiene un error en...`
2. Explica el error
3. Sugiere la corrección

**Ejemplo:**
```
[LOGICA] Regla 4: WhatsApp no es el canal #1 en La Paz

Tras trabajar en El Alto durante 6 meses, encontré que Facebook Marketplace
es más efectivo que WhatsApp Business en segmentos populares. La gente
accede a FB más fácilmente.

¿Podríamos revisar el ranking de canales por región?
```

### 4. Mejorar la redacción o claridad

**Caso:** Un párrafo es confuso, un título no es descriptivo, hay faltas de ortografía.

**Cómo:**
Abre un issue o, si es pequeño, manda un PR directamente.

### 5. Traducción a otros idiomas

**Caso:** Quieres traducir la skill al quechua, aymará, o inglés.

**Cómo:**
1. Abre un issue: `[TRADUCCION] Agregar versión en inglés`
2. Coordina conmigo para no duplicar trabajo
3. Traduce `SKILL.md` y `README.md` (los números dejan el archivo de referencia sin traducir, porque cambian)
4. Crea una carpeta `i18n/en/` con los archivos traducidos
5. Manda un PR

### 6. Crear un fork para tu región

**Caso:** Quieres una versión especializada para Santa Cruz o La Paz, con datos y estrategias locales.

**Cómo:**
1. Fork del repositorio
2. Adapta `referencias/datos-volatiles.md` con cifras de tu región
3. Personaliza marketing y sectores en `SKILL.md`
4. Documenta que es un fork regional
5. Comparte el link en una issue para que otros lo encuentren

### 7. Integración con otras herramientas

**Caso:** Quieres integrar la skill con una app de contabilidad, una hoja de cálculo de costeo, etc.

**Cómo:**
Abre un issue para discutir. Luego podríamos crear un módulo de integración.

---

## Proceso para contribuir

### Si es un dato desactualisado (rápido):

1. **Issue** → detalles del dato + fuente + fecha
2. **Yo actualizo** `referencias/datos-volatiles.md`
3. **Tú verifica** que quedó bien
4. **Listo**

### Si es una sección nueva o cambio en lógica (más lento):

1. **Issue** → propuesta + context
2. **Discusión** en el issue
3. **Si hay acuerdo:** vos haces un PR o yo implemento
4. **Revisión** → ajustes si es necesario
5. **Merge** → queda publicado

### Si es un PR pequeño (errores, redacción):

Directo un PR:
1. Fork
2. Rama: `fix/...` o `docs/...`
3. Commit claro ("Fix typo in SKILL.md" o "Clarify Regla 2 wording")
4. PR con descripción
5. Merge rápido

---

## Estándares

### Para datos en `referencias/datos-volatiles.md`

- Siempre incluye **fecha de verificación**.
- Siempre incluye **fuente** (link o contacto).
- Marca con semáforo: 🔴 alta / 🟡 media / 🟢 baja volatilidad.
- Si es información de "de oídas", marca como `VERIFICAR` y que alguien lo confirme antes de mergear.

### Para cambios en lógica (`SKILL.md`)

- Las 8 reglas son lo más importante. Cambios aquí requieren discusión.
- Los ejemplos de sociología son respaldados por autores reales (Rivera Cusicanqui, Patzi, Tapia). Si criticas, cita algo mejor.
- Evita moralizar. La skill describe realidades (informalidad, viveza criolla, corrupción) sin juzgar.

### Para redacción en general

- Tono: directo, sin endulzar. "Bolivia es difícil, pero lleno de oportunidades".
- Audiencia: emprendedores, contadores, consultores que saben poco de Bolivia. Explica siglas (SIN, SEPREC, etc.).
- Largo: si una sección crece mucho, considera si debería ser módulo aparte o referencia.

---

## Código de conducta

- **Respeto:** no discriminación basada en región, etnia, clase, o nacionalidad.
- **Honestidad:** los datos son datos. Las opiniones son opiniones. No mezclar.
- **Colaboración:** llegamos a acuerdos en los issues antes de mergear cambios grandes.
- **Atribución:** si tu idea / dato / corrección queda en la skill, te mencionamos en CHANGELOG.

---

## Créditos

Contribuidores que han aportado datos, correcciones, o secciones nuevas aparecerán en:

**CHANGELOG / CONTRIBUTORS** (en el README o en un archivo separado)

Ejemplo:
```
### v2.1.0 (2026-10-15)
- Dato: Dólar paralelo actualizado a 12.30 Bs/USD (via @usuario123)
- Sección nueva: Exportación desde Bolivia (via @usuario456)
- Fixes: Typo en Regla 3, clarificación de inflación real (via @usuario789)
```

---

## Dudas?

Abre un issue con la etiqueta `[PREGUNTA]` o mandame un mensaje.

**Gracias por contribuir a que Bolivia sea más fácil de entender. 🇧🇴**
