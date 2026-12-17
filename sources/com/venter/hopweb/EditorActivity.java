package com.venter.hopweb;

import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.RoundRectShape;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.View;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.content.ContextCompat;
import androidx.core.internal.view.SupportMenu;
import androidx.core.view.ViewCompat;
import androidx.swiperefreshlayout.widget.SwipeRefreshLayout;
import cn.leancloud.LCStatus;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.venter.filepicker.FilePicker;
import com.venter.filepicker.OnSelectedListener;
import com.venter.hopweb.databinding.EditorBinding;
import com.venter.hopweb.explorer.ExplorerFileModel;
import com.venter.hopweb.explorer.ExplorerView;
import com.venter.hopweb.explorer.OnExplorerNavigateListener;
import com.venter.hopweb.explorer.OnItemClickListener;
import com.venter.hopweb.explorer.OnItemLongClickListener;
import com.venter.hopweb.u.ProjectHelper;
import com.venter.hopweb.u.Settings;
import com.venter.hopweb.u.StyleTable;
import com.venter.hopweb.u.TipsManager;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.u.server.database.DatabaseServerHelper;
import com.venter.hopweb.u.server.php.PHPServerHelper;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.HButton;
import com.venter.hopweb.w.base.FeedButton;
import com.venter.hopweb.w.base.TextLayout;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import org.apache.tools.ant.taskdefs.XSLTLiaison;
import org.bouncycastle.i18n.MessageBundle;
import org.eclipse.jgit.lib.Constants;
import textwarrior.common.Language;

/* JADX INFO: loaded from: classes2.dex */
public class EditorActivity extends BaseActivity {
    public EditorBinding binding;
    private ExplorerView explorerView;
    private ActivityResultLauncher<Intent> importMediaFileResultLauncher;
    private File initialExplorerDirectoryFile = null;
    private File projectFile;

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        EditorBinding editorBindingInflate = EditorBinding.inflate(getLayoutInflater());
        this.binding = editorBindingInflate;
        setContentView(editorBindingInflate.getRoot());
        this.binding.toolbar.setPadding(0, this.statusBarHeight, 0, 0);
        setSupportActionBar(this.binding.toolbar);
        this.explorerView = this.binding.explorerView;
        this.binding.explorerContentLayout.setPadding(0, this.statusBarHeight + Utils.dp2px(this, 10.0f), 0, 0);
        this.binding.explorer.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        StyleTable.sortAll();
        Vers.i.cssNames = StyleTable.getAll();
        this.importMediaFileResultLauncher = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda38
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                this.f$0.lambda$onCreate$1((ActivityResult) obj);
            }
        });
        receiveIntent(getIntent());
        if (Vers.restoreMap != null) {
            this.projectFile = (File) Vers.restoreMap.get("projectFile");
            this.initialExplorerDirectoryFile = (File) Vers.restoreMap.get("nowProjectFile");
            ExplorerManager.projectFile = this.projectFile;
            this.explorerView.go(this.initialExplorerDirectoryFile, null);
            if (Vers.restoreMap.get("filesList") != null) {
                List list = (List) Vers.restoreMap.get("filesList");
                EditorManager.fileCardsList = null;
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    EditorManager.addFile((File) it.next());
                }
                EditorManager.setFile((File) Vers.restoreMap.get("editingFile"), new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda43
                    @Override // java.lang.Runnable
                    public final void run() {
                        EditorManager.nowEditor.gotoLine(((Integer) Vers.restoreMap.get("editingLine")).intValue());
                    }
                });
            }
        }
        if (Settings.i.autoStartPHP) {
            final FeedButton feedButton = new FeedButton(this, R.string.php_server_ready, -1, AppCompatResources.getDrawable(this, R.drawable.check_circle));
            feedButton.iv.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(this, 30.0f), Utils.dp2px(this, 30.0f)));
            feedButton.tvTitle.setTextSize(12.0f);
            feedButton.setPadding(Utils.dp2px(this, 10.0f), Utils.dp2px(this, 10.0f), 0, Utils.dp2px(this, 10.0f));
            feedButton.setLayoutParams(new LinearLayout.LayoutParams(-1, Utils.dp2px(this, 80.0f)));
            feedButton.setForegroundColor(-1);
            feedButton.setBackground(Utils.getRippleDrawable(this, Color.parseColor("#48A811"), -1));
            feedButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda45
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.lambda$onCreate$8(feedButton, view);
                }
            });
            if (Vers.phpServerHelper == null || !Vers.phpServerHelper.getProjectDir().getPath().equals(this.projectFile.getPath())) {
                Vers.phpServerHelper = new PHPServerHelper(getApplicationContext(), this.projectFile);
            }
            if (Vers.databaseServerHelper == null || !Vers.databaseServerHelper.getProjectDir().getPath().equals(this.projectFile.getPath())) {
                Vers.databaseServerHelper = new DatabaseServerHelper(getApplicationContext(), this.projectFile);
            }
            if (!EditorManager.isRunningServer.booleanValue()) {
                Vers.phpServerHelper.startServer(new Handler(Looper.getMainLooper()), new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda46
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.lambda$onCreate$10(feedButton);
                    }
                });
                EditorManager.isRunningServer = true;
            }
            Vers.databaseServerHelper.setErrorRunnable(new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda47
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$onCreate$12(feedButton);
                }
            });
            Vers.databaseServerHelper.setRunRunnable(new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda48
                @Override // java.lang.Runnable
                public final void run() {
                    EditorActivity.lambda$onCreate$13(feedButton);
                }
            });
            if (EditorManager.isRunningServer.booleanValue() && EditorManager.isRunningDatabase.booleanValue()) {
                Vers.databaseServerHelper.getRunRunnable().run();
            }
            if (Vers.databaseServerHelper.checkDatabase() && !EditorManager.isRunningDatabase.booleanValue()) {
                Vers.databaseServerHelper.startServerSafely(new Handler(Looper.getMainLooper()), Vers.databaseServerHelper.createAndGetCnfPath(true));
                Vers.databaseServerHelper.getRunRunnable().run();
            }
            this.binding.serverInfLayout.addView(feedButton);
            this.binding.serverInfLayout.setVisibility(0);
        }
        FeedButton feedButton2 = new FeedButton(this, R.string.publish_project, -1, AppCompatResources.getDrawable(this, R.drawable.publish));
        feedButton2.iv.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(this, 30.0f), Utils.dp2px(this, 30.0f)));
        feedButton2.tvTitle.setTextSize(12.0f);
        feedButton2.setPadding(Utils.dp2px(this, 10.0f), Utils.dp2px(this, 10.0f), 0, Utils.dp2px(this, 10.0f));
        feedButton2.setLayoutParams(new LinearLayout.LayoutParams(-1, Utils.dp2px(this, 80.0f)));
        feedButton2.setForegroundColor(-1);
        feedButton2.setBackground(Utils.getRippleDrawable(this, Color.parseColor("#D97B00"), -1));
        feedButton2.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda49
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$18(view);
            }
        });
        this.binding.shareLayout.addView(feedButton2);
        if (!TipsManager.has("convert_app_tip_new", this) && Vers.isArm) {
            this.binding.convertAppTipCardview.setVisibility(0);
        }
        if (!TipsManager.has("database_tip", this) && Vers.isArm64) {
            this.binding.databaseTipCardview.setVisibility(0);
        }
        float fDp2px = Utils.dp2px(this, 40.0f);
        RoundRectShape roundRectShape = new RoundRectShape(new float[]{0.0f, 0.0f, fDp2px, fDp2px, fDp2px, fDp2px, 0.0f, 0.0f}, null, null);
        ShapeDrawable shapeDrawable = new ShapeDrawable();
        shapeDrawable.setShape(roundRectShape);
        shapeDrawable.getPaint().setColor(ContextCompat.getColor(this, R.color.ash));
        shapeDrawable.getPaint().setStyle(Paint.Style.FILL);
        RippleDrawable rippleDrawable = new RippleDrawable(ColorStateList.valueOf(ContextCompat.getColor(this, R.color.ripple_ash)), shapeDrawable, null);
        ImageView imageView = new ImageView(this);
        imageView.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(this, 30.0f), Utils.dp2px(this, 30.0f)));
        imageView.setBackground(rippleDrawable);
        imageView.setClickable(true);
        imageView.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        imageView.setAlpha(0.8f);
        Drawable drawable = AppCompatResources.getDrawable(this, R.drawable.menu);
        drawable.setTint(ContextCompat.getColor(this, R.color.activityForeground));
        imageView.setImageDrawable(drawable);
        this.binding.leftSideLayout.addView(imageView);
        imageView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda50
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExplorerManager.showExplorer(false);
            }
        });
        this.binding.findNextButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda51
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Exception {
                this.f$0.lambda$onCreate$20(view);
            }
        });
        this.binding.replaceAllButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda52
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$21(view);
            }
        });
        this.binding.importFileMaterialCard.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda39
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$22(view);
            }
        });
        if (TipsManager.has("import_button_text", this)) {
            this.binding.importFileMaterialCard.setVisibility(8);
            this.binding.explorerImport.setVisibility(0);
        }
        this.binding.swipeRefreshLayout.setOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda40
            @Override // androidx.swiperefreshlayout.widget.SwipeRefreshLayout.OnRefreshListener
            public final void onRefresh() {
                this.f$0.lambda$onCreate$23();
            }
        });
        this.binding.searchEditText.addTextChangedListener(new TextWatcher() { // from class: com.venter.hopweb.EditorActivity.2
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                if (EditorActivity.this.binding.searchBarLayout.getVisibility() == 0) {
                    EditorActivity.this.explorerView.go(EditorActivity.this.explorerView.nowDirectoryFile, charSequence.toString().trim());
                }
            }
        });
        this.binding.closeSearchImageView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda41
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$24(view);
            }
        });
        this.binding.backCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda42
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$25(view);
            }
        });
        ProjectHelper.INSTANCE.record(this, this.projectFile.getName());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$1(ActivityResult activityResult) {
        Uri data;
        Intent data2 = activityResult.getData();
        if (data2 == null || (data = data2.getData()) == null) {
            return;
        }
        try {
            final InputStream inputStreamFromUri = Utils.getInputStreamFromUri(this, data);
            final File file = new File(this.explorerView.nowDirectoryFile, Utils.getFileRealNameFromUri(this, data));
            if (file.exists()) {
                Dl dl = new Dl(this);
                dl.builder.setTitle(R.string.prompt).setMessage(getString(R.string.has_same_file) + "\n\n" + getString(R.string.whether_replace_it)).setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda36
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) {
                        this.f$0.lambda$onCreate$0(inputStreamFromUri, file, dialogInterface, i);
                    }
                }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
                dl.show();
            } else {
                try {
                    Utils.write(inputStreamFromUri, file);
                    Utils.toast(this, R.string.import_successfully);
                } catch (Exception e) {
                    Utils.showError(this, e);
                }
                this.explorerView.refresh();
            }
        } catch (IOException | AssertionError unused) {
            Utils.toast(this, R.string.import_failed);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$0(InputStream inputStream, File file, DialogInterface dialogInterface, int i) {
        try {
            Utils.write(inputStream, file);
            Utils.toast(this, R.string.import_successfully);
        } catch (Exception e) {
            Utils.showError(this, e);
        }
        this.explorerView.refresh();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$8(FeedButton feedButton, View view) {
        String str;
        Dl dl = new Dl(this);
        FeedButton feedButton2 = new FeedButton(this, R.string.initialize_database, R.string.init_database_des, AppCompatResources.getDrawable(this, R.drawable.play_outline));
        feedButton2.setForegroundColor(ContextCompat.getColor(this, R.color.activityForeground));
        feedButton.setLayoutParams(new LinearLayout.LayoutParams(-1, Utils.dp2px(this, 80.0f)));
        LinearLayout linearLayout = new LinearLayout(this);
        Utils.setPaddings(linearLayout, Utils.dp2px(this, 10.0f));
        linearLayout.addView(feedButton2);
        AlertDialog.Builder title = dl.builder.setTitle(feedButton.tvTitle.getText());
        if (EditorManager.isRunningDatabase.booleanValue()) {
            str = getString(R.string.click_to_open_website_on_browser) + Utils.getIpAddressString() + ":" + Settings.i.phpPort + "/\n\n" + getString(R.string.database_inf);
        } else {
            str = getString(R.string.click_to_open_website_on_browser) + Utils.getIpAddressString() + ":" + Settings.i.phpPort + "/";
        }
        title.setMessage(str).setPositiveButton(R.string.visit, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda58
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.lambda$onCreate$3(dialogInterface, i);
            }
        }).setNegativeButton(R.string.copy_address, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.lambda$onCreate$4(dialogInterface, i);
            }
        });
        if (!Vers.databaseServerHelper.checkDatabase() && !EditorManager.isRunningDatabase.booleanValue()) {
            dl.builder.setView(linearLayout);
        }
        final AlertDialog alertDialogCreate = dl.create();
        feedButton2.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.lambda$onCreate$7(alertDialogCreate, view2);
            }
        });
        alertDialogCreate.show();
        TipsManager.create("database_tip", this);
        this.binding.databaseTipCardview.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$3(DialogInterface dialogInterface, int i) {
        Intent intent = new Intent(this, (Class<?>) PreviewActivity.class);
        intent.putExtra("url", "http://" + Utils.getIpAddressString() + ":" + Settings.i.phpPort + "/");
        startActivity(intent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$4(DialogInterface dialogInterface, int i) {
        Utils.copyText(this, "http://" + Utils.getIpAddressString() + ":" + Settings.i.phpPort + "/");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$7(AlertDialog alertDialog, View view) {
        alertDialog.dismiss();
        Utils.showWaitAndRunInThread(false, this, new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda22
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$onCreate$6();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$6() {
        Vers.databaseServerHelper.initDatabase();
        Vers.databaseServerHelper.startServerSafely(new Handler(Looper.getMainLooper()), Vers.databaseServerHelper.createAndGetCnfPath(true));
        runOnUiThread(new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$onCreate$5();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$5() {
        this.binding.explorerView.refresh();
        Utils.finishWaiting();
        Utils.toast(this, R.string.done);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$10(FeedButton feedButton) {
        final String str;
        EditorManager.isRunningServer = false;
        try {
            str = Utils.read(new File(getFilesDir(), "php_error"));
        } catch (IOException unused) {
            str = "Unknown error.";
        }
        feedButton.iv.setImageDrawable(AppCompatResources.getDrawable(this, R.drawable.error_outline));
        feedButton.tvTitle.setText(R.string.php_server_cannot_start);
        feedButton.setPadding(Utils.dp2px(this, 10.0f), Utils.dp2px(this, 10.0f), 0, Utils.dp2px(this, 10.0f));
        feedButton.setForegroundColor(ViewCompat.MEASURED_STATE_MASK);
        feedButton.setBackground(Utils.getRippleDrawable(this, Color.parseColor("#EBCB00"), ViewCompat.MEASURED_STATE_MASK));
        feedButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$9(str, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$9(String str, View view) {
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.php_server_cannot_start).setMessage(getString(R.string.error_inf) + str + "\n\n" + getString(R.string.php_start_error_inf)).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$12(FeedButton feedButton) {
        final String str;
        if (EditorManager.isRunningServer.booleanValue()) {
            File file = new File(getFilesDir(), "database_err_flag");
            if (file.exists()) {
                try {
                    str = Utils.read(file);
                } catch (IOException unused) {
                    str = "";
                }
            } else {
                str = "";
            }
            feedButton.iv.setImageDrawable(AppCompatResources.getDrawable(this, R.drawable.error_outline));
            feedButton.tvTitle.setText(R.string.database_server_cannot_start);
            feedButton.setPadding(Utils.dp2px(this, 10.0f), Utils.dp2px(this, 10.0f), 0, Utils.dp2px(this, 10.0f));
            feedButton.setForegroundColor(ViewCompat.MEASURED_STATE_MASK);
            feedButton.setBackground(Utils.getRippleDrawable(this, Color.parseColor("#EBCB00"), ViewCompat.MEASURED_STATE_MASK));
            feedButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda57
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.lambda$onCreate$11(str, view);
                }
            });
        }
        EditorManager.isRunningDatabase = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$11(String str, View view) {
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.database_server_cannot_start).setMessage((str.trim().equals("") ? "" : getString(R.string.error_inf) + str + "\n\n") + getString(R.string.database_server_start_error_inf)).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        dl.show();
    }

    static /* synthetic */ void lambda$onCreate$13(FeedButton feedButton) {
        if (EditorManager.isRunningServer.booleanValue()) {
            feedButton.tvTitle.setText(R.string.php_server_and_database_has_started);
            EditorManager.isRunningDatabase = true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$18(View view) {
        Dl dl = new Dl(this);
        Drawable drawable = AppCompatResources.getDrawable(this, R.drawable.zip);
        drawable.mutate();
        drawable.setTint(ContextCompat.getColor(this, R.color.opposition));
        Drawable drawable2 = AppCompatResources.getDrawable(this, R.drawable.android);
        drawable2.mutate();
        drawable2.setTint(ContextCompat.getColor(this, R.color.opposition));
        Drawable drawable3 = AppCompatResources.getDrawable(this, R.drawable.ideasky);
        drawable3.mutate();
        drawable3.setTint(ContextCompat.getColor(this, R.color.opposition));
        FeedButton feedButton = new FeedButton(this, R.string.pack_to_zip, -1, drawable);
        FeedButton feedButton2 = new FeedButton(this, R.string.pack_to_apk, -1, drawable2);
        FeedButton feedButton3 = new FeedButton(this, R.string.upload_to_ideasky, -1, drawable3);
        ScrollView scrollView = new ScrollView(this);
        scrollView.setFillViewport(true);
        RelativeLayout relativeLayout = new RelativeLayout(this);
        scrollView.addView(relativeLayout);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        linearLayout.setOrientation(1);
        linearLayout.addView(feedButton);
        if (Vers.isArm) {
            linearLayout.addView(feedButton2);
        }
        linearLayout.addView(feedButton3);
        relativeLayout.addView(linearLayout);
        dl.builder.setTitle(R.string.publish_channels).setView(scrollView);
        final AlertDialog alertDialogShow = dl.show();
        feedButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda27
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.lambda$onCreate$15(alertDialogShow, view2);
            }
        });
        feedButton2.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda28
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.lambda$onCreate$16(alertDialogShow, view2);
            }
        });
        feedButton3.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.lambda$onCreate$17(alertDialogShow, view2);
            }
        });
        TipsManager.create("convert_app_tip_new", this);
        this.binding.convertAppTipCardview.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$15(final AlertDialog alertDialog, View view) {
        Utils.exportProjToZip(this, ExplorerManager.title, ExplorerManager.projectFile, new OnSelectedListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda18
            @Override // com.venter.filepicker.OnSelectedListener
            public final void run(AlertDialog alertDialog2, File file) {
                this.f$0.lambda$onCreate$14(alertDialog, alertDialog2, file);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$14(AlertDialog alertDialog, AlertDialog alertDialog2, File file) {
        alertDialog.dismiss();
        Utils.shareFile(file, "application/zip", this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$16(AlertDialog alertDialog, View view) {
        alertDialog.dismiss();
        Intent intent = new Intent();
        intent.setClass(this, AppConvertActivity.class);
        intent.putExtra("projectPath", ExplorerManager.projectFile.getPath());
        startActivity(intent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$17(AlertDialog alertDialog, View view) {
        alertDialog.dismiss();
        Intent intent = new Intent(this, (Class<?>) IdeaSkyUploadChooseActivity.class);
        intent.putExtra("projPath", ExplorerManager.projectFile.getPath());
        startActivity(intent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$20(View view) throws Exception {
        try {
            String string = this.binding.findTextEdittext.getText().toString();
            if (string.equals("")) {
                throw new Exception() { // from class: com.venter.hopweb.EditorActivity.1FindDone
                };
            }
            String string2 = EditorManager.nowEditor.getString();
            int iIndexOf = string2.indexOf(string, EditorManager.nowEditor.getSelectionEnd());
            if (iIndexOf == -1) {
                int iIndexOf2 = string2.indexOf(string);
                if (iIndexOf2 == -1) {
                    throw new Exception() { // from class: com.venter.hopweb.EditorActivity.1FindDone
                    };
                }
                EditorManager.nowEditor.setSelection(iIndexOf2, string.length());
                throw new Exception() { // from class: com.venter.hopweb.EditorActivity.1FindDone
                };
            }
            EditorManager.nowEditor.setSelection(iIndexOf, string.length());
        } catch (C1FindDone unused) {
            toast(R.string.find_finished);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$21(View view) {
        try {
            EditorManager.nowEditor.setSelection(0, 0);
            String string = this.binding.findTextEdittext.getText().toString();
            String string2 = this.binding.replaceTextEdittext.getText().toString();
            if (string.equals("")) {
                throw new Exception();
            }
            EditorManager.nowEditor.replaceAll(EditorManager.nowEditor.getString().replace(string, string2));
            EditorManager.nowEditor.otce.run();
            toast(R.string.replace_finished);
        } catch (Exception unused) {
            toast(R.string.cannoot_replace);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$22(View view) {
        ExplorerManager.importFile();
        TipsManager.create("import_button_text", this);
        this.binding.importFileMaterialCard.setVisibility(8);
        this.binding.explorerImport.setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$23() {
        this.explorerView.refresh();
        this.binding.swipeRefreshLayout.setRefreshing(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$24(View view) {
        this.binding.searchEditText.setText("");
        this.binding.searchBarLayout.setVisibility(8);
        this.binding.toolsBarLayout.setVisibility(0);
        ExplorerView explorerView = this.explorerView;
        explorerView.go(explorerView.nowDirectoryFile, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$25(View view) {
        if (this.explorerView.nowDirectoryFile.getPath().equals(ExplorerManager.projectFile.getPath())) {
            toast(R.string.explorer_root);
        } else {
            ExplorerView explorerView = this.explorerView;
            explorerView.go(explorerView.nowDirectoryFile.getParentFile(), null);
        }
    }

    public void explorerOnClick(View view) {
        int id = view.getId();
        if (id == R.id.explorer_close) {
            ExplorerManager.hideExplorer(false);
        }
        if (id == R.id.explorer_search) {
            this.binding.toolsBarLayout.setVisibility(8);
            this.binding.searchEditText.setText("");
            this.binding.searchBarLayout.setVisibility(0);
            return;
        }
        switch (id) {
            case R.id.explorer_git /* 2131230924 */:
                if (Build.VERSION.SDK_INT < 26) {
                    new GitHouse(this).showAndroidLowVersionDialog();
                } else if (new File(ExplorerManager.projectFile, ".git").exists() && new File(ExplorerManager.projectFile, ".git").isDirectory()) {
                    Dl dl = new Dl(this);
                    Drawable drawable = AppCompatResources.getDrawable(this, R.drawable.commit);
                    drawable.setTint(ContextCompat.getColor(this, R.color.opposition));
                    Drawable drawable2 = AppCompatResources.getDrawable(this, R.drawable.push);
                    drawable2.setTint(ContextCompat.getColor(this, R.color.opposition));
                    Drawable drawable3 = AppCompatResources.getDrawable(this, R.drawable.pull);
                    drawable3.setTint(ContextCompat.getColor(this, R.color.opposition));
                    FeedButton feedButton = new FeedButton(this, R.string.commit, -1, drawable);
                    FeedButton feedButton2 = new FeedButton(this, R.string.push, -1, drawable2);
                    FeedButton feedButton3 = new FeedButton(this, R.string.pull, -1, drawable3);
                    ScrollView scrollView = new ScrollView(this);
                    scrollView.setFillViewport(true);
                    RelativeLayout relativeLayout = new RelativeLayout(this);
                    scrollView.addView(relativeLayout);
                    LinearLayout linearLayout = new LinearLayout(this);
                    linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
                    linearLayout.setOrientation(1);
                    linearLayout.addView(feedButton);
                    linearLayout.addView(feedButton2);
                    linearLayout.addView(feedButton3);
                    relativeLayout.addView(linearLayout);
                    dl.builder.setTitle(R.string.git_control).setView(scrollView);
                    final AlertDialog alertDialogShow = dl.show();
                    feedButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda31
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view2) {
                            this.f$0.lambda$explorerOnClick$30(view2);
                        }
                    });
                    feedButton2.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda32
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view2) {
                            this.f$0.lambda$explorerOnClick$31(alertDialogShow, view2);
                        }
                    });
                    feedButton3.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda34
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view2) {
                            this.f$0.lambda$explorerOnClick$32(alertDialogShow, view2);
                        }
                    });
                } else {
                    Dl dl2 = new Dl(this);
                    dl2.builder.setTitle(R.string.prompt).setMessage(R.string.init_git_repo_warn).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda35
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i) {
                            this.f$0.lambda$explorerOnClick$33(dialogInterface, i);
                        }
                    }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
                    dl2.show();
                }
                break;
            case R.id.explorer_import /* 2131230925 */:
                ExplorerManager.importFile();
                break;
            case R.id.explorer_newfile /* 2131230926 */:
                ExplorerManager.createNewFile();
                break;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$explorerOnClick$30(View view) {
        final TextLayout textLayout = new TextLayout(this);
        textLayout.build(-1, null, R.string.commit_message, null);
        textLayout.Acet.setHint(Utils.getTimeText());
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.commit).setView(textLayout).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda53
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.lambda$explorerOnClick$29(textLayout, dialogInterface, i);
            }
        });
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$explorerOnClick$29(TextLayout textLayout, DialogInterface dialogInterface, int i) {
        final String text = textLayout.getText("$");
        if (text == null) {
            text = textLayout.Acet.getHint().toString();
        }
        Utils.showWaitAndRunInThread(false, this, new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$explorerOnClick$28(text);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$explorerOnClick$28(String str) {
        try {
            new GitHouse(this).addAllAndCommit(ExplorerManager.projectFile, str);
            runOnUiThread(new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda15
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$explorerOnClick$26();
                }
            });
        } catch (Exception e) {
            runOnUiThread(new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda16
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$explorerOnClick$27(e);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$explorerOnClick$26() {
        toast(R.string.finished);
        Utils.finishWaiting();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$explorerOnClick$27(Exception exc) {
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.error).setMessage(exc.getMessage()).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        dl.show();
        Utils.finishWaiting();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$explorerOnClick$31(AlertDialog alertDialog, View view) {
        alertDialog.dismiss();
        if (new GitHouse(this).getRemoteSize(ExplorerManager.projectFile) == 0) {
            createGitRemote(new EditorActivity$$ExternalSyntheticLambda23(this));
        } else {
            showGitPushDialog();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$explorerOnClick$32(AlertDialog alertDialog, View view) {
        alertDialog.dismiss();
        if (new GitHouse(this).getRemoteSize(ExplorerManager.projectFile) == 0) {
            createGitRemote(new EditorActivity$$ExternalSyntheticLambda0(this));
        } else {
            showGitPullDialog();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$explorerOnClick$33(DialogInterface dialogInterface, int i) {
        if (new GitHouse(this).initRepo(ExplorerManager.projectFile)) {
            toast(R.string.finished);
        } else {
            toast(R.string.init_git_repo_failed);
        }
        this.explorerView.refresh();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showGitPushDialog() {
        final GitHouse gitHouse = new GitHouse(this);
        ScrollView scrollView = new ScrollView(this);
        scrollView.setFillViewport(true);
        RelativeLayout relativeLayout = new RelativeLayout(this);
        scrollView.addView(relativeLayout);
        LinearLayout linearLayout = new LinearLayout(this);
        Utils.setPaddings(linearLayout, Utils.dp2px(this, 10.0f));
        linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        linearLayout.setOrientation(1);
        relativeLayout.addView(linearLayout);
        GitHouse.LinkGitHubButton linkGitHubButton = new GitHouse.LinkGitHubButton(this);
        linearLayout.addView(linkGitHubButton);
        Utils.setMargins(linkGitHubButton, Utils.dp2px(this, 10.0f));
        final TextLayout textLayout = new TextLayout(this);
        textLayout.build(-1, null, R.string.username, null);
        final TextLayout textLayout2 = new TextLayout(this);
        textLayout2.build(-1, null, R.string.password, null);
        final TextLayout textLayout3 = new TextLayout(this);
        textLayout3.build(-1, null, R.string.branch, null);
        try {
            textLayout3.Acet.setText(gitHouse.getBranchFirst(ExplorerManager.projectFile));
        } catch (Exception unused) {
        }
        final TextLayout textLayout4 = new TextLayout(this);
        textLayout4.build(-1, null, R.string.remote_name, null);
        try {
            textLayout4.Acet.setText(gitHouse.getRemoteNameFirst(ExplorerManager.projectFile));
        } catch (Exception unused2) {
        }
        final CheckBox checkBox = new CheckBox(this);
        checkBox.setText(R.string.forcing_push);
        checkBox.setChecked(false);
        GitHouse.CreditModel credentialsProvider = gitHouse.readCredentialsProvider();
        if (credentialsProvider != null) {
            textLayout.Acet.setText(credentialsProvider.getUsername());
            textLayout2.Acet.setText(credentialsProvider.getPassword());
        }
        linearLayout.addView(textLayout);
        linearLayout.addView(textLayout2);
        linearLayout.addView(textLayout3);
        linearLayout.addView(textLayout4);
        linearLayout.addView(checkBox);
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.push).setView(scrollView).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        final AlertDialog alertDialogShow = dl.show();
        linkGitHubButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$showGitPushDialog$34(alertDialogShow, gitHouse, view);
            }
        });
        alertDialogShow.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$showGitPushDialog$40(textLayout, textLayout2, textLayout3, textLayout4, gitHouse, checkBox, alertDialogShow, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showGitPushDialog$34(AlertDialog alertDialog, GitHouse gitHouse, View view) {
        alertDialog.dismiss();
        gitHouse.showLinkToGitHubDialog(new EditorActivity$$ExternalSyntheticLambda23(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showGitPushDialog$40(TextLayout textLayout, TextLayout textLayout2, TextLayout textLayout3, TextLayout textLayout4, final GitHouse gitHouse, final CheckBox checkBox, final AlertDialog alertDialog, View view) {
        final String text = textLayout.getText("$");
        final String text2 = textLayout2.getText("$");
        final String text3 = textLayout3.getText("$");
        final String text4 = textLayout4.getText("$");
        if (text == null || text2 == null || text3 == null || text4 == null) {
            toast(R.string.add_table_err);
            return;
        }
        final GitHouse.CreditModel creditModel = new GitHouse.CreditModel() { // from class: com.venter.hopweb.EditorActivity.3
            @Override // com.venter.hopweb.GitHouse.CreditModel
            public void setPassword(String str) {
            }

            @Override // com.venter.hopweb.GitHouse.CreditModel
            public void setUsername(String str) {
            }

            @Override // com.venter.hopweb.GitHouse.CreditModel
            public String getUsername() {
                return text;
            }

            @Override // com.venter.hopweb.GitHouse.CreditModel
            public String getPassword() {
                return text2;
            }
        };
        gitHouse.saveCredentialsProvider(creditModel);
        Utils.showWaitAndRunInThread(true, this, new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$showGitPushDialog$39(gitHouse, creditModel, text4, text3, checkBox, alertDialog);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showGitPushDialog$39(GitHouse gitHouse, GitHouse.CreditModel creditModel, String str, String str2, CheckBox checkBox, final AlertDialog alertDialog) {
        try {
            this.taskNum++;
            gitHouse.push(ExplorerManager.projectFile, creditModel, str, str2, checkBox.isChecked());
            runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda55
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$showGitPushDialog$36(alertDialog);
                }
            });
        } catch (Exception e) {
            runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda56
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$showGitPushDialog$38(e);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showGitPushDialog$36(final AlertDialog alertDialog) {
        runOnUiThread(new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$showGitPushDialog$35(alertDialog);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showGitPushDialog$35(AlertDialog alertDialog) {
        toast(R.string.finished);
        alertDialog.dismiss();
        Utils.finishWaiting();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showGitPushDialog$38(final Exception exc) {
        runOnUiThread(new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$showGitPushDialog$37(exc);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showGitPushDialog$37(Exception exc) {
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.error).setMessage(exc.getMessage()).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        dl.show();
        Utils.finishWaiting();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showGitPullDialog() {
        final GitHouse gitHouse = new GitHouse(this);
        ScrollView scrollView = new ScrollView(this);
        scrollView.setFillViewport(true);
        RelativeLayout relativeLayout = new RelativeLayout(this);
        scrollView.addView(relativeLayout);
        LinearLayout linearLayout = new LinearLayout(this);
        Utils.setPaddings(linearLayout, Utils.dp2px(this, 10.0f));
        linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        linearLayout.setOrientation(1);
        relativeLayout.addView(linearLayout);
        GitHouse.LinkGitHubButton linkGitHubButton = new GitHouse.LinkGitHubButton(this);
        linearLayout.addView(linkGitHubButton);
        Utils.setMargins(linkGitHubButton, Utils.dp2px(this, 10.0f));
        final TextLayout textLayout = new TextLayout(this);
        textLayout.build(-1, null, R.string.username, null);
        final TextLayout textLayout2 = new TextLayout(this);
        textLayout2.build(-1, null, R.string.password, null);
        final TextLayout textLayout3 = new TextLayout(this);
        textLayout3.build(-1, null, R.string.branch, null);
        try {
            textLayout3.Acet.setText(gitHouse.getBranchFirst(ExplorerManager.projectFile));
        } catch (Exception unused) {
        }
        final TextLayout textLayout4 = new TextLayout(this);
        textLayout4.build(-1, null, R.string.remote_name, null);
        try {
            textLayout4.Acet.setText(gitHouse.getRemoteNameFirst(ExplorerManager.projectFile));
        } catch (Exception unused2) {
        }
        GitHouse.CreditModel credentialsProvider = gitHouse.readCredentialsProvider();
        if (credentialsProvider != null) {
            textLayout.Acet.setText(credentialsProvider.getUsername());
            textLayout2.Acet.setText(credentialsProvider.getPassword());
        }
        linearLayout.addView(textLayout);
        linearLayout.addView(textLayout2);
        linearLayout.addView(textLayout3);
        linearLayout.addView(textLayout4);
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.pull).setView(scrollView).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        final AlertDialog alertDialogShow = dl.show();
        linkGitHubButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda33
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$showGitPullDialog$41(alertDialogShow, gitHouse, view);
            }
        });
        alertDialogShow.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda44
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$showGitPullDialog$47(textLayout, textLayout2, textLayout3, textLayout4, gitHouse, alertDialogShow, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showGitPullDialog$41(AlertDialog alertDialog, GitHouse gitHouse, View view) {
        alertDialog.dismiss();
        gitHouse.showLinkToGitHubDialog(new EditorActivity$$ExternalSyntheticLambda0(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showGitPullDialog$47(TextLayout textLayout, TextLayout textLayout2, TextLayout textLayout3, TextLayout textLayout4, final GitHouse gitHouse, final AlertDialog alertDialog, View view) {
        final String text = textLayout.getText("$");
        final String text2 = textLayout2.getText("$");
        final String text3 = textLayout3.getText("$");
        final String text4 = textLayout4.getText("$");
        if (text == null || text2 == null || text3 == null || text4 == null) {
            toast(R.string.add_table_err);
            return;
        }
        final GitHouse.CreditModel creditModel = new GitHouse.CreditModel() { // from class: com.venter.hopweb.EditorActivity.4
            @Override // com.venter.hopweb.GitHouse.CreditModel
            public void setPassword(String str) {
            }

            @Override // com.venter.hopweb.GitHouse.CreditModel
            public void setUsername(String str) {
            }

            @Override // com.venter.hopweb.GitHouse.CreditModel
            public String getUsername() {
                return text;
            }

            @Override // com.venter.hopweb.GitHouse.CreditModel
            public String getPassword() {
                return text2;
            }
        };
        gitHouse.saveCredentialsProvider(creditModel);
        Utils.showWaitAndRunInThread(true, this, new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda54
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$showGitPullDialog$46(gitHouse, creditModel, text4, text3, alertDialog);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showGitPullDialog$46(GitHouse gitHouse, GitHouse.CreditModel creditModel, String str, String str2, final AlertDialog alertDialog) {
        try {
            this.taskNum++;
            gitHouse.pull(ExplorerManager.projectFile, creditModel, str, str2);
            runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda25
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$showGitPullDialog$43(alertDialog);
                }
            });
        } catch (Exception e) {
            runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda26
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$showGitPullDialog$45(e);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showGitPullDialog$43(final AlertDialog alertDialog) {
        runOnUiThread(new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda24
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$showGitPullDialog$42(alertDialog);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showGitPullDialog$42(AlertDialog alertDialog) {
        toast(R.string.finished);
        alertDialog.dismiss();
        this.explorerView.refresh();
        Utils.finishWaiting();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showGitPullDialog$45(final Exception exc) {
        runOnUiThread(new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$showGitPullDialog$44(exc);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showGitPullDialog$44(Exception exc) {
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.error).setMessage(exc.getMessage()).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        dl.show();
        Utils.finishWaiting();
    }

    private void createGitRemote(final Runnable runnable) {
        ScrollView scrollView = new ScrollView(this);
        scrollView.setFillViewport(true);
        RelativeLayout relativeLayout = new RelativeLayout(this);
        scrollView.addView(relativeLayout);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        linearLayout.setOrientation(1);
        relativeLayout.addView(linearLayout);
        final TextLayout textLayout = new TextLayout(this);
        textLayout.build(-1, null, R.string.remote_name, null);
        textLayout.Acet.setText(Constants.DEFAULT_REMOTE_NAME);
        final TextLayout textLayout2 = new TextLayout(this);
        textLayout2.build(-1, null, R.string.remote_uri, null);
        linearLayout.addView(textLayout);
        linearLayout.addView(textLayout2);
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.set_remote).setView(scrollView).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        final AlertDialog alertDialogShow = dl.show();
        alertDialogShow.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda37
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$createGitRemote$48(textLayout, textLayout2, alertDialogShow, runnable, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$createGitRemote$48(TextLayout textLayout, TextLayout textLayout2, AlertDialog alertDialog, Runnable runnable, View view) {
        String text = textLayout.getText("$");
        String text2 = textLayout2.getText("$");
        if (text == null || text2 == null) {
            toast(R.string.add_table_err);
            return;
        }
        try {
            new GitHouse(this).addRemote(ExplorerManager.projectFile, text, text2);
            alertDialog.dismiss();
            runnable.run();
        } catch (Exception e) {
            Dl dl = new Dl(this);
            dl.builder.setTitle(R.string.error).setMessage(e.getMessage()).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
            dl.show();
        }
    }

    @Override // androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        if (EditorManager.nowEditingFile != null && !EditorManager.isSaved) {
            try {
                EditorManager.save();
            } catch (Exception unused) {
            }
        }
        Vers.restoreMap = new HashMap();
        Vers.restoreMap.put("projectFile", ExplorerManager.projectFile);
        Vers.restoreMap.put("nowProjectFile", this.explorerView.nowDirectoryFile);
        if (EditorManager.fileCardsList == null || EditorManager.fileCardsList.size() <= 0) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        Iterator<EditorManager.FileItemCard> it = EditorManager.fileCardsList.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().file);
        }
        Vers.restoreMap.put("filesList", arrayList);
        if (EditorManager.nowEditor != null) {
            Vers.restoreMap.put("editingFile", EditorManager.nowEditingFile);
            Vers.restoreMap.put("editingLine", Integer.valueOf(EditorManager.nowEditor.getCaretRow() + 1));
        }
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        if (ExplorerManager.activity == null) {
            return;
        }
        receiveIntent(intent);
    }

    private void receiveIntent(Intent intent) {
        Language.Type mode;
        File file = new File(intent.getStringExtra("projectPath"));
        this.projectFile = file;
        this.initialExplorerDirectoryFile = file;
        EditorManager.init(this, this.binding.editorCup, this.binding.toolbar, this.binding.charsadderCup, this.binding.filesListLayout, this.binding.filesListHsv, this.binding.findandreplaceCup);
        ExplorerManager.init(this, this.binding.explorerTitle, this.binding.explorerPath, this.projectFile, this.binding.explorer, this.binding.explorerPathHsv, this.explorerView, this.binding.blurBgView, this.binding.rootContentLayout, this.importMediaFileResultLauncher);
        this.explorerView.initialize(this.initialExplorerDirectoryFile, new AnonymousClass5(), new AnonymousClass6(), new OnExplorerNavigateListener() { // from class: com.venter.hopweb.EditorActivity.7
            @Override // com.venter.hopweb.explorer.OnExplorerNavigateListener
            public void onSkip(File file2) {
                ExplorerManager.updatePath();
            }
        }, new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$receiveIntent$49();
            }
        }, new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$receiveIntent$50();
            }
        }, new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$receiveIntent$51();
            }
        }, new Handler(getMainLooper()), this.isNightMode);
        try {
            JsonObject jsonObject = (JsonObject) JsonParser.parseString(Utils.read(new File(this.projectFile, ".hopweb/autorun.json")));
            String asString = jsonObject.get(MessageBundle.TITLE_ENTRY).getAsString();
            String asString2 = jsonObject.get(LCStatus.ATTR_MESSAGE).getAsString();
            String asString3 = jsonObject.get("target").getAsString();
            final boolean asBoolean = jsonObject.get("previewability").getAsBoolean();
            final File file2 = new File(this.projectFile, asString3);
            if (!file2.exists() || file2.isDirectory()) {
                throw new Exception();
            }
            if (asBoolean && (mode = EditorManager.getMode(file2)) != Language.Type.HTML && mode != Language.Type.PHP) {
                asBoolean = false;
            }
            this.binding.autoRunTitleTextView.setText(asString);
            this.binding.autoRunMsgTextView.setText(asString2);
            this.binding.startAutoRunCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda6
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    EditorActivity.lambda$receiveIntent$52(asBoolean, file2, view);
                }
            });
            this.binding.editorNoFileTextview.setVisibility(8);
            this.binding.autoRunLayout.setVisibility(0);
            ExplorerManager.hideExplorer(false);
        } catch (Exception unused) {
            this.binding.editorNoFileTextview.setVisibility(0);
            this.binding.autoRunLayout.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: com.venter.hopweb.EditorActivity$5, reason: invalid class name */
    class AnonymousClass5 implements OnItemClickListener {
        AnonymousClass5() {
        }

        @Override // com.venter.hopweb.explorer.OnItemClickListener
        public void onClick(ExplorerFileModel[] explorerFileModelArr, int i) {
            if (i == 0 && !EditorActivity.this.explorerView.nowDirectoryFile.getPath().equals(EditorActivity.this.projectFile.getPath())) {
                if (EditorActivity.this.explorerView.nowDirectoryFile.getPath().equals(ExplorerManager.projectFile.getPath())) {
                    EditorActivity.this.toast(R.string.explorer_root);
                    return;
                } else {
                    EditorActivity.this.explorerView.go(EditorActivity.this.explorerView.nowDirectoryFile.getParentFile(), null);
                    return;
                }
            }
            final File file = new File(explorerFileModelArr[i].getPath());
            if (Utils.isBitmapPicture(file)) {
                Intent intent = new Intent(EditorActivity.this, (Class<?>) ImageActivity.class);
                intent.putExtra("file", file.getPath());
                EditorActivity.this.startActivity(intent);
                return;
            }
            if (Utils.isWebPicture(file)) {
                Intent intent2 = new Intent(EditorActivity.this, (Class<?>) PreviewActivity.class);
                intent2.putExtra("url", XSLTLiaison.FILE_PROTOCOL_PREFIX + Utils.encodeUrl(file.getPath()));
                EditorActivity.this.startActivity(intent2);
            } else if (Utils.isBinaryFile(file)) {
                Dl dl = new Dl(EditorActivity.this);
                dl.builder.setTitle(R.string.how_to_open_this_file).setItems(new String[]{EditorActivity.this.getString(R.string.open_with_hopweb_editor), EditorActivity.this.getString(R.string.open_with)}, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$5$$ExternalSyntheticLambda0
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i2) {
                        this.f$0.lambda$onClick$0(file, dialogInterface, i2);
                    }
                });
                dl.show();
            } else {
                if (file.length() > 500000) {
                    Dl dl2 = new Dl(EditorActivity.this);
                    dl2.builder.setTitle(R.string.do_still_open_it).setMessage(R.string.this_is_a_big_file).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$5$$ExternalSyntheticLambda1
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i2) {
                            EditorManager.setFile(file);
                        }
                    }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
                    dl2.show();
                    return;
                }
                EditorManager.setFile(file);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onClick$0(File file, DialogInterface dialogInterface, int i) {
            if (i == 0) {
                EditorManager.setFile(file);
            } else {
                Utils.openFile(file, EditorActivity.this);
            }
        }
    }

    /* JADX INFO: renamed from: com.venter.hopweb.EditorActivity$6, reason: invalid class name */
    class AnonymousClass6 implements OnItemLongClickListener {
        AnonymousClass6() {
        }

        @Override // com.venter.hopweb.explorer.OnItemLongClickListener
        public boolean onLongClick(ExplorerFileModel[] explorerFileModelArr, int i) {
            if (i == 0 && !EditorActivity.this.explorerView.nowDirectoryFile.getPath().equals(EditorActivity.this.projectFile.getPath())) {
                return false;
            }
            final File file = new File(explorerFileModelArr[i].getPath());
            String[] strArr = {EditorActivity.this.getString(R.string.open_with), EditorActivity.this.getString(R.string.rename), EditorActivity.this.getString(R.string.delete), EditorActivity.this.getString(R.string.copy_path), EditorActivity.this.getString(R.string.move), EditorActivity.this.getString(R.string.copy)};
            Dl dl = new Dl(EditorActivity.this);
            dl.builder.setTitle(file.getName()).setItems(strArr, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda0
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    this.f$0.lambda$onLongClick$5(file, dialogInterface, i2);
                }
            });
            dl.show();
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onLongClick$0(File file) {
            Utils.openFile(file, EditorActivity.this);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onLongClick$1(File file, EditText editText, AlertDialog alertDialog, View view) {
            File file2 = new File(file.getParent() + "/" + editText.getText().toString());
            if (file2.exists()) {
                Utils.toast(EditorActivity.this, R.string.has_same_file);
                return;
            }
            alertDialog.dismiss();
            if (file.renameTo(file2)) {
                EditorActivity.this.explorerView.refresh();
                Utils.toast(EditorActivity.this, R.string.finished);
            } else {
                Utils.showError(EditorActivity.this, new IOException("Can't rename file."));
            }
        }

        /* JADX INFO: renamed from: com.venter.hopweb.EditorActivity$6$1, reason: invalid class name */
        class AnonymousClass1 implements View.OnClickListener {
            final /* synthetic */ AlertDialog val$ad2;
            final /* synthetic */ boolean val$finalIsOpened;
            final /* synthetic */ File val$now;

            AnonymousClass1(AlertDialog alertDialog, boolean z, File file) {
                this.val$ad2 = alertDialog;
                this.val$finalIsOpened = z;
                this.val$now = file;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                this.val$ad2.dismiss();
                if (this.val$finalIsOpened) {
                    for (EditorManager.FileItemCard fileItemCard : EditorManager.fileCardsList) {
                        if (fileItemCard.file.getPath().equals(this.val$now.getPath())) {
                            if (fileItemCard.isSelected) {
                                EditorManager.save(new Runnable() { // from class: com.venter.hopweb.EditorActivity$6$1$$ExternalSyntheticLambda0
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        this.f$0.lambda$onClick$0();
                                    }
                                });
                                return;
                            }
                            EditorManager.filesListLayout.removeView(fileItemCard);
                            EditorManager.fileCardsList.remove(fileItemCard);
                            startDelete();
                            return;
                        }
                    }
                    return;
                }
                startDelete();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public /* synthetic */ void lambda$onClick$0() {
                EditorManager.closeFile();
                startDelete();
            }

            /* JADX INFO: renamed from: com.venter.hopweb.EditorActivity$6$1$1, reason: invalid class name and collision with other inner class name */
            class RunnableC00361 implements Runnable {
                boolean isDelAccomplish = false;

                RunnableC00361() {
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.isDelAccomplish = Utils.delete(AnonymousClass1.this.val$now.getPath());
                    EditorActivity.this.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.EditorActivity.6.1.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            Utils.finishWaiting();
                            if (RunnableC00361.this.isDelAccomplish) {
                                EditorActivity.this.explorerView.refresh();
                                Utils.toast(EditorActivity.this, R.string.finished);
                            } else {
                                Utils.showError(EditorActivity.this, new IOException("Can't delete the file."));
                            }
                        }
                    });
                }
            }

            private void startDelete() {
                Utils.showWaitAndRunInThread(false, EditorActivity.this, new RunnableC00361());
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onLongClick$3(final File file, AlertDialog alertDialog, final File file2) {
            try {
                if (new File(file2.getPath(), file.getName()).exists()) {
                    Utils.toast(EditorActivity.this, R.string.has_same_file);
                } else if (new File(file2.getPath(), file.getName()).getPath().startsWith(file.getPath())) {
                    Utils.toast(EditorActivity.this, R.string.cant_do_dir);
                } else {
                    alertDialog.dismiss();
                    Utils.showWaitAndRunInThread(false, EditorActivity.this, new Runnable() { // from class: com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda1
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.lambda$onLongClick$2(file, file2);
                        }
                    });
                }
            } catch (Exception e) {
                Utils.showError(EditorActivity.this, e);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onLongClick$2(File file, File file2) {
            try {
                if (file.isFile()) {
                    Utils.copyFile(file.getPath(), new File(file2.getPath(), file.getName()).getPath());
                } else if (Utils.copyDir(file.getPath() + "/", new File(file2.getPath(), file.getName()).getPath() + "/") == -1) {
                    throw new Exception();
                }
                if (!Utils.delete(file.getPath())) {
                    throw new Exception();
                }
                EditorActivity.this.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.EditorActivity.6.3
                    @Override // java.lang.Runnable
                    public void run() {
                        Utils.finishWaiting();
                        EditorActivity.this.explorerView.refresh();
                        Utils.toast(EditorActivity.this, R.string.finished);
                    }
                });
            } catch (Exception e) {
                EditorActivity.this.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.EditorActivity.6.4
                    @Override // java.lang.Runnable
                    public void run() {
                        Utils.showError(EditorActivity.this, e);
                    }
                });
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Type inference fix 'apply assigned field type' failed
        java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
        	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
        	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
        	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
         */
        public /* synthetic */ void lambda$onLongClick$5(final File file, DialogInterface dialogInterface, int i) {
            String relativePath;
            if (i == 0) {
                if (file.isFile()) {
                    if (EditorManager.nowEditingFile != null && EditorManager.nowEditingFile.getPath().equals(file.getPath()) && !EditorManager.isSaved) {
                        EditorManager.save(new Runnable() { // from class: com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda2
                            @Override // java.lang.Runnable
                            public final void run() {
                                this.f$0.lambda$onLongClick$0(file);
                            }
                        });
                        return;
                    } else {
                        Utils.openFile(file, EditorActivity.this);
                        return;
                    }
                }
                Utils.toast(EditorActivity.this, R.string.selected_dir);
                return;
            }
            if (i == 1) {
                final EditText editText = new EditText(EditorActivity.this);
                editText.setText(file.getName());
                Dl dl = new Dl(EditorActivity.this);
                dl.builder.setTitle(R.string.rename);
                dl.builder.setView(editText);
                dl.builder.setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
                final AlertDialog alertDialogShow = dl.show();
                alertDialogShow.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda3
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        this.f$0.lambda$onLongClick$1(file, editText, alertDialogShow, view);
                    }
                });
                return;
            }
            boolean z = false;
            z = false;
            z = false;
            z = false;
            if (i == 2) {
                if (file.isFile() && EditorManager.fileCardsList != null && EditorManager.fileCardsList.size() > 0) {
                    Iterator<EditorManager.FileItemCard> it = EditorManager.fileCardsList.iterator();
                    while (it.hasNext()) {
                        if (it.next().file.getPath().equals(file.getPath())) {
                            z = true;
                        }
                    }
                }
                Dl dl2 = new Dl(EditorActivity.this);
                dl2.builder.setTitle(R.string.delete_title).setPositiveButton(R.string.delete, (DialogInterface.OnClickListener) null);
                if (z) {
                    dl2.builder.setMessage(R.string.file_has_opened);
                }
                AlertDialog alertDialogShow2 = dl2.show();
                Button button = alertDialogShow2.getButton(-1);
                button.setTextColor(SupportMenu.CATEGORY_MASK);
                button.setOnClickListener(new AnonymousClass1(alertDialogShow2, z, file));
                return;
            }
            if (i != 3) {
                if (i == 4) {
                    EditorActivity editorActivity = EditorActivity.this;
                    FilePicker filePicker = new FilePicker(editorActivity, editorActivity.isNightMode);
                    filePicker.setForPickingFolder(true);
                    filePicker.setHomeFolder(ExplorerManager.projectFile);
                    filePicker.setOnSelectedListener(new OnSelectedListener() { // from class: com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda4
                        @Override // com.venter.filepicker.OnSelectedListener
                        public final void run(AlertDialog alertDialog, File file2) {
                            this.f$0.lambda$onLongClick$3(file, alertDialog, file2);
                        }
                    });
                    filePicker.show();
                    return;
                }
                if (i != 5) {
                    return;
                }
                EditorActivity editorActivity2 = EditorActivity.this;
                FilePicker filePicker2 = new FilePicker(editorActivity2, editorActivity2.isNightMode);
                filePicker2.setForPickingFolder(true);
                filePicker2.setHomeFolder(ExplorerManager.projectFile);
                filePicker2.setOnSelectedListener(new OnSelectedListener() { // from class: com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda5
                    @Override // com.venter.filepicker.OnSelectedListener
                    public final void run(AlertDialog alertDialog, File file2) {
                        this.f$0.lambda$onLongClick$4(file, alertDialog, file2);
                    }
                });
                filePicker2.show();
                return;
            }
            String string = EditorActivity.this.getString(R.string.copy_full_path);
            String string2 = EditorActivity.this.getString(R.string.copy_website_path);
            String string3 = EditorActivity.this.getString(R.string.copy_related_file_path);
            try {
                relativePath = Utils.getRelativePath(EditorManager.nowEditingFile.getPath(), file.getPath());
            } catch (Exception unused) {
                relativePath = "";
            }
            String[] strArr = (EditorManager.nowEditingFile == null || relativePath.trim().equals("")) ? new String[]{string, string2} : new String[]{string, string2, string3};
            ScrollView scrollView = new ScrollView(EditorActivity.this);
            scrollView.setFillViewport(true);
            RelativeLayout relativeLayout = new RelativeLayout(EditorActivity.this);
            relativeLayout.setLayoutParams(new FrameLayout.LayoutParams(-1, -2));
            LinearLayout linearLayout = new LinearLayout(EditorActivity.this);
            linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
            linearLayout.setOrientation(1);
            linearLayout.setPadding(Utils.dp2px(EditorActivity.this, 10.0f), Utils.dp2px(EditorActivity.this, 10.0f), Utils.dp2px(EditorActivity.this, 10.0f), Utils.dp2px(EditorActivity.this, 10.0f));
            scrollView.addView(relativeLayout);
            relativeLayout.addView(linearLayout);
            Dl dl3 = new Dl(EditorActivity.this);
            dl3.builder.setTitle(R.string.copy_path);
            dl3.builder.setView(scrollView);
            final AlertDialog alertDialogShow3 = dl3.show();
            for (int i2 = 0; i2 < strArr.length; i2++) {
                final HButton hButton = new HButton(EditorActivity.this);
                hButton.leftImg.setVisibility(8);
                hButton.titleTv.setText(strArr[i2]);
                if (i2 == 0) {
                    hButton.descriptionTv.setText(file.getPath());
                } else if (i2 == 1) {
                    hButton.descriptionTv.setText(file.getPath().substring(ExplorerManager.projectFile.getPath().length() + 1));
                } else if (i2 == 2) {
                    hButton.descriptionTv.setText(relativePath);
                }
                hButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorActivity.6.2
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        alertDialogShow3.dismiss();
                        Utils.copyText(EditorActivity.this, hButton.descriptionTv.getText().toString());
                        Utils.toast(EditorActivity.this, R.string.finished);
                    }
                });
                linearLayout.addView(hButton);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onLongClick$4(File file, AlertDialog alertDialog, File file2) {
            try {
                if (new File(file2.getPath(), file.getName()).exists()) {
                    Utils.toast(EditorActivity.this, R.string.has_same_file);
                } else if (new File(file2.getPath(), file.getName()).getPath().startsWith(file.getPath())) {
                    Utils.toast(EditorActivity.this, R.string.cant_do_dir);
                } else {
                    alertDialog.dismiss();
                    Utils.showWaitAndRunInThread(false, EditorActivity.this, new AnonymousClass5(file, file2));
                }
            } catch (Exception e) {
                Utils.showError(EditorActivity.this, e);
            }
        }

        /* JADX INFO: renamed from: com.venter.hopweb.EditorActivity$6$5, reason: invalid class name */
        class AnonymousClass5 implements Runnable {
            final /* synthetic */ File val$file;
            final /* synthetic */ File val$now;

            AnonymousClass5(File file, File file2) {
                this.val$now = file;
                this.val$file = file2;
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    if (this.val$now.isFile()) {
                        Utils.copyFile(this.val$now.getPath(), new File(this.val$file.getPath(), this.val$now.getName()).getPath());
                    } else if (Utils.copyDir(this.val$now.getPath() + "/", new File(this.val$file.getPath(), this.val$now.getName()).getPath() + "/") == -1) {
                        throw new Exception();
                    }
                    EditorActivity.this.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.EditorActivity.6.5.1
                        @Override // java.lang.Runnable
                        public void run() {
                            Utils.finishWaiting();
                            Utils.toast(EditorActivity.this, R.string.finished);
                        }
                    });
                } catch (Exception e) {
                    EditorActivity.this.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.EditorActivity$6$5$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.lambda$run$0(e);
                        }
                    });
                }
            }

            /* JADX INFO: Access modifiers changed from: private */
            public /* synthetic */ void lambda$run$0(Exception exc) {
                Utils.showError(EditorActivity.this, exc);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$receiveIntent$49() {
        if (this.explorerView.getNameFilter() == null) {
            this.binding.searchBarLayout.setVisibility(8);
            this.binding.toolsBarLayout.setVisibility(0);
        }
        this.binding.swipeRefreshLayout.setVisibility(8);
        this.binding.explorerNoFileLayout.setVisibility(8);
        this.binding.explorerProgressbarLayout.setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$receiveIntent$50() {
        this.binding.swipeRefreshLayout.setVisibility(0);
        this.binding.explorerNoFileLayout.setVisibility(8);
        this.binding.explorerProgressbarLayout.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$receiveIntent$51() {
        this.binding.swipeRefreshLayout.setVisibility(8);
        this.binding.explorerNoFileLayout.setVisibility(0);
        this.binding.explorerProgressbarLayout.setVisibility(8);
        if (this.explorerView.nowDirectoryFile.getPath().equals(this.projectFile.getPath())) {
            this.binding.backCardView.setVisibility(8);
        } else {
            this.binding.backCardView.setVisibility(0);
        }
    }

    static /* synthetic */ void lambda$receiveIntent$52(boolean z, File file, View view) {
        if (z) {
            if (EditorManager.getMode(file) == Language.Type.PHP) {
                EditorManager.previewPHP(file);
                return;
            } else {
                EditorManager.previewHTML(file);
                return;
            }
        }
        EditorManager.setFile(file);
    }

    private void exitAndClean() {
        Vers.restoreMap = null;
        Utils.showWaitAndRunInThread(false, this, new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$exitAndClean$54();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$exitAndClean$54() {
        if (Vers.phpServerHelper != null) {
            Vers.phpServerHelper.setRunning(false);
            Vers.phpServerHelper.stopServer();
            Vers.phpServerHelper = null;
        }
        if (Vers.databaseServerHelper != null) {
            Vers.databaseServerHelper.setRunning(false);
            Vers.databaseServerHelper.stopServer();
            Vers.databaseServerHelper = null;
        }
        runOnUiThread(new Runnable() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$exitAndClean$53();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$exitAndClean$53() {
        Utils.finishWaiting();
        finish();
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (i != 4 || Vers.i.isPlayingExplorerAnim) {
            return true;
        }
        if (ExplorerManager.explorer.getVisibility() == 0) {
            ExplorerManager.hideExplorer(false);
        } else if (EditorManager.nowEditingFile != null) {
            EditorManager.closeFile();
        } else if (this.taskNum > 0) {
            Dl dl = new Dl(this);
            dl.builder.setTitle(R.string.task_in_background).setMessage(R.string.quit_when_task_running_warn).setPositiveButton(R.string.close, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda30
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    this.f$0.lambda$onKeyDown$55(dialogInterface, i2);
                }
            }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
            dl.show();
        } else {
            exitAndClean();
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onKeyDown$55(DialogInterface dialogInterface, int i) {
        exitAndClean();
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        if (TipsManager.has("preview_button_text", this) && EditorManager.charsAdder != null && EditorManager.charsAdder.previewTipTextView.getVisibility() == 0) {
            EditorManager.charsAdder.previewTipTextView.setVisibility(8);
        }
        if (!EditorManager.isSaved || EditorManager.nowEditingFile == null) {
            return;
        }
        try {
            final String str = Utils.read(EditorManager.nowEditingFile);
            if (str.equals(EditorManager.nowEditor.getString())) {
                return;
            }
            Dl dl = new Dl(this);
            dl.builder.setTitle(R.string.do_reopen_file).setMessage(R.string.do_reopen_description).setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda11
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    EditorManager.nowEditor.setText(str);
                }
            });
            dl.show();
        } catch (Exception unused) {
        }
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        EditorManager.optionsMenu = menu;
        getMenuInflater().inflate(R.menu.editor_menu, menu);
        for (int i = 0; i < menu.size(); i++) {
            Drawable icon = menu.getItem(i).getIcon();
            if (icon != null) {
                icon.mutate();
                icon.setColorFilter(ContextCompat.getColor(this, R.color.activityForeground), PorterDuff.Mode.SRC_ATOP);
            }
        }
        EditorManager.setOptionsMenuVisibility(false);
        if (EditorManager.nowEditingFile != null) {
            EditorManager.setOptionsMenuVisibility(true);
            EditorManager.controlOptionsMenu();
        }
        return true;
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            if (EditorManager.fileCardsList == null || EditorManager.fileCardsList.size() == 0) {
                ExplorerManager.showExplorer(false);
            }
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        EditorManager.everywherePreviewFile = null;
        EditorManager.charsAdder = null;
    }
}
