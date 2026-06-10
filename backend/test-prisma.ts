import dotenv from "dotenv";
dotenv.config();

import { PrismaClient } from "@prisma/client";

const prisma = new PrismaClient();

async function main() {
  console.log("DATABASE_URL:", process.env.DATABASE_URL);

  const users = await prisma.user.findMany();

  console.log("Users:", users);
}

main()
  .catch((error) => {
    console.error("ERROR:", error);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });