-- CreateTable
CREATE TABLE "ComponentType" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "ComponentType_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Model" (
    "id" TEXT NOT NULL,
    "component_type_id" TEXT NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "Model_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Product" (
    "id" TEXT NOT NULL,
    "model_id" TEXT NOT NULL,
    "vendor" TEXT NOT NULL,

    CONSTRAINT "Product_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ModelProperty" (
    "id" TEXT NOT NULL,
    "component_type_id" TEXT NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "ModelProperty_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ModelPropertyValue" (
    "model_property_id" TEXT NOT NULL,
    "model_id" TEXT NOT NULL,
    "value" TEXT NOT NULL,

    CONSTRAINT "ModelPropertyValue_pkey" PRIMARY KEY ("model_property_id","model_id")
);

-- CreateTable
CREATE TABLE "ProductProperty" (
    "id" TEXT NOT NULL,
    "component_type_id" TEXT NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "ProductProperty_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ProductPropertyValue" (
    "product_property_id" TEXT NOT NULL,
    "product_id" TEXT NOT NULL,
    "value" TEXT NOT NULL,

    CONSTRAINT "ProductPropertyValue_pkey" PRIMARY KEY ("product_property_id","product_id")
);

-- CreateTable
CREATE TABLE "Compatibility" (
    "component_type_1_id" TEXT NOT NULL,
    "component_type_2_id" TEXT NOT NULL,

    CONSTRAINT "Compatibility_pkey" PRIMARY KEY ("component_type_1_id","component_type_2_id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Compatibility_component_type_1_id_component_type_2_id_key" ON "Compatibility"("component_type_1_id", "component_type_2_id");

-- AddForeignKey
ALTER TABLE "Model" ADD CONSTRAINT "Model_component_type_id_fkey" FOREIGN KEY ("component_type_id") REFERENCES "ComponentType"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Product" ADD CONSTRAINT "Product_model_id_fkey" FOREIGN KEY ("model_id") REFERENCES "Model"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ModelProperty" ADD CONSTRAINT "ModelProperty_component_type_id_fkey" FOREIGN KEY ("component_type_id") REFERENCES "ComponentType"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ModelPropertyValue" ADD CONSTRAINT "ModelPropertyValue_model_property_id_fkey" FOREIGN KEY ("model_property_id") REFERENCES "ModelProperty"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ModelPropertyValue" ADD CONSTRAINT "ModelPropertyValue_model_id_fkey" FOREIGN KEY ("model_id") REFERENCES "Model"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ProductProperty" ADD CONSTRAINT "ProductProperty_component_type_id_fkey" FOREIGN KEY ("component_type_id") REFERENCES "ComponentType"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ProductPropertyValue" ADD CONSTRAINT "ProductPropertyValue_product_property_id_fkey" FOREIGN KEY ("product_property_id") REFERENCES "ProductProperty"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ProductPropertyValue" ADD CONSTRAINT "ProductPropertyValue_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "Product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Compatibility" ADD CONSTRAINT "Compatibility_component_type_1_id_fkey" FOREIGN KEY ("component_type_1_id") REFERENCES "ComponentType"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Compatibility" ADD CONSTRAINT "Compatibility_component_type_2_id_fkey" FOREIGN KEY ("component_type_2_id") REFERENCES "ComponentType"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
