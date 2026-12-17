# MiniCore – Gestión de Comisiones

Aplicación web en Flask que calcula la comisión de cada vendedor según sus ventas en un rango de fechas.

<h2>Demo</h2>
https://minicoreflaskcomisiones.onrender.com/
<h2>Video ejecución</h2>
https://youtu.be/4bqYP62NzD4

## Funcionalidad principal (mini-core)

En **Gestión de Comisiones** se elige una fecha de inicio y una de fin. La aplicación:

1. Filtra las ventas de ese periodo.
2. Suma el total vendido por cada vendedor.
3. Busca la regla que corresponde a ese total (la de mayor monto mínimo que no lo supere).
4. Calcula la comisión: `total de ventas × porcentaje de la regla`.

Si la fecha de inicio es posterior a la de fin, muestra un aviso y no calcula.

Además se pueden registrar vendedores y ventas, ver las reglas y marcar comisiones como pagadas.

## Base de datos

| Tabla | Contenido | Relación |
|---|---|---|
| `vendedores` | Nombre, apellido y correo | — |
| `ventas` | Descripción, monto y fecha | Cada venta pertenece a un vendedor |
| `reglas` | Monto mínimo y porcentaje | Se aplica según el monto vendido |
| `comisiones` | Comisión de cada venta y su estado (pendiente/pagada) | Cada comisión pertenece a una venta |

Reglas cargadas:

| Monto mínimo | Porcentaje |
|---|---|
| 500 | 0.08 |
| 600 | 0.06 |
| 800 | 0.10 |
| 1000 | 1.15 |

El script [BasedeDatos.sql](BasedeDatos.sql) crea las tablas y carga datos de prueba: 8 vendedores y 21 ventas entre el 12 y el 19 de diciembre de 2026.

## Tecnologías

- Python 3 y Flask (patrón MVC: `models`, `views`, `controllers`)
- MySQL (local o en Aiven)
- Sass con nomenclatura BEM para los estilos
- Gunicorn para el despliegue

## Estructura

```
├── main.py              # Arranque de la aplicación
├── config.py            # Lee las variables de entorno
├── database.py          # Conexión a MySQL
├── BasedeDatos.sql      # Tablas y datos de prueba
├── models/              # Consultas a la base de datos
├── controllers/         # Rutas
├── views/               # Plantillas HTML
└── static/scss/         # Estilos Sass (main.scss → main.css)
```

## Instalación

1. Clonar el repositorio e instalar las dependencias:

   ```
   git clone https://github.com/Lapuchulfa/MiniCoreFlaskComisiones.git
   cd MiniCoreFlaskComisiones
   pip install -r requirements.txt
   ```

2. Ejecutar `BasedeDatos.sql` en MySQL.

3. Crear un archivo `.env` en la raíz del proyecto:

   ```
   DB_HOST=localhost
   DB_PORT=3306
   DB_USER=root
   DB_PASSWORD=tu_contraseña
   DB_NAME=Minicore_Comisiones
   SECRET_KEY=una_clave_cualquiera
   ```

   Si `DB_HOST` no es `localhost`, la conexión usa SSL con el certificado `ca.pem` (por ejemplo, para Aiven).

4. Iniciar la aplicación:

   ```
   python main.py
   ```

   Se abre en http://127.0.0.1:5000

## Estilos

Los estilos están en `static/scss/`, con un archivo por bloque BEM (`_tabla.scss`, `_formulario.scss`, etc.). Los colores y medidas están en `_variables.scss`.

Para compilar, se abre `main.scss` y se activa **Watch Sass** de la extensión Live Sass Compiler de VS Code. Se genera `main.css` en la misma carpeta, que es el que carga la página.

## Despliegue

```
gunicorn main:app
```

Las variables del `.env` se configuran en el servicio de hosting.

## Autor
| [<img src="https://github.com/Lapuchulfa.png" width=115><br><sub><Tu nombre></sub>](https://github.com/Lapuchulfa) |
| :---: |

Trabajo MiniCore Gestión de Comisiones — Ingeniería Web, Semestre 7, UDLA.
