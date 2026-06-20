# Student CRUD - Spring Boot + Thymeleaf + Spring Data JPA

تطبيق Spring Boot لعمل عمليات CRUD (إضافة / عرض / تعديل / حذف) على جدول الطالب (Student).

## البنية (Architecture)

```
src/main/java/com/example/demo/
 ├── model/         -> Student.java          (Entity - يمثل جدول قاعدة البيانات)
 ├── repository/    -> StudentRepository.java (يمتد JpaRepository - CRUD بدون SQL)
 ├── service/       -> StudentService.java + StudentServiceImpl.java (منطق العمل)
 └── controller/    -> StudentController.java (يستقبل الطلبات ويوجهها)

src/main/resources/
 ├── templates/     -> students.html, create_student.html, edit_student.html (Thymeleaf)
 ├── static/css/    -> style.css
 └── application.properties (إعدادات الاتصال بقاعدة البيانات MySQL)
```

## خطوات التشغيل (How to run)

1. **أنشئ قاعدة بيانات MySQL** محلياً. لديك خياران:
   - **تلقائي (الأسهل)**: اتركها فاضي، التطبيق سينشئ الـ database والجدول تلقائياً عند أول تشغيل بفضل `createDatabaseIfNotExist=true` و `spring.jpa.hibernate.ddl-auto=update`.
   - **يدوي**: شغّل ملف `database/schema.sql` الموجود بالمشروع عبر MySQL Workbench أو سطر الأوامر:
     ```bash
     mysql -u root -p < database/schema.sql
     ```
     هذا الملف يحتوي على إنشاء الـ database، الجدول، وبيانات تجريبية (4 طلاب) لتجربة التطبيق فوراً.

2. **عدّل ملف `src/main/resources/application.properties`**:
   - غيّر `spring.datasource.username` و `spring.datasource.password` حسب بيانات MySQL عندك.

3. **شغّل المشروع**:
   - عبر IntelliJ / Eclipse: افتح المشروع كـ Maven Project وشغّل `StudentCrudApplication.java`.
   - أو من سطر الأوامر:
     ```bash
     mvn spring-boot:run
     ```

4. **افتح المتصفح** على:
   ```
   http://localhost:8080/students
   ```

## العمليات المتاحة (CRUD)

| العملية | المسار (URL) | الوصف |
|---|---|---|
| Read  | `GET /students` | عرض جميع الطلاب في جدول |
| Create | `GET /students/new` ثم `POST /students/save` | فتح فورم إضافة طالب وحفظه |
| Update | `GET /students/edit/{id}` ثم `POST /students/save` | فتح فورم تعديل معبأ مسبقاً وحفظ التعديل |
| Delete | `GET /students/delete/{id}` | حذف طالب من القائمة وقاعدة البيانات |

## ملاحظة

تأكد من رفع هذا المشروع كاملاً (Public) على GitHub قبل تسليم الواجب، وتضمين رابط الـ Repo في الصفحة الثانية من ملف PDF التسليم.
