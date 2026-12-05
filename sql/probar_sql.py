import sqlite3
from pathlib import Path


def crear_tablas(cursor):
    cursor.executescript("""
        CREATE TABLE ALUMNO (
            id INTEGER PRIMARY KEY,
            Nombres TEXT,
            Apellidos TEXT,
            Carrera TEXT
        );

        CREATE TABLE PRESTAMO (
            Id INTEGER PRIMARY KEY,
            Id_alumno INTEGER,
            Id_libro INTEGER,
            Fecha_prestamo TEXT,
            Entregado INTEGER
        );

        CREATE TABLE LIBRO (
            Id INTEGER PRIMARY KEY,
            Nombre TEXT,
            Editorial TEXT,
            Dias_limite_prestamo INTEGER
        );
    """)


def cargar_datos(cursor):
    alumnos = [
        (1, "Rosa", "Torres", "Sistemas"),
        (2, "Angel", "Perez", "Electronica"),
        (3, "Sonia", "Ríos", "Industrial"),
    ]

    libros = [
        (1, "Administración", "Norma", 30),
        (2, "Redes neuronales", "Santillana", 30),
        (3, "Estadistica", "Regio", 10),
        (4, "Desarrollo web", "Limusa", 10),
    ]

    prestamos = [
        (1, 1, 1, "23/7/2021", 0),
        (2, 1, 2, "22/7/2021", 0),
        (3, 1, 3, "15/6/2021", 0),
        (4, 2, 1, "12/7/2021", 0),
        (5, 3, 1, "28/7/2021", 1),
        (6, 3, 2, "16/7/2021", 1),
        (7, 3, 3, "28/7/2021", 1),
        (8, 3, 4, "10/5/2021", 0),
        (9, 2, 2, "28/7/2021", 0),
        (10, 3, 2, "5/4/2021", 0),
    ]

    cursor.executemany("INSERT INTO ALUMNO VALUES (?, ?, ?, ?)", alumnos)
    cursor.executemany("INSERT INTO LIBRO VALUES (?, ?, ?, ?)", libros)
    cursor.executemany("INSERT INTO PRESTAMO VALUES (?, ?, ?, ?, ?)", prestamos)


def main():
    # Base de datos en memoria, se pierde al cerrar el programa
    conexion = sqlite3.connect(":memory:")
    cursor = conexion.cursor()

    crear_tablas(cursor)
    cargar_datos(cursor)

    # Leemos la consulta desde el archivo .sql
    archivo_sql = Path(__file__).with_name("ejercicio5.sql")
    consulta = archivo_sql.read_text(encoding="utf-8")

    resultados = cursor.execute(consulta).fetchall()

    print("\nRESULTADOS DEL EJERCICIO 5")
    print("-" * 70)
    for fila in resultados:
        print(fila)
    print("-" * 70)
    print(f"Total de libros vencidos: {len(resultados)}")

    conexion.close()


if __name__ == "__main__":
    main()