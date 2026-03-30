"""1. ¿Cuáles son todas las cuentas de un cliente específico?"""

USE sucursal;

SELECT * FROM cuenta
WHERE id_cliente=6;

""" 2. ¿Qué clientes tienen patrimonio estimado mayor a 1,000,000?"""

SELECT * FROM cliente
WHERE patrimonio > 1000000;

""" 3. ¿Cuáles son los créditos de tipo Hipotecario con saldo pendiente superior a 50,000?"""

SELECT * FROM credito
WHERE saldo_actual > 50000;

"""4. ¿Qué transacciones son depósitos o transferencias?"""

SELECT * FROM transaccion
WHERE tipo= 'deposito';

SELECT * FROM transaccion
WHERE tipo= 'transferencia';

SELECT * FROM transaccion
WHERE tipo= 'retiro';

""" 5. ¿Cuáles son las solicitudes de crédito evaluadas en el primer trimestre de 2024?"""
""" lo hice con el 2026 por que mi tabla no tiene 2024""

SELECT * FROM solicitud 
WHERE fecha >='2026-01-01' AND fecha <='2026-03-31';

SELECT * FROM solicitud
WHERE fecha >= '2026-01-01' AND fecha <= '2026-03-31';

SELECT DISTINCT fecha FROM solicitud
WHERE fecha >= '2026-02-01' AND fecha <= '2026-03-31';

"""6. ¿Qué cuentas son de tipo Ahorro, Corriente o Inversión?"""

SELECT * FROM cuenta
WHERE tipo = 'Corriente';

SELECT * FROM cuenta
WHERE tipo = 'Ahorros';

SELECT * FROM cuenta
WHERE tipo = 'Inversión';

SELECT DISTINCT tipo FROM cuenta 
WHERE tipo='ahorros';

"""7. ¿Cuáles son los clientes con nombres que contienen las palabras "maría" o "josé"?"""


SELECT * FROM cliente
WHERE nombre LIKE 'maria%';

SELECT * FROM cliente
WHERE nombre LIKE 'jose%';


SELECT * FROM cliente
WHERE nombre LIKE 'ana%';

SELECT * FROM cliente 
WHERE nombre LIKE 'luis%';

""" 8. ¿Qué garantías no tienen fecha de vencimiento?"""

SELECT * FROM garantia 
WHERE fecha_vencimiento > '2030-01-01';

SELECT * FROM garantia
WHERE fecha_vencimiento IS NULL;

"""9. ¿Cuáles son las transacciones ordenadas por tipo y monto?"""

SELECT * FROM transaccion
ORDER BY tipo ASC;

SELECT * FROM transaccion
ORDER BY monto ASC;

SELECT tipo  FROM transaccion
ORDER BY tipo ASC;
SELECT monto FROM transaccion
ORDER BY monto ASC;



"""10. ¿Cuál es el volumen de transacciones por sucursal y tipo en el primer trimestre de 2024?"""


SELECT * FROM transaccion;

SELECT canal, tipo, COUNT(*) AS total FROM 
transaccion
WHERE fecha_hora >= '2026-01-01' AND fecha_hora <= '2026-03-31'
GROUP BY canal, tipo;

