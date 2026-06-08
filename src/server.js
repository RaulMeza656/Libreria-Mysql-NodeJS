const express = require("express");

const app = express();

app.get("/", (req, res) => {
    res.send("API Libreria funcionando");
});

app.listen(3000, () => {
    console.log("Servidor ejecutandose");
});