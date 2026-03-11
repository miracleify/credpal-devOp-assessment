const express = require("express");

const app = express();
//const PORT = 3000;
const PORT = process.env.PORT || 3000;

app.use(express.json());

/* Root endpoint */
app.get("/", (req, res) => {
  res.send("CredPal DevOps Assessment API");
});

/* Health endpoint */
app.get("/health", (req, res) => {
  res.json({
    status: "healthy"
  });
});

/* Status endpoint */
app.get("/status", (req, res) => {
  res.json({
    status: "running"
  });
});

/* Process endpoint */
app.post("/process", (req, res) => {
  const data = req.body;

  res.json({
    message: "Processing completed",
    data: data
  });
});

/* Start server */
if (require.main === module) {
  app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
  });
}

module.exports = app;