-- AlterTable
ALTER TABLE "Services" ADD COLUMN "slug" TEXT;

-- Backfill existing services before making the column required.
UPDATE "Services"
SET "slug" = btrim(
    lower(regexp_replace("title", '[^a-zA-Z0-9]+', '-', 'g')),
    '-'
);

-- AlterTable
ALTER TABLE "Services"
ALTER COLUMN "slug" SET NOT NULL;

-- CreateIndex
CREATE UNIQUE INDEX "Services_slug_key" ON "Services"("slug");
