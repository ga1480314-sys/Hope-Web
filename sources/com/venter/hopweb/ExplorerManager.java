package com.venter.hopweb;

import android.app.Activity;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.drawable.BitmapDrawable;
import android.os.Handler;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.activity.result.ActivityResultLauncher;
import androidx.appcompat.app.AlertDialog;
import androidx.core.content.ContextCompat;
import com.venter.filepicker.FilePicker;
import com.venter.filepicker.OnSelectedListener;
import com.venter.hopweb.explorer.ExplorerView;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.base.SelectionLayout;
import java.io.File;
import java.io.IOException;
import jp.wasabeef.blurry.Blurry;

/* JADX INFO: loaded from: classes2.dex */
public class ExplorerManager {
    public static Activity activity;
    private static Animation animationIn;
    private static Animation animationOut;
    public static View blurBGView;
    public static LinearLayout explorer;
    public static ExplorerView explorerView;
    public static Vers.FileType fileType;
    private static ActivityResultLauncher<Intent> importMediaFileResultLauncher;
    private static TextView pathTv;
    private static HorizontalScrollView pathTvHsv;
    public static File projectFile;
    public static ViewGroup rootLayout;
    public static String title;
    private static TextView titleTv;

    public static void init(Activity activity2, TextView textView, TextView textView2, File file, LinearLayout linearLayout, HorizontalScrollView horizontalScrollView, ExplorerView explorerView2, View view, ViewGroup viewGroup, ActivityResultLauncher<Intent> activityResultLauncher) {
        titleTv = textView;
        pathTv = textView2;
        title = null;
        pathTvHsv = horizontalScrollView;
        projectFile = file;
        explorer = linearLayout;
        explorerView = explorerView2;
        blurBGView = view;
        rootLayout = viewGroup;
        importMediaFileResultLauncher = activityResultLauncher;
        activity = activity2;
        try {
            reGetTitle();
        } catch (IOException e) {
            Utils.showError(activity2, e);
        }
        animationIn = AnimationUtils.loadAnimation(activity2, R.anim.explorer_in);
        animationOut = AnimationUtils.loadAnimation(activity2, R.anim.explorer_out);
        if (EditorManager.everywherePreviewFile == null) {
            EditorManager.everywherePreviewFile = new File(file, "index.html");
            if (!EditorManager.everywherePreviewFile.exists()) {
                EditorManager.everywherePreviewFile = new File(file, "index.php");
            }
            if (EditorManager.everywherePreviewFile.exists()) {
                return;
            }
            EditorManager.everywherePreviewFile = null;
        }
    }

    public static void showExplorer(boolean z) {
        blurBGView.setBackground(new BitmapDrawable(activity.getResources(), Blurry.with(activity).radius(8).sampling(8).capture(rootLayout).get()));
        if (explorer.getVisibility() == 0) {
            return;
        }
        Utils.hideIME(activity);
        if (z) {
            explorer.setVisibility(0);
        } else {
            explorer.startAnimation(animationIn);
            animationIn.setAnimationListener(new Animation.AnimationListener() { // from class: com.venter.hopweb.ExplorerManager.1
                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationRepeat(Animation animation) {
                }

                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationStart(Animation animation) {
                    Vers.i.isPlayingExplorerAnim = true;
                }

                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationEnd(Animation animation) {
                    ExplorerManager.explorer.setVisibility(0);
                    ExplorerManager.explorer.clearAnimation();
                    Vers.i.isPlayingExplorerAnim = false;
                }
            });
        }
    }

    public static void hideExplorer(boolean z) {
        if (explorer.getVisibility() == 4) {
            return;
        }
        if (z) {
            explorer.setVisibility(4);
        } else {
            explorer.startAnimation(animationOut);
            animationOut.setAnimationListener(new Animation.AnimationListener() { // from class: com.venter.hopweb.ExplorerManager.2
                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationRepeat(Animation animation) {
                }

                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationStart(Animation animation) {
                    Vers.i.isPlayingExplorerAnim = true;
                }

                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationEnd(Animation animation) {
                    ExplorerManager.explorer.setVisibility(4);
                    ExplorerManager.explorer.clearAnimation();
                    Vers.i.isPlayingExplorerAnim = false;
                }
            });
        }
    }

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
    public static void createNewFile() {
        fileType = Vers.FileType.HTML;
        String[] strArr = {activity.getString(R.string.folder), activity.getString(R.string.create_empty_file), activity.getString(R.string.create_html), activity.getString(R.string.create_css), activity.getString(R.string.create_js), activity.getString(R.string.create_php), activity.getString(R.string.create_php_web), activity.getString(R.string.create_xml), activity.getString(R.string.create_json)};
        final String[] strArr2 = {"", "", ".html", ".css", ".js", ".php", ".php", ".xml", ".json"};
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setPadding(Utils.dp2px(activity, 10.0f), Utils.dp2px(activity, 10.0f), Utils.dp2px(activity, 10.0f), Utils.dp2px(activity, 10.0f));
        linearLayout.setOrientation(1);
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(0);
        final EditText editText = new EditText(activity);
        editText.setLayoutParams(new LinearLayout.LayoutParams(-2, -2, 1.0f));
        editText.setText(R.string.new_file);
        linearLayout2.addView(editText);
        final TextView textView = new TextView(activity);
        textView.setTextColor(ContextCompat.getColor(activity, R.color.activityForeground));
        linearLayout2.addView(textView);
        SelectionLayout selectionLayout = new SelectionLayout((Context) activity, strArr, new SelectionLayout.OnSelectedListener() { // from class: com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda3
            @Override // com.venter.hopweb.w.base.SelectionLayout.OnSelectedListener
            public final void onSelect(int i) {
                ExplorerManager.lambda$createNewFile$0(textView, strArr2, i);
            }
        }, true);
        selectionLayout.setSelection(2);
        linearLayout.addView(selectionLayout);
        linearLayout.addView(linearLayout2);
        Dl dl = new Dl(activity);
        dl.builder.setTitle(R.string.create_file);
        dl.builder.setView(linearLayout);
        dl.builder.setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        final AlertDialog alertDialogShow = dl.show();
        alertDialogShow.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExplorerManager.lambda$createNewFile$1(editText, alertDialogShow, view);
            }
        });
    }

    static /* synthetic */ void lambda$createNewFile$0(TextView textView, String[] strArr, int i) {
        textView.setText(strArr[i]);
        fileType = Vers.fileTypesIndexedArray[i];
    }

    static /* synthetic */ void lambda$createNewFile$1(EditText editText, AlertDialog alertDialog, View view) {
        if (editText.getText().toString().trim().equals("")) {
            return;
        }
        String str = ".php";
        String str2 = "create_html";
        switch (AnonymousClass4.$SwitchMap$com$venter$hopweb$u$Vers$FileType[fileType.ordinal()]) {
            case 1:
            default:
                str = ".html";
                break;
            case 2:
                str2 = "create_css";
                str = ".css";
                break;
            case 3:
                str2 = "create_js";
                str = ".js";
                break;
            case 4:
                str2 = "create_php";
                break;
            case 5:
                str2 = "create_php_web";
                break;
            case 6:
                str2 = "create_xml";
                str = ".xml";
                break;
            case 7:
                str2 = "create_json";
                str = ".json";
                break;
            case 8:
                str = "";
                str2 = "none";
                break;
            case 9:
                str = "";
                str2 = str;
                break;
        }
        String strConcat = str2.concat(str);
        String string = editText.getText().toString();
        if (!string.toLowerCase().endsWith(str)) {
            string = string + str;
        }
        File file = new File(explorerView.nowDirectoryFile, string);
        if (file.exists()) {
            Utils.toast(activity, R.string.has_same_file);
            return;
        }
        alertDialog.dismiss();
        try {
            if (strConcat.equals("")) {
                file.mkdirs();
                explorerView.go(file, null);
                return;
            }
            if (strConcat.equals("none")) {
                file.createNewFile();
            } else {
                Utils.copyDataToSD(activity, strConcat, file.getPath());
            }
            EditorManager.setFile(file);
            explorerView.refresh();
        } catch (Exception e) {
            Utils.showError(activity, e);
        }
    }

    /* JADX INFO: renamed from: com.venter.hopweb.ExplorerManager$4, reason: invalid class name */
    static /* synthetic */ class AnonymousClass4 {
        static final /* synthetic */ int[] $SwitchMap$com$venter$hopweb$u$Vers$FileType;

        static {
            int[] iArr = new int[Vers.FileType.values().length];
            $SwitchMap$com$venter$hopweb$u$Vers$FileType = iArr;
            try {
                iArr[Vers.FileType.HTML.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$venter$hopweb$u$Vers$FileType[Vers.FileType.CSS.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$venter$hopweb$u$Vers$FileType[Vers.FileType.JS.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$venter$hopweb$u$Vers$FileType[Vers.FileType.PHP.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$venter$hopweb$u$Vers$FileType[Vers.FileType.PHP_WEB.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$venter$hopweb$u$Vers$FileType[Vers.FileType.XML.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$com$venter$hopweb$u$Vers$FileType[Vers.FileType.JSON.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$com$venter$hopweb$u$Vers$FileType[Vers.FileType.TEXT.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$com$venter$hopweb$u$Vers$FileType[Vers.FileType.FOLDER.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
        }
    }

    public static void importFile() {
        Dl dl = new Dl(activity);
        dl.builder.setTitle(R.string.import_files).setItems(new String[]{activity.getString(R.string.import_media_file), activity.getString(R.string.import_other_type_file)}, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ExplorerManager.lambda$importFile$4(dialogInterface, i);
            }
        });
        dl.show();
    }

    static /* synthetic */ void lambda$importFile$4(DialogInterface dialogInterface, int i) {
        if (i == 0) {
            Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
            intent.addCategory("android.intent.category.OPENABLE");
            intent.setType("*/*");
            importMediaFileResultLauncher.launch(intent);
            return;
        }
        if (i == 1) {
            Activity activity2 = activity;
            FilePicker filePicker = new FilePicker(activity2, ((EditorActivity) activity2).isNightMode);
            filePicker.setForPickingFolder(false);
            filePicker.setDialogTitle(activity.getString(R.string.import_files));
            filePicker.setOnSelectedListener(new OnSelectedListener() { // from class: com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda0
                @Override // com.venter.filepicker.OnSelectedListener
                public final void run(AlertDialog alertDialog, File file) {
                    ExplorerManager.lambda$importFile$3(alertDialog, file);
                }
            });
            filePicker.show();
        }
    }

    static /* synthetic */ void lambda$importFile$3(final AlertDialog alertDialog, final File file) {
        final File file2 = new File(explorerView.nowDirectoryFile, file.getName());
        if (file2.exists()) {
            Dl dl = new Dl(activity);
            dl.builder.setTitle(R.string.prompt).setMessage(activity.getString(R.string.has_same_file) + "\n\n" + activity.getString(R.string.whether_replace_it)).setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda2
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    ExplorerManager.lambda$importFile$2(alertDialog, file, file2, dialogInterface, i);
                }
            }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
            dl.show();
        } else {
            alertDialog.dismiss();
            try {
                Utils.copyFile(file.getPath(), file2.getPath());
                Utils.toast(activity, R.string.import_successfully);
            } catch (Exception e) {
                Utils.showError(activity, e);
            }
            explorerView.refresh();
        }
    }

    static /* synthetic */ void lambda$importFile$2(AlertDialog alertDialog, File file, File file2, DialogInterface dialogInterface, int i) {
        alertDialog.dismiss();
        try {
            Utils.copyFile(file.getPath(), file2.getPath());
            Utils.toast(activity, R.string.import_successfully);
        } catch (Exception e) {
            Utils.showError(activity, e);
        }
        explorerView.refresh();
    }

    public static void updatePath() {
        pathTv.setText(activity.getString(R.string.website) + explorerView.nowDirectoryFile.getPath().replace(projectFile.getPath(), ""));
        new Handler().post(new Runnable() { // from class: com.venter.hopweb.ExplorerManager.3
            @Override // java.lang.Runnable
            public void run() {
                ExplorerManager.pathTvHsv.fullScroll(66);
            }
        });
    }

    public static void reGetTitle() throws IOException {
        String name = projectFile.getName();
        title = name;
        titleTv.setText(name);
    }
}
