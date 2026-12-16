require('dotenv').config()
const express = require('express')
const cors = require('cors')

const app = express()
const PORT = Number(process.env.PORT) || 3000

app.use(cors())
app.use(express.json({ limit: '1mb' }))

app.get('/api/health', (_req, res) => {
  res.json({ status: 'ok', application: 'Gestion Hôpital', timestamp: new Date().toISOString() })
})

app.use('/api/utilisateurs', require('./routes/utilisateur'))
app.use('/api/patients', require('./routes/patient'))
app.use('/api/medecins', require('./routes/medecin'))
app.use('/api/consultations', require('./routes/consultation'))
app.use('/api/prescriptions', require('./routes/prescription'))

const serveur = app.listen(PORT, () => console.log(`🏥 Serveur Gestion Hôpital démarré : http://localhost:${PORT}`))

serveur.on('error', (err) => {
  console.error('Impossible de démarrer le serveur :', err.message)
  process.exit(1)
})
