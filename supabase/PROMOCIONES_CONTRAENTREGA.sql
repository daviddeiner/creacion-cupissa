-- Opcional: habilita pago contra entrega para promociones de la temporada Promociones.
-- No modifica los días de fabricación.
update public.productos
set pago_contraentrega = true
where black_friday_pct > 0
  and lower(trim(temporada)) = 'promociones'
  and pago_contraentrega is distinct from true;
