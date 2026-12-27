ALTER TABLE "ShopNShipItem" ADD COLUMN "purchaseDate" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP;

CREATE TABLE "ShopNShipItemImage" (
    "id" UUID NOT NULL,
    "itemId" UUID NOT NULL,
    "imagePath" TEXT NOT NULL,
    "imageUrl" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ShopNShipItemImage_pkey" PRIMARY KEY ("id")
);

CREATE INDEX "ShopNShipItemImage_itemId_idx" ON "ShopNShipItemImage"("itemId");

ALTER TABLE "ShopNShipItemImage" ADD CONSTRAINT "ShopNShipItemImage_itemId_fkey" FOREIGN KEY ("itemId") REFERENCES "ShopNShipItem"("id") ON DELETE CASCADE ON UPDATE CASCADE;
