-- CreateTable
CREATE TABLE "User" (
    "user_id" TEXT NOT NULL,
    "username" VARCHAR(30) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "password" VARCHAR(255) NOT NULL,
    "first_name" VARCHAR(50) NOT NULL,
    "last_name" VARCHAR(50) NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "User_pkey" PRIMARY KEY ("user_id")
);

-- CreateTable
CREATE TABLE "TodoDay" (
    "todo_id" TEXT NOT NULL,
    "date" TIMESTAMP(3) NOT NULL,
    "completion_percentage" INTEGER NOT NULL DEFAULT 0,
    "user_id" TEXT NOT NULL,

    CONSTRAINT "TodoDay_pkey" PRIMARY KEY ("todo_id")
);

-- CreateTable
CREATE TABLE "TodoItem" (
    "item_id" TEXT NOT NULL,
    "text" VARCHAR(500) NOT NULL,
    "is_completed" BOOLEAN NOT NULL DEFAULT false,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "todo_day_id" TEXT NOT NULL,

    CONSTRAINT "TodoItem_pkey" PRIMARY KEY ("item_id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_username_key" ON "User"("username");

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE UNIQUE INDEX "TodoDay_user_id_date_key" ON "TodoDay"("user_id", "date");

-- AddForeignKey
ALTER TABLE "TodoDay" ADD CONSTRAINT "TodoDay_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "User"("user_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TodoItem" ADD CONSTRAINT "TodoItem_todo_day_id_fkey" FOREIGN KEY ("todo_day_id") REFERENCES "TodoDay"("todo_id") ON DELETE CASCADE ON UPDATE CASCADE;
