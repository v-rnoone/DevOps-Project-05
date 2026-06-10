import { Response } from "express";

import prisma from "../config/prisma";
import { AuthRequest } from "../middleware/auth.middleware";

export const addWatchlist = async (
  req: AuthRequest,
  res: Response
) => {
  const { title, posterUrl } = req.body;

  const watchlist = await prisma.watchlist.create({
    data: {
      title,
      posterUrl,
      userId: req.user.userId
    }
  });

  res.status(201).json(watchlist);
};

export const getWatchlist = async (
  req: AuthRequest,
  res: Response
) => {
  const watchlist = await prisma.watchlist.findMany({
    where: {
      userId: req.user.userId
    }
  });

  res.json(watchlist);
};

export const deleteWatchlist = async (
  req: AuthRequest,
  res: Response
) => {
  const id = Number(req.params.id);

  await prisma.watchlist.delete({
    where: {
      id
    }
  });

  res.json({
    message: "Watchlist deleted"
  });
};