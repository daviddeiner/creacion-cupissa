-- CUPISSA: asignar 1 día de producción a todas las promociones activas actuales.
-- Incluye productos ocultos con descuento promocional vigente.
-- No modifica descuentos, precios ni otros campos.
begin;
update public.productos
set dias_preparacion = 1
where black_friday_pct > 0
  and dias_preparacion is distinct from 1;
commit;
