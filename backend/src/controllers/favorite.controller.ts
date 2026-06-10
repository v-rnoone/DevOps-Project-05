import { Response } from "express";
import prisma from "../config/prisma";
import { AuthRequest } from "../middleware/auth.middleware";

export const addFavorite = async (
  req: AuthRequest,
  res: Response
) => {
  const { title, posterUrl } = req.body;

  const favorite = await prisma.favorite.create({
    data: {
      title,
      posterUrl,
      userId: req.user.userId
    }
  });

  res.status(201).json(favorite);
};

export const getFavorites = async (
  req: AuthRequest,
  res: Response
) => {
  const favorites = await prisma.favorite.findMany({
    where: {
      userId: req.user.userId
    }
  });

  res.json(favorites);
};

export const deleteFavorite = async (
  req: AuthRequest,
  res: Response
) => {
  const id = Number(req.params.id);

  await prisma.favorite.delete({
    where: {
      id
    }
  });

  res.json({
    message: "Favorite deleted"
  });
};