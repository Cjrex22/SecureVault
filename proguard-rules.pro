// ============================================================
// FILE: proguard-rules.pro
// ============================================================
-keep public class com.securevault.VaultApp {
    public static void main(java.lang.String[]);
}
-keepclassmembers class * {
    @javafx.fxml.FXML *;
}
-keep class com.securevault.ui.** { *; }
-keep class com.securevault.data.model.** { *; }
-repackageclasses ''
-allowaccessmodification
-keepparameternames
-keepattributes Exceptions,InnerClasses,Signature,Deprecated,SourceFile,LineNumberTable,*Annotation*,EnclosingMethod
-obfuscationdictionary keywords.txt
-classobfuscationdictionary keywords.txt
-packageobfuscationdictionary keywords.txt
