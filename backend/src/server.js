const config = require("./config");
const app = require("./app");
const port = 3000;

app.listen(port, () => {
    console.log("PPRKUT listening on port : " + port) ;
})