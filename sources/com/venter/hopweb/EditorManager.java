package com.venter.hopweb;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.widget.Button;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.appcompat.widget.Toolbar;
import androidx.core.content.ContextCompat;
import androidx.core.internal.view.SupportMenu;
import com.google.android.material.card.MaterialCardView;
import com.venter.filepicker.FilePicker;
import com.venter.filepicker.OnSelectedListener;
import com.venter.hopweb.u.Settings;
import com.venter.hopweb.u.TipsManager;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.u.server.php.PHPServerHelper;
import com.venter.hopweb.w.CharsAdder;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.Editor;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import org.apache.tools.ant.taskdefs.XSLTLiaison;
import org.slf4j.Marker;
import textwarrior.common.Language;
import textwarrior.onTextChangeEvent;

/* JADX INFO: loaded from: classes2.dex */
public class EditorManager {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static EditorActivity activity = null;
    public static CharsAdder charsAdder = null;
    public static LinearLayout charsAdderCup = null;
    public static LinearLayout editorCup = null;
    public static HorizontalScrollView filesListHsv = null;
    public static LinearLayout filesListLayout = null;
    public static LinearLayout findAndReplaceCup = null;
    public static boolean isSaved = true;
    public static File nowEditingFile;
    public static Editor nowEditor;
    public static FileItemCard nowFileItemCard;
    public static Menu optionsMenu;
    public static Toolbar toolbar;
    public static Boolean isRunningServer = false;
    public static Boolean isRunningDatabase = false;
    public static File everywherePreviewFile = null;
    public static List<FileItemCard> fileCardsList = null;

    static /* synthetic */ void lambda$save$20() {
    }

    static /* synthetic */ void lambda$setFile$0() {
    }

    public static void init(EditorActivity editorActivity, LinearLayout linearLayout, Toolbar toolbar2, LinearLayout linearLayout2, LinearLayout linearLayout3, HorizontalScrollView horizontalScrollView, LinearLayout linearLayout4) {
        activity = editorActivity;
        editorCup = linearLayout;
        toolbar = toolbar2;
        charsAdderCup = linearLayout2;
        findAndReplaceCup = linearLayout4;
        filesListLayout = linearLayout3;
        filesListHsv = horizontalScrollView;
        nowEditingFile = null;
        isSaved = true;
        nowEditor = null;
        isRunningServer = false;
        isRunningDatabase = false;
        fileCardsList = null;
        nowFileItemCard = null;
    }

    public static void setFile(File file) {
        setFile(file, new Runnable() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                EditorManager.lambda$setFile$0();
            }
        });
    }

    public static void setFile(final File file, final Runnable runnable) {
        if (nowEditingFile != null && file.getPath().equals(nowEditingFile.getPath())) {
            ExplorerManager.hideExplorer(false);
            setFileItemCardSelected(file);
        } else {
            closeFile(new Runnable() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda18
                @Override // java.lang.Runnable
                public final void run() {
                    EditorManager.lambda$setFile$7(file, runnable);
                }
            });
        }
    }

    static /* synthetic */ void lambda$setFile$7(File file, Runnable runnable) {
        try {
            toolbar.setSubtitle("1:1");
            nowFileItemCard = addFile(file);
            nowEditingFile = file;
            String str = Utils.read(file);
            Language.Type mode = getMode(file);
            EditorActivity editorActivity = activity;
            Editor editor = new Editor(str, mode, editorActivity, editorActivity.isNightMode, new onTextChangeEvent() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda23
                @Override // textwarrior.onTextChangeEvent
                public final void run() {
                    EditorManager.star();
                }
            });
            nowEditor = editor;
            editorCup.addView(editor);
            activity.binding.noFileRelativeLayout.setVisibility(8);
            editorCup.setVisibility(0);
            setOptionsMenuVisibility(true);
            controlOptionsMenu();
            unstar();
            reSetCharsAdder();
            charsAdderCup.setVisibility(0);
            Language.Type mode2 = getMode(nowEditingFile);
            if (mode2 == Language.Type.HTML) {
                setPreviewOnClick(new View.OnClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda24
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        EditorManager.lambda$setFile$2(view);
                    }
                });
            } else if (mode2 == Language.Type.PHP) {
                setPreviewOnClick(new View.OnClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda25
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        EditorManager.lambda$setFile$3(view);
                    }
                });
            } else {
                setPreviewOnClick(new View.OnClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda1
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        EditorManager.lambda$setFile$5(view);
                    }
                });
                setPreviewOnLongClick(new View.OnLongClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda2
                    @Override // android.view.View.OnLongClickListener
                    public final boolean onLongClick(View view) {
                        return EditorManager.lambda$setFile$6(view);
                    }
                });
            }
            setFileItemCardSelected(file);
            runnable.run();
        } catch (Exception e) {
            Utils.showError(activity, e);
        }
    }

    static /* synthetic */ void lambda$setFile$2(View view) {
        save();
        previewHTML(nowEditingFile);
        TipsManager.create("preview_button_text", activity);
    }

    static /* synthetic */ void lambda$setFile$3(View view) {
        save();
        previewPHP(nowEditingFile);
        TipsManager.create("preview_button_text", activity);
    }

    static /* synthetic */ void lambda$setFile$5(View view) {
        save();
        if (!TipsManager.has("everywhere_preview", activity)) {
            Dl dl = new Dl(activity);
            dl.builder.setTitle(R.string.everywhere_preview).setMessage(R.string.everywhere_preview_description).setCancelable(false).setPositiveButton(R.string.got_it, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda4
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    EditorManager.lambda$setFile$4(dialogInterface, i);
                }
            });
            dl.show();
        } else {
            everywherePreview();
        }
        TipsManager.create("preview_button_text", activity);
    }

    static /* synthetic */ void lambda$setFile$4(DialogInterface dialogInterface, int i) {
        everywherePreview();
        TipsManager.create("everywhere_preview", activity);
    }

    static /* synthetic */ boolean lambda$setFile$6(View view) {
        chooseEverywherePreview();
        return true;
    }

    public static void previewHTML(File file) {
        try {
            previewForFile(file);
        } catch (IOException e) {
            Utils.showError(activity, e);
        }
    }

    public static void previewPHP(File file) {
        if (!Vers.isArm64) {
            Utils.toast(activity, R.string.this_file_cannot_preview);
            return;
        }
        if (isRunningServer.booleanValue()) {
            try {
                previewForFile(file);
                return;
            } catch (IOException e) {
                Utils.showError(activity, e);
                return;
            }
        }
        preview(PHPServerHelper.INSTANCE.runOffline(activity, file), true, file.getParent());
    }

    public static void controlOptionsMenu() {
        Language.Type mode = getMode(nowEditingFile);
        optionsMenu.findItem(R.id.undo).setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda5
            @Override // android.view.MenuItem.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return EditorManager.lambda$controlOptionsMenu$8(menuItem);
            }
        });
        optionsMenu.findItem(R.id.redo).setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda6
            @Override // android.view.MenuItem.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return EditorManager.lambda$controlOptionsMenu$9(menuItem);
            }
        });
        optionsMenu.findItem(R.id.save).setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda7
            @Override // android.view.MenuItem.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return EditorManager.lambda$controlOptionsMenu$10(menuItem);
            }
        });
        if (mode == Language.Type.HTML || mode == Language.Type.CSS || mode == Language.Type.JS || mode == Language.Type.JSON || mode == Language.Type.XML || mode == Language.Type.PHP) {
            optionsMenu.findItem(R.id.format).setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda8
                @Override // android.view.MenuItem.OnMenuItemClickListener
                public final boolean onMenuItemClick(MenuItem menuItem) {
                    return EditorManager.lambda$controlOptionsMenu$11(menuItem);
                }
            });
        } else {
            optionsMenu.findItem(R.id.format).setVisible(false);
        }
        optionsMenu.findItem(R.id.skip_line).setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda9
            @Override // android.view.MenuItem.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return EditorManager.lambda$controlOptionsMenu$12(menuItem);
            }
        });
        optionsMenu.findItem(R.id.find_and_replace).setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda10
            @Override // android.view.MenuItem.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return EditorManager.lambda$controlOptionsMenu$13(menuItem);
            }
        });
        optionsMenu.findItem(R.id.find_doc).setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda12
            @Override // android.view.MenuItem.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return EditorManager.lambda$controlOptionsMenu$14(menuItem);
            }
        });
        optionsMenu.findItem(R.id.close).setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda13
            @Override // android.view.MenuItem.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return EditorManager.lambda$controlOptionsMenu$15(menuItem);
            }
        });
        optionsMenu.findItem(R.id.close_others).setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda14
            @Override // android.view.MenuItem.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return EditorManager.lambda$controlOptionsMenu$16(menuItem);
            }
        });
        optionsMenu.findItem(R.id.close_all).setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda15
            @Override // android.view.MenuItem.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return EditorManager.lambda$controlOptionsMenu$18(menuItem);
            }
        });
    }

    static /* synthetic */ boolean lambda$controlOptionsMenu$8(MenuItem menuItem) {
        nowEditor.undo();
        return true;
    }

    static /* synthetic */ boolean lambda$controlOptionsMenu$9(MenuItem menuItem) {
        nowEditor.redo();
        return true;
    }

    static /* synthetic */ boolean lambda$controlOptionsMenu$10(MenuItem menuItem) {
        save();
        return true;
    }

    static /* synthetic */ boolean lambda$controlOptionsMenu$11(MenuItem menuItem) {
        nowEditor.format();
        return true;
    }

    static /* synthetic */ boolean lambda$controlOptionsMenu$12(MenuItem menuItem) {
        nowEditor.jumpToLine();
        return true;
    }

    static /* synthetic */ boolean lambda$controlOptionsMenu$13(MenuItem menuItem) {
        if (findAndReplaceCup.getVisibility() == 0) {
            findAndReplaceCup.setVisibility(8);
            return true;
        }
        findAndReplaceCup.setVisibility(0);
        return true;
    }

    static /* synthetic */ boolean lambda$controlOptionsMenu$14(MenuItem menuItem) {
        Intent intent = new Intent(activity, (Class<?>) PreviewActivity.class);
        intent.putExtra("url", "https://developer.mozilla.org/");
        activity.startActivity(intent);
        return true;
    }

    static /* synthetic */ boolean lambda$controlOptionsMenu$15(MenuItem menuItem) {
        closeFile();
        return true;
    }

    static /* synthetic */ boolean lambda$controlOptionsMenu$16(MenuItem menuItem) {
        for (FileItemCard fileItemCard : fileCardsList) {
            if (fileItemCard.isSelected) {
                filesListLayout.removeAllViews();
                fileCardsList = null;
                addFile(fileItemCard.file);
                setFileItemCardSelected(fileItemCard.file);
                return true;
            }
        }
        fileItemCard = null;
        filesListLayout.removeAllViews();
        fileCardsList = null;
        addFile(fileItemCard.file);
        setFileItemCardSelected(fileItemCard.file);
        return true;
    }

    static /* synthetic */ boolean lambda$controlOptionsMenu$18(MenuItem menuItem) {
        closeFile(new Runnable() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                EditorManager.lambda$controlOptionsMenu$17();
            }
        });
        return true;
    }

    static /* synthetic */ void lambda$controlOptionsMenu$17() {
        setOptionsMenuVisibility(false);
        charsAdder = null;
        filesListLayout.removeAllViews();
        fileCardsList = null;
        ExplorerManager.showExplorer(false);
    }

    public static void chooseEverywherePreview() {
        EditorActivity editorActivity = activity;
        FilePicker filePicker = new FilePicker(editorActivity, editorActivity.isNightMode);
        filePicker.setHomeFolder(ExplorerManager.projectFile);
        filePicker.setForPickingFolder(false);
        filePicker.setDialogTitle(activity.getString(R.string.choose_file_to_preview));
        filePicker.setOnSelectedListener(new OnSelectedListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda3
            @Override // com.venter.filepicker.OnSelectedListener
            public final void run(AlertDialog alertDialog, File file) {
                EditorManager.lambda$chooseEverywherePreview$19(alertDialog, file);
            }
        });
        filePicker.show();
    }

    static /* synthetic */ void lambda$chooseEverywherePreview$19(AlertDialog alertDialog, File file) {
        if (!file.getPath().startsWith(ExplorerManager.projectFile.getPath() + "/")) {
            activity.toast(R.string.only_project_child_file);
            return;
        }
        if (getMode(file) == Language.Type.HTML || (Vers.isArm64 && getMode(file) == Language.Type.PHP)) {
            everywherePreviewFile = file;
            alertDialog.dismiss();
        } else {
            activity.toast(R.string.this_file_cannot_preview);
        }
    }

    public static void everywherePreview() {
        File file = everywherePreviewFile;
        if (file == null || !file.exists()) {
            chooseEverywherePreview();
            return;
        }
        try {
            previewForFile(everywherePreviewFile);
        } catch (IOException e) {
            Utils.showError(activity, e);
        }
    }

    public static void save() {
        save(new Runnable() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                EditorManager.lambda$save$20();
            }
        });
    }

    public static void setPreviewOnClick(View.OnClickListener onClickListener) {
        charsAdder.previewLayout.setOnClickListener(onClickListener);
    }

    public static void setPreviewOnLongClick(View.OnLongClickListener onLongClickListener) {
        charsAdder.previewLayout.setOnLongClickListener(onLongClickListener);
    }

    public static void save(Runnable runnable) {
        try {
            Utils.write(nowEditor.getString(), nowEditingFile);
            unstar();
            Utils.finishWaiting();
            runnable.run();
        } catch (Exception e) {
            Utils.finishWaiting();
            Utils.showError(activity, e);
        }
    }

    public static boolean closeFile() {
        return closeFile(new Runnable() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                EditorManager.lambda$closeFile$21();
            }
        });
    }

    static /* synthetic */ void lambda$closeFile$21() {
        setOptionsMenuVisibility(false);
        FileItemCard fileItemCard = null;
        charsAdder = null;
        List<FileItemCard> list = fileCardsList;
        if (list == null || list.size() < 2) {
            filesListLayout.removeAllViews();
            fileCardsList = null;
            ExplorerManager.showExplorer(false);
            return;
        }
        for (FileItemCard fileItemCard2 : fileCardsList) {
            if (fileItemCard2.isSelected) {
                filesListLayout.removeView(fileItemCard2);
                fileItemCard = fileItemCard2;
                break;
            }
        }
        fileCardsList.remove(fileItemCard);
        setFile(fileCardsList.get(0).file);
    }

    public static boolean closeFile(final Runnable runnable) {
        ExplorerManager.hideExplorer(false);
        if (nowEditingFile != null) {
            if (!isSaved) {
                Dl dl = new Dl(activity);
                dl.builder.setTitle(R.string.closefile_title);
                dl.builder.setMessage(R.string.closefile_msg);
                dl.builder.setPositiveButton(R.string.save_and_close, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda21
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) {
                        EditorManager.save(new Runnable() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda17
                            @Override // java.lang.Runnable
                            public final void run() {
                                EditorManager.lambda$closeFile$22(runnable);
                            }
                        });
                    }
                });
                dl.builder.setNegativeButton(R.string.closefile, (DialogInterface.OnClickListener) null);
                final AlertDialog alertDialogShow = dl.show();
                Button button = alertDialogShow.getButton(-2);
                button.setTextColor(SupportMenu.CATEGORY_MASK);
                button.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda22
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        EditorManager.lambda$closeFile$24(alertDialogShow, runnable, view);
                    }
                });
                return false;
            }
            close();
            runnable.run();
            return true;
        }
        runnable.run();
        return true;
    }

    static /* synthetic */ void lambda$closeFile$22(Runnable runnable) {
        close();
        runnable.run();
    }

    static /* synthetic */ void lambda$closeFile$24(AlertDialog alertDialog, Runnable runnable, View view) {
        unstar();
        alertDialog.dismiss();
        close();
        runnable.run();
    }

    public static void close() {
        Editor editor = nowEditor;
        if (editor != null) {
            editor.destroyDrawingCache();
            nowEditor = null;
            System.gc();
        }
        toolbar.setSubtitle((CharSequence) null);
        setOptionsMenuVisibility(false);
        charsAdderCup.setVisibility(8);
        findAndReplaceCup.setVisibility(8);
        editorCup.removeAllViews();
        editorCup.setVisibility(8);
        activity.binding.noFileRelativeLayout.setVisibility(0);
        destroy();
    }

    private static void destroy() {
        nowFileItemCard = null;
        nowEditingFile = null;
        isSaved = true;
        nowEditor = null;
    }

    public static void reSetCharsAdder() {
        charsAdderCup.removeAllViews();
        CharsAdder charsAdder2 = new CharsAdder(activity);
        charsAdder = charsAdder2;
        charsAdderCup.addView(charsAdder2);
    }

    public static void star() {
        FileItemCard fileItemCard;
        if (nowEditingFile == null || (fileItemCard = nowFileItemCard) == null) {
            return;
        }
        fileItemCard.textView.setText(nowEditingFile.getName() + Marker.ANY_MARKER);
        isSaved = false;
        MenuItem menuItemFindItem = optionsMenu.findItem(R.id.save);
        Drawable icon = menuItemFindItem.getIcon();
        icon.mutate();
        icon.setColorFilter(ContextCompat.getColor(activity, R.color.activityForeground), PorterDuff.Mode.SRC_ATOP);
        menuItemFindItem.setEnabled(true);
    }

    public static void unstar() {
        FileItemCard fileItemCard;
        if (nowEditingFile == null || (fileItemCard = nowFileItemCard) == null) {
            return;
        }
        fileItemCard.textView.setText(nowEditingFile.getName());
        isSaved = true;
        MenuItem menuItemFindItem = optionsMenu.findItem(R.id.save);
        Drawable icon = menuItemFindItem.getIcon();
        icon.mutate();
        icon.setColorFilter(ContextCompat.getColor(activity, R.color.ash), PorterDuff.Mode.SRC_ATOP);
        menuItemFindItem.setEnabled(false);
    }

    public static Language.Type getMode(File file) {
        return getMode(file.getName());
    }

    public static Language.Type getMode(String str) {
        String lowerCase = str.toLowerCase();
        if (lowerCase.endsWith(".html")) {
            return Language.Type.HTML;
        }
        if (lowerCase.endsWith(".js")) {
            return Language.Type.JS;
        }
        if (lowerCase.endsWith(".css")) {
            return Language.Type.CSS;
        }
        if (lowerCase.endsWith(".php")) {
            return Language.Type.PHP;
        }
        if (lowerCase.endsWith(".xml")) {
            return Language.Type.XML;
        }
        if (lowerCase.endsWith(".json")) {
            return Language.Type.JSON;
        }
        return Language.Type.TEXT;
    }

    public static void preview() {
        preview(nowEditor.getString());
    }

    public static void preview(String str) {
        preview(str, false);
    }

    public static void preview(String str, Boolean bool) {
        preview(str, bool, nowEditingFile.getParent());
    }

    public static void preview(String str, Boolean bool, String str2) {
        Intent intent = new Intent(activity, (Class<?>) PreviewActivity.class);
        intent.putExtra("html", str);
        intent.putExtra("baseUrl", str2);
        intent.putExtra("isPHPOffline", bool);
        activity.startActivity(intent);
    }

    public static void previewForFile(File file) throws IOException {
        Intent intent = new Intent(activity, (Class<?>) PreviewActivity.class);
        if (isRunningServer.booleanValue()) {
            intent.putExtra("url", "http://" + Utils.getIpAddressString() + ":" + Settings.i.phpPort + file.getPath().replace(ExplorerManager.projectFile.getPath(), ""));
            if (file.getName().toLowerCase().endsWith(".html")) {
                intent.putExtra("isLoadFromCode", true);
                intent.putExtra("html", Utils.read(file));
                intent.putExtra("baseUrl", "http://" + Utils.getIpAddressString() + ":" + Settings.i.phpPort + Utils.encodeUrl(file.getPath().replace(ExplorerManager.projectFile.getPath(), "")));
            }
        } else {
            intent.putExtra("isLoadFromCode", true);
            intent.putExtra("html", Utils.read(file));
            intent.putExtra("baseUrl", XSLTLiaison.FILE_PROTOCOL_PREFIX + Utils.encodeUrl(file.getPath()));
        }
        activity.startActivity(intent);
    }

    public static void setOptionsMenuVisibility(boolean z) {
        if (optionsMenu != null) {
            for (int i = 0; i < optionsMenu.size(); i++) {
                optionsMenu.getItem(i).setVisible(z);
            }
        }
    }

    public static FileItemCard addFile(final File file) {
        if (fileCardsList == null) {
            fileCardsList = new ArrayList();
        }
        for (FileItemCard fileItemCard : fileCardsList) {
            if (fileItemCard.file.getPath().equals(file.getPath())) {
                return fileItemCard;
            }
        }
        FileItemCard fileItemCard2 = new FileItemCard(activity, file);
        fileItemCard2.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.EditorManager$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                EditorManager.setFile(file);
            }
        });
        fileCardsList.add(fileItemCard2);
        filesListLayout.addView(fileItemCard2);
        Utils.setMargin(fileItemCard2, Utils.dp2px(activity, 10.0f), Utils.dp2px(activity, 10.0f), Utils.dp2px(activity, 10.0f), Utils.dp2px(activity, 10.0f));
        return fileItemCard2;
    }

    public static void setFileItemCardSelected(File file) {
        List<FileItemCard> list = fileCardsList;
        if (list == null) {
            return;
        }
        int width = 0;
        boolean z = false;
        for (FileItemCard fileItemCard : list) {
            if (fileItemCard.file.getPath().equals(file.getPath())) {
                fileItemCard.select();
                z = true;
            } else {
                fileItemCard.unselect();
            }
            if (!z) {
                width += fileItemCard.getWidth() + Utils.dp2px(activity, 20.0f);
            }
        }
        filesListHsv.smoothScrollTo(width, 0);
    }

    public static class FileItemCard extends MaterialCardView {
        public File file;
        Drawable icon;
        ImageView imageView;
        public boolean isSelected;
        public TextView textView;

        public FileItemCard(Context context, File file) {
            super(context);
            this.isSelected = false;
            this.file = file;
            setStrokeColor(ContextCompat.getColor(context, R.color.sub_theme_color));
            setStrokeWidth(Utils.dp2px(context, 2.0f));
            setRadius(Utils.dp2px(context, 20.0f));
            setClickable(true);
            setFocusable(true);
            setCardElevation(0.0f);
            setCardBackgroundColor(ContextCompat.getColor(context, R.color.activityBackground));
            setContentPadding(Utils.dp2px(context, 10.0f), Utils.dp2px(context, 5.0f), Utils.dp2px(context, 10.0f), Utils.dp2px(context, 5.0f));
            ImageView imageView = new ImageView(context);
            this.imageView = imageView;
            imageView.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(context, 20.0f), Utils.dp2px(context, 20.0f)));
            Utils.setMargin(this.imageView, 0, 0, Utils.dp2px(context, 5.0f), 0);
            if (file.isDirectory()) {
                this.icon = AppCompatResources.getDrawable(context, R.drawable.folder);
            } else if (Utils.isBitmapPicture(file)) {
                this.icon = AppCompatResources.getDrawable(context, R.drawable.file_type_image);
            } else if (file.getName().toLowerCase().endsWith(".json")) {
                this.icon = AppCompatResources.getDrawable(context, R.drawable.file_type_json);
            } else if (file.getName().toLowerCase().endsWith(".xml")) {
                this.icon = AppCompatResources.getDrawable(context, R.drawable.file_type_xml);
            } else if (file.getName().toLowerCase().endsWith(".html")) {
                this.icon = AppCompatResources.getDrawable(context, R.drawable.file_type_html);
            } else if (file.getName().toLowerCase().endsWith(".css")) {
                this.icon = AppCompatResources.getDrawable(context, R.drawable.file_type_css);
            } else if (file.getName().toLowerCase().endsWith(".js")) {
                this.icon = AppCompatResources.getDrawable(context, R.drawable.file_type_js);
            } else if (file.getName().toLowerCase().endsWith(".php")) {
                this.icon = AppCompatResources.getDrawable(context, R.drawable.file_type_php);
            } else {
                this.icon = AppCompatResources.getDrawable(context, R.drawable.file);
            }
            this.icon.mutate();
            this.icon.setTint(ContextCompat.getColor(context, R.color.sub_theme_color));
            this.imageView.setImageDrawable(this.icon);
            TextView textView = new TextView(context);
            this.textView = textView;
            textView.setTextSize(13.0f);
            this.textView.setTextColor(ContextCompat.getColor(context, R.color.sub_theme_color));
            this.textView.setText(file.getName());
            LinearLayout linearLayout = new LinearLayout(context);
            linearLayout.setOrientation(0);
            linearLayout.setGravity(17);
            linearLayout.addView(this.imageView);
            linearLayout.addView(this.textView);
            addView(linearLayout);
        }

        public void select() {
            setClickable(false);
            this.icon.setTint(ContextCompat.getColor(getContext(), R.color.activityBackground));
            this.imageView.setImageDrawable(this.icon);
            this.textView.setTextColor(ContextCompat.getColor(getContext(), R.color.activityBackground));
            setCardBackgroundColor(ContextCompat.getColor(getContext(), R.color.sub_theme_color));
            this.isSelected = true;
        }

        public void unselect() {
            setClickable(true);
            this.icon.setTint(ContextCompat.getColor(getContext(), R.color.sub_theme_color));
            this.imageView.setImageDrawable(this.icon);
            this.textView.setTextColor(ContextCompat.getColor(getContext(), R.color.sub_theme_color));
            setCardBackgroundColor(ContextCompat.getColor(getContext(), R.color.activityBackground));
            this.isSelected = false;
        }
    }
}
