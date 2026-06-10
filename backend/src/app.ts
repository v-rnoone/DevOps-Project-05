import express from "express";
import authRoutes from "./routes/auth.routes";
import userRoutes from "./routes/user.routes";
import favoriteRoutes from "./routes/favorite.routes";
import watchlistRoutes from "./routes/watchlist.routes";

console.log("Loading app.ts");

const app = express();

app.use(express.json());

app.get("/health", (_req, res) => {
  res.json({ status: "UP" });
});

app.get("/test", (_req, res) => {
  res.json({ message: "test route works" });
});

app.post("/api/auth/test", (_req, res) => {
  res.json({ message: "auth post route works" });
});

app.use("/api/auth", authRoutes);
app.use("/api/users", userRoutes);
app.use("/api/favorites", favoriteRoutes);
app.use("/api/watchlist", watchlistRoutes);

export default app;