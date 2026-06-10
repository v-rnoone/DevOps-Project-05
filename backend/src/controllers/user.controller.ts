import { Response } from "express";

import prisma from "../config/prisma";
import { AuthRequest } from "../middleware/auth.middleware";

export const getProfile = async (
  req: AuthRequest,
  res: Response
) => {
  const user = await prisma.user.findUnique({
    where: {
      id: req.user?.userId
    },
    select: {
      id: true,
      name: true,
      email: true,
      createdAt: true
    }
  });

  res.json(user);
};