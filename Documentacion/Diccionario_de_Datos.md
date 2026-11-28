# Diccionario de datos | AdventureWorks

**Fuente:** AdventureWorksDW2025 · SQL Server 2025 · Power BI Desktop

## 1. Alcance

Diccionario funcional de las ocho tablas del modelo analítico de ventas online. Se documentan los campos identificados durante el desarrollo, no todas las columnas de la base original. Los tipos indicados son funcionales; la definición física exacta (tipo SQL, precisión y nulabilidad) debe consultarse en el catálogo de la base. La granularidad de la tabla de hechos es una línea de pedido (60.398 registros observados). Los datos son ficticios y abarcan diciembre de 2010 a enero de 2014.

## 2. Tablas del modelo

| Tabla | Rol | Granularidad | Clave de referencia |
|---|---|---|---|
| FactInternetSales | Hechos | Línea de pedido online | SalesOrderNumber + SalesOrderLineNumber (clave lógica esperada) |
| DimDate | Dimensión | Día calendario | DateKey |
| DimCustomer | Dimensión | Cliente | CustomerKey |
| DimProduct | Dimensión | Versión de producto | ProductKey |
| DimProductSubcategory | Dimensión | Subcategoría | ProductSubcategoryKey |
| DimProductCategory | Dimensión | Categoría | ProductCategoryKey |
| DimCurrency | Dimensión | Moneda | CurrencyKey |
| DimSalesTerritory | Dimensión | Territorio comercial | SalesTerritoryKey |

## 3. Campos documentados

### FactInternetSales

| Campo | Tipo funcional | Descripción y uso |
|---|---|---|
| SalesOrderNumber | Texto | Identificador del pedido; conteo distinto de pedidos. |
| SalesOrderLineNumber | Entero | Número de línea dentro del pedido. |
| ProductKey | Clave entera | Referencia a la versión de producto. |
| CustomerKey | Clave entera | Referencia al comprador. |
| OrderDateKey | Clave entera | Referencia a la fecha del pedido en DimDate. |
| OrderDate | Fecha | Fecha de pedido; agrupación temporal en SQL. |
| CurrencyKey | Clave entera | Moneda asociada a la transacción; no acredita por sí sola la moneda de almacenamiento de los importes. |
| SalesTerritoryKey | Clave entera | Territorio comercial asociado a la venta. |
| OrderQuantity | Entero | Unidades de producto de la línea; se suma para obtener volumen vendido. |
| UnitPrice | Decimal monetario | Precio unitario registrado. |
| SalesAmount | Decimal monetario | Importe de venta de la línea; base de ingresos. |
| ProductStandardCost | Decimal monetario | Costo estándar unitario registrado. |
| TotalProductCost | Decimal monetario | Costo total de producto de la línea; base del costo de ventas del análisis. |
| TaxAmt | Decimal monetario | Impuesto asociado a la línea; no se suma por separado a los ingresos del proyecto. |
| Freight | Decimal monetario | Flete asociado a la línea; no se deduce por separado de la utilidad bruta calculada. |

### DimDate

| Campo | Tipo funcional | Descripción y uso |
|---|---|---|
| DateKey | Clave entera | Identificador de fecha. |
| FullDateAlternateKey | Fecha | Fecha calendario usada en SAMEPERIODLASTYEAR. |
| CalendarYear | Entero | Año calendario; segmentador del reporte. |
| CalendarQuarter | Entero | Trimestre calendario. |
| CalendarSemester | Entero | Semestre calendario. |
| DayNumberOfMonth | Entero | Día del mes. |
| DayNumberOfWeek | Entero | Número de día de la semana. |
| DayNumberOfYear | Entero | Día del año. |
| EnglishDayNameOfWeek | Texto | Nombre del día de la semana en inglés. |
| Año Mes | Campo calculado | Etiqueta temporal para la evolución mensual; fórmula y tipo exactos no inspeccionados en esta revisión. |

### DimCustomer

| Campo | Tipo funcional | Descripción y uso |
|---|---|---|
| CustomerKey | Clave entera | Identificador de cliente. |
| FirstName | Texto | Nombre. |
| LastName | Texto | Apellido. |
| BirthDate | Fecha | Fecha de nacimiento. |
| Gender | Texto | Género registrado. |
| EnglishEducation | Texto | Nivel educativo registrado. |
| EnglishOccupation | Texto | Ocupación; segmentación de ingresos. |
| HouseOwnerFlag | Indicador | Condición de propietario de vivienda. |
| MaritalStatus | Texto | Estado civil registrado. |
| NumberCarsOwned | Entero | Número de vehículos registrados. |
| TotalChildren | Entero | Número total de hijos registrado. |
| YearlyIncome | Decimal monetario | Ingreso anual registrado del cliente; no equivale a ingresos por ventas. |
| Nombre Completo | Columna calculada, texto | Concatenación de FirstName y LastName. |
| Identificador Cliente | Columna calculada | Etiqueta de cliente con identificador visible en el ranking; permite distinguir homónimos. Fórmula exacta no inspeccionada aquí. |

### DimProduct

| Campo | Tipo funcional | Descripción y uso |
|---|---|---|
| ProductKey | Clave entera | Identificador de versión de producto. |
| EnglishProductName | Texto | Nombre comercial; ranking de productos. |
| ModelName | Texto | Modelo de producto. |
| ProductSubcategoryKey | Clave entera | Referencia a subcategoría. |
| Color | Texto | Color del producto. |
| Size | Texto | Talla o tamaño. |
| ListPrice | Decimal monetario | Precio de lista de la versión; referencia de auditoría. |
| StandardCost | Decimal monetario | Costo estándar de la versión; referencia de auditoría. |

### DimProductSubcategory

| Campo | Tipo funcional | Descripción |
|---|---|---|
| ProductSubcategoryKey | Clave entera | Identificador de subcategoría. |
| EnglishProductSubcategoryName | Texto | Nombre de subcategoría. |
| ProductCategoryKey | Clave entera | Referencia a categoría. |

### DimProductCategory

| Campo | Tipo funcional | Descripción |
|---|---|---|
| ProductCategoryKey | Clave entera | Identificador de categoría. |
| EnglishProductCategoryName | Texto | Nombre de categoría; agrupación de ingresos y márgenes. |

### DimCurrency

| Campo | Tipo funcional | Descripción |
|---|---|---|
| CurrencyKey | Clave entera | Identificador de moneda. |
| CurrencyAlternateKey | Texto | Código de moneda (USD, AUD, GBP, CAD, DEM, FRF entre las ventas observadas). |
| CurrencyName | Texto | Nombre de moneda. |

### DimSalesTerritory

| Campo | Tipo funcional | Descripción |
|---|---|---|
| SalesTerritoryKey | Clave entera | Identificador de territorio. |
| SalesTerritoryCountry | Texto | País del territorio comercial. |
| SalesTerritoryRegion | Texto | Región comercial. |
| SalesTerritoryGroup | Texto | Grupo geográfico. |

## 4. Relaciones del modelo Power BI

Esquema copo de nieve, con siete relaciones activas, cardinalidad 1:* y filtrado unidireccional desde el lado uno hacia el lado muchos. Los nombres de algunas claves se infieren de los campos visibles y de la estructura del modelo; en la captura de Administrar relaciones aparecían truncados.

| Lado 1 | Lado * |
|---|---|
| DimDate[DateKey] | FactInternetSales[OrderDateKey] |
| DimCustomer[CustomerKey] | FactInternetSales[CustomerKey] |
| DimProduct[ProductKey] | FactInternetSales[ProductKey] |
| DimCurrency[CurrencyKey] | FactInternetSales[CurrencyKey] |
| DimSalesTerritory[SalesTerritoryKey] | FactInternetSales[SalesTerritoryKey] |
| DimProductSubcategory[ProductSubcategoryKey] | DimProduct[ProductSubcategoryKey] |
| DimProductCategory[ProductCategoryKey] | DimProductSubcategory[ProductCategoryKey] |

## 5. Reglas de interpretación

- Los 158 productos vendidos representan claves ProductKey distintas, no necesariamente 158 modelos comerciales distintos.
- Un pedido se identifica por SalesOrderNumber; no debe confundirse con una línea ni con una unidad vendida.
- Un cliente recurrente realiza más de un pedido distinto dentro del contexto de filtros seleccionado.
- Utilidad bruta = ingresos menos costo total de productos. No representa utilidad neta.
- Los importes se conservan en la unidad monetaria base del modelo. USD es un supuesto documentado, no una confirmación explícita para AdventureWorksDW2025. La auditoría observó 60.398 coincidencias entre precio unitario y precio de lista y ninguna diferencia de costo estándar detectada por la consulta ejecutada.
- 2010 y 2014 son períodos parciales. El crecimiento anual comparable se limita a 2012 y 2013.

## 6. Consulta reproducible del esquema físico

Ejecutar en SSMS para verificar tipos SQL, longitudes, precisión, escala y nulabilidad de las columnas de origen. El resultado incluye columnas no necesariamente importadas a Power BI; no incluye las columnas calculadas DAX. Esta consulta se proporciona como referencia y no se ha ejecutado en la instalación local durante la elaboración de este diccionario.

```sql
USE AdventureWorksDW2025;
GO
SELECT TABLE_NAME, ORDINAL_POSITION, COLUMN_NAME, DATA_TYPE,
       CHARACTER_MAXIMUM_LENGTH, NUMERIC_PRECISION, NUMERIC_SCALE,
       IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME IN (
    'FactInternetSales', 'DimDate', 'DimCustomer', 'DimProduct',
    'DimProductSubcategory', 'DimProductCategory', 'DimCurrency',
    'DimSalesTerritory'
  )
ORDER BY TABLE_NAME, ORDINAL_POSITION;
```

## 7. Referencias internas

- [Presentación del proyecto](../README.md)
- [Representación visual del modelo](../Imagenes/06_Modelo_Datos.png)
- [Scripts SQL](../SQL/)

Fuente de documentación: capturas del modelo y medidas Power BI, resultados SQL observados y README del proyecto. No se ha inspeccionado directamente el archivo PBIX ni el catálogo físico de la instalación local.
