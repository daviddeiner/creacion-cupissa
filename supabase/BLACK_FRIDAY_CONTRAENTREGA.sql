-- Opcional: actualiza los productos ya publicados desde la sección Black Friday.
-- No modifica productos de otras temporadas.
update public.productos
set pago_contraentrega = true,
    dias_preparacion = 0
where black_friday_pct > 0
  and lower(trim(temporada)) = 'black friday'
  and (pago_contraentrega is distinct from true or dias_preparacion is distinct from 0);
