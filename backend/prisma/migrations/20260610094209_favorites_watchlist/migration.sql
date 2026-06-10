/*
  Warnings:

  - You are about to drop the column `createdAt` on the `Favorite` table. All the data in the column will be lost.
  - You are about to drop the column `movieId` on the `Favorite` table. All the data in the column will be lost.
  - You are about to drop the column `createdAt` on the `Watchlist` table. All the data in the column will be lost.
  - You are about to drop the column `movieId` on the `Watchlist` table. All the data in the column will be lost.

*/
-- AlterTable
ALTER TABLE "Favorite" DROP COLUMN "createdAt",
DROP COLUMN "movieId";

-- AlterTable
ALTER TABLE "Watchlist" DROP COLUMN "createdAt",
DROP COLUMN "movieId";
