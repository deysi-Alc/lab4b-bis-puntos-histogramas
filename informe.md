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

<table>
<tr>
<td width="50%"><img src="figuras/puntos_ventas_tienda.png" width="100%"><br><em>Figura 1. Puntos por tienda, ordenadas por mediana</em></td>
<td width="50%"><img src="figuras/puntos_ventas_tipo_dia.png" width="100%"><br><em>Figura 2. Puntos por tienda y tipo de día</em></td>
</tr>
</table>
 
**Figura 1:** cada tienda muestra dos concentraciones de puntos, algo que una barra de promedios escondería. Sobresalen los USD 3,781 y 3,377 de Samborondón y los USD 320 de El Batán.
 
**Figura 2:** las dos bandas corresponden al tipo de día: laborables abajo (mediana USD 1,573.50) y fines de semana arriba (USD 2,470.50). Se salen de su banda un viernes de USD 2,534 en Cumbayá y un domingo de USD 320 en El Batán.
 
## 4. Histogramas y elección de intervalos

Los tres usan los mismos límites (USD 320 a 3,781).
 
<table>
<tr>
<td width="50%"><img src="figuras/hist_bins10.png" width="100%"><br><em>Figura 3. 10 intervalos</em></td>
<td width="50%"><img src="figuras/hist_bins20.png" width="100%"><br><em>Figura 4. 20 intervalos (elegido)</em></td>
</tr>
</table>
 
<p align="center"><img src="figuras/hist_bins40.png" style="width:50%"><br><em>Figura 5. 40 intervalos</em></p>
 
| Bins | Lectura | Problema |
|---:|---|---|
| 10 (USD 346) | Forma gruesa: picos de 42 y 25 días | El valle se reduce a una sola barra (11 días) |
| 20 (USD 173) | Dos picos (26 y 15 días) y un valle (4 días) | Quedan huecos en los extremos |
| 40 (USD 87) | Mucho detalle | Ruido: barras vecinas saltan de 9 a 1 y a 15 días |
 
**Elegí 20 intervalos:** muestran con claridad el pico de USD 1,532–1,704 (26 días), el valle de USD 2,051–2,224 (4 días) y el segundo pico de USD 2,397–2,570 (15 días), sin el ruido de 40.
 
**Media y mediana (Figura 4):** la media (USD 1,868) supera a la mediana (USD 1,732) en USD 137 porque los fines de semana forman una segunda masa de valores altos que la arrastra. La media no representa bien a ninguno de los dos grupos.
 
## 5. Histograma por tipo de día

<img src="figuras/hist_por_tipo_dia.png" style="width:100%">
 
*Figura 6. Mismos 20 intervalos y misma escala en ambos paneles*
 
Por separado, cada grupo tiene **un solo pico principal**: los laborables se concentran cerca de USD 1,574 con poca dispersión (desv. 243) y los fines de semana cerca de USD 2,470 con más dispersión (desv. 473). La forma bimodal general es **el resultado de mezclar dos grupos**. «Un histograma puede mezclar dos grupos: sepáralos antes de interpretar».

## 6. Días atípicos

Criterio: fuera de 1.5 × RIQ **de su tipo de día** (laborable: USD 1,033–2,170; fin de semana: USD 1,865–3,052).
 
| Fecha | Día | Tienda | Tipo | USD | Explicación plausible  |
|---|---|---|---|---:|---|
| 15/11 | Dom | El Batán | Fin de semana | 320 | Mínimo; solo 8 clientes: cierre parcial o incidente |
| 21/11 | Sáb | Samborondón | Fin de semana | 3,781 | Máximo; 103 clientes: promoción o evento |
| 06/11 | Vie | Cumbayá | Laborable | 2,534 | Laborable más alto: inicio de mes o promoción |
| 01/11 | Dom | Samborondón | Fin de semana | 3,377 | Coincide con el feriado de noviembre |
| 19/11 | Jue | El Batán | Laborable | 1,025 | Baja afluencia (30 clientes) |
 
El viernes de USD 2,534 parece normal en el total, pero es atípico entre los laborables. En cambio, los USD 2,738 de Cumbayá (sábado 14/11) son el tercer valor más alto del total y son normales para un fin de semana.

## 7. Interpretación para gerencia

Las ventas diarias se distribuyen en **dos niveles**: alrededor de USD 1,574 en laborables y USD 2,470 en fines de semana. Se salen del patrón sobre todo el 15/11 (USD 320), el 21/11 (USD 3,781) y el 06/11 (USD 2,534). Antes de escalar, recomiendo confirmar las causas de esos días y fijar metas, personal e inventario distintos para cada tipo de día. Son 30 días de datos sintéticos, por lo que las explicaciones son hipótesis.
 

## Checklist antes de entregar
-  Las verificaciones cierran en 120, 30 por tienda y 80/40 por tipo.
-  La tabla resumen tiene n, media, mediana, desviación, mínimo y máximo.
-  Los puntos muestran **una observación por día**, no promedios.
-  El jitter es pequeño y no inventa categorías.
-  Los tres histogramas usan los mismos límites.
-  Los bins elegidos están justificados con los conteos.
-  El histograma por tipo de día usa los mismos bins y escala en ambos paneles.
-  Hay tres días atípicos con fecha y explicación plausible.
-  Cada gráfico tiene 2–3 líneas de interpretación con cifras.
-  El código corre desde la raíz del repositorio y guarda los gráficos en `figuras/`.
 
