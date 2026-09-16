# حل خطأ R8 لمكتبات التسجيل slf4j
-dontwarn org.slf4j.**
-keep class org.slf4j.** { *; }

# قواعد أمان عامة لمنع حذف كلاسات فلاتر ومكتبات الـ Networking (مثل Dio)
-keepattributes *Annotation*
-keepattributes SourceFile,LineNumberTable
-keep public class * extends java.lang.Exception