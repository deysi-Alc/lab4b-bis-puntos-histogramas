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

# ---------------------------------------------------------------------------
# TODO 2: tablas resumen por tienda y por tipo_dia
#         Columnas: n, media, mediana, desv, minimo, maximo.
#         Verifica: 120 registros; 30 por tienda; 80 laborables + 40 de fin de semana.
#         Pista: group_by(...) |> summarise(n = n(), media = mean(ventas), ...)
# ---------------------------------------------------------------------------
columnas = ["count", "mean", "median", "std", "min", "max"]
print(ventas["ventas"].describe().round(1).to_frame().T)

resumen = (ventas.groupby("tienda")["ventas"].agg(columnas)
           .sort_values("median", ascending=False))
resumen_tipo = ventas.groupby("tipo_dia")["ventas"].agg(columnas)
print(resumen.round(1))
print(resumen_tipo.round(1))

# ---------------------------------------------------------------------------
# TODO 3: ordena las tiendas por mediana descendente y conviértelas en factor.
#         Pista: levels = resumen_tienda$tienda (después de arrange(desc(mediana)))
#         Convierte tipo_dia en factor con niveles c("Laborable", "Fin de semana").
# ---------------------------------------------------------------------------
assert len(ventas) == 120
assert (ventas["tienda"].value_counts() == 30).all()
assert ventas["tipo_dia"].value_counts().to_dict() == {"Laborable": 80, "Fin de semana": 40}

# ---------------------------------------------------------------------------
# TODO 4: gráfico de puntos por tienda
#         - geom_jitter(width = 0.16, height = 0, alpha = 0.65, color = AZUL)
#         - mediana de cada tienda: stat_summary(fun = median, fun.min = median,
#           fun.max = median, geom = "errorbar", width = 0.5, color = ORO)
#         - labs(title, x = "Tienda", y = "Ventas diarias (USD)")
#         - coord_cartesian(ylim = c(0, 4000)) + theme_minimal()
#         - Guardar "puntos_ventas_tienda".
# ---------------------------------------------------------------------------
orden = resumen.index.tolist()
posicion = {tienda: i for i, tienda in enumerate(orden)}
x = ventas["tienda"].map(posicion).to_numpy(dtype=float)
rng = np.random.default_rng(7)  # jitter reproducible
jitter = rng.uniform(-0.16, 0.16, size=len(ventas))

def formato_puntos(ax, titulo):
    ax.set_xticks(range(len(orden)))
    ax.set_xticklabels(orden)
    ax.set_ylim(0, 4000)
    ax.set_title(titulo)
    ax.set_xlabel("Tienda")
    ax.set_ylabel("Ventas Diarias (USD)")

fig, ax = plt.subplots(figsize=(7, 4))
ax.scatter(x + jitter, ventas["ventas"], s=30, color=AZUL, alpha=0.65, edgecolors="black", linewidths=0.5)
for tienda, i in posicion.items():
    ax.hlines(resumen.loc[tienda, "median"], i - 0.25, i + 0.25, color=ROJO, linewidth=3, zorder=3)
formato_puntos(ax, "Ventas diarias por tienda - piloto express (30 días)")
ax.legend(handles=[Line2D([], [], color=ROJO, linewidth=3, label="Mediana")])
fig.savefig(SALIDA / "puntos_ventas_tienda.png", dpi=150, bbox_inches="tight")
plt.close(fig)

# ---------------------------------------------------------------------------
# TODO 5: los mismos puntos, coloreados por tipo_dia
#         - aes(color = tipo_dia) + scale_color_manual(values = c("Laborable" = AZUL,
#           "Fin de semana" = ORO))
#         - Leyenda con labs(color = "Tipo de día").
#         - Guardar "puntos_ventas_tipo_dia".
# ---------------------------------------------------------------------------
colores = {"Laborable": AZUL, "Fin de semana": VERDE}
fig, ax = plt.subplots(figsize=(7, 4))
for tipo, color in colores.items():
    m = (ventas["tipo_dia"] == tipo).to_numpy()
    ax.scatter((x + jitter)[m], ventas.loc[m, "ventas"], s=30, color=color, alpha=0.65,
               edgecolors="black", linewidths=0.5, label=tipo)
formato_puntos(ax, "Ventas diarias por tienda y tipo de día")
ax.legend(title="Tipo de día")
fig.savefig(SALIDA / "puntos_ventas_tipo_dia.png", dpi=150, bbox_inches="tight")
plt.close(fig)

# ---------------------------------------------------------------------------
# TODO 6: histogramas de 10 y 40 intervalos
#         - geom_histogram(bins = b, boundary = limites[1], fill = AZUL, color = "white")
#         - limites <- range(ventas$ventas) para que todos los gráficos sean comparables.
#         - coord_cartesian(xlim = c(0, 4000)).
#         - Guardar "hist_bins10" y "hist_bins40".
# ---------------------------------------------------------------------------
# ---------------------------------------------------------------------------
# TODO 7: histograma elegido (20 intervalos) con media y mediana
#         - geom_vline(xintercept = media, color = ORO) y otra discontinua para la mediana.
#         - subtitle que explique qué línea es cuál.
#         - Guardar "hist_bins20".
# ---------------------------------------------------------------------------
valores = ventas["ventas"]
limites = (valores.min(), valores.max())
media, mediana = valores.mean(), valores.median()

for bins in (10, 20, 40):
    fig, ax = plt.subplots(figsize=(7, 4))
    ax.hist(valores, bins=bins, range=limites, color=AZUL, edgecolor="white")
    ax.axvline(media, color=ROJO, linestyle="dashdot", label=f"Media: {media:,.0f} USD")
    ax.axvline(mediana, color="green", linestyle="dashed", label=f"Mediana: {mediana:,.0f} USD")
    ax.legend()
    ax.set_title(f"Distribución de ventas diarias - {bins} bins")
    ax.set_xlabel("Ventas Diarias (USD)")
    ax.set_ylabel("Días")
    ax.set_xlim(0, 4000)
    fig.savefig(SALIDA / f"hist_bins{bins}.png", dpi=150, bbox_inches="tight")
    plt.close(fig)
    print(bins, "bins:", np.histogram(valores, bins=bins, range=limites)[0].tolist())

# ---------------------------------------------------------------------------
# TODO 8: histograma por tipo de día (dos paneles)
#         - aes(x = ventas, fill = tipo_dia) + geom_histogram(bins = 20, ...)
#         - facet_wrap(~ tipo_dia, ncol = 2)
#         - geom_vline con la mediana de cada grupo (data = medianas por tipo).
#         - coord_cartesian(xlim = c(0, 4000), ylim = c(0, 30)).
#         - Guardar "hist_por_tipo_dia" (width = 9.2, height = 4).
# ---------------------------------------------------------------------------
fig, axes = plt.subplots(1, 2, figsize=(9, 4), sharex=True, sharey=True)
for ax, (grupo, color) in zip(axes, colores.items()):
    datos = ventas.loc[ventas["tipo_dia"] == grupo, "ventas"]
    ax.hist(datos, bins=20, range=limites, color=color, edgecolor="white")
    ax.axvline(datos.mean(), color=ROJO, linestyle="dashdot", label=f"Media: {datos.mean():,.0f} USD")
    ax.axvline(datos.median(), color="black", linestyle="dashed", label=f"Mediana: {datos.median():,.0f} USD")
    ax.legend(fontsize=8)
    ax.set_title(f"{grupo} (n={len(datos)})")
    ax.set_xlabel("Ventas Diarias (USD)")
axes[0].set_ylabel("Días")
axes[0].set_xlim(0, 4000)
fig.suptitle("Ventas diarias por tipo de día (20 bins)", fontsize=12)
fig.savefig(SALIDA / "hist_por_tipo_dia.png", dpi=150, bbox_inches="tight")
plt.close(fig)


detalle = ["fecha", "dia_semana", "tienda", "tipo_dia", "ventas", "clientes"]
for tipo, d in ventas.groupby("tipo_dia"):
    q1, q3 = d["ventas"].quantile([0.25, 0.75])
    inf, sup = q1 - 1.5 * (q3 - q1), q3 + 1.5 * (q3 - q1)
    print(tipo, "límites:", inf, sup)
    print(d.loc[(d["ventas"] < inf) | (d["ventas"] > sup), detalle])

# ---------------------------------------------------------------------------
# TODO 9: verificación final
#         - Imprime los conteos por bin para 10, 20 y 40 con hist(..., plot = FALSE).
#         - Imprime los 3 valores más bajos y los 3 más altos con su fecha.
#         - Confirma que hay 6 gráficos en figuras/.
# ---------------------------------------------------------------------------

cat("Listo: revisa los gráficos en figuras/\n")
