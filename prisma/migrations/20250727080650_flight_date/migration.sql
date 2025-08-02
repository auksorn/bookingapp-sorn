/*
  Warnings:

  - Changed the type of `flight_date` on the `Registration` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.

*/
-- AlterTable
ALTER TABLE "Registration" DROP COLUMN "flight_date",
ADD COLUMN     "flight_date" TIMESTAMP(3) NOT NULL;
