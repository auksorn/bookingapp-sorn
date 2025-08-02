/*
  Warnings:

  - Added the required column `customers_child` to the `Registration` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE "Registration" ADD COLUMN     "customers_child" JSONB NOT NULL;
