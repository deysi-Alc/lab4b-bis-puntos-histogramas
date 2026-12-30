# Informe — Puntos e histogramas: el piloto Express (Práctica 4b-bis)

**Para:** Gerencia de RetailAndina S.A. · **De:** Equipo de Business Intelligence · **Fecha:** ___/___/2026

## Resumen ejecutivo

La venta diaria de una tienda tiene **mediana de USD 1,731.50** y media de USD 1,868.33. El histograma general tiene **dos picos porque mezcla dos grupos**: laborables (mediana USD 1,573.50) y fines de semana (mediana USD 2,470.50; USD 897 más). Antes de escalar el formato, gerencia debe planificar ambos tipos de día por separado y revisar los días atípicos.

## 1. Datos y verificación

| Verificación | Resultado |
|---|---|
| Registros totales |120|
| Tiendas | 4 |
| Días por tienda |30|
| Días laborables |80|
| Días de fin de semana |40|
| Valores faltantes |0|

El período va del 24/10 al 22/11/2026. Como todas las tiendas tienen los mismos 30 días, sus distribuciones se comparan sin sesgo de cobertura ni de calendario.

## 2. Tabla resumen

### Por tienda

| Tienda | n | Media | Mediana | Desv. est. | Mín. | Máx. |
|---|---:|---:|---:|---:|---:|---:|
| Samborondón | 30 | 2,115.33 | 1,858.00 | 547.47 | 1,566 | 3,781 |
| Cumbayá | 30 | 1,999.33 | 1,780.00 | 456.50 | 1,445 | 2,738 |
| El Inca | 30 | 1,788.97 | 1,589.50 | 440.37 | 1,274 | 2,558 |
| El Batán | 30 | 1,569.70 | 1,482.00 | 503.36 | 320 | 2,472 |
 

### Por tipo de día

| Tipo de día | n | Media | Mediana | Desv. est. | Mín. | Máx. |
|---|---:|---:|---:|---:|---:|---:|
| Laborable | 80 | 1,583.09 | 1,573.50 | 242.69 | 1,025 | 2,534 |
| Fin de semana | 40 | 2,438.83 | 2,470.50 | 473.28 | 320 | 3,781 |
| **Todos** | 120 | 1,868.33 | 1,731.50 | 525.93 | 320 | 3,781 |
 
**Samborondón** tiene la mediana más alta (USD 1,858), USD 376 más que El Batán. Las medianas de laborable y fin de semana se separan USD 897. La mediana es más estable que la media frente a los días atípicos.
 
## 3. Gráfico de puntos

*Incluye los dos gráficos: puntos por tienda (con la mediana marcada) y puntos coloreados por tipo de día. Para cada uno, 2–3 líneas: qué se ve de un vistazo, dónde se concentran los puntos y qué valores se separan del resto.*

**Reglas que debes aplicar:** un punto por observación · jitter reproducible · transparencia · tiendas ordenadas por mediana · título que diga qué se muestra · ejes con unidades.

## 4. Histogramas y elección de intervalos

*Incluye los tres histogramas (10, 20 y 40 bins) con los mismos límites. Completa la comparación:*

| Bins | Lectura | Problema |
|---:|---|---|
| 10 | | |
| 20 | | |
| 40 | | |

**Bins elegidos:** ____ · **Justificación con conteos:** ______________________________________________.

*Escribe 2–3 líneas: ¿dónde está la media y dónde la mediana? ¿Por qué se separan?*

## 5. Histograma por tipo de día

*Incluye el gráfico de dos paneles (mismos bins y misma escala). Responde en 3–4 líneas: ¿qué forma tiene cada grupo por separado? ¿La forma bimodal del histograma general es una propiedad de los días o el resultado de mezclar dos grupos?*

## 6. Días atípicos

| Fecha | Día | Tienda | Tipo de día | Ventas (USD) | Explicación plausible |
|---|---|---|---|---:|---|
| | | | | | |
| | | | | | |
| | | | | | |

*Incluye al menos el mínimo, el máximo y el laborable más alto. Verifica la fecha en el calendario del período (24/10–22/11/2026). Para cada valor extremo, propone una causa operativa (cierre, promoción, aniversario, error de registro). Explica por qué un valor puede parecer normal en el total y ser atípico dentro de su grupo.*

## 7. Interpretación para gerencia

*Responde en 3–4 líneas: ¿cómo se distribuyen las ventas diarias del piloto, qué días se salen del patrón y qué debería hacer gerencia con esta información antes de escalar el formato?*

## Checklist antes de entregar

- [ ] Las verificaciones cierran en 120, 30 por tienda y 80/40 por tipo.
- [ ] La tabla resumen tiene n, media, mediana, desviación, mínimo y máximo.
- [ ] Los puntos muestran **una observación por día**, no promedios.
- [ ] El jitter es pequeño y no inventa categorías.
- [ ] Los tres histogramas usan los mismos límites.
- [ ] Los bins elegidos están justificados con los conteos.
- [ ] El histograma por tipo de día usa los mismos bins y escala en ambos paneles.
- [ ] Hay tres días atípicos con fecha y explicación plausible.
- [ ] Cada gráfico tiene 2–3 líneas de interpretación con cifras.
- [ ] El código corre desde la raíz del repositorio y guarda los gráficos en `figuras/`.
