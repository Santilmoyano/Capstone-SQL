# Análisis de ventas - Tienda de Componentes de PC

## Problema de negocio

Una tienda de componentes de computadoras necesita analizar el comportamiento de sus ventas, identificar a sus clientes más importantes, detectar productos con baja demanda y evaluar el rendimiento de sus distintas categorías para optimizar sus estrategias comerciales.

## Sobre este proyecto

En este proyecto se realizó un análisis de 25 clientes, 15 productos y 30 pedidos durante los meses de enero-mayo del 2026 y se obtuvo resultados valiosos que podrian ayudar a la futura toma de desiciones.

## Limpieza de los datos

Antes de realizar el análisis de los datos se llevo a cabo un proceso de limpieza para garantizar la calidad de los datos.

#### Modificaciones realizadas

- Clientes: Se completaron los datos faltantes de ciudad.
- Productos: Se asignó una categoria de referencia a los productos que no tenian auna categoria definida.
- pedidos: Se remplazarón los valores de descuento nulos por ceros para evitar errores en el calculo de los descuentos.

## Hallazgos principales

- Clientes de mayor valor: Juan Perez fue el cliente con mayor gasto registrado, superando por casi el doble al segundo puesto.

- Ventas por mes: Marzo y Mayo fueron los meses que registran mayor ganancia. Por el contrario febrero registra significamente menos, se recomienda cambiar la estrategia comercial en este mes para aumentar las ventas.

- Productos con menor demanda: Los 3 productos menos vendidos fueron los auriculares Hyperex (1), la webcam Logitech (1) y la RX 7600 (2). Se deberia reconsiderar la cantidad de futuro stock y promoción de estos productos.

- Ranking por categoría: La categoria 'Placas de video' lidera con diferencia. Esto deja claro que estos productos son el fuerte de la tienda. 

## Pasos para la ejecución del proyecto

1- Descargar los Scripts y ejecutar la linea de creación de la DB

2- Ejecutar los bloques de creación de las tablas
Nota: Primero crear las tablas fuertes (Clientes y Productos) para evitar errores de relación entre ellas

3- Ejecutar los Insert para cargar todos los datos

4- Ejecutar los Update para limpiar los datos

5- Ejecutar las consultas para obtener los resultados
