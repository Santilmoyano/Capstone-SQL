--CONSULTAS--

--Top 5 clientes ordenados por gasto total. Sirve para reconocer los clientes de mayor valor para el negocio

select c.id_cliente, c.nombre, c.apellido,
sum ((pe.cantidad * pr.precio) - pe.descuento) as gasto_total
from clientes c
join pedidos pe on c.id_cliente = pe.id_cliente 
join productos pr on pe.id_producto = pr.id_producto
group by c.id_cliente, c.nombre, c.apellido
order by gasto_total desc
limit 5;


--Ventas totales por mes. Permite analizar la evolucion de las ventas en el tiempo

select 
date_trunc ('month', pe.fecha_pedido) as mes,
sum ((pe.cantidad * pr.precio) - pe.descuento) as ventas_totales_del_mes
from pedidos pe
join productos pr on pe.id_producto = pr.id_producto 
group by date_trunc ('month', pe.fecha_pedido)
order by mes;


--Top 3 productos menos vendidos. Permite  evaluar la estrategia de precios y stock

select pr.id_producto, pr.nombre,
sum (pe.cantidad) as unidades_vendidas
from productos pr
left join pedidos pe on pr.id_producto = pe.id_producto 
group by pr.id_producto, pr.nombre
order by unidades_vendidas asc 
limit 3;


--Ranking de pedidos por categoria. Identifica que pedidos generan operaciones de mayor importe

select pe.id_pedido, pr.categoria,
(pe.cantidad * pr.precio) - pe.descuento as total_pedidos,
rank() over (partition by pr.categoria
order by ((pe.cantidad * precio) - pe.descuento) desc )
as ranking
from pedidos pe
join productos pr on pe.id_producto = pr.id_producto
order by pr.categoria, ranking;


