# Ejecutar localmente desde carpeta versionada, con Python 3 y pandas/matplotlib instalados.
# Ejemplo reproducible, NO es una captura ni ejecución Power BI. Datos sintéticos.
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt
root = Path(__file__).resolve().parents[1]
df = pd.read_csv(root / "datos/extendido/fact_venta.csv", parse_dates=["fecha"])
df["importe"] = df.cantidad * df.precioventa
df["mes"] = df.fecha.dt.to_period("M").astype(str)
serie = df.groupby("mes", sort=True).importe.sum()
assert len(serie) == 24 and serie.sum() == 12573
print(serie.to_string())
serie.plot(marker="o", title="Horizonte extendido: ventas mensuales (USD)")
plt.xticks(rotation=60); plt.ylabel("USD"); plt.tight_layout(); plt.show()
