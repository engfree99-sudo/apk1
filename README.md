# Custody App APK Builder v3

تم إصلاح مشكلة Java.

المشكلة السابقة كانت أن Windows كان يستخدم:
Java 8

بينما مشروع Android الحالي يستخدم Android Gradle Plugin 8.2.1، ويحتاج JDK 17.

## التشغيل
1. ثبّت Android Studio إذا لم يكن مثبتًا.
2. افتح `START-BUILD-APK.bat`.
3. السكربت سيحاول تلقائيًا استخدام JDK 17 المرفق مع Android Studio.
4. بعد النجاح ستجد APK في:
   `android\app\build\outputs\apk\debug\app-debug.apk`

إذا لم يجد JDK 17، سيخبرك بذلك بدلًا من إغلاق النافذة.
