
WITH PrestamosSonia AS (
    SELECT
        A.Nombres,
        A.Apellidos,
        L.Nombre AS Libro,
        P.Fecha_prestamo,
        P.Entregado,
        L.Dias_limite_prestamo,

        -- Convertir DD/MM/YYYY a YYYY-MM-DD
        date(
            substr(P.Fecha_prestamo,
                instr(P.Fecha_prestamo, '/') +
                instr(substr(P.Fecha_prestamo,
                    instr(P.Fecha_prestamo, '/') + 1), '/') + 1
            ) || '-' ||
            printf('%02d', CAST(
                substr(P.Fecha_prestamo,
                    instr(P.Fecha_prestamo, '/') + 1,
                    instr(substr(P.Fecha_prestamo,
                        instr(P.Fecha_prestamo, '/') + 1), '/') - 1
                ) AS INTEGER
            )) || '-' ||
            printf('%02d', CAST(
                substr(P.Fecha_prestamo, 1,
                    instr(P.Fecha_prestamo, '/') - 1
                ) AS INTEGER
            ))
        ) AS FechaISO

    FROM ALUMNO A
    INNER JOIN PRESTAMO P
        ON A.id = P.Id_alumno
    INNER JOIN LIBRO L
        ON P.Id_libro = L.Id

    WHERE A.Nombres = 'Sonia'
      AND P.Entregado = 0
)

SELECT
    Nombres,
    Apellidos,
    Libro,
    Fecha_prestamo,
    date(
        FechaISO,
        '+' || Dias_limite_prestamo || ' days'
    ) AS Fecha_vencimiento

FROM PrestamosSonia

WHERE date(
    FechaISO,
    '+' || Dias_limite_prestamo || ' days'
) < date('2021-07-30');
