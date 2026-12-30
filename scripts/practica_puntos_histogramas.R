# practica_puntos_histogramas.R — Práctica guiada 4b-bis (R)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   Rscript scripts/practica_puntos_histogramas.R
#
# Requiere: ggplot2, dplyr.
#
# Reglas del buen gráfico que debes aplicar:
#   - un punto por observación (día de una tienda), no promedios;
#   - jitter pequeño y reproducible para evitar superposición;
#   - título que diga qué se muestra y ejes con unidades;
#   - histogramas comparables: mismos límites y misma escala;
#   - bins elegidos con criterio y justificados con los conteos;
#   - gráficos guardados como archivo en figuras/.

library(ggplot2)
library(dplyr)

AZUL <- "#205080"
ORO <- "#8a6d1f"

guardar <- function(p, nombre, width = 7, height = 4.2) {
  ggsave(file.path("figuras", paste0(nombre, ".png")), p,
         width = width, height = height, dpi = 150, bg = "white")
}

# TODO 0: crea la carpeta figuras/ si no existe.
#         Pista: dir.create("figuras", showWarnings = FALSE)

# ---------------------------------------------------------------------------
# TODO 1: carga data/ventas_express.csv en `ventas` e inspecciona la estructura
#         Pista: read.csv("data/ventas_express.csv"); str(ventas); head(ventas)
# ---------------------------------------------------------------------------
ventas <- read.csv("data/ventas_express.csv")

# ---------------------------------------------------------------------------
# TODO 2: tablas resumen por tienda y por tipo_dia
#         Columnas: n, media, mediana, desv, minimo, maximo.
#         Verifica: 120 registros; 30 por tienda; 80 laborables + 40 de fin de semana.
#         Pista: group_by(...) |> summarise(n = n(), media = mean(ventas), ...)
# ---------------------------------------------------------------------------
ventas <- read.csv("data/ventas_express.csv")
resumir <- function(d) {
  summarize(d, n = n(), media = mean(ventas), mediana = median(ventas),
            desv = sd(ventas), minimo = min(ventas), maximo = max(ventas))
}


# ---------------------------------------------------------------------------
# TODO 3: ordena las tiendas por mediana descendente y conviértelas en factor.
#         Pista: levels = resumen_tienda$tienda (después de arrange(desc(mediana)))
#         Convierte tipo_dia en factor con niveles c("Laborable", "Fin de semana").
# ---------------------------------------------------------------------------
resumen_tienda <- ventas |> group_by(tienda) |> resumir() |> arrange(desc(mediana))
resumen_tipo <- ventas |> group_by(tipo_dia) |> resumir()
print(resumen_tienda)
print(resumen_tipo)

ventas <- ventas |> mutate(
  tienda = factor(tienda, levels = resumen_tienda$tienda),
  tipo_dia = factor(tipo_dia, levels = c("Laborable", "Fin de semana")))

# ---------------------------------------------------------------------------
# TODO 4: gráfico de puntos por tienda
#         - geom_jitter(width = 0.16, height = 0, alpha = 0.65, color = AZUL)
#         - mediana de cada tienda: stat_summary(fun = median, fun.min = median,
#           fun.max = median, geom = "errorbar", width = 0.5, color = ORO)
#         - labs(title, x = "Tienda", y = "Ventas diarias (USD)")
#         - coord_cartesian(ylim = c(0, 4000)) + theme_minimal()
#         - Guardar "puntos_ventas_tienda".
# ---------------------------------------------------------------------------
colores <- c("Laborable" = "#2B24AD", "Fin de semana" = "#3DD12E")
jitter_fijo <- position_jitter(width = 0.16, height = 0, seed = 7)
mediana_linea <- stat_summary(aes(group = tienda), fun = median, fun.min = median,
                              fun.max = median, geom = "errorbar", width = 0.5,
                              linewidth = 1.2, color = "#872116")
ejes <- labs(x = "Tienda", y = "Ventas Diarias (USD)")

p <- ggplot(ventas, aes(tienda, ventas)) +
  geom_point(position = jitter_fijo, alpha = 0.65, size = 2, color = "#2B24AD") +
  mediana_linea + ejes +
  labs(title = "Ventas diarias por tienda", subtitle = "Línea roja: mediana") +
  coord_cartesian(ylim = c(0, 4000)) + theme_minimal()
guardar(p, "puntos_ventas_tienda")

p <- ggplot(ventas, aes(tienda, ventas, color = tipo_dia)) +
  geom_point(position = jitter_fijo, alpha = 0.65, size = 2) +
  scale_color_manual(values = colores) + ejes +
  labs(title = "Ventas diarias por tienda y tipo de día", color = "Tipo de día") +
  coord_cartesian(ylim = c(0, 4000)) + theme_minimal()
guardar(p, "puntos_ventas_tipo_dia")
# ---------------------------------------------------------------------------
# TODO 5: los mismos puntos, coloreados por tipo_dia
#         - aes(color = tipo_dia) + scale_color_manual(values = c("Laborable" = AZUL,
#           "Fin de semana" = ORO))
#         - Leyenda con labs(color = "Tipo de día").
#         - Guardar "puntos_ventas_tipo_dia".
# ---------------------------------------------------------------------------
p <- ggplot(ventas, aes(tienda, ventas, color = tipo_dia)) +
  geom_point(position = jitter_fijo, alpha = 0.65, size = 2) +
  scale_color_manual(values = c("Laborable" = "#2B24AD","Fin de semana" = "#3DD12E")) + ejes +
  labs(title = "Ventas diarias por tienda y tipo de día",color = "Tipo de día") +
  coord_cartesian(ylim = c(0, 4000)) +
  theme_minimal()

guardar(p, "puntos_ventas_tipo_dia")
# ---------------------------------------------------------------------------
# TODO 6: histogramas de 10 y 40 intervalos
#         - geom_histogram(bins = b, boundary = limites[1], fill = AZUL, color = "white")
#         - limites <- range(ventas$ventas) para que todos los gráficos sean comparables.
#         - coord_cartesian(xlim = c(0, 4000)).
#         - Guardar "hist_bins10" y "hist_bins40".
# TODO 7: histograma elegido (20 intervalos) con media y mediana
#         - geom_vline(xintercept = media, color = ORO) y otra discontinua para la mediana.
#         - subtitle que explique qué línea es cuál.
#         - Guardar "hist_bins20".
# ---------------------------------------------------------------------------
limites <- range(ventas$ventas)
cortes <- function(b) seq(limites[1], limites[2], length.out = b + 1)
media <- mean(ventas$ventas)
mediana <- median(ventas$ventas)

for (b in c(10, 20, 40)) {
  p <- ggplot(ventas, aes(x = ventas)) +
    geom_histogram(breaks = cortes(b), closed = "left", fill = "#98CC72", color = "white") +
    geom_vline(xintercept = media, color = "#C71D0E", linewidth = 1) +
    geom_vline(xintercept = mediana, color = "black", linetype = "dashed", linewidth = 1) +
    labs(title = paste("Distribución de ventas diarias (bins =", b, ")"),
         subtitle = sprintf("Roja: media (USD %.0f) · discontinua: mediana (USD %.0f)", media, mediana),
         x = "Ventas Diarias (USD)", y = "Días") +
    coord_cartesian(xlim = c(0, 4000)) + theme_minimal()
    guardar(p, paste0("hist_bins", b))
}

# ---------------------------------------------------------------------------
# TODO 8: histograma por tipo de día (dos paneles)
#         - aes(x = ventas, fill = tipo_dia) + geom_histogram(bins = 20, ...)
#         - facet_wrap(~ tipo_dia, ncol = 2)
#         - geom_vline con la mediana de cada grupo (data = medianas por tipo).
#         - coord_cartesian(xlim = c(0, 4000), ylim = c(0, 30)).
#         - Guardar "hist_por_tipo_dia" (width = 9.2, height = 4).
# ------------------------------------------------------------------mediana_tipo <- ventas |> group_by(tipo_dia) |> summarize(mediana = median(ventas))
p <- ggplot(ventas, aes(x = ventas, fill = tipo_dia)) +
  geom_histogram(breaks = cortes(20), closed = "left", color = "white", show.legend = FALSE) +
  geom_vline(data = mediana_tipo, aes(xintercept = mediana), linetype = "dashed", linewidth = 0.8) +
  scale_fill_manual(values = colores) +
  facet_wrap(~tipo_dia, ncol = 2) +
  labs(title = "Distribución de ventas por tipo de día",
       subtitle = "Línea discontinua: mediana", x = "Ventas Diarias (USD)", y = "Días") +
  coord_cartesian(xlim = c(0, 4000)) + theme_minimal()
guardar(p, "hist_por_tipo_dia", width = 9)


# ---------------------------------------------------------------------------
# TODO 9: verificación final
#         - Imprime los conteos por bin para 10, 20 y 40 con hist(..., plot = FALSE).
#         - Imprime los 3 valores más bajos y los 3 más altos con su fecha.
#         - Confirma que hay 6 gráficos en figuras/.
# ---------------------------------------------------------------------------

cat("Listo: revisa los gráficos en figuras/\n")
