package com.venter.hopweb;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.os.Build;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.internal.view.SupportMenu;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.StaggeredGridLayoutManager;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.google.gson.JsonPrimitive;
import com.umeng.commonsdk.UMConfigure;
import com.venter.filepicker.FilePicker;
import com.venter.filepicker.OnSelectedListener;
import com.venter.hopweb.databinding.MainBinding;
import com.venter.hopweb.ideasky.IdeaSkyFragment;
import com.venter.hopweb.ideasky.IdeaSkyOOBEFragment;
import com.venter.hopweb.u.ProjectHelper;
import com.venter.hopweb.u.Settings;
import com.venter.hopweb.u.TipsManager;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.TemplateButton;
import com.venter.hopweb.w.base.ObjectLayout;
import com.venter.hopweb.w.base.TextLayout;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicReference;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;
import okhttp3.HttpUrl;
import org.apache.commons.lang3.StringUtils;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\t\u001a\u00020\nH\u0002J\u0012\u0010\u000b\u001a\u00020\n2\b\u0010\f\u001a\u0004\u0018\u00010\rH\u0014J\b\u0010\u000e\u001a\u00020\nH\u0014J\u0010\u0010\u000f\u001a\u00020\n2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\b\u0010\u0012\u001a\u00020\nH\u0002R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\b¨\u0006\u0013"}, d2 = {"Lcom/venter/hopweb/MainActivity;", "Lcom/venter/hopweb/BaseActivity;", "()V", "binding", "Lcom/venter/hopweb/databinding/MainBinding;", "getBinding", "()Lcom/venter/hopweb/databinding/MainBinding;", "setBinding", "(Lcom/venter/hopweb/databinding/MainBinding;)V", "addProj", "", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onResume", "onWindowFocusChanged", "hasFocus", "", "reloadProjects", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class MainActivity extends BaseActivity {
    public MainBinding binding;

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        reloadProjects();
    }

    public final MainBinding getBinding() {
        MainBinding mainBinding = this.binding;
        if (mainBinding != null) {
            return mainBinding;
        }
        Intrinsics.throwUninitializedPropertyAccessException("binding");
        return null;
    }

    public final void setBinding(MainBinding mainBinding) {
        Intrinsics.checkNotNullParameter(mainBinding, "<set-?>");
        this.binding = mainBinding;
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        String str;
        super.onCreate(savedInstanceState);
        if (Vers.isForPlay) {
            str = "Google Play";
        } else {
            str = Vers.isGlobal ? "Galaxy Store" : "ChinaMainland";
        }
        MainActivity mainActivity = this;
        UMConfigure.init(mainActivity, "63c196ffba6a5259c4eaa7e0", str, 1, "");
        MainBinding mainBindingInflate = MainBinding.inflate(getLayoutInflater());
        Intrinsics.checkNotNullExpressionValue(mainBindingInflate, "inflate(layoutInflater)");
        setBinding(mainBindingInflate);
        setContentView(getBinding().getRoot());
        getBinding().topBar.setPadding(Utils.dp2px(mainActivity, 10.0f), this.statusBarHeight + Utils.dp2px(mainActivity, 10.0f), Utils.dp2px(mainActivity, 10.0f), Utils.dp2px(mainActivity, 10.0f));
        getBinding().ideaskyFragmentContainerView.setPadding(0, this.statusBarHeight, 0, 0);
        UpdateManager.checkForDialog(false, this);
        getBinding().addCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws IOException {
                MainActivity.onCreate$lambda$0(this.f$0, view);
            }
        });
        getBinding().gitCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.onCreate$lambda$9(this.f$0, view);
            }
        });
        getBinding().settingButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.onCreate$lambda$10(this.f$0, view);
            }
        });
        getBinding().aboutButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.onCreate$lambda$11(this.f$0, view);
            }
        });
        getBinding().accountButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.onCreate$lambda$12(this.f$0, view);
            }
        });
        getBinding().accountButton.setVisibility(8);
        final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
        getBinding().homeBottomSwitcher.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.onCreate$lambda$14(booleanRef, this, view);
            }
        });
        getBinding().ideaskyBottomSwitcher.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.onCreate$lambda$16(booleanRef, this, view);
            }
        });
        getBinding().homeBottomSwitcher.active();
        TipsManager.updateLocalVersion(mainActivity);
        if (savedInstanceState == null) {
            if (TipsManager.has("ideasky_oobe", mainActivity)) {
                FragmentManager supportFragmentManager = getSupportFragmentManager();
                Intrinsics.checkNotNullExpressionValue(supportFragmentManager, "supportFragmentManager");
                FragmentTransaction fragmentTransactionBeginTransaction = supportFragmentManager.beginTransaction();
                Intrinsics.checkNotNullExpressionValue(fragmentTransactionBeginTransaction, "beginTransaction()");
                fragmentTransactionBeginTransaction.setReorderingAllowed(true);
                Intrinsics.checkNotNullExpressionValue(fragmentTransactionBeginTransaction.add(R.id.ideasky_fragment_container_view, IdeaSkyFragment.class, null, "IdeaSkyFragment"), "add(containerViewId, F::class.java, args, tag)");
                fragmentTransactionBeginTransaction.commit();
            } else {
                FragmentManager supportFragmentManager2 = getSupportFragmentManager();
                Intrinsics.checkNotNullExpressionValue(supportFragmentManager2, "supportFragmentManager");
                FragmentTransaction fragmentTransactionBeginTransaction2 = supportFragmentManager2.beginTransaction();
                Intrinsics.checkNotNullExpressionValue(fragmentTransactionBeginTransaction2, "beginTransaction()");
                fragmentTransactionBeginTransaction2.setReorderingAllowed(true);
                Intrinsics.checkNotNullExpressionValue(fragmentTransactionBeginTransaction2.add(R.id.ideasky_fragment_container_view, IdeaSkyOOBEFragment.class, null, "IdeaSkyOOBEFragment"), "add(containerViewId, F::class.java, args, tag)");
                fragmentTransactionBeginTransaction2.commit();
            }
        }
        getBinding().moreProjectsButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.onCreate$lambda$19(this.f$0, view);
            }
        });
        String[] abisArr = Build.SUPPORTED_ABIS;
        Intrinsics.checkNotNullExpressionValue(abisArr, "abisArr");
        for (String str2 : abisArr) {
            if (str2.equals("arm64-v8a")) {
                Vers.isArm64 = true;
                Vers.isArm = true;
                break;
            } else if (str2.equals("x86") || str2.equals("x86_64")) {
                Vers.isArm64 = false;
                Vers.isArm = false;
                break;
            } else {
                if (str2.equals("armeabi-v7a") || str2.equals("armeabi")) {
                    Vers.isArm = true;
                }
            }
        }
        Settings.i.autoStartPHP = Vers.isArm64;
        if (TipsManager.has("abi_warning", mainActivity) || Vers.isArm64) {
            return;
        }
        startActivity(new Intent(mainActivity, (Class<?>) ABIWarningActivity.class));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$0(MainActivity this$0, View view) throws IOException {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.addProj();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v3, types: [T, com.venter.hopweb.GitHouse$CreditModel] */
    /* JADX WARN: Type inference failed for: r4v7, types: [T, com.venter.hopweb.MainActivity$onCreate$2$1] */
    public static final void onCreate$lambda$9(final MainActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (Build.VERSION.SDK_INT < 26) {
            new GitHouse(this$0).showAndroidLowVersionDialog();
            return;
        }
        MainActivity mainActivity = this$0;
        ScrollView scrollView = new ScrollView(mainActivity);
        scrollView.setFillViewport(true);
        RelativeLayout relativeLayout = new RelativeLayout(mainActivity);
        scrollView.addView(relativeLayout);
        LinearLayout linearLayout = new LinearLayout(mainActivity);
        LinearLayout linearLayout2 = linearLayout;
        relativeLayout.addView(linearLayout2);
        linearLayout.setOrientation(1);
        linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        Utils.setPaddings(linearLayout2, Utils.dp2px(mainActivity, 10.0f));
        final GitHouse gitHouse = new GitHouse(mainActivity);
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        objectRef.element = gitHouse.readCredentialsProvider();
        if (objectRef.element == 0) {
            objectRef.element = new GitHouse.CreditModel() { // from class: com.venter.hopweb.MainActivity$onCreate$2$1
                private String username = "";
                private String password = "";

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public String getUsername() {
                    return this.username;
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public void setUsername(String str) {
                    Intrinsics.checkNotNullParameter(str, "<set-?>");
                    this.username = str;
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public String getPassword() {
                    return this.password;
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public void setPassword(String str) {
                    Intrinsics.checkNotNullParameter(str, "<set-?>");
                    this.password = str;
                }
            };
        }
        GitHouse.LinkGitHubButton linkGitHubButton = new GitHouse.LinkGitHubButton(mainActivity);
        GitHouse.LinkGitHubButton linkGitHubButton2 = linkGitHubButton;
        linearLayout.addView(linkGitHubButton2);
        Utils.setMargins(linkGitHubButton2, Utils.dp2px(mainActivity, 10.0f));
        final TextLayout textLayout = new TextLayout(mainActivity);
        textLayout.build(-1, null, R.string.username, Integer.valueOf(R.string.optional));
        linearLayout.addView(textLayout);
        final TextLayout textLayout2 = new TextLayout(mainActivity);
        textLayout2.build(-1, null, R.string.password, Integer.valueOf(R.string.optional));
        linearLayout.addView(textLayout2);
        final TextLayout textLayout3 = new TextLayout(mainActivity);
        textLayout3.build(-1, null, R.string.remote_uri, null);
        linearLayout.addView(textLayout3);
        final TextLayout textLayout4 = new TextLayout(mainActivity);
        textLayout4.build(-1, this$0.getString(R.string.branch), R.string.default_is_main_branch, Integer.valueOf(R.string.optional));
        linearLayout.addView(textLayout4);
        final TextLayout textLayout5 = new TextLayout(mainActivity);
        textLayout5.build(-1, null, R.string.local_name, null);
        linearLayout.addView(textLayout5);
        textLayout.Acet.setText(((GitHouse.CreditModel) objectRef.element).getUsername());
        textLayout2.Acet.setText(((GitHouse.CreditModel) objectRef.element).getPassword());
        textLayout3.Acet.addTextChangedListener(new TextWatcher() { // from class: com.venter.hopweb.MainActivity$onCreate$2$2
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable s) {
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence s, int start, int count, int after) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence s, int start, int before, int count) {
                if (s == null || !StringsKt.endsWith$default(s, (CharSequence) ".git", false, 2, (Object) null) || StringsKt.lastIndexOf$default(s, "/", 0, false, 6, (Object) null) == -1) {
                    return;
                }
                List listSplit$default = StringsKt.split$default(s, new String[]{"/"}, false, 0, 6, (Object) null);
                String str = (String) listSplit$default.get(listSplit$default.size() - 1);
                String strSubstring = str.substring(0, str.length() - 4);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
                textLayout5.Acet.setText(strSubstring);
            }
        });
        Dl dl = new Dl(mainActivity);
        dl.builder.setTitle(R.string.clone_git_repo).setView(scrollView).setPositiveButton(R.string.clone, (DialogInterface.OnClickListener) null);
        final AlertDialog alertDialogShow = dl.show();
        linkGitHubButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                MainActivity.onCreate$lambda$9$lambda$2(alertDialogShow, this$0, view2);
            }
        });
        alertDialogShow.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda34
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                MainActivity.onCreate$lambda$9$lambda$8(textLayout3, textLayout5, this$0, textLayout, textLayout2, objectRef, gitHouse, textLayout4, alertDialogShow, view2);
            }
        });
        alertDialogShow.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$9$lambda$2(AlertDialog alertDialog, final MainActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        alertDialog.dismiss();
        new GitHouse(this$0).showLinkToGitHubDialog(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda33
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.onCreate$lambda$9$lambda$2$lambda$1(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$9$lambda$2$lambda$1(MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.getBinding().gitCardView.performClick();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v13, types: [T, com.venter.hopweb.MainActivity$onCreate$2$4$1] */
    public static final void onCreate$lambda$9$lambda$8(final TextLayout uriTl, TextLayout nameTl, final MainActivity this$0, final TextLayout usernameTl, final TextLayout passwordTl, final Ref.ObjectRef creditModel, final GitHouse gitHouse, final TextLayout branchTl, final AlertDialog alertDialog, View view) {
        Intrinsics.checkNotNullParameter(uriTl, "$uriTl");
        Intrinsics.checkNotNullParameter(nameTl, "$nameTl");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(usernameTl, "$usernameTl");
        Intrinsics.checkNotNullParameter(passwordTl, "$passwordTl");
        Intrinsics.checkNotNullParameter(creditModel, "$creditModel");
        Intrinsics.checkNotNullParameter(gitHouse, "$gitHouse");
        Intrinsics.checkNotNullParameter(branchTl, "$branchTl");
        if (uriTl.getText("$") == null || nameTl.getText("$") == null) {
            this$0.toast(R.string.add_table_err);
            return;
        }
        final File file = new File(Vers.getProjectsFolder(), nameTl.getText("$"));
        if (usernameTl.getText("$") == null || passwordTl.getText("$") == null) {
            creditModel.element = null;
        } else {
            creditModel.element = new GitHouse.CreditModel(usernameTl, passwordTl) { // from class: com.venter.hopweb.MainActivity$onCreate$2$4$1
                private String password;
                private String username;

                {
                    this.username = usernameTl.getText("$");
                    this.password = passwordTl.getText("$");
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public String getUsername() {
                    return this.username;
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public void setUsername(String str) {
                    this.username = str;
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public String getPassword() {
                    return this.password;
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public void setPassword(String str) {
                    this.password = str;
                }
            };
        }
        if (file.exists()) {
            this$0.toast(R.string.has_same_file);
            return;
        }
        if (creditModel.element != 0) {
            T t = creditModel.element;
            Intrinsics.checkNotNull(t);
            gitHouse.saveCredentialsProvider((GitHouse.CreditModel) t);
        }
        file.mkdirs();
        this$0.reloadProjects();
        Utils.showWaitAndRunInThread(true, this$0, new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda49
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.onCreate$lambda$9$lambda$8$lambda$7(this.f$0, gitHouse, creditModel, uriTl, branchTl, file, alertDialog);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final void onCreate$lambda$9$lambda$8$lambda$7(final MainActivity this$0, GitHouse gitHouse, Ref.ObjectRef creditModel, TextLayout uriTl, TextLayout branchTl, File localFolder, final AlertDialog alertDialog) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(gitHouse, "$gitHouse");
        Intrinsics.checkNotNullParameter(creditModel, "$creditModel");
        Intrinsics.checkNotNullParameter(uriTl, "$uriTl");
        Intrinsics.checkNotNullParameter(branchTl, "$branchTl");
        Intrinsics.checkNotNullParameter(localFolder, "$localFolder");
        try {
            this$0.taskNum++;
            GitHouse.CreditModel creditModel2 = (GitHouse.CreditModel) creditModel.element;
            String text = uriTl.getText("$");
            Intrinsics.checkNotNullExpressionValue(text, "uriTl.getText(\"$\")");
            gitHouse.clone(creditModel2, text, branchTl.getText("$"), localFolder);
            this$0.runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda36
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.onCreate$lambda$9$lambda$8$lambda$7$lambda$4(this.f$0, alertDialog);
                }
            });
        } catch (Exception e) {
            this$0.taskNum++;
            Utils.delete(localFolder.getPath());
            this$0.runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda37
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.onCreate$lambda$9$lambda$8$lambda$7$lambda$6(this.f$0, e);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$9$lambda$8$lambda$7$lambda$4(final MainActivity this$0, final AlertDialog alertDialog) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda22
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.onCreate$lambda$9$lambda$8$lambda$7$lambda$4$lambda$3(this.f$0, alertDialog);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$9$lambda$8$lambda$7$lambda$4$lambda$3(MainActivity this$0, AlertDialog alertDialog) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.toast(R.string.finished);
        alertDialog.dismiss();
        this$0.reloadProjects();
        Utils.finishWaiting();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$9$lambda$8$lambda$7$lambda$6(final MainActivity this$0, final Exception e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda28
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.onCreate$lambda$9$lambda$8$lambda$7$lambda$6$lambda$5(this.f$0, e);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$9$lambda$8$lambda$7$lambda$6$lambda$5(MainActivity this$0, Exception e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        Dl dl = new Dl(this$0);
        dl.builder.setTitle(R.string.error).setMessage(e.getMessage()).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        dl.show();
        Utils.finishWaiting();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$10(MainActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.startActivity(new Intent(this$0, (Class<?>) SettingActivity.class));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$11(MainActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.startActivity(new Intent(this$0, (Class<?>) AboutActivity.class));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$12(MainActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.startActivity(new Intent(this$0, (Class<?>) ClubClientActivity.class));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$14(final Ref.BooleanRef isPageChangingAnimationShowing, final MainActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(isPageChangingAnimationShowing, "$isPageChangingAnimationShowing");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (isPageChangingAnimationShowing.element) {
            return;
        }
        isPageChangingAnimationShowing.element = true;
        this$0.getBinding().ideaskyBottomSwitcher.inactive();
        this$0.getBinding().ideaskyBottomSwitcher.setIsClickable(false);
        this$0.getBinding().homeBottomSwitcher.active();
        this$0.getBinding().homeLayout.setVisibility(0);
        this$0.getBinding().ideaskyFragmentContainerView.setVisibility(8);
        Utils.setAlphaAnimation(this$0.getBinding().homeLayout, false, 500, new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda55
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.onCreate$lambda$14$lambda$13(isPageChangingAnimationShowing, this$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$14$lambda$13(Ref.BooleanRef isPageChangingAnimationShowing, MainActivity this$0) {
        Intrinsics.checkNotNullParameter(isPageChangingAnimationShowing, "$isPageChangingAnimationShowing");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        isPageChangingAnimationShowing.element = false;
        this$0.getBinding().ideaskyBottomSwitcher.setIsClickable(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$16(final Ref.BooleanRef isPageChangingAnimationShowing, final MainActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(isPageChangingAnimationShowing, "$isPageChangingAnimationShowing");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (isPageChangingAnimationShowing.element) {
            return;
        }
        isPageChangingAnimationShowing.element = true;
        this$0.getBinding().homeBottomSwitcher.inactive();
        this$0.getBinding().homeBottomSwitcher.setIsClickable(false);
        this$0.getBinding().ideaskyBottomSwitcher.active();
        this$0.getBinding().homeLayout.setVisibility(8);
        this$0.getBinding().ideaskyFragmentContainerView.setVisibility(0);
        Utils.setAlphaAnimation(this$0.getBinding().ideaskyFragmentContainerView, false, 500, new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.onCreate$lambda$16$lambda$15(isPageChangingAnimationShowing, this$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$16$lambda$15(Ref.BooleanRef isPageChangingAnimationShowing, MainActivity this$0) {
        Intrinsics.checkNotNullParameter(isPageChangingAnimationShowing, "$isPageChangingAnimationShowing");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        isPageChangingAnimationShowing.element = false;
        this$0.getBinding().homeBottomSwitcher.setIsClickable(true);
        if (Intrinsics.areEqual(((BaseFragment) this$0.getBinding().ideaskyFragmentContainerView.getFragment()).getTag(), "IdeaSkyFragment")) {
            Fragment fragmentFindFragmentByTag = this$0.getSupportFragmentManager().findFragmentByTag("IdeaSkyFragment");
            Intrinsics.checkNotNull(fragmentFindFragmentByTag, "null cannot be cast to non-null type com.venter.hopweb.ideasky.IdeaSkyFragment");
            ((IdeaSkyFragment) fragmentFindFragmentByTag).reLoad();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$19(MainActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.startActivity(new Intent(this$0, (Class<?>) ProjectListActivity.class));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void reloadProjects() {
        StaggeredGridLayoutManager staggeredGridLayoutManager;
        try {
            Utils.copyDataToSD(this, "doc_icon.png", Vers.i.getHWFavicon(this).getPath());
        } catch (IOException unused) {
        }
        getBinding().itemCup.setVisibility(4);
        MainActivity mainActivity = this;
        if (Utils.isHaveAuthorities(mainActivity)) {
            if (!Vers.getProjectsFolder().exists()) {
                Vers.getProjectsFolder().mkdirs();
            }
            try {
                new File(Vers.getVenterFolder(), ".nomedia").createNewFile();
            } catch (IOException unused2) {
            }
            String[] list = Vers.getProjectsFolder().list();
            int length = list != null ? list.length : 0;
            if (length > 8) {
                getBinding().moreProjectsLayout.setVisibility(0);
            } else {
                getBinding().moreProjectsLayout.setVisibility(8);
            }
            if (length == 0) {
                getBinding().noItemTextView.setVisibility(0);
                getBinding().projectRecycleView.setVisibility(8);
            } else {
                ProjectAdapter.DataBean[] recentDataArray = ProjectHelper.INSTANCE.getRecentDataArray(mainActivity);
                getBinding().noItemTextView.setVisibility(8);
                getBinding().projectRecycleView.setVisibility(0);
                getBinding().projectRecycleView.setHasFixedSize(true);
                RecyclerView recyclerView = getBinding().projectRecycleView;
                if (getResources().getConfiguration().orientation == 1) {
                    staggeredGridLayoutManager = new StaggeredGridLayoutManager(2, 0);
                } else {
                    staggeredGridLayoutManager = new StaggeredGridLayoutManager(1, 1);
                }
                recyclerView.setLayoutManager(staggeredGridLayoutManager);
                getBinding().projectRecycleView.setAdapter(new ProjectAdapter(recentDataArray, new ProjectAdapter.OnItemClickListener() { // from class: com.venter.hopweb.MainActivity.reloadProjects.1
                    @Override // com.venter.hopweb.ProjectAdapter.OnItemClickListener
                    public void onClick(File file) {
                        Intrinsics.checkNotNullParameter(file, "file");
                        Intent intent = new Intent(MainActivity.this, (Class<?>) EditorActivity.class);
                        intent.putExtra("projectPath", file.getPath());
                        MainActivity.this.startActivity(intent);
                    }
                }, new AnonymousClass2(), 0, 8, null));
            }
        } else {
            startActivity(new Intent(mainActivity, (Class<?>) PermissionActivity.class));
        }
        Utils.setAlphaAnimation(getBinding().itemCup, false, 1000, new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda43
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.reloadProjects$lambda$20(this.f$0);
            }
        });
        if (!TipsManager.has("recover_past_projects", mainActivity) && !Vers.isGlobal) {
            final File file = new File(Vers.getVenterFolder(), "EasyWeb/Projects");
            if (file.exists() && file.isDirectory() && file.listFiles() != null) {
                getBinding().recoveryCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda45
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MainActivity.reloadProjects$lambda$26(this.f$0, file, view);
                    }
                });
                getBinding().recoveryCardView.setVisibility(0);
                return;
            }
            return;
        }
        getBinding().recoveryCardView.setVisibility(8);
    }

    /* JADX INFO: renamed from: com.venter.hopweb.MainActivity$reloadProjects$2, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016¨\u0006\u0006"}, d2 = {"com/venter/hopweb/MainActivity$reloadProjects$2", "Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;", "onClick", "", "file", "Ljava/io/File;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class AnonymousClass2 implements ProjectAdapter.OnItemClickListener {
        AnonymousClass2() {
        }

        @Override // com.venter.hopweb.ProjectAdapter.OnItemClickListener
        public void onClick(final File file) {
            Intrinsics.checkNotNullParameter(file, "file");
            String string = MainActivity.this.getString(R.string.rename_project);
            Intrinsics.checkNotNullExpressionValue(string, "getString(R.string.rename_project)");
            String string2 = MainActivity.this.getString(R.string.pack_proj);
            Intrinsics.checkNotNullExpressionValue(string2, "this@MainActivity.getString(R.string.pack_proj)");
            String string3 = MainActivity.this.getString(R.string.del_proj);
            Intrinsics.checkNotNullExpressionValue(string3, "this@MainActivity.getString(R.string.del_proj)");
            String[] strArr = {string, string2, string3};
            Dl dl = new Dl(MainActivity.this);
            dl.builder.setTitle(file.getName());
            final MainActivity mainActivity = MainActivity.this;
            dl.builder.setItems(strArr, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.MainActivity$reloadProjects$2$$ExternalSyntheticLambda0
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    MainActivity.AnonymousClass2.onClick$lambda$4(mainActivity, file, dialogInterface, i);
                }
            });
            dl.show();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onClick$lambda$4$lambda$2(final EditText editText, final MainActivity this$0, AlertDialog alertDialog, final File file, View view) {
            Intrinsics.checkNotNullParameter(editText, "$editText");
            Intrinsics.checkNotNullParameter(this$0, "this$0");
            Intrinsics.checkNotNullParameter(file, "$file");
            if (Intrinsics.areEqual(StringsKt.trim((CharSequence) editText.getText().toString()).toString(), "") || StringsKt.contains$default((CharSequence) editText.getText().toString(), (CharSequence) "/", false, 2, (Object) null) || new File(Vers.getProjectsFolder(), editText.getText().toString()).exists()) {
                Utils.toast(this$0, R.string.same_file_or_invalid_filename);
            } else {
                alertDialog.dismiss();
                Utils.showWaitAndRunInThread(false, this$0, new Runnable() { // from class: com.venter.hopweb.MainActivity$reloadProjects$2$$ExternalSyntheticLambda4
                    @Override // java.lang.Runnable
                    public final void run() {
                        MainActivity.AnonymousClass2.onClick$lambda$4$lambda$2$lambda$1(this$0, file, editText);
                    }
                });
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onClick$lambda$4$lambda$2$lambda$1(final MainActivity this$0, File file, EditText editText) {
            Intrinsics.checkNotNullParameter(this$0, "this$0");
            Intrinsics.checkNotNullParameter(file, "$file");
            Intrinsics.checkNotNullParameter(editText, "$editText");
            String name = file.getName();
            Intrinsics.checkNotNullExpressionValue(name, "file.name");
            ProjectHelper.INSTANCE.renameProject(this$0, name, StringsKt.trim((CharSequence) editText.getText().toString()).toString());
            this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$reloadProjects$2$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.AnonymousClass2.onClick$lambda$4$lambda$2$lambda$1$lambda$0(this$0);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onClick$lambda$4$lambda$2$lambda$1$lambda$0(MainActivity this$0) {
            Intrinsics.checkNotNullParameter(this$0, "this$0");
            Utils.finishWaiting();
            this$0.reloadProjects();
            Utils.toast(this$0, R.string.done);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onClick$lambda$4(final MainActivity this$0, final File file, DialogInterface dialogInterface, int i) {
            Intrinsics.checkNotNullParameter(this$0, "this$0");
            Intrinsics.checkNotNullParameter(file, "$file");
            if (i == 0) {
                MainActivity mainActivity = this$0;
                final EditText editText = new EditText(mainActivity);
                editText.setText(file.getName());
                Dl dl = new Dl(mainActivity);
                dl.builder.setTitle(R.string.rename_project).setView(editText).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
                final AlertDialog alertDialogShow = dl.show();
                alertDialogShow.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$reloadProjects$2$$ExternalSyntheticLambda1
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MainActivity.AnonymousClass2.onClick$lambda$4$lambda$2(editText, this$0, alertDialogShow, file, view);
                    }
                });
                return;
            }
            if (i == 1) {
                Utils.exportProjToZip(this$0, file.getName(), file, new OnSelectedListener() { // from class: com.venter.hopweb.MainActivity$reloadProjects$2$onClick$1$2
                    @Override // com.venter.filepicker.OnSelectedListener
                    public void run(AlertDialog dialog, File file2) {
                        Intrinsics.checkNotNullParameter(dialog, "dialog");
                        Intrinsics.checkNotNullParameter(file2, "file");
                    }
                });
                return;
            }
            if (i != 2) {
                return;
            }
            Dl dl2 = new Dl(this$0);
            dl2.builder.setTitle(R.string.del_proj_title).setPositiveButton(R.string.delete, (DialogInterface.OnClickListener) null);
            final AlertDialog alertDialogShow2 = dl2.show();
            Button button = alertDialogShow2.getButton(-1);
            button.setTextColor(SupportMenu.CATEGORY_MASK);
            button.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$reloadProjects$2$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MainActivity.AnonymousClass2.onClick$lambda$4$lambda$3(alertDialogShow2, this$0, file, view);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onClick$lambda$4$lambda$3(AlertDialog alertDialog, MainActivity this$0, File file, View view) {
            Intrinsics.checkNotNullParameter(this$0, "this$0");
            Intrinsics.checkNotNullParameter(file, "$file");
            alertDialog.dismiss();
            Utils.showWaitAndRunInThread(false, this$0, new MainActivity$reloadProjects$2$onClick$1$3$1(file, this$0));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reloadProjects$lambda$20(MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.getBinding().itemCup.setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reloadProjects$lambda$26(final MainActivity this$0, final File oldProjectsFolder, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(oldProjectsFolder, "$oldProjectsFolder");
        Dl dl = new Dl(this$0);
        dl.builder.setTitle(R.string.recovery_old_version_proj).setMessage(R.string.recovery_proj_description).setPositiveButton(R.string.restore, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda38
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.reloadProjects$lambda$26$lambda$24(this.f$0, oldProjectsFolder, dialogInterface, i);
            }
        }).setNeutralButton(R.string.do_not_reminder_again, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda39
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.reloadProjects$lambda$26$lambda$25(this.f$0, dialogInterface, i);
            }
        });
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reloadProjects$lambda$26$lambda$24(final MainActivity this$0, final File oldProjectsFolder, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(oldProjectsFolder, "$oldProjectsFolder");
        Utils.showWaitAndRunInThread(false, this$0, new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() throws Exception {
                MainActivity.reloadProjects$lambda$26$lambda$24$lambda$23(oldProjectsFolder, this$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reloadProjects$lambda$26$lambda$24$lambda$23(File oldProjectsFolder, final MainActivity this$0) throws Exception {
        JsonArray jsonArray;
        Intrinsics.checkNotNullParameter(oldProjectsFolder, "$oldProjectsFolder");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Vers.getProjectsFolder().mkdirs();
        ArrayList arrayList = new ArrayList();
        File[] fileArrListFiles = Vers.getProjectsFolder().listFiles();
        if (fileArrListFiles != null) {
            for (File file : fileArrListFiles) {
                if (file.isDirectory()) {
                    File[] fileArrListFiles2 = file.listFiles();
                    Intrinsics.checkNotNull(fileArrListFiles2);
                    if (!(fileArrListFiles2.length == 0)) {
                        arrayList.add(file.getName());
                    }
                }
            }
        }
        File[] fileArrListFiles3 = oldProjectsFolder.listFiles();
        Intrinsics.checkNotNull(fileArrListFiles3);
        final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
        for (File file2 : fileArrListFiles3) {
            if (file2.isDirectory()) {
                File[] fileArrListFiles4 = file2.listFiles();
                Intrinsics.checkNotNull(fileArrListFiles4);
                if (!(fileArrListFiles4.length == 0)) {
                    if (arrayList.contains(file2.getName())) {
                        booleanRef.element = true;
                    } else {
                        Utils.delete(new File(Vers.getProjectsFolder(), file2.getName()).getPath());
                        Utils.copyDir(file2.getPath() + "/", new File(Vers.getProjectsFolder(), file2.getName()).getPath() + "/");
                    }
                }
            }
        }
        File file3 = new File(this$0.getFilesDir(), "bookmark.json");
        try {
            JsonElement reader = JsonParser.parseReader(new FileReader(file3));
            Intrinsics.checkNotNull(reader, "null cannot be cast to non-null type com.google.gson.JsonArray");
            jsonArray = (JsonArray) reader;
        } catch (Exception unused) {
            jsonArray = new JsonArray();
        }
        if (jsonArray.size() == 0) {
            file3.createNewFile();
            Utils.write(HttpUrl.PATH_SEGMENT_ENCODE_SET_URI, file3);
        } else {
            int size = jsonArray.size();
            for (int i = 0; i < size; i++) {
                if (jsonArray.get(i).getAsString().equals(oldProjectsFolder.getPath())) {
                    jsonArray.remove(i);
                    break;
                }
            }
        }
        if (!jsonArray.contains(new JsonPrimitive(Vers.getProjectsFolder().getPath()))) {
            jsonArray.add(Vers.getProjectsFolder().getPath());
        }
        Utils.write(jsonArray.toString(), file3);
        TipsManager.create("recover_past_projects", this$0);
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.reloadProjects$lambda$26$lambda$24$lambda$23$lambda$22(this.f$0, booleanRef);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reloadProjects$lambda$26$lambda$24$lambda$23$lambda$22(MainActivity this$0, Ref.BooleanRef isHaveSameNameFolders) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(isHaveSameNameFolders, "$isHaveSameNameFolders");
        Utils.finishWaiting();
        this$0.reloadProjects();
        if (isHaveSameNameFolders.element) {
            Dl dl = new Dl(this$0);
            dl.builder.setTitle(R.string.conflict_projects_hint).setMessage(R.string.cannot_recovery_proj_description).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
            dl.show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reloadProjects$lambda$26$lambda$25(MainActivity this$0, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        TipsManager.create("recover_past_projects", this$0);
        this$0.getBinding().recoveryCardView.setVisibility(8);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v2, types: [T, java.io.File] */
    private final void addProj() throws IOException {
        final AtomicReference atomicReference = new AtomicReference("");
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        MainActivity mainActivity = this;
        objectRef.element = Vers.i.getHWFavicon(mainActivity);
        ScrollView scrollView = new ScrollView(mainActivity);
        scrollView.setFillViewport(true);
        RelativeLayout relativeLayout = new RelativeLayout(mainActivity);
        relativeLayout.setLayoutParams(new FrameLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout = new LinearLayout(mainActivity);
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-2, -2, 1.0f));
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        scrollView.addView(relativeLayout);
        relativeLayout.addView(linearLayout);
        final ImageView imageView = new ImageView(mainActivity);
        imageView.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(mainActivity, 50.0f), Utils.dp2px(mainActivity, 50.0f)));
        imageView.setPadding(Utils.dp2px(mainActivity, 10.0f), Utils.dp2px(mainActivity, 10.0f), Utils.dp2px(mainActivity, 10.0f), Utils.dp2px(mainActivity, 10.0f));
        imageView.setImageBitmap(BitmapFactory.decodeFile(((File) objectRef.element).getPath()));
        imageView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.addProj$lambda$27(this.f$0, objectRef, imageView, view);
            }
        });
        ObjectLayout objectLayout = new ObjectLayout(mainActivity);
        objectLayout.build(-1, null, R.string.website_icon, imageView);
        linearLayout.addView(objectLayout);
        final TextLayout textLayout = new TextLayout(mainActivity);
        textLayout.build(-1, null, R.string.proj_title, null);
        textLayout.Acet.setText(R.string.my_website);
        linearLayout.addView(textLayout);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(mainActivity);
        horizontalScrollView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        horizontalScrollView.setFillViewport(true);
        LinearLayout linearLayout2 = new LinearLayout(mainActivity);
        linearLayout2.setGravity(19);
        linearLayout2.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout3 = linearLayout2;
        horizontalScrollView.addView(linearLayout3);
        Utils.setPaddings(linearLayout3, Utils.dp2px(mainActivity, 10.0f));
        ObjectLayout objectLayout2 = new ObjectLayout(mainActivity);
        objectLayout2.build(-1, null, R.string.template, horizontalScrollView);
        Utils.copyDataToSD(mainActivity, "basic_template_poster.png", getFilesDir().getPath() + "/basic_template_poster.png");
        Utils.copyDataToSD(mainActivity, "php_template_poster.png", getFilesDir().getPath() + "/php_template_poster.png");
        final TemplateButton templateButton = new TemplateButton((Context) mainActivity, getString(R.string.basic_template), BitmapFactory.decodeFile(getFilesDir().getPath() + "/basic_template_poster.png"), false, this.isNightMode);
        linearLayout2.addView(templateButton);
        final TemplateButton templateButton2 = new TemplateButton((Context) mainActivity, getString(R.string.php_template), BitmapFactory.decodeFile(getFilesDir().getPath() + "/php_template_poster.png"), false, this.isNightMode);
        linearLayout2.addView(templateButton2);
        final TemplateButton templateButton3 = new TemplateButton((Context) mainActivity, getString(R.string.basic_template), BitmapFactory.decodeFile(getFilesDir().getPath() + "/basic_template_poster.png"), false, false);
        linearLayout2.addView(templateButton3);
        templateButton3.setVisibility(8);
        TemplateButton templateButton4 = new TemplateButton(mainActivity, (String) null, AppCompatResources.getDrawable(mainActivity, R.drawable.add), !this.isNightMode, this.isNightMode);
        linearLayout2.addView(templateButton4);
        templateButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.addProj$lambda$28(templateButton, templateButton2, templateButton3, atomicReference, view);
            }
        });
        templateButton2.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.addProj$lambda$29(templateButton, templateButton2, templateButton3, atomicReference, view);
            }
        });
        templateButton4.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.addProj$lambda$40(this.f$0, templateButton3, templateButton, templateButton2, atomicReference, view);
            }
        });
        templateButton.check(true);
        atomicReference.set("ASSETS|templates/basic.zip");
        linearLayout.addView(objectLayout2);
        Dl dl = new Dl(mainActivity);
        dl.builder.setTitle(R.string.add_proj);
        dl.builder.setView(scrollView);
        dl.builder.setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        dl.builder.setNeutralButton(R.string.import_proj, (DialogInterface.OnClickListener) null);
        final AlertDialog alertDialogShow = dl.show();
        alertDialogShow.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.addProj$lambda$54(textLayout, this, alertDialogShow, atomicReference, objectRef, view);
            }
        });
        alertDialogShow.getButton(-3).setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.addProj$lambda$56(this.f$0, alertDialogShow, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$27(final MainActivity this$0, final Ref.ObjectRef iconFile, final ImageView iv, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(iconFile, "$iconFile");
        Intrinsics.checkNotNullParameter(iv, "$iv");
        FilePicker filePicker = new FilePicker(this$0, this$0.isNightMode);
        filePicker.setForPickingFolder(false);
        filePicker.setDialogTitle(this$0.getString(R.string.choose_website_icon));
        filePicker.setOnSelectedListener(new OnSelectedListener() { // from class: com.venter.hopweb.MainActivity$addProj$1$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.venter.filepicker.OnSelectedListener
            public void run(AlertDialog dialog, File file) {
                Intrinsics.checkNotNullParameter(dialog, "dialog");
                Intrinsics.checkNotNullParameter(file, "file");
                if (!Utils.isBitmapPicture(file)) {
                    this.this$0.toast(R.string.only_img);
                    return;
                }
                iconFile.element = file;
                ImageView imageView = iv;
                File file2 = iconFile.element;
                Intrinsics.checkNotNull(file2);
                imageView.setImageBitmap(BitmapFactory.decodeFile(file2.getPath()));
                dialog.dismiss();
            }
        });
        filePicker.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$28(TemplateButton basicTemplateButton, TemplateButton phpTemplateButton, TemplateButton onlineTemplateButton, AtomicReference packageUrl, View view) {
        Intrinsics.checkNotNullParameter(basicTemplateButton, "$basicTemplateButton");
        Intrinsics.checkNotNullParameter(phpTemplateButton, "$phpTemplateButton");
        Intrinsics.checkNotNullParameter(onlineTemplateButton, "$onlineTemplateButton");
        Intrinsics.checkNotNullParameter(packageUrl, "$packageUrl");
        basicTemplateButton.check(true);
        phpTemplateButton.check(false);
        onlineTemplateButton.check(false);
        packageUrl.set("ASSETS|templates/basic.zip");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$29(TemplateButton basicTemplateButton, TemplateButton phpTemplateButton, TemplateButton onlineTemplateButton, AtomicReference packageUrl, View view) {
        Intrinsics.checkNotNullParameter(basicTemplateButton, "$basicTemplateButton");
        Intrinsics.checkNotNullParameter(phpTemplateButton, "$phpTemplateButton");
        Intrinsics.checkNotNullParameter(onlineTemplateButton, "$onlineTemplateButton");
        Intrinsics.checkNotNullParameter(packageUrl, "$packageUrl");
        basicTemplateButton.check(false);
        phpTemplateButton.check(true);
        onlineTemplateButton.check(false);
        packageUrl.set("ASSETS|templates/php.zip");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$40(final MainActivity this$0, final TemplateButton onlineTemplateButton, final TemplateButton basicTemplateButton, final TemplateButton phpTemplateButton, final AtomicReference packageUrl, View view) {
        String str;
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(onlineTemplateButton, "$onlineTemplateButton");
        Intrinsics.checkNotNullParameter(basicTemplateButton, "$basicTemplateButton");
        Intrinsics.checkNotNullParameter(phpTemplateButton, "$phpTemplateButton");
        Intrinsics.checkNotNullParameter(packageUrl, "$packageUrl");
        if (Vers.isGlobal) {
            str = Vers.i.serverUrl + "templates_global/";
        } else {
            str = Vers.i.serverUrl + "templates/";
        }
        final String str2 = str;
        final String str3 = str2 + "manifest.json";
        Utils.showWaitAndRunInThread(true, this$0, new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.addProj$lambda$40$lambda$39(this.f$0, str3, str2, onlineTemplateButton, basicTemplateButton, phpTemplateButton, packageUrl);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$40$lambda$39(final MainActivity this$0, String manifestUrl, String str, final TemplateButton onlineTemplateButton, final TemplateButton basicTemplateButton, final TemplateButton phpTemplateButton, final AtomicReference packageUrl) {
        String templatesUrl = str;
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(manifestUrl, "$manifestUrl");
        Intrinsics.checkNotNullParameter(templatesUrl, "$templatesUrl");
        Intrinsics.checkNotNullParameter(onlineTemplateButton, "$onlineTemplateButton");
        Intrinsics.checkNotNullParameter(basicTemplateButton, "$basicTemplateButton");
        Intrinsics.checkNotNullParameter(phpTemplateButton, "$phpTemplateButton");
        Intrinsics.checkNotNullParameter(packageUrl, "$packageUrl");
        this$0.taskNum++;
        String htmlText = Utils.getHtmlText(manifestUrl, 6);
        if (htmlText == null) {
            final Dl dl = new Dl(this$0);
            dl.builder.setTitle(R.string.cannot_connect).setMessage(R.string.cannot_connect_description).setPositiveButton(R.string.got_it, (DialogInterface.OnClickListener) null);
            this$0.runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda44
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.addProj$lambda$40$lambda$39$lambda$31(this.f$0, dl);
                }
            });
            return;
        }
        MainActivity mainActivity = this$0;
        ScrollView scrollView = new ScrollView(mainActivity);
        scrollView.setFillViewport(true);
        RelativeLayout relativeLayout = new RelativeLayout(mainActivity);
        relativeLayout.setLayoutParams(new FrameLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout = new LinearLayout(mainActivity);
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, -2, 1.0f));
        linearLayout.setOrientation(1);
        linearLayout.setGravity(49);
        scrollView.addView(relativeLayout);
        relativeLayout.addView(linearLayout);
        Dl dl2 = new Dl(mainActivity);
        dl2.builder.setTitle(R.string.more_template).setView(scrollView);
        AtomicReference atomicReference = new AtomicReference();
        try {
            JsonElement string = JsonParser.parseString(htmlText);
            Intrinsics.checkNotNull(string, "null cannot be cast to non-null type com.google.gson.JsonArray");
            JsonArray jsonArray = (JsonArray) string;
            int i = 0;
            for (int size = jsonArray.size(); i < size; size = size) {
                JsonElement jsonElement = jsonArray.get(i);
                Intrinsics.checkNotNull(jsonElement, "null cannot be cast to non-null type com.google.gson.JsonObject");
                JsonObject jsonObject = (JsonObject) jsonElement;
                final String asString = jsonObject.get("name").getAsString();
                String str2 = templatesUrl + jsonObject.get("poster").getAsString();
                String str3 = this$0.getFilesDir().getPath() + "/temp_poster.png";
                final String str4 = templatesUrl + jsonObject.get("package").getAsString();
                Utils.downloadNet(str2, str3);
                final Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(str3);
                TemplateButton templateButton = new TemplateButton((Context) this$0, asString, bitmapDecodeFile, false, false);
                final AtomicReference atomicReference2 = atomicReference;
                LinearLayout linearLayout2 = linearLayout;
                templateButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda51
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MainActivity.addProj$lambda$40$lambda$39$lambda$34(this.f$0, atomicReference2, onlineTemplateButton, asString, bitmapDecodeFile, basicTemplateButton, phpTemplateButton, packageUrl, str4, view);
                    }
                });
                linearLayout2.addView(templateButton);
                i++;
                jsonArray = jsonArray;
                templatesUrl = str;
                atomicReference = atomicReference;
                dl2 = dl2;
                linearLayout = linearLayout2;
            }
            final AtomicReference atomicReference3 = atomicReference;
            final Dl dl3 = dl2;
            this$0.runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda52
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.addProj$lambda$40$lambda$39$lambda$36(this.f$0, atomicReference3, dl3);
                }
            });
        } catch (Exception e) {
            this$0.runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda53
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.addProj$lambda$40$lambda$39$lambda$38(this.f$0, e);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$40$lambda$39$lambda$31(MainActivity this$0, final Dl dl) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(dl, "$dl");
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda48
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.addProj$lambda$40$lambda$39$lambda$31$lambda$30(dl);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$40$lambda$39$lambda$31$lambda$30(Dl dl) {
        Intrinsics.checkNotNullParameter(dl, "$dl");
        Utils.finishWaiting();
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$40$lambda$39$lambda$34(final MainActivity this$0, final AtomicReference ad, final TemplateButton onlineTemplateButton, final String str, final Bitmap bitmap, final TemplateButton basicTemplateButton, final TemplateButton phpTemplateButton, final AtomicReference packageUrl, final String onlinePackageUrl, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(ad, "$ad");
        Intrinsics.checkNotNullParameter(onlineTemplateButton, "$onlineTemplateButton");
        Intrinsics.checkNotNullParameter(basicTemplateButton, "$basicTemplateButton");
        Intrinsics.checkNotNullParameter(phpTemplateButton, "$phpTemplateButton");
        Intrinsics.checkNotNullParameter(packageUrl, "$packageUrl");
        Intrinsics.checkNotNullParameter(onlinePackageUrl, "$onlinePackageUrl");
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda40
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.addProj$lambda$40$lambda$39$lambda$34$lambda$33(ad, onlineTemplateButton, this$0, str, bitmap, basicTemplateButton, phpTemplateButton, packageUrl, onlinePackageUrl);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$40$lambda$39$lambda$34$lambda$33(AtomicReference ad, final TemplateButton onlineTemplateButton, MainActivity this$0, String str, Bitmap bitmap, final TemplateButton basicTemplateButton, final TemplateButton phpTemplateButton, final AtomicReference packageUrl, final String onlinePackageUrl) {
        Intrinsics.checkNotNullParameter(ad, "$ad");
        Intrinsics.checkNotNullParameter(onlineTemplateButton, "$onlineTemplateButton");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(basicTemplateButton, "$basicTemplateButton");
        Intrinsics.checkNotNullParameter(phpTemplateButton, "$phpTemplateButton");
        Intrinsics.checkNotNullParameter(packageUrl, "$packageUrl");
        Intrinsics.checkNotNullParameter(onlinePackageUrl, "$onlinePackageUrl");
        ((AlertDialog) ad.get()).dismiss();
        onlineTemplateButton.removeAllViews();
        onlineTemplateButton.init(this$0, str, new BitmapDrawable(this$0.getResources(), bitmap), false, false);
        onlineTemplateButton.setVisibility(0);
        basicTemplateButton.check(false);
        phpTemplateButton.check(false);
        onlineTemplateButton.check(true);
        packageUrl.set(onlinePackageUrl);
        onlineTemplateButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda47
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.addProj$lambda$40$lambda$39$lambda$34$lambda$33$lambda$32(basicTemplateButton, phpTemplateButton, onlineTemplateButton, packageUrl, onlinePackageUrl, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$40$lambda$39$lambda$34$lambda$33$lambda$32(TemplateButton basicTemplateButton, TemplateButton phpTemplateButton, TemplateButton onlineTemplateButton, AtomicReference packageUrl, String onlinePackageUrl, View view) {
        Intrinsics.checkNotNullParameter(basicTemplateButton, "$basicTemplateButton");
        Intrinsics.checkNotNullParameter(phpTemplateButton, "$phpTemplateButton");
        Intrinsics.checkNotNullParameter(onlineTemplateButton, "$onlineTemplateButton");
        Intrinsics.checkNotNullParameter(packageUrl, "$packageUrl");
        Intrinsics.checkNotNullParameter(onlinePackageUrl, "$onlinePackageUrl");
        basicTemplateButton.check(false);
        phpTemplateButton.check(false);
        onlineTemplateButton.check(true);
        packageUrl.set(onlinePackageUrl);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$40$lambda$39$lambda$36(MainActivity this$0, final AtomicReference ad, final Dl dl) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(ad, "$ad");
        Intrinsics.checkNotNullParameter(dl, "$dl");
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.addProj$lambda$40$lambda$39$lambda$36$lambda$35(ad, dl);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$40$lambda$39$lambda$36$lambda$35(AtomicReference ad, Dl dl) {
        Intrinsics.checkNotNullParameter(ad, "$ad");
        Intrinsics.checkNotNullParameter(dl, "$dl");
        Utils.finishWaiting();
        ad.set(dl.create());
        ((AlertDialog) ad.get()).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$40$lambda$39$lambda$38(final MainActivity this$0, final Exception e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda50
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.addProj$lambda$40$lambda$39$lambda$38$lambda$37(this.f$0, e);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$40$lambda$39$lambda$38$lambda$37(MainActivity this$0, Exception e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        Utils.finishWaiting();
        Utils.showError(this$0, e);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$54(final TextLayout tlTitle, final MainActivity this$0, AlertDialog alertDialog, final AtomicReference packageUrl, final Ref.ObjectRef iconFile, View view) {
        Intrinsics.checkNotNullParameter(tlTitle, "$tlTitle");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(packageUrl, "$packageUrl");
        Intrinsics.checkNotNullParameter(iconFile, "$iconFile");
        if (tlTitle.getText("$") == null) {
            return;
        }
        final File file = new File(Vers.getProjectsFolder(), tlTitle.getText("$"));
        if (file.exists()) {
            this$0.toast(R.string.has_same_file);
        } else {
            alertDialog.dismiss();
            Utils.showWaitAndRunInThread(true, this$0, new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda31
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.addProj$lambda$54$lambda$53(this.f$0, packageUrl, file, iconFile, tlTitle);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final void addProj$lambda$54$lambda$53(final MainActivity this$0, AtomicReference packageUrl, File newProjFile, Ref.ObjectRef iconFile, TextLayout tlTitle) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(packageUrl, "$packageUrl");
        Intrinsics.checkNotNullParameter(newProjFile, "$newProjFile");
        Intrinsics.checkNotNullParameter(iconFile, "$iconFile");
        Intrinsics.checkNotNullParameter(tlTitle, "$tlTitle");
        this$0.taskNum++;
        Object obj = packageUrl.get();
        Intrinsics.checkNotNullExpressionValue(obj, "packageUrl.get()");
        if (StringsKt.startsWith$default((String) obj, "ASSETS", false, 2, (Object) null)) {
            try {
                Object obj2 = packageUrl.get();
                Intrinsics.checkNotNullExpressionValue(obj2, "packageUrl.get()");
                Utils.copyDataToSD(this$0, ((String[]) StringsKt.split$default((CharSequence) obj2, new String[]{"|"}, false, 0, 6, (Object) null).toArray(new String[0]))[1], this$0.getFilesDir().getPath() + "/templatePackage.zip");
            } catch (IOException unused) {
                this$0.runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda20
                    @Override // java.lang.Runnable
                    public final void run() {
                        MainActivity.addProj$lambda$54$lambda$53$lambda$42(this.f$0);
                    }
                });
                return;
            }
        } else {
            try {
                Utils.downloadNet((String) packageUrl.get(), this$0.getFilesDir().getPath() + "/templatePackage.zip");
            } catch (Exception unused2) {
                this$0.runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda21
                    @Override // java.lang.Runnable
                    public final void run() {
                        MainActivity.addProj$lambda$54$lambda$53$lambda$44(this.f$0);
                    }
                });
                return;
            }
        }
        newProjFile.mkdirs();
        Utils.upZipFileDir(new File(this$0.getFilesDir().getPath() + "/templatePackage.zip"), newProjFile);
        String name = newProjFile.getName();
        Intrinsics.checkNotNullExpressionValue(name, "newProjFile.name");
        ProjectHelper.INSTANCE.record(this$0, name);
        String name2 = ((File) iconFile.element).getName();
        Intrinsics.checkNotNullExpressionValue(name2, "iconFile.getName()");
        String name3 = ((File) iconFile.element).getName();
        Intrinsics.checkNotNullExpressionValue(name3, "iconFile.getName()");
        String strSubstring = name2.substring(StringsKt.lastIndexOf$default((CharSequence) name3, BranchConfig.LOCAL_REPOSITORY, 0, false, 6, (Object) null));
        Intrinsics.checkNotNullExpressionValue(strSubstring, "this as java.lang.String).substring(startIndex)");
        File file = new File(newProjFile, "favicon" + strSubstring);
        try {
            Utils.copyFile(((File) iconFile.element).getPath(), file.getPath());
            File file2 = new File(newProjFile, "index.html");
            File file3 = new File(newProjFile, "index.php");
            if (!file2.exists()) {
                file2 = file3;
            }
            try {
                String str = Utils.read(file2);
                Intrinsics.checkNotNull(str);
                String text = tlTitle.getText("$");
                Intrinsics.checkNotNullExpressionValue(text, "tlTitle.getText(\"$\")");
                String strReplace$default = StringsKt.replace$default(str, "$PROJ_NAME$", text, false, 4, (Object) null);
                String name4 = file.getName();
                Intrinsics.checkNotNullExpressionValue(name4, "projIconFile.name");
                try {
                    Utils.write(StringsKt.replace$default(strReplace$default, "$ICON_PATH$", name4, false, 4, (Object) null), file2);
                    this$0.runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda26
                        @Override // java.lang.Runnable
                        public final void run() {
                            MainActivity.addProj$lambda$54$lambda$53$lambda$52(this.f$0);
                        }
                    });
                } catch (IOException unused3) {
                    this$0.runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda25
                        @Override // java.lang.Runnable
                        public final void run() {
                            MainActivity.addProj$lambda$54$lambda$53$lambda$50(this.f$0);
                        }
                    });
                }
            } catch (IOException unused4) {
                this$0.runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda24
                    @Override // java.lang.Runnable
                    public final void run() {
                        MainActivity.addProj$lambda$54$lambda$53$lambda$48(this.f$0);
                    }
                });
            }
        } catch (Exception unused5) {
            this$0.runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda23
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.addProj$lambda$54$lambda$53$lambda$46(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$54$lambda$53$lambda$42(final MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda54
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.addProj$lambda$54$lambda$53$lambda$42$lambda$41(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$54$lambda$53$lambda$42$lambda$41(MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.finishWaiting();
        this$0.toast(R.string.cannot_copy_file_from_assets);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$54$lambda$53$lambda$44(final MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda42
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.addProj$lambda$54$lambda$53$lambda$44$lambda$43(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$54$lambda$53$lambda$44$lambda$43(MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.finishWaiting();
        Dl dl = new Dl(this$0);
        dl.builder.setTitle(R.string.cannot_connect).setMessage(R.string.cannot_connect_description).setPositiveButton(R.string.got_it, (DialogInterface.OnClickListener) null);
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$54$lambda$53$lambda$46(final MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda41
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.addProj$lambda$54$lambda$53$lambda$46$lambda$45(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$54$lambda$53$lambda$46$lambda$45(MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.finishWaiting();
        this$0.toast(R.string.cannot_copy_icon);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$54$lambda$53$lambda$48(final MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.addProj$lambda$54$lambda$53$lambda$48$lambda$47(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$54$lambda$53$lambda$48$lambda$47(MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.finishWaiting();
        this$0.toast(R.string.error);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$54$lambda$53$lambda$50(final MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.addProj$lambda$54$lambda$53$lambda$50$lambda$49(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$54$lambda$53$lambda$50$lambda$49(MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.finishWaiting();
        this$0.toast(R.string.error);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$54$lambda$53$lambda$52(final MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda46
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.addProj$lambda$54$lambda$53$lambda$52$lambda$51(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$54$lambda$53$lambda$52$lambda$51(MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.finishWaiting();
        this$0.toast(R.string.finished);
        this$0.reloadProjects();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$56(final MainActivity this$0, final AlertDialog alertDialog, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Dl dl = new Dl(this$0);
        dl.builder.setTitle(R.string.import_proj);
        dl.builder.setItems(new String[]{this$0.getString(R.string.import_by_dir), this$0.getString(R.string.import_by_zip)}, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda30
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.addProj$lambda$56$lambda$55(this.f$0, alertDialog, dialogInterface, i);
            }
        });
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addProj$lambda$56$lambda$55(MainActivity this$0, AlertDialog alertDialog, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (i == 0) {
            FilePicker filePicker = new FilePicker(this$0, this$0.isNightMode);
            filePicker.setForPickingFolder(true);
            filePicker.setDialogTitle(this$0.getString(R.string.choose_proj_dir));
            filePicker.setOnSelectedListener(new MainActivity$addProj$6$1$1(this$0, alertDialog));
            filePicker.show();
            return;
        }
        if (i != 1) {
            return;
        }
        FilePicker filePicker2 = new FilePicker(this$0, this$0.isNightMode);
        filePicker2.setForPickingFolder(false);
        filePicker2.setDialogTitle(this$0.getString(R.string.choose_proj_zip));
        filePicker2.setOnSelectedListener(new MainActivity$addProj$6$1$2(this$0, alertDialog));
        filePicker2.show();
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean hasFocus) {
        String clipboardContent;
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) {
            if (!Vers.isGlobal && (clipboardContent = Utils.getClipboardContent(this)) != null && StringsKt.indexOf$default((CharSequence) clipboardContent, "venter.top/hopweb/ideasky.html#", 0, false, 6, (Object) null) != -1) {
                try {
                    String str = (String) StringsKt.split$default((CharSequence) clipboardContent, new String[]{"venter.top/hopweb/ideasky.html#"}, false, 0, 6, (Object) null).get(1);
                    if (StringsKt.indexOf$default((CharSequence) str, "inideasky", 0, false, 6, (Object) null) == -1) {
                        throw new Exception();
                    }
                    final int i = Integer.parseInt((String) StringsKt.split$default((CharSequence) str, new String[]{"inideasky"}, false, 0, 6, (Object) null).get(0));
                    Dl dl = new Dl(this);
                    dl.builder.setTitle(R.string.ideasky_res_forward).setMessage(getString(R.string.ideasky_copy_detect) + "\n\nRID: IDEA-" + i).setCancelable(false).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda0
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i2) {
                            MainActivity.onWindowFocusChanged$lambda$59$lambda$57(this.f$0, i, dialogInterface, i2);
                        }
                    }).setNegativeButton(android.R.string.cancel, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.MainActivity$$ExternalSyntheticLambda11
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i2) {
                            MainActivity.onWindowFocusChanged$lambda$59$lambda$58(this.f$0, dialogInterface, i2);
                        }
                    });
                    dl.show();
                } catch (Exception unused) {
                }
            }
            MainActivity mainActivity = this;
            if (TipsManager.has("join_group_2", mainActivity)) {
                return;
            }
            if (Vers.isGlobal) {
                Utils.showTGGroup(mainActivity);
            } else {
                Utils.showQQGroup(mainActivity);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onWindowFocusChanged$lambda$59$lambda$57(MainActivity this$0, int i, DialogInterface dialogInterface, int i2) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        MainActivity mainActivity = this$0;
        Intent intent = new Intent(mainActivity, (Class<?>) IdeaSkyDetailActivity.class);
        intent.putExtra("rid", i);
        this$0.startActivity(intent);
        Utils.copyText(mainActivity, StringUtils.SPACE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onWindowFocusChanged$lambda$59$lambda$58(MainActivity this$0, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.copyText(this$0, StringUtils.SPACE);
    }
}
