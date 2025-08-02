/*
  Warnings:

  - You are about to drop the `Customer` table. If the table is not empty, all the data it contains will be lost.
  - Added the required column `customers` to the `Registration` table without a default value. This is not possible if the table is not empty.

*/
-- DropForeignKey
ALTER TABLE "Customer" DROP CONSTRAINT "Customer_registrationId_fkey";

-- AlterTable
ALTER TABLE "Registration" ADD COLUMN     "customers" JSONB NOT NULL;

-- DropTable
DROP TABLE "Customer";
