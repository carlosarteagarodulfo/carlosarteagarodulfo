# AdventureWorks | Catálogo de medidas DAX

**Proyecto:** Análisis de ventas, rentabilidad y comportamiento de clientes  
**Fuente:** AdventureWorksDW2025 — canal online  
**Herramienta:** Power BI Desktop

Se documentan las 18 medidas revisadas en las capturas del proyecto. Los valores globales corresponden a todos los años disponibles (2010–2014, con extremos parciales). Los importes se mantienen en la unidad monetaria común del modelo; USD es un supuesto documentado, no una confirmación específica de esta versión.

## 1. Indicadores financieros y comerciales

### 1. Ingresos Totales
```dax
Ingresos Totales =
SUM(FactInternetSales[SalesAmount])
```
Suma el valor de las ventas. Resultado: **29.358.677,22**.

### 2. Costo Total Productos
```dax
Costo Total Productos =
SUM(FactInternetSales[TotalProductCost])
```
Suma el costo de los productos vendidos. Resultado: **17.277.793,58**.

### 3. Utilidad Bruta
```dax
Utilidad Bruta =
[Ingresos Totales] - [Costo Total Productos]
```
Dinero que queda después de descontar el costo de los productos, antes de otros gastos. Resultado: **12.080.883,65**. La diferencia de un centavo al restar los totales mostrados se explica por el redondeo independiente de las cifras.

### 4. Margen Utilidad Bruta
```dax
Margen Utilidad Bruta =
DIVIDE([Utilidad Bruta], [Ingresos Totales], 0)
```
De cada 100 unidades monetarias vendidas, quedan aproximadamente 41 después del costo de los productos. Resultado: **41,15 %**.

### 5. Cantidad Pedidos
```dax
Cantidad Pedidos =
DISTINCTCOUNT(FactInternetSales[SalesOrderNumber])
```
Cuenta cada pedido una sola vez, aunque contenga varios artículos. Resultado: **27.659**.

### 6. Cantidad Clientes
```dax
Cantidad Clientes =
DISTINCTCOUNT(FactInternetSales[CustomerKey])
```
Cuenta los clientes distintos que realizaron compras. Resultado: **18.484**.

### 7. Unidades Vendidas
```dax
Unidades Vendidas =
SUM(FactInternetSales[OrderQuantity])
```
Suma las cantidades de artículos vendidos. Resultado: **60.398**.

### 8. Ticket Promedio
```dax
Ticket Promedio =
DIVIDE([Ingresos Totales], [Cantidad Pedidos], 0)
```
Importe promedio de cada pedido, no de cada cliente. Resultado: **1.061,45**.

## 2. Productos y clientes

### 9. Cantidad Productos Vendidos
```dax
Cantidad Productos Vendidos =
DISTINCTCOUNT(FactInternetSales[ProductKey])
```
Cuenta las claves distintas de producto vendidas, que pueden representar versiones de un mismo producto comercial. Resultado: **158**.

### 10. Clientes Recurrentes
```dax
Clientes Recurrentes =
COUNTROWS(
    FILTER(
        VALUES(FactInternetSales[CustomerKey]),
        [Cantidad Pedidos] > 1
    )
)
```
Cuenta compradores con más de un pedido distinto dentro del contexto de filtros. Resultado global: **6.865**.

### 11. Clientes Compra Unica
```dax
Clientes Compra Unica =
[Cantidad Clientes] - [Clientes Recurrentes]
```
Cuenta compradores que realizaron un solo pedido en el período seleccionado. Resultado global: **11.619** (derivado de las dos medidas anteriores).

### 12. Tasa Recompra
```dax
Tasa Recompra =
DIVIDE(
    [Clientes Recurrentes],
    [Cantidad Clientes],
    0
)
```
Proporción de compradores con más de un pedido en el contexto seleccionado. Resultado: **37,14 %**. No mide la retención de una cohorte a un plazo fijo.

## 3. Análisis geográfico

### 13. Paises con Ventas
```dax
Paises con Ventas =
COUNTROWS(
    SUMMARIZE(
        FactInternetSales,
        DimSalesTerritory[SalesTerritoryCountry]
    )
)
```
Cuenta los países asociados a ventas en el contexto seleccionado. Resultado: **6**.

### 14. Territorios con Ventas
```dax
Territorios con Ventas =
DISTINCTCOUNT(FactInternetSales[SalesTerritoryKey])
```
Cuenta territorios comerciales distintos con ventas. Resultado: **10**.

## 4. Inteligencia temporal

### 15. Ingresos Año Anterior
```dax
Ingresos Año Anterior =
CALCULATE(
    [Ingresos Totales],
    SAMEPERIODLASTYEAR(DimDate[FullDateAlternateKey])
)
```
Calcula los ingresos del período equivalente del año anterior. Depende de la dimensión de fechas y su relación activa con las ventas.

### 16. Crecimiento Interanual
```dax
Crecimiento Interanual =
DIVIDE(
    [Ingresos Totales] - [Ingresos Año Anterior],
    [Ingresos Año Anterior]
)
```
Calcula el cambio relativo de ingresos frente al año anterior. No debe interpretarse como comparación anual válida cuando uno de los períodos está incompleto.

### 17. Ingresos Año Anterior Comparable
```dax
Ingresos Año Anterior Comparable =
VAR Anio = SELECTEDVALUE(DimDate[CalendarYear])
RETURN
    IF(
        Anio IN {2012, 2013},
        [Ingresos Año Anterior],
        BLANK()
    )
```
Muestra los ingresos anteriores únicamente para los años seleccionados que permiten comparar años completos en este conjunto histórico.

### 18. Crecimiento Interanual Comparable
```dax
Crecimiento Interanual Comparable =
VAR Anio = SELECTEDVALUE(DimDate[CalendarYear])
RETURN
    IF(
        Anio IN {2012, 2013},
        [Crecimiento Interanual],
        BLANK()
    )
```
Evita mostrar tasas anuales engañosas cuando se selecciona un año no comparable o varios años.

| Año | Ingresos | Crecimiento comparable |
|---|---:|---:|
| 2010 (parcial) | 43.421,04 | No aplicable |
| 2011 | 7.075.525,93 | No aplicable |
| 2012 | 5.842.485,20 | −17,43 % |
| 2013 | 16.351.550,34 | +179,87 % |
| 2014 (parcial) | 45.694,72 | No aplicable |

## 5. Validación y alcance

- Los ocho indicadores principales coincidieron con los resultados SQL registrados a la precisión mostrada en Power BI.
- Los porcentajes interanuales comparables de 2012 y 2013 se contrastaron con SQL Server mediante `LAG`.
- Se probaron todos los años en la página temporal y el filtro 2013 en las cinco páginas del informe.
- Se revisaron las siete relaciones activas, de uno a muchos y filtrado unidireccional, del modelo dimensional.
- `DIVIDE` devuelve cero cuando se especifica ese resultado alternativo; en un contexto sin ventas, ese cero no implica una rentabilidad real. Sin resultado alternativo, devuelve un valor en blanco ante denominador cero o vacío.
- Las medidas comparables utilizan años fijos; si se amplía la base histórica, deben actualizarse. No garantizan comparabilidad bajo cualquier filtro adicional de fechas.
- Este catálogo transcribe las 18 fórmulas revisadas visualmente; no constituye una exportación completa del modelo PBIX. La medida auxiliar `Color Crecimiento` y las columnas calculadas quedan fuera del alcance, pues no se revisaron todas sus fórmulas.
- AdventureWorks contiene datos ficticios. Los resultados ilustran un ejercicio de análisis empresarial, no el desempeño de una empresa real.
