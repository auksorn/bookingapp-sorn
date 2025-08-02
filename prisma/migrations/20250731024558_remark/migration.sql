/*
  Warnings:

  - Added the required column `remark` to the `Registration` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE "Registration" ADD COLUMN     "remark" TEXT NOT NULL;
