# Instalación rápida — Contexto Boliviano

## 30 segundos

```bash
# 1. Descarga
git clone <repo-url>
cd contexto-boliviano

# 2. Copia a skills
cp -r . ~/.claude/skills/contexto-boliviano/

# 3. Reinicia Claude Code
# (cierra y abre de nuevo)

# 4. Usa
/contexto-boliviano
# o simplemente menciona "Bolivia" en tu chat
```

## Windows (PowerShell)

```powershell
# Copia manual: 
# 1. Descarga la carpeta "contexto-boliviano"
# 2. Pégala en: %USERPROFILE%\.claude\skills\
# 3. Reinicia Claude Code
```

## ¿Ya está instalado?

```bash
# Verifica que existe
ls ~/.claude/skills/contexto-boliviano/SKILL.md
```

Si ves `SKILL.md`, ¡listo! La skill está instalada.

## Primer uso

En Claude Code, escribe:

```
/contexto-boliviano
```

O simplemente:

```
Necesito costear una importación a Bolivia. El dólar paralelo está en...
```

La skill se activa automáticamente cuando menciones Bolivia, Cochabamba, aduana, importar, SIN, SEPREC, dólar paralelo, etc.

## Actualizar datos

Si el dólar paralelo sube o hay cambios en la normativa:

1. Abre `~/.claude/skills/contexto-boliviano/references/datos-volatiles.md`
2. Actualiza los números que cambiaron.
3. Cambia la línea **Última verificación** a hoy.
4. Guarda.

No hay que reiniciar. La skill leerá los nuevos datos automáticamente.

## ¿Problemas?

- **No aparece la skill:** verifica que `SKILL.md` esté en `~/.claude/skills/contexto-boliviano/SKILL.md` (no en otra subcarpeta).
- **Números viejos:** abre `references/datos-volatiles.md` y actualiza con los valores de hoy (sobre todo el dólar paralelo).
- **Quiero más detalles:** lee `README.md`.

---

**Listo. A usar.**
