# ใช้ Image มาตรฐานของ PHP พร้อม Apache
FROM php:8.2-apache

# อัปเดตระบบและติดตั้ง Extension pdo_mysql สำหรับเชื่อมต่อฐานข้อมูล
RUN apt-get update && apt-get install -y \
    && docker-php-ext-install pdo pdo_mysql mysqli

# เปิดการใช้งานโหมด Rewrite ของ Apache (เผื่อจำเป็นต้องใช้ในโปรเจกต์)
RUN a2enmod rewrite