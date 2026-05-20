import express from "express";
import cors from "cors";
import db from "./db.js";

const app = express();

app.use(cors());
app.use(express.json());

const PORT = 2000;
app.get("/", (req, res) => {
  res.send("Server Running");
});
app.post("/activities", (req, res) => {

  const {
    exercise_type,
    workout_time,
    calories_burned,
    steps
  } = req.body;

  const sql =
  "INSERT INTO activities(exercise_type, workout_time, calories_burned, steps) VALUES (?, ?, ?, ?)";

  db.query(
    sql,
    [exercise_type, workout_time, calories_burned, steps],
    (err, result) => {

      if(err){
        console.log(err);
      }else{
        res.json(result);
      }

    }
  );

});
app.get("/activities", (req, res) => {

  const sql = "SELECT * FROM activities";

  db.query(sql, (err, result) => {

    if(err){
      console.log(err);
    }else{
      res.json(result);
    }

  });

});
app.delete("/activities/:id", (req, res) => {

  const id = req.params.id;

  const sql =
      "DELETE FROM activities WHERE id=?";

  db.query(sql, [id], (err, result) => {

    if(err){
      console.log(err);
    }else{
      res.json(result);
    }

  });

});
app.put("/activities/:id", (req, res) => {

  const id = req.params.id;

  const {
    exercise_type,
    workout_time,
    calories_burned,
    steps
  } = req.body;

  const sql =
  "UPDATE activities SET exercise_type=?, workout_time=?, calories_burned=?, steps=? WHERE id=?";

  db.query(

    sql,

    [
      exercise_type,
      workout_time,
      calories_burned,
      steps,
      id
    ],

    (err, result) => {

      if(err){
        console.log(err);
      }else{
        res.json(result);
      }

    }

  );

});

app.listen(PORT, () => {
 console.log(`Server running on http://localhost:${PORT}`);
        
});