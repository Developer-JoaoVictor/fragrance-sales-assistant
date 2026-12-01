-- CreateEnum
CREATE TYPE "note_stage" AS ENUM ('TOP', 'HEART', 'BASE');

-- CreateEnum
CREATE TYPE "reference_type" AS ENUM ('INSPIRATION', 'SIMILAR', 'ORIGINAL');

-- CreateTable
CREATE TABLE "brands" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "brands_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "perfumes" (
    "id" TEXT NOT NULL,
    "brand_id" TEXT NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "perfumes_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "perfume_notes" (
    "id" TEXT NOT NULL,
    "perfume_id" TEXT NOT NULL,
    "stage" "note_stage" NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "perfume_notes_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "perfume_references" (
    "id" TEXT NOT NULL,
    "perfume_id" TEXT NOT NULL,
    "type" "reference_type" NOT NULL,
    "reference_name" TEXT,
    "reference_brand" TEXT,

    CONSTRAINT "perfume_references_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "olfactory_profiles" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "olfactory_profiles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "perfume_profiles" (
    "perfume_id" TEXT NOT NULL,
    "profile_id" TEXT NOT NULL,

    CONSTRAINT "perfume_profiles_pkey" PRIMARY KEY ("perfume_id","profile_id")
);

-- CreateTable
CREATE TABLE "presentations" (
    "id" TEXT NOT NULL,
    "perfume_id" TEXT NOT NULL,
    "volume_ml" INTEGER NOT NULL,

    CONSTRAINT "presentations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "stores" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "stores_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "catalog_items" (
    "id" TEXT NOT NULL,
    "store_id" TEXT NOT NULL,
    "presentation_id" TEXT NOT NULL,
    "wholesale_price" DECIMAL(10,2) NOT NULL,
    "is_available" BOOLEAN NOT NULL,

    CONSTRAINT "catalog_items_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "brands_name_key" ON "brands"("name");

-- CreateIndex
CREATE UNIQUE INDEX "perfumes_brand_id_name_key" ON "perfumes"("brand_id", "name");

-- CreateIndex
CREATE UNIQUE INDEX "perfume_notes_perfume_id_stage_name_key" ON "perfume_notes"("perfume_id", "stage", "name");

-- CreateIndex
CREATE UNIQUE INDEX "olfactory_profiles_name_key" ON "olfactory_profiles"("name");

-- CreateIndex
CREATE UNIQUE INDEX "presentations_perfume_id_volume_ml_key" ON "presentations"("perfume_id", "volume_ml");

-- CreateIndex
CREATE UNIQUE INDEX "catalog_items_store_id_presentation_id_key" ON "catalog_items"("store_id", "presentation_id");

-- AddForeignKey
ALTER TABLE "perfumes" ADD CONSTRAINT "perfumes_brand_id_fkey" FOREIGN KEY ("brand_id") REFERENCES "brands"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "perfume_notes" ADD CONSTRAINT "perfume_notes_perfume_id_fkey" FOREIGN KEY ("perfume_id") REFERENCES "perfumes"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "perfume_references" ADD CONSTRAINT "perfume_references_perfume_id_fkey" FOREIGN KEY ("perfume_id") REFERENCES "perfumes"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "perfume_profiles" ADD CONSTRAINT "perfume_profiles_perfume_id_fkey" FOREIGN KEY ("perfume_id") REFERENCES "perfumes"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "perfume_profiles" ADD CONSTRAINT "perfume_profiles_profile_id_fkey" FOREIGN KEY ("profile_id") REFERENCES "olfactory_profiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "presentations" ADD CONSTRAINT "presentations_perfume_id_fkey" FOREIGN KEY ("perfume_id") REFERENCES "perfumes"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "catalog_items" ADD CONSTRAINT "catalog_items_store_id_fkey" FOREIGN KEY ("store_id") REFERENCES "stores"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "catalog_items" ADD CONSTRAINT "catalog_items_presentation_id_fkey" FOREIGN KEY ("presentation_id") REFERENCES "presentations"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
