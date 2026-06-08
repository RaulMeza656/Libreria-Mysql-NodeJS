require('dotenv').config();

const express = require('express');
const { poolLibros, poolRegistro } = require('./db_config');

const app = express();

app.get('/', async (req, res) => {

    try {

        const connection = await poolLibros.getConnection();

        res.send('Conexion exitosa con MySQL');

        connection.release();

    } catch (error) {

        res.status(500).send(error.message);

    }

});



app.get('/libros', async (req, res) => {
    try {
        const [rows] = await poolLibros.query('SELECT * FROM libro');
        res.json(rows);
    } catch (error) {
        res.status(500).send(error.message);
    }
});



app.get('/libros/:id', async (req, res) => {
    try {

        const [rows] = await poolLibros.query(
            'SELECT * FROM libro WHERE id = ?',
            [req.params.id]
        );

        res.json(rows);

    } catch (error) {

        res.status(500).send(error.message);

    }
});


app.get('/ubicacion', async (req, res) => {
    try {
        const response = await fetch('http://ip-api.com/json');
        const data = await response.json();

        res.json({
            ciudad: data.city,
            region: data.regionName,
            pais: data.country,
            latitud: data.lat,
            longitud: data.lon,
            zona_horaria: data.timezone
        });

    } catch (error) {
        res.status(500).send(error.message);
    }
});


app.get('/hora', async (req, res) => {
    try {
        const response = await fetch('http://ip-api.com/json');
        const data = await response.json();

        const hora = new Date().toLocaleString('es-MX', {
            timeZone: data.timezone
        });

        res.json({
            ciudad: data.city,
            pais: data.country,
            zona_horaria: data.timezone,
            hora: hora
        });

    } catch (error) {
        res.status(500).send(error.message);
    }
});



app.get('/guardar-hora', async (req, res) => {
    try {
        const response = await fetch('http://ip-api.com/json');
        const data = await response.json();

        const hora = new Date().toLocaleString('es-MX', {
            timeZone: data.timezone
        });

        const [result] = await poolRegistro.query(
            'INSERT INTO horas (latitud, longitud, hora) VALUES (?, ?, ?)',
            [data.lat, data.lon, hora]
        );

        res.json({
            mensaje: 'Hora guardada correctamente',
            id_insertado: result.insertId,
            latitud: data.lat,
            longitud: data.lon,
            hora: hora
        });

    } catch (error) {
        res.status(500).send(error.message);
    }
});



app.listen(3000, () => {
    console.log('Servidor iniciado');
});