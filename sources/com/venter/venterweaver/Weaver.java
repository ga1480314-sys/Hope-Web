package com.venter.venterweaver;

import android.content.Context;
import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import com.android.apksig.ApkSigner;
import com.android.apksig.apk.ApkUtils;
import com.umeng.analytics.pro.bh;
import com.umeng.analytics.pro.d;
import io.github.muntashirakon.zipalign.ZipAlign;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.security.Key;
import java.security.KeyStore;
import java.security.MessageDigest;
import java.security.PrivateKey;
import java.security.Security;
import java.security.cert.Certificate;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.List;
import kotlin.Metadata;
import kotlin.UByte;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import org.apache.commons.codec.digest.MessageDigestAlgorithms;
import org.apache.commons.lang3.exception.ExceptionUtils;
import org.apache.tools.ant.taskdefs.optional.j2ee.HotDeploymentTool;
import org.apache.tools.zip.ZipEntry;
import org.apache.tools.zip.ZipFile;
import org.bouncycastle.jce.provider.BouncyCastleProvider;

/* JADX INFO: compiled from: Weaver.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000^\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0012\n\u0002\b\r\n\u0002\u0010\u0011\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0010\u0018\u00002\u00020\u0001Be\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0007\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0006\u0010\u000b\u001a\u00020\f\u0012\u0006\u0010\r\u001a\u00020\u000e\u0012\u0006\u0010\u000f\u001a\u00020\u0007\u0012\u0006\u0010\u0010\u001a\u00020\u0011\u0012\u0006\u0010\u0012\u001a\u00020\u000e\u0012\u0006\u0010\u0013\u001a\u00020\u000e\u0012\u0006\u0010\u0014\u001a\u00020\u000e¢\u0006\u0002\u0010\u0015J\u0006\u0010\u0016\u001a\u00020\u0017J\u0012\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0002J$\u0010\u001c\u001a\u00020\u00172\u0006\u0010\u001d\u001a\u00020\u00032\b\u0010\u001e\u001a\u0004\u0018\u00010\u00192\b\u0010\u001f\u001a\u0004\u0018\u00010\u0019H\u0002J\u0018\u0010\u001e\u001a\u00020\u00172\u0006\u0010 \u001a\u00020\u00072\u0006\u0010!\u001a\u00020\u0007H\u0002J\u0010\u0010\"\u001a\u00020\u000e2\u0006\u0010#\u001a\u00020\u0019H\u0002J\u0010\u0010$\u001a\u00020\u00192\u0006\u0010%\u001a\u00020\u0007H\u0002J\u0012\u0010&\u001a\u00020\u00192\b\u0010%\u001a\u0004\u0018\u00010\u0007H\u0002J\u001f\u0010'\u001a\u00020\u00192\u0010\u0010(\u001a\f\u0012\u0006\u0012\u0004\u0018\u00010\u0019\u0018\u00010)H\u0002¢\u0006\u0002\u0010*J\u0018\u0010+\u001a\u00020\u00172\u0006\u0010,\u001a\u00020-2\b\u0010.\u001a\u0004\u0018\u00010\u0007JH\u0010/\u001a\u00020\u00172\u0006\u00100\u001a\u00020\u00072\u0006\u00101\u001a\u00020\u00072\u0006\u00102\u001a\u00020\u00072\u0006\u00103\u001a\u00020\u00072\u0006\u00104\u001a\u00020\u00192\u0006\u00105\u001a\u00020\u00192\u0006\u00106\u001a\u00020\u00192\u0006\u00107\u001a\u00020\u0011H\u0002J\u001a\u00108\u001a\u00020\u000e2\b\u00109\u001a\u0004\u0018\u00010\u00072\u0006\u0010:\u001a\u00020\u0007H\u0002J\u001a\u0010;\u001a\u00020\u00172\u0006\u0010<\u001a\u00020\u00192\b\u0010%\u001a\u0004\u0018\u00010\u0007H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006="}, d2 = {"Lcom/venter/venterweaver/Weaver;", "", d.R, "Landroid/content/Context;", "appInfModel", "Lcom/venter/venterweaver/AppInfModel;", "configFile", "Ljava/io/File;", "projectFolder", "errorRun", "Lcom/venter/venterweaver/ErrorListener;", "finishRun", "Lcom/venter/venterweaver/FinishListener;", "withPHPEnv", "", "splashFile", "screenRotationMethod", "", "isAllowCamera", "isAllowMicrophone", "isFullscreen", "(Landroid/content/Context;Lcom/venter/venterweaver/AppInfModel;Ljava/io/File;Ljava/io/File;Lcom/venter/venterweaver/ErrorListener;Lcom/venter/venterweaver/FinishListener;ZLjava/io/File;IZZZ)V", "buildAPK", "", "bytesToHexString", "", "src", "", "copyDataToSD", bh.aI, "copyFile", "strOutFileName", "fromFile", "toFile", HotDeploymentTool.ACTION_DELETE, "fileName", "getFileMD5", "file", "read", "runCommand", "cmds", "", "([Ljava/lang/String;)Ljava/lang/String;", "saveBitmapAsPng", "bmp", "Landroid/graphics/Bitmap;", "f", "signApk", "originApkFile", "alignedApkFile", "signedApkFile", "keystoreFile", "keyAlias", "keyPassword", "storePassword", "minSdkVersion", "unZipFileDir", "zipFile", "folderFile", "write", "text", "VenterWeaver_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class Weaver {
    private final AppInfModel appInfModel;
    private final File configFile;
    private final Context context;
    private final ErrorListener errorRun;
    private final FinishListener finishRun;
    private final boolean isAllowCamera;
    private final boolean isAllowMicrophone;
    private final boolean isFullscreen;
    private final File projectFolder;
    private final int screenRotationMethod;
    private final File splashFile;
    private final boolean withPHPEnv;

    public Weaver(Context context, AppInfModel appInfModel, File configFile, File projectFolder, ErrorListener errorRun, FinishListener finishRun, boolean z, File splashFile, int i, boolean z2, boolean z3, boolean z4) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(appInfModel, "appInfModel");
        Intrinsics.checkNotNullParameter(configFile, "configFile");
        Intrinsics.checkNotNullParameter(projectFolder, "projectFolder");
        Intrinsics.checkNotNullParameter(errorRun, "errorRun");
        Intrinsics.checkNotNullParameter(finishRun, "finishRun");
        Intrinsics.checkNotNullParameter(splashFile, "splashFile");
        this.context = context;
        this.appInfModel = appInfModel;
        this.configFile = configFile;
        this.projectFolder = projectFolder;
        this.errorRun = errorRun;
        this.finishRun = finishRun;
        this.withPHPEnv = z;
        this.splashFile = splashFile;
        this.screenRotationMethod = i;
        this.isAllowCamera = z2;
        this.isAllowMicrophone = z3;
        this.isFullscreen = z4;
    }

    private final void copyDataToSD(Context c, String copyFile, String strOutFileName) throws IOException {
        FileOutputStream fileOutputStream = new FileOutputStream(strOutFileName);
        AssetManager assets = c.getAssets();
        Intrinsics.checkNotNull(copyFile);
        InputStream inputStreamOpen = assets.open(copyFile);
        Intrinsics.checkNotNullExpressionValue(inputStreamOpen, "c.assets.open(copyFile!!)");
        byte[] bArr = new byte[1024];
        for (int i = inputStreamOpen.read(bArr); i > 0; i = inputStreamOpen.read(bArr)) {
            fileOutputStream.write(bArr, 0, i);
        }
        fileOutputStream.flush();
        inputStreamOpen.close();
        fileOutputStream.close();
    }

    private static final File unZipFileDir$getRealFileName(String str, String str2) {
        int i = 0;
        String[] strArr = (String[]) StringsKt.split$default((CharSequence) str2, new String[]{"/"}, false, 0, 6, (Object) null).toArray(new String[0]);
        Intrinsics.checkNotNull(str);
        File file = new File(str);
        if (strArr.length > 1) {
            int length = strArr.length - 1;
            while (i < length) {
                File file2 = new File(file, strArr[i]);
                i++;
                file = file2;
            }
            if (!file.exists()) {
                file.mkdirs();
            }
            return new File(file, strArr[strArr.length - 1]);
        }
        return new File(file, str2);
    }

    private final boolean unZipFileDir(File zipFile, File folderFile) {
        try {
            ZipFile zipFile2 = new ZipFile(zipFile, "UTF-8");
            Enumeration<ZipEntry> entries = zipFile2.getEntries();
            Intrinsics.checkNotNullExpressionValue(entries, "zfile!!.getEntries()");
            byte[] bArr = new byte[1024];
            while (entries.hasMoreElements()) {
                ZipEntry zipEntryNextElement = entries.nextElement();
                Intrinsics.checkNotNull(zipEntryNextElement, "null cannot be cast to non-null type org.apache.tools.zip.ZipEntry");
                ZipEntry zipEntry = zipEntryNextElement;
                if (zipEntry.isDirectory()) {
                    String str = folderFile.getPath() + "/" + zipEntry.getName();
                    String str2 = str;
                    int length = str2.length() - 1;
                    int i = 0;
                    boolean z = false;
                    while (i <= length) {
                        boolean z2 = Intrinsics.compare((int) str2.charAt(!z ? i : length), 32) <= 0;
                        if (z) {
                            if (!z2) {
                                break;
                            }
                            length--;
                        } else if (z2) {
                            i++;
                        } else {
                            z = true;
                        }
                    }
                    str2.subSequence(i, length + 1).toString();
                    new File(str).mkdirs();
                } else {
                    String path = folderFile.getPath();
                    String name = zipEntry.getName();
                    Intrinsics.checkNotNullExpressionValue(name, "ze.name");
                    try {
                        BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(unZipFileDir$getRealFileName(path, name)));
                        try {
                            BufferedInputStream bufferedInputStream = new BufferedInputStream(zipFile2.getInputStream(zipEntry));
                            while (true) {
                                try {
                                    int i2 = bufferedInputStream.read(bArr, 0, 1024);
                                    if (i2 != -1) {
                                        bufferedOutputStream.write(bArr, 0, i2);
                                    } else {
                                        try {
                                            break;
                                        } catch (IOException e) {
                                            e.printStackTrace();
                                            return false;
                                        }
                                    }
                                } catch (IOException e2) {
                                    e2.printStackTrace();
                                    return false;
                                }
                            }
                            bufferedInputStream.close();
                            bufferedOutputStream.close();
                        } catch (IOException e3) {
                            e3.printStackTrace();
                            return false;
                        }
                    } catch (FileNotFoundException e4) {
                        e4.printStackTrace();
                        return false;
                    }
                }
            }
            try {
                zipFile2.close();
                return true;
            } catch (IOException e5) {
                e5.printStackTrace();
                return false;
            }
        } catch (IOException e6) {
            e6.printStackTrace();
            return false;
        }
    }

    private static final void copyFile$copySdcardFile(String str, String str2) throws IOException {
        FileInputStream fileInputStream = new FileInputStream(str);
        FileOutputStream fileOutputStream = new FileOutputStream(str2);
        byte[] bArr = new byte[1024];
        while (true) {
            int i = fileInputStream.read(bArr);
            if (i > 0) {
                fileOutputStream.write(bArr, 0, i);
            } else {
                fileInputStream.close();
                fileOutputStream.close();
                return;
            }
        }
    }

    private static final void copyFile$copyDir(String str, String str2) throws IOException {
        File file = new File(str);
        if (file.exists()) {
            File[] fileArrListFiles = file.listFiles();
            Intrinsics.checkNotNull(fileArrListFiles);
            File file2 = new File(str2);
            if (!file2.exists()) {
                file2.mkdirs();
            }
            int length = fileArrListFiles.length;
            for (int i = 0; i < length; i++) {
                if (fileArrListFiles[i].isDirectory()) {
                    copyFile$copyDir(fileArrListFiles[i].getPath() + "/", str2 + fileArrListFiles[i].getName() + "/");
                } else {
                    String path = fileArrListFiles[i].getPath();
                    Intrinsics.checkNotNullExpressionValue(path, "currentFiles[i].path");
                    copyFile$copySdcardFile(path, str2 + fileArrListFiles[i].getName());
                }
            }
        }
    }

    private final void copyFile(File fromFile, File toFile) throws IOException {
        if (!fromFile.isFile()) {
            copyFile$copyDir(fromFile.getPath() + "/", toFile.getPath() + "/");
            return;
        }
        String path = fromFile.getPath();
        Intrinsics.checkNotNullExpressionValue(path, "fromFile.path");
        String path2 = toFile.getPath();
        Intrinsics.checkNotNullExpressionValue(path2, "toFile.path");
        copyFile$copySdcardFile(path, path2);
    }

    private static final boolean delete$deleteFile(String str) {
        File file = new File(str);
        if (file.exists() && file.isFile()) {
            return file.delete();
        }
        return false;
    }

    private static final boolean delete$deleteDirectory(String str) {
        String separator = File.separator;
        Intrinsics.checkNotNullExpressionValue(separator, "separator");
        if (!StringsKt.endsWith$default(str, separator, false, 2, (Object) null)) {
            str = str + File.separator;
        }
        File file = new File(str);
        if (!file.exists() || !file.isDirectory()) {
            return false;
        }
        File[] fileArrListFiles = file.listFiles();
        Intrinsics.checkNotNull(fileArrListFiles);
        int length = fileArrListFiles.length;
        boolean zDelete$deleteDirectory = true;
        for (int i = 0; i < length; i++) {
            if (fileArrListFiles[i].isFile()) {
                String absolutePath = fileArrListFiles[i].getAbsolutePath();
                Intrinsics.checkNotNullExpressionValue(absolutePath, "files[i].absolutePath");
                zDelete$deleteDirectory = delete$deleteFile(absolutePath);
                if (!zDelete$deleteDirectory) {
                    break;
                }
            } else {
                if (fileArrListFiles[i].isDirectory()) {
                    String absolutePath2 = fileArrListFiles[i].getAbsolutePath();
                    Intrinsics.checkNotNullExpressionValue(absolutePath2, "files[i]\n                            .absolutePath");
                    zDelete$deleteDirectory = delete$deleteDirectory(absolutePath2);
                    if (!zDelete$deleteDirectory) {
                        break;
                    }
                } else {
                    continue;
                }
            }
        }
        if (zDelete$deleteDirectory) {
            return file.delete();
        }
        return false;
    }

    private final boolean delete(String fileName) {
        File file = new File(fileName);
        if (file.exists()) {
            return file.isFile() ? delete$deleteFile(fileName) : delete$deleteDirectory(fileName);
        }
        return false;
    }

    private final String read(File file) throws IOException {
        BufferedReader bufferedReader = new BufferedReader(new FileReader(file));
        StringBuilder sb = new StringBuilder();
        int i = 0;
        for (String line = bufferedReader.readLine(); line != null; line = bufferedReader.readLine()) {
            if (i > 0) {
                sb.append("\n");
            }
            sb.append(line);
            i++;
        }
        bufferedReader.close();
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "sb.toString()");
        return string;
    }

    private final void write(String text, File file) throws IOException {
        BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(file));
        byte[] bytes = text.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "this as java.lang.String).getBytes(charset)");
        byte[] bytes2 = text.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes2, "this as java.lang.String).getBytes(charset)");
        bufferedOutputStream.write(bytes, 0, bytes2.length);
        bufferedOutputStream.flush();
        bufferedOutputStream.close();
    }

    private final String runCommand(String[] cmds) throws InterruptedException, IOException {
        Process processExec = Runtime.getRuntime().exec(cmds);
        processExec.waitFor();
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(processExec.getInputStream()));
        String str = "";
        for (String line = bufferedReader.readLine(); line != null; line = bufferedReader.readLine()) {
            str = str + line + "\n";
        }
        if (!Intrinsics.areEqual(str, "")) {
            return str;
        }
        BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(processExec.getErrorStream()));
        for (String line2 = bufferedReader2.readLine(); line2 != null; line2 = bufferedReader2.readLine()) {
            str = str + line2 + "\n";
        }
        return !Intrinsics.areEqual(str, "") ? "Error: " + str : str;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0358  */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 3 */
    public final void buildAPK() throws Exception {
        File file;
        String str;
        File file2;
        String str2;
        String str3;
        String str4;
        File file3;
        String str5;
        File file4 = new File(this.context.getFilesDir(), "apk_origin");
        File file5 = new File(this.context.getFilesDir(), "apk_com");
        String path = file5.getPath();
        Intrinsics.checkNotNullExpressionValue(path, "apkComFolder.path");
        delete(path);
        String path2 = file4.getPath();
        Intrinsics.checkNotNullExpressionValue(path2, "apkOriginFolder.path");
        delete(path2);
        Context context = this.context;
        copyDataToSD(context, "apk_com.zip", context.getFilesDir().getPath() + "/apk_com.zip");
        file5.mkdirs();
        file4.mkdirs();
        unZipFileDir(new File(this.context.getFilesDir().getPath() + "/apk_com.zip"), file5);
        new File(this.context.getApplicationInfo().nativeLibraryDir, "libaapt.so");
        File file6 = new File(this.context.getApplicationInfo().nativeLibraryDir, "libaapt2.so");
        File file7 = new File(this.context.getFilesDir().getPath() + "/apk_com/res/values", "strings.xml");
        File file8 = new File(this.context.getFilesDir().getPath() + "/apk_com/res/drawable", "ic_launcher.png");
        File file9 = new File(this.context.getFilesDir().getPath() + "/apk_com", ApkUtils.ANDROID_MANIFEST_ZIP_ENTRY_NAME);
        File file10 = new File(this.context.getFilesDir().getPath() + "/apk_com", "AndroidManifest_php.xml");
        if (this.withPHPEnv) {
            file9.delete();
            file10.renameTo(file9);
            file = new File(this.context.getFilesDir(), "lib.zip");
        } else {
            file = null;
        }
        File file11 = new File(this.context.getFilesDir().getPath() + "/apk_com", "android.jar");
        File file12 = new File(this.context.getFilesDir().getPath() + "/apk_com", "res");
        File file13 = new File(this.context.getFilesDir().getPath() + "/apk_com", "compiled.zip");
        File file14 = new File(this.context.getFilesDir().getPath() + "/apk_com", "classes.dex");
        File file15 = new File(this.context.getFilesDir().getPath() + "/apk_com", "classes2.dex");
        File file16 = file;
        File file17 = new File(this.context.getFilesDir().getPath() + "/apk_com", "tools");
        File file18 = new File(this.context.getFilesDir().getPath(), "app.apk");
        File file19 = new File(this.context.getFilesDir(), this.appInfModel.getAppName() + "_unsigned.apk");
        File file20 = new File(this.context.getFilesDir(), this.appInfModel.getAppName() + "_aligned.apk");
        File file21 = new File(this.projectFolder, this.appInfModel.getAppName() + ".apk");
        File file22 = new File(this.context.getFilesDir(), "venter_shell.jks");
        copyDataToSD(this.context, "venter_shell.jks", file22.getPath());
        File parentFile = file8.getParentFile();
        if (parentFile != null) {
            parentFile.mkdirs();
        }
        Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(this.appInfModel.getAppIconFile().getPath());
        Intrinsics.checkNotNullExpressionValue(bitmapDecodeFile, "decodeFile(appInfModel.appIconFile.path)");
        saveBitmapAsPng(bitmapDecodeFile, file8);
        write(StringsKt.replace$default(read(file7), "$appName$", this.appInfModel.getAppName(), false, 4, (Object) null), file7);
        String strReplace$default = StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(read(file9), "$packName$", this.appInfModel.getPackageName(), false, 4, (Object) null), "$versionName$", this.appInfModel.getVersionName(), false, 4, (Object) null), "$versionCode$", String.valueOf(this.appInfModel.getVersionCode()), false, 4, (Object) null), "$appTheme$", this.isFullscreen ? "Theme.Fullscreen" : "Theme.ShellApp", false, 4, (Object) null);
        int i = this.screenRotationMethod;
        if (i == 0) {
            str = "unspecified";
        } else {
            if (i == 1) {
                str5 = "portrait";
            } else if (i != 2) {
                str = "unspecified";
            } else {
                str5 = "landscape";
            }
            str = str5;
        }
        String strReplace$default2 = StringsKt.replace$default(strReplace$default, "$screenRotation$", str, false, 4, (Object) null);
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String strConcat = this.isAllowCamera ? "<uses-permission android:name=\"android.permission.CAMERA\" />\n<uses-feature android:name=\"android.hardware.camera\" android:required=\"false\" />\n<uses-feature android:name=\"android.hardware.camera.autofocus\" android:required=\"false\" />\n" : "";
        if (this.isAllowMicrophone) {
            strConcat = strConcat.concat("<uses-permission android:name=\"android.permission.RECORD_AUDIO\"/>\n<uses-feature android:name=\"android.hardware.microphone\" android:required=\"false\" />\n<uses-permission android:name=\"android.permission.MODIFY_AUDIO_SETTINGS\" />");
        }
        write(StringsKt.replace$default(strReplace$default2, "$additionalPermissionDeclaration$", strConcat, false, 4, (Object) null), file9);
        runCommand(new String[]{file6.getPath(), "compile", "--dir", file12.getPath(), "-o", file13.getPath()});
        String strRunCommand = runCommand(new String[]{file6.getPath(), "link", file13.getPath(), "-o", file18.getPath(), "-I", file11.getPath(), "--manifest", file9.getPath()});
        if (!file18.exists()) {
            this.errorRun.run(strRunCommand);
            return;
        }
        unZipFileDir(file18, file4);
        file18.delete();
        copyFile(file14, new File(file4, "classes.dex"));
        copyFile(file15, new File(file4, "classes2.dex"));
        File file23 = new File(file4, "assets");
        file23.mkdirs();
        File file24 = new File(file23, "res.zip");
        File file25 = new File(file23, "feature");
        copyFile(file8, new File(file23, "app_icon.png"));
        copyFile(this.splashFile, new File(file23, "splash_image"));
        if (this.withPHPEnv) {
            if (file16 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("phpLib");
                file3 = null;
            } else {
                file3 = file16;
            }
            copyFile(file3, new File(file23, file16.getName()));
            File file26 = new File(file23, "php.ini");
            copyDataToSD(this.context, "php.ini", file26.getPath());
            write(StringsKt.replace$default(StringsKt.replace$default(read(file26), "$MEMORY$", "256", false, 4, (Object) null), "$PRIVATE_FILES_PATH$", "/data/data/" + this.appInfModel.getPackageName() + "/files", false, 4, (Object) null), file26);
        }
        ArrayList arrayList = new ArrayList();
        File[] fileArrListFiles = this.projectFolder.listFiles();
        Intrinsics.checkNotNull(fileArrListFiles);
        for (File file27 : fileArrListFiles) {
            if (file27.getPath().equals(file21.getPath())) {
                arrayList.add(file27);
            }
            if (file27.getPath().equals(this.configFile.getParent())) {
                arrayList.add(file27);
                copyFile(this.configFile, new File(file23, this.configFile.getName()));
            }
        }
        ZipUtil.toZip(this.projectFolder.getPath(), new FileOutputStream(file24), true, arrayList, null);
        file25.createNewFile();
        write(getFileMD5(file24), file25);
        if (this.withPHPEnv) {
            file2 = file17;
            File file28 = new File(file2, "lib/arm64-v8a/libphp-8.2.8.so");
            File parentFile2 = file28.getParentFile();
            if (parentFile2 != null) {
                parentFile2.mkdirs();
            }
            copyFile(new File(this.context.getApplicationInfo().nativeLibraryDir, "libphp-8.2.8.so"), file28);
        } else {
            file2 = file17;
        }
        File[] fileArrListFiles2 = file2.listFiles();
        Intrinsics.checkNotNull(fileArrListFiles2);
        for (File f : fileArrListFiles2) {
            Intrinsics.checkNotNullExpressionValue(f, "f");
            copyFile(f, new File(file4, f.getName()));
        }
        ZipUtil.toZip(file4.getPath(), new FileOutputStream(file19), true, null, CollectionsKt.arrayListOf(new File(file4, "resources.arsc")));
        try {
            signApk(file19, file20, file21, file22, "venter_shell", "venter", "venter", 23);
            String path3 = file5.getPath();
            Intrinsics.checkNotNullExpressionValue(path3, "apkComFolder.path");
            delete(path3);
            String path4 = file4.getPath();
            Intrinsics.checkNotNullExpressionValue(path4, "apkOriginFolder.path");
            delete(path4);
            String path5 = file19.getPath();
            Intrinsics.checkNotNullExpressionValue(path5, "apkResultUnsigned.path");
            delete(path5);
            String path6 = file20.getPath();
            Intrinsics.checkNotNullExpressionValue(path6, "apkResultAligned.path");
            delete(path6);
            String path7 = file22.getPath();
            Intrinsics.checkNotNullExpressionValue(path7, "keystoreFile.path");
            delete(path7);
            this.finishRun.run(file21);
        } catch (Exception e) {
            str2 = "keystoreFile.path";
            str3 = "apkResultAligned.path";
            str4 = "apkResultUnsigned.path";
            try {
                ErrorListener errorListener = this.errorRun;
                String stackTrace = ExceptionUtils.getStackTrace(e);
                Intrinsics.checkNotNullExpressionValue(stackTrace, "getStackTrace(e)");
                errorListener.run(stackTrace);
                String path8 = file5.getPath();
                Intrinsics.checkNotNullExpressionValue(path8, "apkComFolder.path");
                delete(path8);
                String path9 = file4.getPath();
                Intrinsics.checkNotNullExpressionValue(path9, "apkOriginFolder.path");
                delete(path9);
                String path10 = file19.getPath();
                Intrinsics.checkNotNullExpressionValue(path10, str4);
                delete(path10);
                String path11 = file20.getPath();
                Intrinsics.checkNotNullExpressionValue(path11, str3);
                delete(path11);
                String path12 = file22.getPath();
                Intrinsics.checkNotNullExpressionValue(path12, str2);
                delete(path12);
            } catch (Throwable th) {
                th = th;
                String path13 = file5.getPath();
                Intrinsics.checkNotNullExpressionValue(path13, "apkComFolder.path");
                delete(path13);
                String path14 = file4.getPath();
                Intrinsics.checkNotNullExpressionValue(path14, "apkOriginFolder.path");
                delete(path14);
                String path15 = file19.getPath();
                Intrinsics.checkNotNullExpressionValue(path15, str4);
                delete(path15);
                String path16 = file20.getPath();
                Intrinsics.checkNotNullExpressionValue(path16, str3);
                delete(path16);
                String path17 = file22.getPath();
                Intrinsics.checkNotNullExpressionValue(path17, str2);
                delete(path17);
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            str2 = "keystoreFile.path";
            str3 = "apkResultAligned.path";
            str4 = "apkResultUnsigned.path";
            String path18 = file5.getPath();
            Intrinsics.checkNotNullExpressionValue(path18, "apkComFolder.path");
            delete(path18);
            String path19 = file4.getPath();
            Intrinsics.checkNotNullExpressionValue(path19, "apkOriginFolder.path");
            delete(path19);
            String path110 = file19.getPath();
            Intrinsics.checkNotNullExpressionValue(path110, str4);
            delete(path110);
            String path111 = file20.getPath();
            Intrinsics.checkNotNullExpressionValue(path111, str3);
            delete(path111);
            String path112 = file22.getPath();
            Intrinsics.checkNotNullExpressionValue(path112, str2);
            delete(path112);
            throw th;
        }
    }

    public final void saveBitmapAsPng(Bitmap bmp, File f) {
        Intrinsics.checkNotNullParameter(bmp, "bmp");
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(f);
            bmp.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream);
            fileOutputStream.flush();
            fileOutputStream.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private final String getFileMD5(File file) throws Throwable {
        byte[] bArr = new byte[1024];
        FileInputStream fileInputStream = null;
        FileInputStream fileInputStream2 = null;
        try {
            MessageDigest messageDigest = MessageDigest.getInstance(MessageDigestAlgorithms.MD5);
            FileInputStream fileInputStream3 = new FileInputStream(file);
            while (true) {
                try {
                    int i = fileInputStream3.read(bArr);
                    if (i == -1) {
                        break;
                    }
                    messageDigest.update(bArr, 0, i);
                } catch (Exception unused) {
                    fileInputStream2 = fileInputStream3;
                    if (fileInputStream2 != null) {
                        fileInputStream2.close();
                    }
                    return "CANNOTCALCULATE";
                } catch (Throwable th) {
                    th = th;
                    fileInputStream = fileInputStream3;
                    if (fileInputStream != null) {
                        fileInputStream.close();
                    }
                    throw th;
                }
            }
            fileInputStream3.close();
            return bytesToHexString(messageDigest != null ? messageDigest.digest() : null);
        } catch (Exception unused2) {
        } catch (Throwable th2) {
            th = th2;
        }
    }

    private final String bytesToHexString(byte[] src) {
        StringBuilder sb = new StringBuilder("");
        if (src != null) {
            for (byte b : src) {
                String hexString = Integer.toHexString(b & UByte.MAX_VALUE);
                if (hexString.length() == 1) {
                    sb.append(0);
                }
                sb.append(hexString);
            }
        }
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "result.toString()");
        return string;
    }

    private final void signApk(File originApkFile, File alignedApkFile, File signedApkFile, File keystoreFile, String keyAlias, String keyPassword, String storePassword, int minSdkVersion) throws Throwable {
        ZipAlign.doZipAlign(originApkFile.getPath(), alignedApkFile.getPath(), 4, true);
        Security.addProvider(new BouncyCastleProvider());
        KeyStore keyStore = KeyStore.getInstance("PKCS12", new BouncyCastleProvider());
        FileInputStream fileInputStream = new FileInputStream(keystoreFile);
        char[] charArray = storePassword.toCharArray();
        Intrinsics.checkNotNullExpressionValue(charArray, "this as java.lang.String).toCharArray()");
        keyStore.load(fileInputStream, charArray);
        fileInputStream.close();
        char[] charArray2 = keyPassword.toCharArray();
        Intrinsics.checkNotNullExpressionValue(charArray2, "this as java.lang.String).toCharArray()");
        Key key = keyStore.getKey(keyAlias, charArray2);
        Intrinsics.checkNotNull(key, "null cannot be cast to non-null type java.security.PrivateKey");
        Certificate certificate = keyStore.getCertificate(keyAlias);
        Intrinsics.checkNotNull(certificate, "null cannot be cast to non-null type java.security.cert.X509Certificate");
        new ApkSigner.Builder((List<ApkSigner.SignerConfig>) CollectionsKt.listOf(new ApkSigner.SignerConfig.Builder(keyAlias, (PrivateKey) key, CollectionsKt.listOf((X509Certificate) certificate)).build())).setInputApk(alignedApkFile).setMinSdkVersion(minSdkVersion).setOutputApk(signedApkFile).build().sign();
    }
}
