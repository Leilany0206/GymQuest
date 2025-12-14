const express = require('express');
const mysql = require('mysql2');
const bodyParser = require('body-parser');
const cors = require('cors'); 

const app = express();
const PORT = 3000; 

const db = mysql.createConnection({
  host: '127.0.0.1', 
  user: 'root', 
  password: 'admin', 
  database: 'gymquest' 
});

db.connect(err => {
  if (err) {
    console.error('Error conectando a MySQL:', err);
    return;
  }
  console.log('✅ Conectado a MySQL local.');
});

// Middlewares
app.use(cors({
    origin: '*', 
    methods: 'GET,HEAD,PUT,PATCH,POST,DELETE',
    preflightContinue: false,
    optionsSuccessStatus: 204
}));
app.use(bodyParser.json()); 
app.use((req, res, next) => {
    console.log(`[ACCESS] Petición recibida: ${req.method} ${req.url}`);
    next(); 
});

app.post('/test', (req, res) => {
    console.log('Petición POST a /test recibida!!!');
    console.log('Cuerpo:', req.body);
    res.status(200).json({ message: 'POST de prueba exitoso.' });
});

// --- ENDPOINT: REGISTRO (POST /api/register) ---
app.post('/api/usuarios', (req, res) => {
  console.log('➡️ Solicitud de Registro recibida:', req.body); 

  const { nombre, gimnasio_id, email, password } = req.body; 

  // Validación de campos obligatorios
  if (!nombre || !gimnasio_id || !email || !password) {
    return res.status(400).send({ message: 'Todos los campos son obligatorios.' });
  }

  const query = `
    INSERT INTO usuarios (gimnasio_id, nombre, email, password_hash) 
    VALUES (?, ?, ?, ?)
  `;

  db.query(query, [gimnasio_id, nombre, email, password], (err, result) => {
    if (err) {
      // Manejo de error de clave duplicada
      if (err.code === 'ER_DUP_ENTRY') {
        return res.status(409).send({ message: 'Error: El email ya está registrado.' });
      }
      
      console.error('❌ Error al insertar usuario en la DB:', err);
      return res.status(500).send({ message: 'Error en el servidor al registrar el usuario.' });
    }
    
    console.log(`✅ Usuario ${nombre} (ID: ${result.insertId}) registrado con éxito.`);
    res.status(201).send({ message: 'Usuario registrado con éxito', usuario_id: result.insertId });
  });
});

// --- ENDPOINT: LOGIN (POST /api/login) ---
app.post('/api/login', (req, res) => {
    const { email, password } = req.body; 

    if (!email || !password) {
        return res.status(400).send({ message: 'Debe ingresar el email y la contraseña.' });
    }

    // Buscar el usuario por email y verificar la contraseña
    const query = 'SELECT usuario_id, nombre, password_hash, gimnasio_id FROM usuarios WHERE email = ? AND password_hash = ?';

    db.query(query, [email, password], (err, results) => {
        if (err) {
            console.error('❌ Error al buscar usuario en la DB:', err);
            return res.status(500).send({ message: 'Error en el servidor.' });
        }

        if (results.length === 1) {
            // Login exitoso
            const user = results[0];
            console.log(`✅ Login exitoso para el usuario: ${user.nombre}`);
            res.status(200).send({
                message: 'Login exitoso',
                user: {
                    usuario_id: user.usuario_id,
                    nombre: user.nombre,
                    gimnasio_id: user.gimnasio_id,
                    email: user.email 
                }
            });
        } else {
            // Usuario no encontrado o contraseña incorrecta
            return res.status(401).send({ message: 'Credenciales inválidas.' });
        }
    });
});


// --- ENDPOINT: Obtener Usuarios (GET /api/usuarios) ---
app.get('/api/usuarios', (req, res) => {
  const query = 'SELECT usuario_id, nombre, email, gimnasio_id FROM usuarios'; 
  
  db.query(query, (err, results) => {
    if (err) {
      console.error('❌ Error al obtener usuarios:', err);
      return res.status(500).send({ message: 'Error en el servidor al obtener datos.' });
    }
    res.status(200).json(results);
  });
});

// Iniciar servidor
app.listen(PORT, () => {
  console.log(`\n🎉 API corriendo y escuchando en el puerto ${PORT}`);
  console.log(`➡️ Para tu teléfono Android (React Native), usa: http://192.168.1.68:${PORT}\n`);
});