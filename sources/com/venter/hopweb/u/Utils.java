package com.venter.hopweb.u;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.DownloadManager;
import android.content.ActivityNotFoundException;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.TransitionDrawable;
import android.graphics.drawable.shapes.RoundRectShape;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Process;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.inputmethod.InputMethodManager;
import android.webkit.URLUtil;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.content.ContextCompat;
import androidx.core.content.FileProvider;
import androidx.documentfile.provider.DocumentFile;
import cn.leancloud.gson.GsonWrapper;
import cn.leancloud.ops.BaseOperation;
import com.venter.filepicker.FilePicker;
import com.venter.filepicker.OnSelectedListener;
import com.venter.hopweb.BaseActivity;
import com.venter.hopweb.BuildConfig;
import com.venter.hopweb.R;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.base.FeedButton;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.SocketException;
import java.net.URL;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Date;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;
import org.apache.commons.lang3.StringUtils;
import org.apache.commons.lang3.exception.ExceptionUtils;
import org.apache.tools.zip.ZipEntry;
import org.apache.tools.zip.ZipFile;
import org.eclipse.jgit.util.HttpSupport;
import org.jsoup.nodes.Element;
import org.slf4j.Marker;

/* JADX INFO: loaded from: classes2.dex */
public class Utils {
    public static int dp2px(Context context, float f) {
        return (int) ((f * context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    public static int px2dp(Context context, float f) {
        return (int) ((f / context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    public static int sp2px(Context context, float f) {
        return (int) ((f * context.getResources().getDisplayMetrics().scaledDensity) + 0.5f);
    }

    public static int px2sp(Context context, float f) {
        return (int) ((f / context.getResources().getDisplayMetrics().scaledDensity) + 0.5f);
    }

    public static void copyDataToSD(Context context, String str, String str2) throws IOException {
        FileOutputStream fileOutputStream = new FileOutputStream(str2);
        InputStream inputStreamOpen = context.getAssets().open(str);
        byte[] bArr = new byte[1024];
        for (int i = inputStreamOpen.read(bArr); i > 0; i = inputStreamOpen.read(bArr)) {
            fileOutputStream.write(bArr, 0, i);
        }
        fileOutputStream.flush();
        inputStreamOpen.close();
        fileOutputStream.close();
    }

    public static String getErrorMsg(Exception exc) {
        return ExceptionUtils.getStackTrace(exc);
    }

    public static void showError(Context context, Exception exc) {
        Dl dl = new Dl(context);
        dl.builder.setTitle(R.string.error);
        dl.builder.setMessage(getErrorMsg(exc));
        dl.builder.setPositiveButton(R.string.close, (DialogInterface.OnClickListener) null);
        dl.show();
    }

    public static void setMargin(View view, int i, int i2, int i3, int i4) {
        if (view.getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
            ((ViewGroup.MarginLayoutParams) view.getLayoutParams()).setMargins(i, i2, i3, i4);
            view.requestLayout();
        }
    }

    public static void setMargins(View view, int i) {
        if (view.getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
            ((ViewGroup.MarginLayoutParams) view.getLayoutParams()).setMargins(i, i, i, i);
            view.requestLayout();
        }
    }

    public static String read(File file) throws IOException {
        return read(new FileReader(file));
    }

    public static String read(InputStreamReader inputStreamReader) throws IOException {
        BufferedReader bufferedReader = new BufferedReader(inputStreamReader);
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
        return sb.toString();
    }

    public static void write(String str, File file) throws IOException {
        BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(file));
        bufferedOutputStream.write(str.getBytes(), 0, str.getBytes().length);
        bufferedOutputStream.flush();
        bufferedOutputStream.close();
    }

    public static void write(InputStream inputStream, File file) throws IOException {
        BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(file));
        byte[] stream = readStream(inputStream);
        bufferedOutputStream.write(stream, 0, stream.length);
        bufferedOutputStream.flush();
        bufferedOutputStream.close();
    }

    public static void write(byte[] bArr, File file) throws IOException {
        BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(file));
        bufferedOutputStream.write(bArr, 0, bArr.length);
        bufferedOutputStream.flush();
        bufferedOutputStream.close();
    }

    public static String getFileLastTime(File file, String str) {
        Calendar calendar = Calendar.getInstance();
        long jLastModified = file.lastModified();
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(str);
        calendar.setTimeInMillis(jLastModified);
        return simpleDateFormat.format(calendar.getTime());
    }

    public static String getFileLastTime(File file) {
        return getFileLastTime(file, GsonWrapper.DEFFAULT_DATE_FORMAT);
    }

    public static boolean isHaveAuthorities(Context context) {
        return Build.VERSION.SDK_INT >= 30 ? Environment.isExternalStorageManager() : context.getPackageManager().checkPermission("android.permission.WRITE_EXTERNAL_STORAGE", BuildConfig.APPLICATION_ID) == 0;
    }

    public static String[] mergeArrays(String[] strArr, String[] strArr2) {
        HashMap map = new HashMap();
        int i = 0;
        for (int i2 = 0; i2 < strArr.length; i2++) {
            if (!map.containsValue(strArr[i2])) {
                map.put(Integer.valueOf(i), strArr[i2]);
                i++;
            }
        }
        for (int i3 = 0; i3 < strArr2.length; i3++) {
            if (!map.containsValue(strArr2[i3])) {
                map.put(Integer.valueOf(i), strArr2[i3]);
                i++;
            }
        }
        String[] strArr3 = new String[map.size()];
        for (Object obj : map.keySet()) {
            strArr3[((Integer) obj).intValue()] = (String) map.get(obj);
        }
        Arrays.sort(strArr3);
        return strArr3;
    }

    public static void toast(Context context, int i) {
        toast(context, context.getString(i));
    }

    public static void toast(Context context, String str) {
        Toast toast = new Toast(context);
        toast.setDuration(0);
        LinearLayout linearLayout = new LinearLayout(context);
        float fDp2px = dp2px(context, 20.0f);
        RoundRectShape roundRectShape = new RoundRectShape(new float[]{fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px}, null, null);
        ShapeDrawable shapeDrawable = new ShapeDrawable();
        shapeDrawable.setShape(roundRectShape);
        shapeDrawable.getPaint().setColor(getColor(context, R.color.theme_color));
        shapeDrawable.getPaint().setStyle(Paint.Style.FILL);
        linearLayout.setBackground(shapeDrawable);
        linearLayout.setPadding(dp2px(context, 20.0f), dp2px(context, 10.0f), dp2px(context, 30.0f), dp2px(context, 10.0f));
        linearLayout.setGravity(17);
        linearLayout.setElevation(15.0f);
        ImageView imageView = new ImageView(context);
        imageView.setLayoutParams(new LinearLayout.LayoutParams(dp2px(context, 20.0f), dp2px(context, 20.0f)));
        imageView.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        setMargin(imageView, 0, 0, dp2px(context, 20.0f), 0);
        imageView.setImageResource(R.drawable.icon);
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(12.0f);
        textView.setTextColor(getColor(context, R.color.opposition));
        linearLayout.addView(imageView);
        linearLayout.addView(textView);
        toast.setView(linearLayout);
        toast.show();
    }

    public static void hideIME(Activity activity) {
        try {
            ((InputMethodManager) activity.getSystemService("input_method")).hideSoftInputFromWindow(activity.getCurrentFocus().getWindowToken(), 2);
        } catch (Exception unused) {
        }
    }

    public static String encodeUrl(String str) {
        return str.replace("%", "%25").replace("#", "%23").replace("\"", "%22").replace("&", "%26").replace("(", "%28").replace(")", "%29").replace(Marker.ANY_NON_NULL_MARKER, "%2B").replace(",", "%2C").replace(":", "%3A").replace(";", "%3B").replace("<", "%3C").replace("=", "%3D").replace(">", "%3E").replace("?", "%3F").replace("@", "%40").replace("\\", "%5C").replace("|", "%7C").replace(StringUtils.SPACE, "%20");
    }

    public static boolean isBitmapPicture(File file) {
        if (file.exists() && !file.isDirectory()) {
            String lowerCase = file.getName().toLowerCase();
            for (String str : Vers.i.imgType) {
                if (lowerCase.endsWith(str)) {
                    return true;
                }
            }
        }
        return false;
    }

    public static boolean isWebPicture(File file) {
        if (file.exists() && !file.isDirectory()) {
            String lowerCase = file.getName().toLowerCase();
            for (String str : Vers.i.webImgType) {
                if (lowerCase.endsWith(str)) {
                    return true;
                }
            }
        }
        return false;
    }

    public static boolean delete(String str) {
        File file = new File(str);
        if (!file.exists()) {
            return false;
        }
        if (file.isFile()) {
            return deleteFile(str);
        }
        return deleteDirectory(str);
    }

    public static boolean deleteFile(String str) {
        File file = new File(str);
        return file.exists() && file.isFile() && file.delete();
    }

    public static boolean deleteDirectory(String str) {
        if (!str.endsWith(File.separator)) {
            str = str + File.separator;
        }
        File file = new File(str);
        if (file.exists() && file.isDirectory()) {
            File[] fileArrListFiles = file.listFiles();
            boolean zDeleteDirectory = true;
            for (int i = 0; i < fileArrListFiles.length; i++) {
                if (fileArrListFiles[i].isFile()) {
                    zDeleteDirectory = deleteFile(fileArrListFiles[i].getAbsolutePath());
                    if (!zDeleteDirectory) {
                        break;
                    }
                } else {
                    if (fileArrListFiles[i].isDirectory() && !(zDeleteDirectory = deleteDirectory(fileArrListFiles[i].getAbsolutePath()))) {
                        break;
                    }
                }
            }
            if (zDeleteDirectory && file.delete()) {
                return true;
            }
        }
        return false;
    }

    public static String getRelativePath(String str, String str2) {
        StringBuilder sb = new StringBuilder();
        String[] strArrSplit = str.split("/");
        String[] strArrSplit2 = str2.split("/");
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        int length = strArrSplit.length < strArrSplit2.length ? strArrSplit.length : strArrSplit2.length;
        for (int i = 0; i < length && strArrSplit[i].equals(strArrSplit2[i]); i++) {
            strArrSplit[i] = "";
            strArrSplit2[i] = "";
        }
        for (int i2 = 0; i2 < strArrSplit.length; i2++) {
            if (!strArrSplit[i2].equals("")) {
                arrayList.add(strArrSplit[i2]);
            }
        }
        for (int i3 = 0; i3 < strArrSplit2.length; i3++) {
            if (!strArrSplit2[i3].equals("")) {
                arrayList2.add(strArrSplit2[i3]);
            }
        }
        if (arrayList.size() == 1 && arrayList2.size() > 1) {
            for (int i4 = 0; i4 < arrayList2.size(); i4++) {
                sb.append(((String) arrayList2.get(i4)) + "/");
            }
        } else if (arrayList.size() == 1 && arrayList2.size() == 1) {
            sb.append(((String) arrayList2.get(0)) + "#");
        } else if (arrayList.size() > 1 && arrayList2.size() == 1) {
            for (int i5 = 0; i5 < arrayList.size() - 1; i5++) {
                sb.append("../");
            }
            sb.append(((String) arrayList2.get(0)) + "#");
        } else if (arrayList.size() > 1 && arrayList2.size() > 1) {
            for (int i6 = 0; i6 < arrayList.size() - 1; i6++) {
                sb.append("../");
            }
            for (int i7 = 0; i7 < arrayList2.size(); i7++) {
                sb.append(((String) arrayList2.get(i7)) + "/");
            }
        } else if (arrayList.size() == 0 && arrayList2.size() == 0) {
            sb.append("#");
        } else if (arrayList.size() > 0 && arrayList2.size() == 0) {
            for (int i8 = 0; i8 < arrayList.size(); i8++) {
                sb.append("../");
            }
            sb.append(new File(str2).getName() + "#");
        }
        return sb.toString().substring(0, sb.toString().length() - 1);
    }

    public static void copyText(Context context, String str) {
        ((ClipboardManager) context.getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText(null, str));
    }

    public static String getClipText(Context context) {
        ClipData primaryClip;
        ClipData.Item itemAt;
        ClipboardManager clipboardManager = (ClipboardManager) context.getSystemService("clipboard");
        if (clipboardManager == null || (primaryClip = clipboardManager.getPrimaryClip()) == null || primaryClip.getItemCount() <= 0 || (itemAt = primaryClip.getItemAt(0)) == null) {
            return null;
        }
        return itemAt.getText().toString();
    }

    public static int copyDir(String str, String str2) throws Exception {
        File file = new File(str);
        if (!file.exists()) {
            return -1;
        }
        File[] fileArrListFiles = file.listFiles();
        File file2 = new File(str2);
        if (!file2.exists()) {
            file2.mkdirs();
        }
        for (int i = 0; i < fileArrListFiles.length; i++) {
            if (fileArrListFiles[i].isDirectory()) {
                copyDir(fileArrListFiles[i].getPath() + "/", str2 + fileArrListFiles[i].getName() + "/");
            } else {
                copyFile(fileArrListFiles[i].getPath(), str2 + fileArrListFiles[i].getName());
            }
        }
        return 0;
    }

    public static void copyFile(String str, String str2) throws IOException {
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

    public static boolean upZipFileDir(File file, File file2) {
        try {
            ZipFile zipFile = new ZipFile(file, "GBK");
            Enumeration<ZipEntry> entries = zipFile.getEntries();
            byte[] bArr = new byte[1024];
            while (entries.hasMoreElements()) {
                ZipEntry zipEntryNextElement = entries.nextElement();
                if (zipEntryNextElement.isDirectory()) {
                    String str = file2.getPath() + "/" + zipEntryNextElement.getName();
                    str.trim();
                    new File(str).mkdirs();
                } else {
                    try {
                        BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(getRealFileName(file2.getPath(), zipEntryNextElement.getName())));
                        try {
                            BufferedInputStream bufferedInputStream = new BufferedInputStream(zipFile.getInputStream(zipEntryNextElement));
                            while (true) {
                                try {
                                    int i = bufferedInputStream.read(bArr, 0, 1024);
                                    if (i != -1) {
                                        bufferedOutputStream.write(bArr, 0, i);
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
                zipFile.close();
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

    public static File getRealFileName(String str, String str2) {
        String[] strArrSplit = str2.split("/");
        File file = new File(str);
        if (strArrSplit.length > 1) {
            int i = 0;
            while (i < strArrSplit.length - 1) {
                File file2 = new File(file, strArrSplit[i]);
                i++;
                file = file2;
            }
            if (!file.exists()) {
                file.mkdirs();
            }
            return new File(file, strArrSplit[strArrSplit.length - 1]);
        }
        return new File(file, str2);
    }

    public static void startWaiting(boolean z) {
        Vers.i.progressDialog.Show(z);
    }

    public static void finishWaiting() {
        Vers.i.progressDialog.dismiss();
    }

    public static void showWaitAndRunInThread(final boolean z, Activity activity, final Runnable runnable) {
        activity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.u.Utils$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                Utils.lambda$showWaitAndRunInThread$0(z, runnable);
            }
        });
    }

    static /* synthetic */ void lambda$showWaitAndRunInThread$0(boolean z, Runnable runnable) {
        startWaiting(z);
        new Thread(runnable).start();
    }

    public static void openUrl(String str, Context context) {
        context.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
    }

    public static boolean joinQQGroup(Context context, String str) {
        try {
            Intent intent = new Intent();
            intent.setData(Uri.parse("mqqopensdkapi://bizAgent/qm/qr?url=http%3A%2F%2Fqm.qq.com%2Fcgi-bin%2Fqm%2Fqr%3Ffrom%3Dapp%26p%3Dandroid%26k%3D" + str));
            intent.addFlags(268435456);
            context.startActivity(intent);
            return true;
        } catch (ActivityNotFoundException unused) {
            return false;
        }
    }

    public static String getVersionName(Context context) {
        try {
            return context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionName;
        } catch (PackageManager.NameNotFoundException unused) {
            return "App Version";
        }
    }

    public static int getVersionCode(Context context) {
        try {
            return context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionCode;
        } catch (PackageManager.NameNotFoundException unused) {
            return 0;
        }
    }

    public static boolean isConnected(String str, int i) throws Throwable {
        HttpURLConnection httpURLConnection = null;
        try {
            HttpURLConnection httpURLConnection2 = (HttpURLConnection) new URL(str).openConnection();
            try {
                httpURLConnection2.setConnectTimeout(i);
                httpURLConnection2.setReadTimeout(i);
                httpURLConnection2.setRequestMethod(HttpSupport.METHOD_GET);
                httpURLConnection2.connect();
                if (httpURLConnection2.getResponseCode() == 200 || httpURLConnection2.getResponseCode() == 404) {
                    httpURLConnection2.disconnect();
                    return true;
                }
                httpURLConnection2.disconnect();
                return false;
            } catch (Exception unused) {
                httpURLConnection = httpURLConnection2;
                httpURLConnection.disconnect();
                return false;
            } catch (Throwable th) {
                th = th;
                httpURLConnection = httpURLConnection2;
                httpURLConnection.disconnect();
                throw th;
            }
        } catch (Exception unused2) {
        } catch (Throwable th2) {
            th = th2;
        }
    }

    public static String getHtmlText(String str, int i) {
        try {
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            httpURLConnection.setConnectTimeout(i * 1000);
            httpURLConnection.setRequestMethod(HttpSupport.METHOD_GET);
            if (httpURLConnection.getResponseCode() == 200) {
                return new String(readStream(httpURLConnection.getInputStream()));
            }
        } catch (Exception unused) {
        }
        return null;
    }

    public static Boolean isResponsive(String str, int i) {
        try {
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            httpURLConnection.setConnectTimeout(i * 1000);
            httpURLConnection.setRequestMethod(HttpSupport.METHOD_GET);
            if (httpURLConnection.getResponseCode() == 200) {
                return true;
            }
            return false;
        } catch (Exception unused) {
            return false;
        }
    }

    public static byte[] readStream(InputStream inputStream) throws IOException {
        byte[] bArr = new byte[1024];
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        while (true) {
            int i = inputStream.read(bArr);
            if (i != -1) {
                byteArrayOutputStream.write(bArr, 0, i);
            } else {
                inputStream.close();
                byteArrayOutputStream.close();
                return byteArrayOutputStream.toByteArray();
            }
        }
    }

    public static int getColor(Context context, int i) {
        return ContextCompat.getColor(context, i);
    }

    public static String getContentFilePath(Context context, Uri uri) {
        if (uri == null) {
            return null;
        }
        String[] strArr = {"_data"};
        Cursor cursorQuery = context.getContentResolver().query(uri, strArr, null, null, null);
        cursorQuery.moveToFirst();
        String string = cursorQuery.getString(cursorQuery.getColumnIndex(strArr[0]));
        cursorQuery.close();
        return string;
    }

    public static void setPaddings(View view, int i) {
        view.setPadding(i, i, i, i);
    }

    public static void downloadNet(String str, String str2) throws Exception {
        InputStream inputStream = new URL(str).openConnection().getInputStream();
        FileOutputStream fileOutputStream = new FileOutputStream(str2);
        byte[] bArr = new byte[1204];
        while (true) {
            int i = inputStream.read(bArr);
            if (i == -1) {
                return;
            } else {
                fileOutputStream.write(bArr, 0, i);
            }
        }
    }

    public static long downloadBySystem(Context context, String str, String str2, String str3) {
        DownloadManager.Request request = new DownloadManager.Request(Uri.parse(str));
        request.allowScanningByMediaScanner();
        request.setNotificationVisibility(1);
        request.setAllowedOverMetered(true);
        request.setVisibleInDownloadsUi(true);
        request.setAllowedOverRoaming(true);
        request.setDestinationInExternalPublicDir(Environment.DIRECTORY_DOWNLOADS, URLUtil.guessFileName(str, str2, str3));
        return ((DownloadManager) context.getSystemService("download")).enqueue(request);
    }

    public static void showQQGroup(final Context context) {
        LinearLayout linearLayout = new LinearLayout(context);
        ScrollView scrollView = new ScrollView(context);
        scrollView.setFillViewport(true);
        RelativeLayout relativeLayout = new RelativeLayout(context);
        relativeLayout.setLayoutParams(new FrameLayout.LayoutParams(-1, -2));
        linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        linearLayout.setOrientation(1);
        linearLayout.setPadding(30, 30, 30, 30);
        scrollView.addView(relativeLayout);
        relativeLayout.addView(linearLayout);
        FeedButton feedButton = new FeedButton(context, R.string.users_feedback, R.string.users_feedback_description, AppCompatResources.getDrawable(context, R.drawable.icon));
        TextView textView = new TextView(context);
        textView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        textView.setGravity(17);
        textView.setTextColor(getColor(context, R.color.opposition));
        textView.setText(R.string.long_press_copy_groupid);
        linearLayout.addView(feedButton);
        linearLayout.addView(textView);
        Dl dl = new Dl(context);
        dl.builder.setTitle(R.string.join_group).setMessage(R.string.add_groups_description).setCancelable(false).setPositiveButton(R.string.close, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.u.Utils$$ExternalSyntheticLambda5
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                TipsManager.create("join_group_2", context);
            }
        }).setView(scrollView);
        final AlertDialog alertDialogShow = dl.show();
        feedButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.u.Utils$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Utils.lambda$showQQGroup$2(alertDialogShow, context, view);
            }
        });
        feedButton.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.venter.hopweb.u.Utils$$ExternalSyntheticLambda7
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return Utils.lambda$showQQGroup$3(context, view);
            }
        });
    }

    static /* synthetic */ void lambda$showQQGroup$2(AlertDialog alertDialog, Context context, View view) {
        alertDialog.dismiss();
        joinQQGroup(context, "FYvh64Qbm4zvZsJURgjToubQq0pWW4MI");
    }

    static /* synthetic */ boolean lambda$showQQGroup$3(Context context, View view) {
        copyText(context, "https://t.me/officialAiTricker");
        Intent intent = new Intent("android.intent.action.VIEW", Uri.parse("https://t.me/officialAiTricker"));
        intent.addFlags(268435456);
        context.startActivity(intent);
        Toast.makeText(context, R.string.finished, 0).show();
        return true;
    }

    public static void showTGGroup(final Context context) {
        LinearLayout linearLayout = new LinearLayout(context);
        ScrollView scrollView = new ScrollView(context);
        scrollView.setFillViewport(true);
        RelativeLayout relativeLayout = new RelativeLayout(context);
        relativeLayout.setLayoutParams(new FrameLayout.LayoutParams(-1, -2));
        linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        linearLayout.setOrientation(1);
        linearLayout.setPadding(30, 30, 30, 30);
        scrollView.addView(relativeLayout);
        relativeLayout.addView(linearLayout);
        FeedButton feedButton = new FeedButton(context, R.string.hopweb_community, R.string.community_des, AppCompatResources.getDrawable(context, R.drawable.icon));
        TextView textView = new TextView(context);
        textView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        textView.setGravity(17);
        textView.setTextColor(getColor(context, R.color.opposition));
        textView.setText(R.string.copy_invitation_link_by_long_press);
        linearLayout.addView(feedButton);
        linearLayout.addView(textView);
        Dl dl = new Dl(context);
        dl.builder.setTitle(R.string.join_group).setMessage(R.string.add_tg_group_description).setCancelable(false).setPositiveButton(R.string.close, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.u.Utils$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                TipsManager.create("join_group_2", context);
            }
        }).setView(scrollView);
        final AlertDialog alertDialogShow = dl.show();
        feedButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.u.Utils$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Utils.lambda$showTGGroup$5(alertDialogShow, context, view);
            }
        });
        feedButton.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.venter.hopweb.u.Utils$$ExternalSyntheticLambda3
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return Utils.lambda$showTGGroup$6(context, view);
            }
        });
    }

    static /* synthetic */ void lambda$showTGGroup$5(AlertDialog alertDialog, Context context, View view) {
        alertDialog.dismiss();
        openUrl("https://t.me/+WCKg3RsJxZcyMWY1", context);
    }

    static /* synthetic */ boolean lambda$showTGGroup$6(Context context, View view) {
        copyText(context, "https://t.me/+WCKg3RsJxZcyMWY1");
        Toast.makeText(context, R.string.finished, 0).show();
        return true;
    }

    public static String appendHeader(String str, String str2) throws IOException {
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new ByteArrayInputStream(str.getBytes())));
        StringBuilder sb = new StringBuilder();
        int i = 0;
        for (String line = bufferedReader.readLine(); line != null; line = bufferedReader.readLine()) {
            if (i > 0) {
                sb.append("\n");
            }
            sb.append(str2 + line);
            i++;
        }
        bufferedReader.close();
        return sb.toString();
    }

    public static int getElementLevel(Element element) {
        int i = 1;
        while (!element.tagName().equals(BaseOperation.KEY_BODY) && !element.tagName().equals("head")) {
            element = element.parent();
            i++;
        }
        return i;
    }

    public static String getMultipleText(int i, String str) {
        String str2 = "";
        for (int i2 = 0; i2 < i; i2++) {
            str2 = str2 + str;
        }
        return str2;
    }

    public static void openFile(File file, Context context) {
        Intent intent = new Intent("android.intent.action.VIEW");
        Uri uriForFile = FileProvider.getUriForFile(context, "com.venter.hopweb.provider", file);
        intent.addFlags(3);
        intent.addFlags(268435456);
        intent.setDataAndType(uriForFile, "*/*");
        context.startActivity(intent);
    }

    public static String runCommand(String[] strArr) throws Exception {
        Process processRunCommandAndGetProcess = runCommandAndGetProcess(strArr);
        processRunCommandAndGetProcess.waitFor();
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(processRunCommandAndGetProcess.getInputStream()));
        String str = "";
        while (true) {
            String line = bufferedReader.readLine();
            if (line == null) {
                break;
            }
            str = str + line + "\n";
        }
        if (!str.equals("")) {
            return str;
        }
        BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(processRunCommandAndGetProcess.getErrorStream()));
        while (true) {
            String line2 = bufferedReader2.readLine();
            if (line2 == null) {
                break;
            }
            str = str + line2 + "\n";
        }
        return !str.equals("") ? "Error: " + str : str;
    }

    public static Process runCommandAndGetProcess(String[] strArr) throws Exception {
        return Runtime.getRuntime().exec(strArr);
    }

    public static String getIpAddressString() {
        try {
            Enumeration<NetworkInterface> networkInterfaces = NetworkInterface.getNetworkInterfaces();
            while (networkInterfaces.hasMoreElements()) {
                Enumeration<InetAddress> inetAddresses = networkInterfaces.nextElement().getInetAddresses();
                while (inetAddresses.hasMoreElements()) {
                    InetAddress inetAddressNextElement = inetAddresses.nextElement();
                    if ((inetAddressNextElement instanceof Inet4Address) && !inetAddressNextElement.isLoopbackAddress()) {
                        return inetAddressNextElement.getHostAddress();
                    }
                }
            }
            return "0.0.0.0";
        } catch (SocketException unused) {
            return "0.0.0.0";
        }
    }

    public static boolean isProcessExist(Context context, int i) {
        try {
            ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
            if (activityManager == null) {
                return false;
            }
            Iterator<ActivityManager.RunningAppProcessInfo> it = activityManager.getRunningAppProcesses().iterator();
            while (it.hasNext()) {
                if (it.next().pid == i) {
                    return true;
                }
            }
            return false;
        } catch (Exception unused) {
            return false;
        }
    }

    public static boolean isServiceExisted(Context context, String str) {
        List<ActivityManager.RunningServiceInfo> runningServices = ((ActivityManager) context.getSystemService("activity")).getRunningServices(Integer.MAX_VALUE);
        int iMyUid = Process.myUid();
        for (ActivityManager.RunningServiceInfo runningServiceInfo : runningServices) {
            if (runningServiceInfo.uid == iMyUid && runningServiceInfo.service.getClassName().equals(str)) {
                return true;
            }
        }
        return false;
    }

    public static void exportProjToZip(final Activity activity, final String str, final File file, final OnSelectedListener onSelectedListener) {
        FilePicker filePicker = new FilePicker(activity, ((BaseActivity) activity).isNightMode);
        filePicker.setForPickingFolder(true);
        filePicker.setDialogTitle(activity.getString(R.string.choose_export_dir));
        filePicker.setOnSelectedListener(new OnSelectedListener() { // from class: com.venter.hopweb.u.Utils$$ExternalSyntheticLambda0
            @Override // com.venter.filepicker.OnSelectedListener
            public final void run(AlertDialog alertDialog, File file2) {
                Utils.lambda$exportProjToZip$7(str, file, activity, onSelectedListener, alertDialog, file2);
            }
        });
        filePicker.show();
    }

    static /* synthetic */ void lambda$exportProjToZip$7(String str, final File file, final Activity activity, final OnSelectedListener onSelectedListener, final AlertDialog alertDialog, File file2) {
        final File file3 = new File(file2, str + ".zip");
        if (file2.getPath().startsWith(file.getPath())) {
            toast(activity, R.string.cant_do_dir);
        } else if (file3.exists()) {
            toast(activity, R.string.has_same_file);
        } else {
            alertDialog.dismiss();
            showWaitAndRunInThread(false, activity, new Runnable() { // from class: com.venter.hopweb.u.Utils.1
                @Override // java.lang.Runnable
                public void run() {
                    Activity activity2;
                    Runnable runnable;
                    try {
                        try {
                            ZipUtil.toZip(file.getPath(), new FileOutputStream(file3), true);
                            activity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.u.Utils.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    Utils.toast(activity, R.string.finished);
                                    onSelectedListener.run(alertDialog, file3);
                                }
                            });
                            activity2 = activity;
                            runnable = new Runnable() { // from class: com.venter.hopweb.u.Utils.1.3
                                @Override // java.lang.Runnable
                                public void run() {
                                    Utils.finishWaiting();
                                }
                            };
                        } catch (Exception e) {
                            activity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.u.Utils.1.2
                                @Override // java.lang.Runnable
                                public void run() {
                                    Utils.showError(activity, e);
                                }
                            });
                            activity2 = activity;
                            runnable = new Runnable() { // from class: com.venter.hopweb.u.Utils.1.3
                                @Override // java.lang.Runnable
                                public void run() {
                                    Utils.finishWaiting();
                                }
                            };
                        }
                        activity2.runOnUiThread(runnable);
                    } catch (Throwable th) {
                        activity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.u.Utils.1.3
                            @Override // java.lang.Runnable
                            public void run() {
                                Utils.finishWaiting();
                            }
                        });
                        throw th;
                    }
                }
            });
        }
    }

    public static void shareFile(File file, String str, Context context) {
        Intent intent = new Intent("android.intent.action.SEND");
        intent.putExtra("android.intent.extra.STREAM", FileProvider.getUriForFile(context, "com.venter.hopweb.provider", file));
        intent.addFlags(1);
        intent.setType(str);
        context.startActivity(intent);
    }

    public static RippleDrawable getRippleDrawable(Context context, int i, int i2) {
        float fDp2px = dp2px(context, 20.0f);
        return getSpecialRippleDrawable(context, i, i2, new float[]{fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px});
    }

    public static RippleDrawable getSpecialRippleDrawable(Context context, int i, int i2, float[] fArr) {
        if (i == -1) {
            return (RippleDrawable) AppCompatResources.getDrawable(context, R.drawable.ripple_round_rectangular);
        }
        RoundRectShape roundRectShape = new RoundRectShape(fArr, null, null);
        ShapeDrawable shapeDrawable = new ShapeDrawable();
        shapeDrawable.setShape(roundRectShape);
        shapeDrawable.getPaint().setColor(i);
        shapeDrawable.getPaint().setStyle(Paint.Style.FILL);
        return new RippleDrawable(ColorStateList.valueOf(i2), shapeDrawable, null);
    }

    public static void installApkFile(Context context, String str) {
        File file = new File(str);
        Intent intent = new Intent("android.intent.action.VIEW");
        Uri uriForFile = FileProvider.getUriForFile(context, "com.venter.hopweb.provider", file);
        intent.addFlags(3);
        intent.addFlags(268435456);
        intent.setDataAndType(uriForFile, "application/vnd.android.package-archive");
        context.startActivity(intent);
    }

    public static void restartApplication(Context context) {
        Intent launchIntentForPackage = context.getPackageManager().getLaunchIntentForPackage(context.getPackageName());
        launchIntentForPackage.addFlags(67108864);
        context.startActivity(launchIntentForPackage);
        Process.killProcess(Process.myPid());
    }

    public static String getBooleanString(Boolean bool) {
        return bool.booleanValue() ? "true" : "false";
    }

    public static boolean isBinaryFile(File file) {
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            long length = file.length();
            for (int i = 0; i < ((int) length); i++) {
                int i2 = fileInputStream.read();
                if (i2 < 32 && i2 != 9 && i2 != 10 && i2 != 13) {
                    return true;
                }
            }
            return false;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static void setAlphaAnimation(View view, boolean z, int i, final Runnable runnable) {
        AlphaAnimation alphaAnimation = new AlphaAnimation(z ? 1.0f : 0.0f, z ? 0.0f : 1.0f);
        alphaAnimation.setDuration(i);
        alphaAnimation.setAnimationListener(new Animation.AnimationListener() { // from class: com.venter.hopweb.u.Utils.2
            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationRepeat(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationStart(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationEnd(Animation animation) {
                runnable.run();
            }
        });
        view.startAnimation(alphaAnimation);
    }

    public static String getTimeText(String str) {
        return new SimpleDateFormat(str).format(new Date());
    }

    public static String getTimeText() {
        return getTimeText(GsonWrapper.DEFFAULT_DATE_FORMAT);
    }

    public static TransitionDrawable getTransitionDrawable(Drawable drawable, Drawable drawable2, int i) {
        TransitionDrawable transitionDrawable = new TransitionDrawable(new Drawable[]{drawable, drawable2});
        transitionDrawable.startTransition(i);
        return transitionDrawable;
    }

    public static BitmapDrawable getBitmapDrawableFromVectorDrawable(Context context, Drawable drawable) {
        return new BitmapDrawable(context.getResources(), getBitmapFromVectorDrawable(context, drawable));
    }

    public static BitmapDrawable getBitmapDrawableFromVectorDrawable(Context context, int i) {
        return new BitmapDrawable(context.getResources(), getBitmapFromVectorDrawable(context, (Drawable) Objects.requireNonNull(ContextCompat.getDrawable(context, i))));
    }

    public static Bitmap getBitmapFromVectorDrawable(Context context, Drawable drawable) {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
        drawable.draw(canvas);
        return bitmapCreateBitmap;
    }

    public static boolean isScreenPotrait(Context context) {
        return context.getResources().getConfiguration().orientation == 1;
    }

    public static void makeSelectable(TextView textView) {
        textView.setEnabled(true);
        textView.setTextIsSelectable(true);
        textView.setFocusable(true);
        textView.setLongClickable(true);
    }

    public static void saveBitmapAsPng(Bitmap bitmap, File file) {
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            bitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream);
            fileOutputStream.flush();
            fileOutputStream.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public static String getClipboardContent(Context context) {
        ClipData primaryClip;
        ClipData.Item itemAt;
        CharSequence charSequenceCoerceToText;
        ClipboardManager clipboardManager = (ClipboardManager) context.getSystemService("clipboard");
        if (clipboardManager == null || (primaryClip = clipboardManager.getPrimaryClip()) == null || primaryClip.getItemCount() <= 0 || (itemAt = primaryClip.getItemAt(0)) == null || (charSequenceCoerceToText = itemAt.coerceToText(context)) == null) {
            return null;
        }
        return charSequenceCoerceToText.toString();
    }

    public static void shareText(Context context, String str) {
        Intent intent = new Intent();
        intent.setAction("android.intent.action.SEND");
        intent.putExtra("android.intent.extra.TEXT", str);
        intent.setType(HttpSupport.TEXT_PLAIN);
        context.startActivity(intent);
    }

    public static InputStream getInputStreamFromUri(Context context, Uri uri) throws IOException, AssertionError {
        return context.getContentResolver().openInputStream(uri);
    }

    public static String getFileRealNameFromUri(Context context, Uri uri) {
        DocumentFile documentFileFromSingleUri;
        if (context == null || uri == null || (documentFileFromSingleUri = DocumentFile.fromSingleUri(context, uri)) == null) {
            return null;
        }
        return documentFileFromSingleUri.getName();
    }
}
