# AdventureWorks | Validación de datos

## 1. Objetivo y alcance

Comprobar que los indicadores del informe de ventas online de Power BI coinciden con los resultados de SQL Server y que el modelo responde correctamente a los filtros. Fuente: AdventureWorksDW2025, base de datos ficticia de Microsoft. Las comprobaciones se documentan a partir de los resultados y capturas revisados durante el desarrollo, no de una nueva ejecución independiente del archivo PBIX.

## 2. Conciliación de indicadores

Se contrastaron los resultados globales sin seleccionar un año específico.

| Indicador | SQL Server | Power BI | Resultado |
|---|---:|---:|---|
| Ingresos totales | 29.358.677,22 | 29.358.677,22 | Coincide |
| Costo total de productos | 17.277.793,58 | 17.277.793,58 | Coincide |
| Utilidad bruta | 12.080.883,65 | 12.080.883,65 | Coincide |
| Margen bruto | 41,15 % | 41,15 % | Coincide |
| Pedidos | 27.659 | 27.659 | Coincide |
| Clientes | 18.484 | 18.484 | Coincide |
| Unidades vendidas | 60.398 | 60.398 | Coincide |
| Ticket promedio | 1.061,45 | 1.061,45 | Coincide |

**Resultado:** ocho de ocho indicadores coinciden a la precisión mostrada. La diferencia de un centavo entre la resta de los totales redondeados y la utilidad mostrada puede explicarse por el redondeo independiente de los importes originales; no implica por sí sola un error.

Evidencia: [Validación de indicadores](../Imagenes/07_Validacion_Indicadores.png).

## 3. Auditoría monetaria

Se identificaron seis códigos de moneda asociados a las ventas: USD, AUD, GBP, CAD, DEM y FRF. Se compararon los precios unitarios y costos estándar de las ventas con los valores de la dimensión de productos, utilizando ProductKey.

| Comprobación | Resultado observado |
|---|---:|
| Filas de ventas analizadas | 60.398 |
| Claves de producto distintas | 158 |
| Monedas distintas | 6 |
| Precios unitarios coincidentes con el precio de lista | 60.398 |
| Diferencias de precio reportadas | 0 |
| Diferencias de costo reportadas | 0 |

Los resultados respaldan el uso de una unidad monetaria común. Se conservaron los importes originales, sin aplicar conversiones adicionales. El USD es un supuesto metodológico, no una moneda base confirmada explícitamente para esta versión de la base. La coincidencia de precios y costos no prueba por sí sola la denominación de todos los importes financieros. Los códigos históricos DEM y FRF reflejan características del conjunto ficticio.

## 4. Validación temporal

| Año | Ingresos | Costos | Utilidad bruta | Crecimiento comparable SQL / Power BI |
|---|---:|---:|---:|---|
| 2010 | 43.421,04 | 25.572,06 | 17.848,97 | No aplicable |
| 2011 | 7.075.525,93 | 4.231.462,19 | 2.844.063,74 | No aplicable |
| 2012 | 5.842.485,20 | 3.414.478,17 | 2.428.007,03 | -17,43 % / -17,43 % |
| 2013 | 16.351.550,34 | 9.586.139,37 | 6.765.410,97 | +179,87 % / +179,87 % |
| 2014 | 45.694,72 | 20.141,78 | 25.552,94 | No aplicable |

Los años 2010 y 2014 son parciales. No se compara 2011 con 2010. Las medidas comparables muestran resultados únicamente al seleccionar 2012 o 2013; en los demás años y en la selección global devuelven blanco. Esta regla está definida explícitamente para el conjunto histórico y deberá adaptarse si se incorporan nuevos años.

## 5. Pruebas de filtros e interacción

Se probó el filtro de año en Evolución temporal para cada uno de los cinco años y para la selección global. También se verificaron las otras cuatro páginas con 2013 seleccionado.

| Indicador en 2013 | Resultado mostrado |
|---|---:|
| Ingresos | 16,35 millones |
| Margen bruto | 41,37 % |
| Pedidos | 21.289 |
| Clientes | 17.429 |
| Productos vendidos | 102 |
| Unidades vendidas | 52.801 |
| Clientes recurrentes | 2.665 |
| Tasa de recompra | 15,29 % |
| Ticket promedio | 768,08 |
| Países / territorios con ventas | 6 / 10 |

Los indicadores compartidos fueron consistentes entre las páginas revisadas. Se observó también la interacción del gráfico de clientes con las tarjetas al seleccionar una barra y restablecer la selección. No se probaron exhaustivamente todas las combinaciones de filtros.

## 6. Modelo y medidas DAX

Se revisaron ocho tablas, siete relaciones activas de uno a muchos y filtrado unidireccional, según las capturas del modelo. La estructura presenta una jerarquía de categorías, subcategorías y productos, característica de un esquema copo de nieve. Algunos nombres de claves aparecían truncados en la ventana de relaciones.

Se revisaron 18 medidas DAX financieras, comerciales, geográficas y temporales. Se identificó una medida errónea denominada Nombre Completo en FactInternetSales y se conservó la columna calculada correcta de DimCustomer. Las capturas posteriores mostraron el gráfico de clientes funcionando y la medida errónea dejó de aparecer en el listado visible.

Evidencia: [Modelo de datos](../Imagenes/06_Modelo_Datos.png). Si esta imagen fue reconstruida a partir de capturas, debe identificarse como ilustración y no como captura original de auditoría.

## 7. Scripts relacionados

- [02_Analisis_Monedas.sql](../SQL/02_Analisis_Monedas.sql)
- [09_Calidad_Datos.sql](../SQL/09_Calidad_Datos.sql)
- [10_Auditoria_Monetaria.sql](../SQL/10_Auditoria_Monetaria.sql)
- [11_Validacion_Indicadores.sql](../SQL/11_Validacion_Indicadores.sql)
- [12_Validacion_Recompra.sql](../SQL/12_Validacion_Recompra.sql)
- [13_Validacion_Temporal.sql](../SQL/13_Validacion_Temporal.sql)

Las rutas corresponden a la organización acordada del repositorio; deben comprobarse al publicar. Los archivos SQL originales no se han inspeccionado íntegramente para redactar este documento.

## 8. Conclusión y limitaciones

Las pruebas realizadas respaldan la consistencia de los indicadores principales y el funcionamiento de los filtros examinados. No constituyen una certificación de todos los datos de origen, todas las relaciones o todas las posibles interacciones del informe. El alcance se limita al canal online, a los períodos disponibles y a los costos de producto; la utilidad bruta no equivale a utilidad neta. Las conclusiones empresariales se refieren a datos ficticios y las recomendaciones requieren validación antes de aplicarse a un negocio real.
