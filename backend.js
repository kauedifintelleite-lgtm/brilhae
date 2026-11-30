const express = require("express");
const cors = require("cors");


const app = express();
const PORT = 3000;


app.use(cors());
app.use(express.json());


// Rota principal
app.get("/", (req, res) => {
   res.json({
       message: "Backend funcionando com sucesso!"
   });
});


// Exemplo de rota GET
app.get("/api/dados", (req, res) => {
   res.json({
       sucesso: true,
       dados: []
   });
});


// Exemplo de rota POST
app.post("/api/dados", (req, res) => {
   const dados = req.body;


   res.status(201).json({
       sucesso: true,
       mensagem: "Dados recebidos com sucesso!",
       dados: dados
   });
});


// Inicialização do servidor
app.listen(PORT, () => {
   console.log(`Servidor rodando em http://localhost:${PORT}`);
});
