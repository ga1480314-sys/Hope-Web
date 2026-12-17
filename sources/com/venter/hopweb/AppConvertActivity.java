package com.venter.hopweb;

import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.appcompat.app.AlertDialog;
import androidx.core.content.ContextCompat;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.venter.filepicker.FilePicker;
import com.venter.filepicker.OnSelectedListener;
import com.venter.hopweb.databinding.AppConvertBinding;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.base.ChoiceLayout;
import com.venter.hopweb.w.base.ColorLayout;
import com.venter.hopweb.w.base.FeedCup;
import com.venter.hopweb.w.base.FeedSwitcher;
import com.venter.hopweb.w.base.NumLayout;
import com.venter.hopweb.w.base.ObjectLayout;
import com.venter.hopweb.w.base.TextLayout;
import com.venter.venterweaver.AppInfModel;
import com.venter.venterweaver.Weaver;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: AppConvertActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u000b\n\u0002\b\u0016\n\u0002\u0010\b\n\u0002\b\u001a\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010P\u001a\u00020Q2\b\u0010R\u001a\u0004\u0018\u00010SH\u0014R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\bR\u001a\u0010\t\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\n\u0010\u0006\"\u0004\b\u000b\u0010\bR\u001a\u0010\f\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\u0006\"\u0004\b\u000e\u0010\bR\u001a\u0010\u000f\u001a\u00020\u0010X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0011\u0010\u0012\"\u0004\b\u0013\u0010\u0014R\u001a\u0010\u0015\u001a\u00020\u0016X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0017\u0010\u0018\"\u0004\b\u0019\u0010\u001aR\u001a\u0010\u001b\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u001c\u0010\u0006\"\u0004\b\u001d\u0010\bR\u001a\u0010\u001e\u001a\u00020\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001e\u0010 \"\u0004\b!\u0010\"R\u001a\u0010#\u001a\u00020\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b#\u0010 \"\u0004\b$\u0010\"R\u001a\u0010%\u001a\u00020\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b%\u0010 \"\u0004\b&\u0010\"R\u001a\u0010'\u001a\u00020\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b'\u0010 \"\u0004\b(\u0010\"R\u001a\u0010)\u001a\u00020\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b)\u0010 \"\u0004\b*\u0010\"R\u001a\u0010+\u001a\u00020\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b+\u0010 \"\u0004\b,\u0010\"R\u001a\u0010-\u001a\u00020\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b-\u0010 \"\u0004\b.\u0010\"R\u001a\u0010/\u001a\u00020\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b/\u0010 \"\u0004\b0\u0010\"R\u001a\u00101\u001a\u00020\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b1\u0010 \"\u0004\b2\u0010\"R\u001a\u00103\u001a\u00020\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b3\u0010 \"\u0004\b4\u0010\"R\u001a\u00105\u001a\u000206X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b7\u00108\"\u0004\b9\u0010:R\u001a\u0010;\u001a\u00020\u0016X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b<\u0010\u0018\"\u0004\b=\u0010\u001aR\u001a\u0010>\u001a\u000206X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b?\u00108\"\u0004\b@\u0010:R\u001a\u0010A\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\bB\u0010\u0006\"\u0004\bC\u0010\bR\u001a\u0010D\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\bE\u0010\u0006\"\u0004\bF\u0010\bR\u001a\u0010G\u001a\u000206X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bH\u00108\"\u0004\bI\u0010:R\u001a\u0010J\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\bK\u0010\u0006\"\u0004\bL\u0010\bR\u001a\u0010M\u001a\u00020\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bN\u0010 \"\u0004\bO\u0010\"¨\u0006T"}, d2 = {"Lcom/venter/hopweb/AppConvertActivity;", "Lcom/venter/hopweb/BaseActivity;", "()V", "appIconPath", "", "getAppIconPath", "()Ljava/lang/String;", "setAppIconPath", "(Ljava/lang/String;)V", "appName", "getAppName", "setAppName", "appPackageName", "getAppPackageName", "setAppPackageName", "binding", "Lcom/venter/hopweb/databinding/AppConvertBinding;", "getBinding", "()Lcom/venter/hopweb/databinding/AppConvertBinding;", "setBinding", "(Lcom/venter/hopweb/databinding/AppConvertBinding;)V", "configFile", "Ljava/io/File;", "getConfigFile", "()Ljava/io/File;", "setConfigFile", "(Ljava/io/File;)V", "homePage", "getHomePage", "setHomePage", "isAllowCamera", "", "()Z", "setAllowCamera", "(Z)V", "isAllowLongClick", "setAllowLongClick", "isAllowMicrophone", "setAllowMicrophone", "isAllowSwipeRefresh", "setAllowSwipeRefresh", "isAllowZoom", "setAllowZoom", "isAutoplay", "setAutoplay", "isFullscreen", "setFullscreen", "isHideTitleBar", "setHideTitleBar", "isPCMode", "setPCMode", "isShowLoadingUI", "setShowLoadingUI", "phpServerPort", "", "getPhpServerPort", "()I", "setPhpServerPort", "(I)V", "projectFolder", "getProjectFolder", "setProjectFolder", "screenRotation", "getScreenRotation", "setScreenRotation", "splashPath", "getSplashPath", "setSplashPath", "titleBarBackgroundColor", "getTitleBarBackgroundColor", "setTitleBarBackgroundColor", "versionCode", "getVersionCode", "setVersionCode", "versionName", "getVersionName", "setVersionName", "withPHPEnv", "getWithPHPEnv", "setWithPHPEnv", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class AppConvertActivity extends BaseActivity {
    public String appIconPath;
    public String appName;
    public String appPackageName;
    public AppConvertBinding binding;
    public File configFile;
    public String homePage;
    private boolean isAllowCamera;
    private boolean isAllowMicrophone;
    private boolean isAutoplay;
    private boolean isFullscreen;
    private boolean isHideTitleBar;
    private boolean isPCMode;
    public File projectFolder;
    private int screenRotation;
    public String splashPath;
    public String titleBarBackgroundColor;
    public String versionName;
    private boolean withPHPEnv;
    private int versionCode = 1;
    private int phpServerPort = 57249;
    private boolean isAllowLongClick = true;
    private boolean isShowLoadingUI = true;
    private boolean isAllowZoom = true;
    private boolean isAllowSwipeRefresh = true;

    public final AppConvertBinding getBinding() {
        AppConvertBinding appConvertBinding = this.binding;
        if (appConvertBinding != null) {
            return appConvertBinding;
        }
        Intrinsics.throwUninitializedPropertyAccessException("binding");
        return null;
    }

    public final void setBinding(AppConvertBinding appConvertBinding) {
        Intrinsics.checkNotNullParameter(appConvertBinding, "<set-?>");
        this.binding = appConvertBinding;
    }

    public final File getConfigFile() {
        File file = this.configFile;
        if (file != null) {
            return file;
        }
        Intrinsics.throwUninitializedPropertyAccessException("configFile");
        return null;
    }

    public final void setConfigFile(File file) {
        Intrinsics.checkNotNullParameter(file, "<set-?>");
        this.configFile = file;
    }

    public final File getProjectFolder() {
        File file = this.projectFolder;
        if (file != null) {
            return file;
        }
        Intrinsics.throwUninitializedPropertyAccessException("projectFolder");
        return null;
    }

    public final void setProjectFolder(File file) {
        Intrinsics.checkNotNullParameter(file, "<set-?>");
        this.projectFolder = file;
    }

    public final String getAppName() {
        String str = this.appName;
        if (str != null) {
            return str;
        }
        Intrinsics.throwUninitializedPropertyAccessException("appName");
        return null;
    }

    public final void setAppName(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.appName = str;
    }

    public final String getAppIconPath() {
        String str = this.appIconPath;
        if (str != null) {
            return str;
        }
        Intrinsics.throwUninitializedPropertyAccessException("appIconPath");
        return null;
    }

    public final void setAppIconPath(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.appIconPath = str;
    }

    public final String getSplashPath() {
        String str = this.splashPath;
        if (str != null) {
            return str;
        }
        Intrinsics.throwUninitializedPropertyAccessException("splashPath");
        return null;
    }

    public final void setSplashPath(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.splashPath = str;
    }

    public final String getAppPackageName() {
        String str = this.appPackageName;
        if (str != null) {
            return str;
        }
        Intrinsics.throwUninitializedPropertyAccessException("appPackageName");
        return null;
    }

    public final void setAppPackageName(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.appPackageName = str;
    }

    public final String getVersionName() {
        String str = this.versionName;
        if (str != null) {
            return str;
        }
        Intrinsics.throwUninitializedPropertyAccessException("versionName");
        return null;
    }

    public final void setVersionName(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.versionName = str;
    }

    public final int getVersionCode() {
        return this.versionCode;
    }

    public final void setVersionCode(int i) {
        this.versionCode = i;
    }

    public final boolean getWithPHPEnv() {
        return this.withPHPEnv;
    }

    public final void setWithPHPEnv(boolean z) {
        this.withPHPEnv = z;
    }

    public final int getPhpServerPort() {
        return this.phpServerPort;
    }

    public final void setPhpServerPort(int i) {
        this.phpServerPort = i;
    }

    /* JADX INFO: renamed from: isFullscreen, reason: from getter */
    public final boolean getIsFullscreen() {
        return this.isFullscreen;
    }

    public final void setFullscreen(boolean z) {
        this.isFullscreen = z;
    }

    /* JADX INFO: renamed from: isHideTitleBar, reason: from getter */
    public final boolean getIsHideTitleBar() {
        return this.isHideTitleBar;
    }

    public final void setHideTitleBar(boolean z) {
        this.isHideTitleBar = z;
    }

    public final String getTitleBarBackgroundColor() {
        String str = this.titleBarBackgroundColor;
        if (str != null) {
            return str;
        }
        Intrinsics.throwUninitializedPropertyAccessException("titleBarBackgroundColor");
        return null;
    }

    public final void setTitleBarBackgroundColor(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.titleBarBackgroundColor = str;
    }

    /* JADX INFO: renamed from: isAllowLongClick, reason: from getter */
    public final boolean getIsAllowLongClick() {
        return this.isAllowLongClick;
    }

    public final void setAllowLongClick(boolean z) {
        this.isAllowLongClick = z;
    }

    /* JADX INFO: renamed from: isShowLoadingUI, reason: from getter */
    public final boolean getIsShowLoadingUI() {
        return this.isShowLoadingUI;
    }

    public final void setShowLoadingUI(boolean z) {
        this.isShowLoadingUI = z;
    }

    /* JADX INFO: renamed from: isAllowZoom, reason: from getter */
    public final boolean getIsAllowZoom() {
        return this.isAllowZoom;
    }

    public final void setAllowZoom(boolean z) {
        this.isAllowZoom = z;
    }

    /* JADX INFO: renamed from: isPCMode, reason: from getter */
    public final boolean getIsPCMode() {
        return this.isPCMode;
    }

    public final void setPCMode(boolean z) {
        this.isPCMode = z;
    }

    /* JADX INFO: renamed from: isAutoplay, reason: from getter */
    public final boolean getIsAutoplay() {
        return this.isAutoplay;
    }

    public final void setAutoplay(boolean z) {
        this.isAutoplay = z;
    }

    public final String getHomePage() {
        String str = this.homePage;
        if (str != null) {
            return str;
        }
        Intrinsics.throwUninitializedPropertyAccessException("homePage");
        return null;
    }

    public final void setHomePage(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.homePage = str;
    }

    public final int getScreenRotation() {
        return this.screenRotation;
    }

    public final void setScreenRotation(int i) {
        this.screenRotation = i;
    }

    /* JADX INFO: renamed from: isAllowSwipeRefresh, reason: from getter */
    public final boolean getIsAllowSwipeRefresh() {
        return this.isAllowSwipeRefresh;
    }

    public final void setAllowSwipeRefresh(boolean z) {
        this.isAllowSwipeRefresh = z;
    }

    /* JADX INFO: renamed from: isAllowCamera, reason: from getter */
    public final boolean getIsAllowCamera() {
        return this.isAllowCamera;
    }

    public final void setAllowCamera(boolean z) {
        this.isAllowCamera = z;
    }

    /* JADX INFO: renamed from: isAllowMicrophone, reason: from getter */
    public final boolean getIsAllowMicrophone() {
        return this.isAllowMicrophone;
    }

    public final void setAllowMicrophone(boolean z) {
        this.isAllowMicrophone = z;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v3, types: [T, android.graphics.Bitmap, java.lang.Object] */
    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        final AppConvertActivity appConvertActivity = this;
        super.onCreate(savedInstanceState);
        String stringExtra = getIntent().getStringExtra("projectPath");
        Intrinsics.checkNotNull(stringExtra);
        appConvertActivity.setProjectFolder(new File(stringExtra));
        AppConvertBinding appConvertBindingInflate = AppConvertBinding.inflate(getLayoutInflater());
        Intrinsics.checkNotNullExpressionValue(appConvertBindingInflate, "inflate(layoutInflater)");
        appConvertActivity.setBinding(appConvertBindingInflate);
        appConvertActivity.setContentView(getBinding().getRoot());
        appConvertActivity.setConfigFile(new File(getProjectFolder(), ".hopweb/app-config.json"));
        while (true) {
            try {
                if (!getConfigFile().exists()) {
                    File parentFile = getConfigFile().getParentFile();
                    if (parentFile != null) {
                        Boolean.valueOf(parentFile.mkdirs());
                    }
                    Utils.copyDataToSD(appConvertActivity, "app-config.json", getConfigFile().getPath());
                }
                JsonElement reader = JsonParser.parseReader(new FileReader(getConfigFile()));
                Intrinsics.checkNotNull(reader, "null cannot be cast to non-null type com.google.gson.JsonObject");
                JsonObject jsonObject = (JsonObject) reader;
                String asString = jsonObject.get("appName").getAsString();
                Intrinsics.checkNotNullExpressionValue(asString, "appConfigObject.get(\"appName\").asString");
                appConvertActivity.setAppName(asString);
                String asString2 = jsonObject.get("appIconPath").getAsString();
                Intrinsics.checkNotNullExpressionValue(asString2, "appConfigObject.get(\"appIconPath\").asString");
                appConvertActivity.setAppIconPath(asString2);
                String asString3 = jsonObject.get("splashPath").getAsString();
                Intrinsics.checkNotNullExpressionValue(asString3, "appConfigObject.get(\"splashPath\").asString");
                appConvertActivity.setSplashPath(asString3);
                File file = new File(getProjectFolder(), getAppIconPath());
                File file2 = new File(getProjectFolder(), getSplashPath());
                if (!file.exists()) {
                    Utils.copyDataToSD(appConvertActivity, "doc_icon.png", file.getPath());
                }
                if (!file2.exists()) {
                    appConvertActivity.setSplashPath(getAppIconPath());
                }
                String asString4 = jsonObject.get("packageName").getAsString();
                Intrinsics.checkNotNullExpressionValue(asString4, "appConfigObject.get(\"packageName\").asString");
                appConvertActivity.setAppPackageName(asString4);
                String asString5 = jsonObject.get("versionName").getAsString();
                Intrinsics.checkNotNullExpressionValue(asString5, "appConfigObject.get(\"versionName\").asString");
                appConvertActivity.setVersionName(asString5);
                appConvertActivity.versionCode = jsonObject.get("versionCode").getAsInt();
                appConvertActivity.isFullscreen = jsonObject.get("isFullscreen").getAsBoolean();
                appConvertActivity.isHideTitleBar = jsonObject.get("isHideTitleBar").getAsBoolean();
                String asString6 = jsonObject.get("titleBarBackgroundColor").getAsString();
                Intrinsics.checkNotNullExpressionValue(asString6, "appConfigObject.get(\"tit…ackgroundColor\").asString");
                appConvertActivity.setTitleBarBackgroundColor(asString6);
                appConvertActivity.isAllowLongClick = jsonObject.get("isAllowLongClick").getAsBoolean();
                appConvertActivity.isShowLoadingUI = jsonObject.get("isShowLoadingUI").getAsBoolean();
                appConvertActivity.isAllowZoom = jsonObject.get("isAllowZoom").getAsBoolean();
                appConvertActivity.isPCMode = jsonObject.get("isPCMode").getAsBoolean();
                appConvertActivity.isAutoplay = jsonObject.get("isAllowAutoplay").getAsBoolean();
                String asString7 = jsonObject.get("homePage").getAsString();
                Intrinsics.checkNotNullExpressionValue(asString7, "appConfigObject.get(\"homePage\").asString");
                appConvertActivity.setHomePage(asString7);
                appConvertActivity.screenRotation = jsonObject.get("screenRotationMethod").getAsInt();
                appConvertActivity.withPHPEnv = jsonObject.get("withPHPEnv").getAsBoolean();
                appConvertActivity.phpServerPort = jsonObject.get("PHPPort").getAsInt();
                appConvertActivity.isAllowSwipeRefresh = jsonObject.get("isAllowSwipeRefresh").getAsBoolean();
                appConvertActivity.isAllowCamera = jsonObject.get("isAllowCamera").getAsBoolean();
                appConvertActivity.isAllowMicrophone = jsonObject.get("isAllowMicrophone").getAsBoolean();
                break;
            } catch (Exception unused) {
                getConfigFile().delete();
                appConvertActivity = this;
            }
        }
        AppConvertActivity appConvertActivity2 = appConvertActivity;
        final ImageView imageView = new ImageView(appConvertActivity2);
        final ImageView imageView2 = new ImageView(appConvertActivity2);
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        ?? DecodeFile = BitmapFactory.decodeFile(new File(getProjectFolder(), getAppIconPath()).getPath());
        Intrinsics.checkNotNullExpressionValue(DecodeFile, "decodeFile(File(projectFolder,appIconPath).path)");
        objectRef.element = DecodeFile;
        imageView.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(appConvertActivity2, 50.0f), Utils.dp2px(appConvertActivity2, 50.0f)));
        imageView.setImageBitmap((Bitmap) objectRef.element);
        ObjectLayout objectLayout = new ObjectLayout(appConvertActivity2);
        objectLayout.build(-1, null, R.string.app_icon, null);
        objectLayout.Ly.addView(imageView);
        FeedCup feedCup = new FeedCup(appConvertActivity2);
        feedCup.addView(objectLayout);
        feedCup.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AppConvertActivity.onCreate$lambda$0(this.f$0, objectRef, imageView, view);
            }
        });
        getBinding().lyOptionsBowl.addView(feedCup);
        final TextLayout textLayout = new TextLayout(appConvertActivity2);
        textLayout.build(-1, null, R.string.app_name_, null);
        textLayout.Acet.setText(getAppName());
        final TextLayout textLayout2 = new TextLayout(appConvertActivity2);
        textLayout2.build(-1, null, R.string.app_package_name, null);
        textLayout2.Acet.setText(getAppPackageName());
        final TextLayout textLayout3 = new TextLayout(appConvertActivity2);
        textLayout3.build(-1, null, R.string.app_version_name, null);
        textLayout3.Acet.setText(getVersionName());
        final NumLayout numLayout = new NumLayout(appConvertActivity2);
        numLayout.build(false, -1, null, R.string.app_version_code, null);
        numLayout.Acet.setText(String.valueOf(appConvertActivity.versionCode));
        FeedCup feedCup2 = new FeedCup(appConvertActivity2);
        feedCup2.addView(textLayout);
        feedCup2.addView(textLayout2);
        feedCup2.addView(textLayout3);
        feedCup2.addView(numLayout);
        getBinding().lyOptionsBowl.addView(feedCup2);
        final ColorLayout colorLayout = new ColorLayout(appConvertActivity2);
        colorLayout.build(-1, null, R.string.title_bar_bgcolor, null);
        EditText editText = colorLayout.Acet;
        String strSubstring = getTitleBarBackgroundColor().substring(1);
        Intrinsics.checkNotNullExpressionValue(strSubstring, "this as java.lang.String).substring(startIndex)");
        editText.setText(strSubstring);
        final ChoiceLayout choiceLayout = new ChoiceLayout(appConvertActivity2);
        choiceLayout.build(false, -1, null, R.string.screen_rotation_method, appConvertActivity.getString(R.string.auto_retate) + "|" + appConvertActivity.getString(R.string.portrait) + "|" + appConvertActivity.getString(R.string.landscape));
        choiceLayout.Acs.setSelection(appConvertActivity.screenRotation, false);
        final TextLayout textLayout4 = new TextLayout(appConvertActivity2);
        textLayout4.build(-1, null, R.string.app_home_page, null);
        textLayout4.Acet.setText(getHomePage());
        FeedCup feedCup3 = new FeedCup(appConvertActivity2);
        feedCup3.addView(colorLayout);
        feedCup3.addView(choiceLayout);
        feedCup3.addView(textLayout4);
        getBinding().lyOptionsBowl.addView(feedCup3);
        final FeedSwitcher feedSwitcher = new FeedSwitcher(appConvertActivity2, R.string.with_php_env);
        feedSwitcher.setBackground(null);
        feedSwitcher.makeNoPaddings();
        feedSwitcher.getSwitchCompat().setChecked(appConvertActivity.withPHPEnv);
        final NumLayout numLayout2 = new NumLayout(appConvertActivity2);
        numLayout2.build(false, -1, null, R.string.php_env_port, null);
        numLayout2.Acet.setText(String.valueOf(appConvertActivity.phpServerPort));
        FeedCup feedCup4 = new FeedCup(appConvertActivity2);
        ObjectLayout objectLayout2 = new ObjectLayout(appConvertActivity2);
        objectLayout2.build(-1, null, R.string.php_env_options, null);
        objectLayout2.addView(feedSwitcher);
        objectLayout2.addView(numLayout2);
        feedCup4.addView(objectLayout2);
        if (Vers.isArm64) {
            getBinding().lyOptionsBowl.addView(feedCup4);
        }
        final FeedSwitcher feedSwitcher2 = new FeedSwitcher(appConvertActivity2, R.string.is_fullscreen);
        feedSwitcher2.setBackground(null);
        feedSwitcher2.makeNoPaddings();
        feedSwitcher2.getSwitchCompat().setChecked(appConvertActivity.isFullscreen);
        final FeedSwitcher feedSwitcher3 = new FeedSwitcher(appConvertActivity2, R.string.is_hide_title_bar);
        feedSwitcher3.setBackground(null);
        feedSwitcher3.makeNoPaddings();
        feedSwitcher3.getSwitchCompat().setChecked(appConvertActivity.isHideTitleBar);
        final FeedSwitcher feedSwitcher4 = new FeedSwitcher(appConvertActivity2, R.string.is_allow_long_click);
        feedSwitcher4.setBackground(null);
        feedSwitcher4.makeNoPaddings();
        feedSwitcher4.getSwitchCompat().setChecked(appConvertActivity.isAllowLongClick);
        final FeedSwitcher feedSwitcher5 = new FeedSwitcher(appConvertActivity2, R.string.is_show_loading);
        feedSwitcher5.setBackground(null);
        feedSwitcher5.makeNoPaddings();
        feedSwitcher5.getSwitchCompat().setChecked(appConvertActivity.isShowLoadingUI);
        final FeedSwitcher feedSwitcher6 = new FeedSwitcher(appConvertActivity2, R.string.is_allow_zoom);
        feedSwitcher6.setBackground(null);
        feedSwitcher6.makeNoPaddings();
        feedSwitcher6.getSwitchCompat().setChecked(appConvertActivity.isAllowZoom);
        final FeedSwitcher feedSwitcher7 = new FeedSwitcher(appConvertActivity2, R.string.is_pc_mode);
        feedSwitcher7.setBackground(null);
        feedSwitcher7.makeNoPaddings();
        feedSwitcher7.getSwitchCompat().setChecked(appConvertActivity.isPCMode);
        final FeedSwitcher feedSwitcher8 = new FeedSwitcher(appConvertActivity2, R.string.is_allow_autoplay);
        feedSwitcher8.setBackground(null);
        feedSwitcher8.makeNoPaddings();
        feedSwitcher8.getSwitchCompat().setChecked(appConvertActivity.isAutoplay);
        final FeedSwitcher feedSwitcher9 = new FeedSwitcher(appConvertActivity2, R.string.is_allow_swipe_refresh);
        feedSwitcher9.setBackground(null);
        feedSwitcher9.makeNoPaddings();
        feedSwitcher9.getSwitchCompat().setChecked(appConvertActivity.isAllowSwipeRefresh);
        final FeedSwitcher feedSwitcher10 = new FeedSwitcher(appConvertActivity2, R.string.is_allow_camera);
        feedSwitcher10.setBackground(null);
        feedSwitcher10.makeNoPaddings();
        feedSwitcher10.getSwitchCompat().setChecked(appConvertActivity.isAllowCamera);
        final FeedSwitcher feedSwitcher11 = new FeedSwitcher(appConvertActivity2, R.string.is_allow_microphone);
        feedSwitcher11.setBackground(null);
        feedSwitcher11.makeNoPaddings();
        feedSwitcher11.getSwitchCompat().setChecked(appConvertActivity.isAllowMicrophone);
        ObjectLayout objectLayout3 = new ObjectLayout(appConvertActivity2);
        objectLayout3.build(-1, null, R.string.options_settings, null);
        imageView2.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(appConvertActivity2, 70.0f), Utils.dp2px(appConvertActivity2, 70.0f)));
        imageView2.setImageBitmap(BitmapFactory.decodeFile(new File(getProjectFolder(), getSplashPath()).getPath()));
        ObjectLayout objectLayout4 = new ObjectLayout(appConvertActivity2);
        objectLayout4.build(-1, null, R.string.image_of_splash, null);
        objectLayout4.Ly.addView(imageView2);
        FeedCup feedCup5 = new FeedCup(appConvertActivity2);
        feedCup5.addView(objectLayout4);
        feedCup5.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AppConvertActivity.onCreate$lambda$2(this.f$0, imageView2, objectRef, view);
            }
        });
        getBinding().lyOptionsBowl.addView(feedCup5);
        FeedCup feedCup6 = new FeedCup(appConvertActivity2);
        objectLayout3.Ly.addView(feedSwitcher2);
        objectLayout3.Ly.addView(feedSwitcher3);
        objectLayout3.Ly.addView(feedSwitcher4);
        objectLayout3.Ly.addView(feedSwitcher5);
        objectLayout3.Ly.addView(feedSwitcher6);
        objectLayout3.Ly.addView(feedSwitcher7);
        objectLayout3.Ly.addView(feedSwitcher8);
        objectLayout3.Ly.addView(feedSwitcher9);
        objectLayout3.Ly.addView(feedSwitcher10);
        objectLayout3.Ly.addView(feedSwitcher11);
        feedCup6.addView(objectLayout3);
        getBinding().lyOptionsBowl.addView(feedCup6);
        ImageView imageView3 = new ImageView(appConvertActivity2);
        Drawable drawable = ContextCompat.getDrawable(appConvertActivity2, R.drawable.ok);
        Intrinsics.checkNotNull(drawable);
        drawable.setTint(-1);
        imageView3.setImageDrawable(drawable);
        imageView3.setLayoutParams(new LinearLayout.LayoutParams(-1, Utils.dp2px(appConvertActivity2, 50.0f)));
        imageView3.setBackground(ContextCompat.getDrawable(appConvertActivity2, R.drawable.circle_btn));
        imageView3.setClickable(true);
        ImageView imageView4 = imageView3;
        Utils.setMargin(imageView4, Utils.dp2px(appConvertActivity2, 10.0f), Utils.dp2px(appConvertActivity2, 10.0f), Utils.dp2px(appConvertActivity2, 10.0f), Utils.dp2px(appConvertActivity2, 10.0f));
        imageView3.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws IOException {
                AppConvertActivity.onCreate$lambda$5(this.f$0, textLayout4, colorLayout, feedSwitcher, textLayout, textLayout2, textLayout3, numLayout, feedSwitcher2, feedSwitcher3, feedSwitcher4, feedSwitcher5, feedSwitcher6, feedSwitcher7, feedSwitcher8, numLayout2, feedSwitcher9, feedSwitcher10, feedSwitcher11, choiceLayout, view);
            }
        });
        if (Build.VERSION.SDK_INT < 26) {
            getBinding().convertAppLimitationCardview.setVisibility(0);
        } else {
            getBinding().lyOptionsBowl.addView(imageView4);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$0(final AppConvertActivity this$0, final Ref.ObjectRef appIconBitmap, final ImageView iconView, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(appIconBitmap, "$appIconBitmap");
        Intrinsics.checkNotNullParameter(iconView, "$iconView");
        FilePicker filePicker = new FilePicker(this$0, this$0.isNightMode);
        filePicker.setForPickingFolder(false);
        filePicker.setHomeFolder(this$0.getProjectFolder());
        filePicker.show();
        filePicker.setOnSelectedListener(new OnSelectedListener() { // from class: com.venter.hopweb.AppConvertActivity$onCreate$1$1
            /* JADX WARN: Type inference failed for: r0v8, types: [T, android.graphics.Bitmap, java.lang.Object] */
            @Override // com.venter.filepicker.OnSelectedListener
            public void run(AlertDialog dialog, File file) {
                Intrinsics.checkNotNullParameter(dialog, "dialog");
                Intrinsics.checkNotNullParameter(file, "file");
                if (!Utils.isBitmapPicture(file)) {
                    this.this$0.toast(R.string.only_img);
                    return;
                }
                String path = file.getPath();
                Intrinsics.checkNotNullExpressionValue(path, "file.path");
                if (!StringsKt.startsWith$default(path, this.this$0.getProjectFolder().getPath() + "/", false, 2, (Object) null)) {
                    this.this$0.toast(R.string.only_project_child_file);
                    return;
                }
                AppConvertActivity appConvertActivity = this.this$0;
                String path2 = file.getPath();
                Intrinsics.checkNotNullExpressionValue(path2, "file.path");
                appConvertActivity.setAppIconPath(StringsKt.replace$default(path2, this.this$0.getProjectFolder().getPath() + "/", "", false, 4, (Object) null));
                Ref.ObjectRef<Bitmap> objectRef = appIconBitmap;
                ?? DecodeFile = BitmapFactory.decodeFile(new File(this.this$0.getProjectFolder(), this.this$0.getAppIconPath()).getPath());
                Intrinsics.checkNotNullExpressionValue(DecodeFile, "decodeFile(File(projectFolder,appIconPath).path)");
                objectRef.element = DecodeFile;
                iconView.setImageBitmap(appIconBitmap.element);
                dialog.dismiss();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$2(final AppConvertActivity this$0, final ImageView splashView, final Ref.ObjectRef appIconBitmap, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(splashView, "$splashView");
        Intrinsics.checkNotNullParameter(appIconBitmap, "$appIconBitmap");
        Dl dl = new Dl(this$0);
        AlertDialog.Builder title = dl.builder.setTitle(R.string.set_splash_icon);
        String string = this$0.getString(R.string.same_as_app_icon);
        Intrinsics.checkNotNullExpressionValue(string, "getString(R.string.same_as_app_icon)");
        String string2 = this$0.getString(R.string.choose_new_image);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(R.string.choose_new_image)");
        title.setItems(new String[]{string, string2}, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                AppConvertActivity.onCreate$lambda$2$lambda$1(splashView, appIconBitmap, this$0, dialogInterface, i);
            }
        });
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final void onCreate$lambda$2$lambda$1(final ImageView splashView, Ref.ObjectRef appIconBitmap, final AppConvertActivity this$0, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(splashView, "$splashView");
        Intrinsics.checkNotNullParameter(appIconBitmap, "$appIconBitmap");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (i == 0) {
            splashView.setImageBitmap((Bitmap) appIconBitmap.element);
            this$0.setSplashPath(this$0.getAppIconPath());
        } else {
            if (i != 1) {
                return;
            }
            FilePicker filePicker = new FilePicker(this$0, this$0.isNightMode);
            filePicker.setForPickingFolder(false);
            filePicker.setHomeFolder(this$0.getProjectFolder());
            filePicker.show();
            filePicker.setOnSelectedListener(new OnSelectedListener() { // from class: com.venter.hopweb.AppConvertActivity$onCreate$2$1$1
                @Override // com.venter.filepicker.OnSelectedListener
                public void run(AlertDialog dialog, File file) {
                    Intrinsics.checkNotNullParameter(dialog, "dialog");
                    Intrinsics.checkNotNullParameter(file, "file");
                    if (!Utils.isBitmapPicture(file)) {
                        this.this$0.toast(R.string.only_img);
                        return;
                    }
                    String path = file.getPath();
                    Intrinsics.checkNotNullExpressionValue(path, "file.path");
                    if (!StringsKt.startsWith$default(path, this.this$0.getProjectFolder().getPath() + "/", false, 2, (Object) null)) {
                        this.this$0.toast(R.string.only_project_child_file);
                        return;
                    }
                    AppConvertActivity appConvertActivity = this.this$0;
                    String path2 = file.getPath();
                    Intrinsics.checkNotNullExpressionValue(path2, "file.path");
                    appConvertActivity.setSplashPath(StringsKt.replace$default(path2, this.this$0.getProjectFolder().getPath() + "/", "", false, 4, (Object) null));
                    splashView.setImageBitmap(BitmapFactory.decodeFile(new File(this.this$0.getProjectFolder(), this.this$0.getSplashPath()).getPath()));
                    dialog.dismiss();
                }
            });
        }
    }

    private static final void onCreate$lambda$5$runBuild(final TextLayout textLayout, final AppConvertActivity appConvertActivity, final TextLayout textLayout2, final TextLayout textLayout3, final NumLayout numLayout, final FeedSwitcher feedSwitcher, FeedSwitcher feedSwitcher2, ColorLayout colorLayout, FeedSwitcher feedSwitcher3, FeedSwitcher feedSwitcher4, FeedSwitcher feedSwitcher5, FeedSwitcher feedSwitcher6, FeedSwitcher feedSwitcher7, TextLayout textLayout4, final FeedSwitcher feedSwitcher8, NumLayout numLayout2, FeedSwitcher feedSwitcher9, final FeedSwitcher feedSwitcher10, final FeedSwitcher feedSwitcher11, final ChoiceLayout choiceLayout) throws IOException {
        JsonObject jsonObject = new JsonObject();
        jsonObject.addProperty("appName", textLayout.Acet.getText().toString());
        jsonObject.addProperty("appIconPath", appConvertActivity.getAppIconPath());
        jsonObject.addProperty("splashPath", appConvertActivity.getSplashPath());
        jsonObject.addProperty("packageName", textLayout2.Acet.getText().toString());
        jsonObject.addProperty("versionName", textLayout3.Acet.getText().toString());
        jsonObject.addProperty("versionCode", Integer.valueOf(Integer.parseInt(numLayout.Acet.getText().toString())));
        jsonObject.addProperty("isFullscreen", Boolean.valueOf(feedSwitcher.getSwitchCompat().isChecked()));
        jsonObject.addProperty("isHideTitleBar", Boolean.valueOf(feedSwitcher2.getSwitchCompat().isChecked()));
        jsonObject.addProperty("titleBarBackgroundColor", "#" + ((Object) colorLayout.Acet.getText()));
        jsonObject.addProperty("isAllowLongClick", Boolean.valueOf(feedSwitcher3.getSwitchCompat().isChecked()));
        jsonObject.addProperty("isShowLoadingUI", Boolean.valueOf(feedSwitcher4.getSwitchCompat().isChecked()));
        jsonObject.addProperty("isAllowZoom", Boolean.valueOf(feedSwitcher5.getSwitchCompat().isChecked()));
        jsonObject.addProperty("isPCMode", Boolean.valueOf(feedSwitcher6.getSwitchCompat().isChecked()));
        jsonObject.addProperty("isAllowAutoplay", Boolean.valueOf(feedSwitcher7.getSwitchCompat().isChecked()));
        jsonObject.addProperty("homePage", textLayout4.Acet.getText().toString());
        jsonObject.addProperty("withPHPEnv", Boolean.valueOf(feedSwitcher8.getSwitchCompat().isChecked()));
        jsonObject.addProperty("PHPPort", Integer.valueOf(Integer.parseInt(numLayout2.Acet.getText().toString())));
        jsonObject.addProperty("isAllowSwipeRefresh", Boolean.valueOf(feedSwitcher9.getSwitchCompat().isChecked()));
        jsonObject.addProperty("isAllowCamera", Boolean.valueOf(feedSwitcher10.getSwitchCompat().isChecked()));
        jsonObject.addProperty("isAllowMicrophone", Boolean.valueOf(feedSwitcher11.getSwitchCompat().isChecked()));
        jsonObject.addProperty("screenRotationMethod", Integer.valueOf(choiceLayout.Acs.getSelectedItemPosition()));
        Utils.write(jsonObject.toString(), appConvertActivity.getConfigFile());
        Utils.showWaitAndRunInThread(false, appConvertActivity, new Runnable() { // from class: com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() throws Exception {
                AppConvertActivity.onCreate$lambda$5$runBuild$lambda$3(this.f$0, textLayout, textLayout2, numLayout, textLayout3, feedSwitcher8, choiceLayout, feedSwitcher10, feedSwitcher11, feedSwitcher);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$5$runBuild$lambda$3(AppConvertActivity this$0, TextLayout appNameTl, TextLayout packageNameTl, NumLayout versionCodeTl, TextLayout versionNameTl, FeedSwitcher withPHPEnvFeedSwitcher, ChoiceLayout screenRotationSettingsCl, FeedSwitcher isAllowCameraSwitcher, FeedSwitcher isAllowMicrophoneSwitcher, FeedSwitcher fullScreenFeedSwitcher) throws Exception {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(appNameTl, "$appNameTl");
        Intrinsics.checkNotNullParameter(packageNameTl, "$packageNameTl");
        Intrinsics.checkNotNullParameter(versionCodeTl, "$versionCodeTl");
        Intrinsics.checkNotNullParameter(versionNameTl, "$versionNameTl");
        Intrinsics.checkNotNullParameter(withPHPEnvFeedSwitcher, "$withPHPEnvFeedSwitcher");
        Intrinsics.checkNotNullParameter(screenRotationSettingsCl, "$screenRotationSettingsCl");
        Intrinsics.checkNotNullParameter(isAllowCameraSwitcher, "$isAllowCameraSwitcher");
        Intrinsics.checkNotNullParameter(isAllowMicrophoneSwitcher, "$isAllowMicrophoneSwitcher");
        Intrinsics.checkNotNullParameter(fullScreenFeedSwitcher, "$fullScreenFeedSwitcher");
        AppInfModel appInfModel = new AppInfModel();
        appInfModel.setAppIconFile(new File(this$0.getProjectFolder(), this$0.getAppIconPath()));
        appInfModel.setAppName(appNameTl.Acet.getText().toString());
        appInfModel.setPackageName(packageNameTl.Acet.getText().toString());
        appInfModel.setVersionCode(Integer.parseInt(versionCodeTl.Acet.getText().toString()));
        appInfModel.setVersionName(versionNameTl.Acet.getText().toString());
        new Weaver(this$0, appInfModel, this$0.getConfigFile(), this$0.getProjectFolder(), new AppConvertActivity$onCreate$3$runBuild$1$1(this$0), new AppConvertActivity$onCreate$3$runBuild$1$2(this$0), withPHPEnvFeedSwitcher.getSwitchCompat().isChecked(), new File(this$0.getProjectFolder(), this$0.getSplashPath()), screenRotationSettingsCl.Acs.getSelectedItemPosition(), isAllowCameraSwitcher.getSwitchCompat().isChecked(), isAllowMicrophoneSwitcher.getSwitchCompat().isChecked(), fullScreenFeedSwitcher.getSwitchCompat().isChecked()).buildAPK();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$5(final AppConvertActivity this$0, final TextLayout homepageTl, final ColorLayout titleBarBgColorCl, final FeedSwitcher withPHPEnvFeedSwitcher, final TextLayout appNameTl, final TextLayout packageNameTl, final TextLayout versionNameTl, final NumLayout versionCodeTl, final FeedSwitcher fullScreenFeedSwitcher, final FeedSwitcher isHideTitleBarFeedSwitcher, final FeedSwitcher isAllowLongClickFeedSwitcher, final FeedSwitcher isShowLoadingUIFeedSwitcher, final FeedSwitcher isAllowZoomFeedSwitcher, final FeedSwitcher isPCModeFeedSwitcher, final FeedSwitcher isAllowAutoplaySwitcher, final NumLayout phpServerPortNl, final FeedSwitcher isAllowSwipeRefreshSwitcher, final FeedSwitcher isAllowCameraSwitcher, final FeedSwitcher isAllowMicrophoneSwitcher, final ChoiceLayout screenRotationSettingsCl, View view) throws IOException {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(homepageTl, "$homepageTl");
        Intrinsics.checkNotNullParameter(titleBarBgColorCl, "$titleBarBgColorCl");
        Intrinsics.checkNotNullParameter(withPHPEnvFeedSwitcher, "$withPHPEnvFeedSwitcher");
        Intrinsics.checkNotNullParameter(appNameTl, "$appNameTl");
        Intrinsics.checkNotNullParameter(packageNameTl, "$packageNameTl");
        Intrinsics.checkNotNullParameter(versionNameTl, "$versionNameTl");
        Intrinsics.checkNotNullParameter(versionCodeTl, "$versionCodeTl");
        Intrinsics.checkNotNullParameter(fullScreenFeedSwitcher, "$fullScreenFeedSwitcher");
        Intrinsics.checkNotNullParameter(isHideTitleBarFeedSwitcher, "$isHideTitleBarFeedSwitcher");
        Intrinsics.checkNotNullParameter(isAllowLongClickFeedSwitcher, "$isAllowLongClickFeedSwitcher");
        Intrinsics.checkNotNullParameter(isShowLoadingUIFeedSwitcher, "$isShowLoadingUIFeedSwitcher");
        Intrinsics.checkNotNullParameter(isAllowZoomFeedSwitcher, "$isAllowZoomFeedSwitcher");
        Intrinsics.checkNotNullParameter(isPCModeFeedSwitcher, "$isPCModeFeedSwitcher");
        Intrinsics.checkNotNullParameter(isAllowAutoplaySwitcher, "$isAllowAutoplaySwitcher");
        Intrinsics.checkNotNullParameter(phpServerPortNl, "$phpServerPortNl");
        Intrinsics.checkNotNullParameter(isAllowSwipeRefreshSwitcher, "$isAllowSwipeRefreshSwitcher");
        Intrinsics.checkNotNullParameter(isAllowCameraSwitcher, "$isAllowCameraSwitcher");
        Intrinsics.checkNotNullParameter(isAllowMicrophoneSwitcher, "$isAllowMicrophoneSwitcher");
        Intrinsics.checkNotNullParameter(screenRotationSettingsCl, "$screenRotationSettingsCl");
        File file = new File(this$0.getProjectFolder(), homepageTl.Acet.getText().toString());
        if (!file.exists() || file.isDirectory()) {
            new Dl(this$0, R.string.invalid_home_page, R.string.homepage_description, android.R.string.ok);
            return;
        }
        if (titleBarBgColorCl.Acet.getText().toString().length() != 6) {
            new Dl(this$0, R.string.invalid_titlebar_color, R.string.titlebar_bgcolor_description, android.R.string.ok);
        } else {
            if (withPHPEnvFeedSwitcher.getSwitchCompat().isChecked()) {
                Dl dl = new Dl(this$0);
                dl.builder.setTitle(R.string.with_php_env_warn).setMessage(R.string.with_php_env_warn_content).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda0
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) throws IOException {
                        AppConvertActivity.onCreate$lambda$5$lambda$4(appNameTl, this$0, packageNameTl, versionNameTl, versionCodeTl, fullScreenFeedSwitcher, isHideTitleBarFeedSwitcher, titleBarBgColorCl, isAllowLongClickFeedSwitcher, isShowLoadingUIFeedSwitcher, isAllowZoomFeedSwitcher, isPCModeFeedSwitcher, isAllowAutoplaySwitcher, homepageTl, withPHPEnvFeedSwitcher, phpServerPortNl, isAllowSwipeRefreshSwitcher, isAllowCameraSwitcher, isAllowMicrophoneSwitcher, screenRotationSettingsCl, dialogInterface, i);
                    }
                }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
                dl.show();
                return;
            }
            onCreate$lambda$5$runBuild(appNameTl, this$0, packageNameTl, versionNameTl, versionCodeTl, fullScreenFeedSwitcher, isHideTitleBarFeedSwitcher, titleBarBgColorCl, isAllowLongClickFeedSwitcher, isShowLoadingUIFeedSwitcher, isAllowZoomFeedSwitcher, isPCModeFeedSwitcher, isAllowAutoplaySwitcher, homepageTl, withPHPEnvFeedSwitcher, phpServerPortNl, isAllowSwipeRefreshSwitcher, isAllowCameraSwitcher, isAllowMicrophoneSwitcher, screenRotationSettingsCl);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$5$lambda$4(TextLayout appNameTl, AppConvertActivity this$0, TextLayout packageNameTl, TextLayout versionNameTl, NumLayout versionCodeTl, FeedSwitcher fullScreenFeedSwitcher, FeedSwitcher isHideTitleBarFeedSwitcher, ColorLayout titleBarBgColorCl, FeedSwitcher isAllowLongClickFeedSwitcher, FeedSwitcher isShowLoadingUIFeedSwitcher, FeedSwitcher isAllowZoomFeedSwitcher, FeedSwitcher isPCModeFeedSwitcher, FeedSwitcher isAllowAutoplaySwitcher, TextLayout homepageTl, FeedSwitcher withPHPEnvFeedSwitcher, NumLayout phpServerPortNl, FeedSwitcher isAllowSwipeRefreshSwitcher, FeedSwitcher isAllowCameraSwitcher, FeedSwitcher isAllowMicrophoneSwitcher, ChoiceLayout screenRotationSettingsCl, DialogInterface dialogInterface, int i) throws IOException {
        Intrinsics.checkNotNullParameter(appNameTl, "$appNameTl");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(packageNameTl, "$packageNameTl");
        Intrinsics.checkNotNullParameter(versionNameTl, "$versionNameTl");
        Intrinsics.checkNotNullParameter(versionCodeTl, "$versionCodeTl");
        Intrinsics.checkNotNullParameter(fullScreenFeedSwitcher, "$fullScreenFeedSwitcher");
        Intrinsics.checkNotNullParameter(isHideTitleBarFeedSwitcher, "$isHideTitleBarFeedSwitcher");
        Intrinsics.checkNotNullParameter(titleBarBgColorCl, "$titleBarBgColorCl");
        Intrinsics.checkNotNullParameter(isAllowLongClickFeedSwitcher, "$isAllowLongClickFeedSwitcher");
        Intrinsics.checkNotNullParameter(isShowLoadingUIFeedSwitcher, "$isShowLoadingUIFeedSwitcher");
        Intrinsics.checkNotNullParameter(isAllowZoomFeedSwitcher, "$isAllowZoomFeedSwitcher");
        Intrinsics.checkNotNullParameter(isPCModeFeedSwitcher, "$isPCModeFeedSwitcher");
        Intrinsics.checkNotNullParameter(isAllowAutoplaySwitcher, "$isAllowAutoplaySwitcher");
        Intrinsics.checkNotNullParameter(homepageTl, "$homepageTl");
        Intrinsics.checkNotNullParameter(withPHPEnvFeedSwitcher, "$withPHPEnvFeedSwitcher");
        Intrinsics.checkNotNullParameter(phpServerPortNl, "$phpServerPortNl");
        Intrinsics.checkNotNullParameter(isAllowSwipeRefreshSwitcher, "$isAllowSwipeRefreshSwitcher");
        Intrinsics.checkNotNullParameter(isAllowCameraSwitcher, "$isAllowCameraSwitcher");
        Intrinsics.checkNotNullParameter(isAllowMicrophoneSwitcher, "$isAllowMicrophoneSwitcher");
        Intrinsics.checkNotNullParameter(screenRotationSettingsCl, "$screenRotationSettingsCl");
        onCreate$lambda$5$runBuild(appNameTl, this$0, packageNameTl, versionNameTl, versionCodeTl, fullScreenFeedSwitcher, isHideTitleBarFeedSwitcher, titleBarBgColorCl, isAllowLongClickFeedSwitcher, isShowLoadingUIFeedSwitcher, isAllowZoomFeedSwitcher, isPCModeFeedSwitcher, isAllowAutoplaySwitcher, homepageTl, withPHPEnvFeedSwitcher, phpServerPortNl, isAllowSwipeRefreshSwitcher, isAllowCameraSwitcher, isAllowMicrophoneSwitcher, screenRotationSettingsCl);
    }
}
