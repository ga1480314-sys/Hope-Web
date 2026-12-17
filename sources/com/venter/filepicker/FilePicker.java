package com.venter.filepicker;

import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Environment;
import android.text.Editable;
import android.text.TextWatcher;
import android.util.Log;
import android.view.View;
import android.view.Window;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.view.ViewCompat;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.StaggeredGridLayoutManager;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonParser;
import com.umeng.analytics.pro.d;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import okhttp3.HttpUrl;
import org.apache.tools.ant.types.selectors.SizeSelector;
import org.eclipse.jgit.lib.ConfigConstants;

/* JADX INFO: compiled from: FilePicker.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000p\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0011\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0002\n\u0002\b\n\u0018\u00002\u00020\u0001:\u0001CB\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\u0010\u00105\u001a\u0002062\u0006\u00107\u001a\u000208H\u0002J\u001e\u00109\u001a\u00020:2\b\b\u0002\u0010;\u001a\u00020\f2\n\b\u0002\u0010<\u001a\u0004\u0018\u00010\u0014H\u0002J!\u0010=\u001a\u00020:2\b\u0010>\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010?\u001a\u00020\u0005H\u0002¢\u0006\u0002\u0010@J\u0006\u0010A\u001a\u00020:J\b\u0010B\u001a\u00020:H\u0002R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u000e\u0010\u000b\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\u001c\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0015\u0010\u0016\"\u0004\b\u0017\u0010\u0018R$\u0010\u001a\u001a\u00020\u00052\u0006\u0010\u0019\u001a\u00020\u0005@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001b\u0010\u001c\"\u0004\b\u001d\u0010\u001eR\u001a\u0010\u001f\u001a\u00020\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b \u0010!\"\u0004\b\"\u0010#R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0004\u0010\u001cR\u000e\u0010$\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010%\u001a\u0004\u0018\u00010&X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b'\u0010(\"\u0004\b)\u0010*R\u000e\u0010+\u001a\u00020,X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020.X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u000200X\u0082.¢\u0006\u0002\n\u0000R\u000e\u00101\u001a\u000202X\u0082.¢\u0006\u0002\n\u0000R\u000e\u00103\u001a\u000204X\u0082.¢\u0006\u0002\n\u0000¨\u0006D"}, d2 = {"Lcom/venter/filepicker/FilePicker;", "", d.R, "Landroid/content/Context;", "isNightTheme", "", "(Landroid/content/Context;Z)V", "bookmarkManager", "Lcom/venter/filepicker/FilePicker$BookmarkManager;", "getContext", "()Landroid/content/Context;", "currectFolder", "Ljava/io/File;", "dialog", "Landroidx/appcompat/app/AlertDialog;", "getDialog", "()Landroidx/appcompat/app/AlertDialog;", "setDialog", "(Landroidx/appcompat/app/AlertDialog;)V", "dialogTitle", "", "getDialogTitle", "()Ljava/lang/String;", "setDialogTitle", "(Ljava/lang/String;)V", SizeSelector.SIZE_KEY, "forPickingFolder", "getForPickingFolder", "()Z", "setForPickingFolder", "(Z)V", "homeFolder", "getHomeFolder", "()Ljava/io/File;", "setHomeFolder", "(Ljava/io/File;)V", "isViewModeList", "onSelectedListener", "Lcom/venter/filepicker/OnSelectedListener;", "getOnSelectedListener", "()Lcom/venter/filepicker/OnSelectedListener;", "setOnSelectedListener", "(Lcom/venter/filepicker/OnSelectedListener;)V", "pathScrollView", "Landroid/widget/HorizontalScrollView;", "pathTextView", "Landroid/widget/TextView;", "recycleView", "Landroidx/recyclerview/widget/RecyclerView;", "searchButton", "Landroid/widget/ImageButton;", "searchEditText", "Landroid/widget/EditText;", "dp2px", "", "dpValue", "", "goto", "", "targetFolder", "nameFilter", "searchMode", "openSearch", "isChangePath", "(Ljava/lang/Boolean;Z)V", "show", "showBookmarks", "BookmarkManager", "VenterFilePicker_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class FilePicker {
    private final BookmarkManager bookmarkManager;
    private final Context context;
    private File currectFolder;
    private AlertDialog dialog;
    private String dialogTitle;
    private boolean forPickingFolder;
    private File homeFolder;
    private final boolean isNightTheme;
    private boolean isViewModeList;
    private OnSelectedListener onSelectedListener;
    private HorizontalScrollView pathScrollView;
    private TextView pathTextView;
    private RecyclerView recycleView;
    private ImageButton searchButton;
    private EditText searchEditText;

    public FilePicker(Context context, boolean z) {
        Intrinsics.checkNotNullParameter(context, "context");
        this.context = context;
        this.isNightTheme = z;
        this.dialogTitle = context.getString(R.string.pick_file);
        File externalStorageDirectory = Environment.getExternalStorageDirectory();
        Intrinsics.checkNotNullExpressionValue(externalStorageDirectory, "getExternalStorageDirectory()");
        this.homeFolder = externalStorageDirectory;
        this.currectFolder = externalStorageDirectory;
        this.isViewModeList = true;
        this.bookmarkManager = new BookmarkManager(context);
    }

    public /* synthetic */ FilePicker(Context context, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, (i & 2) != 0 ? false : z);
    }

    public final Context getContext() {
        return this.context;
    }

    /* JADX INFO: renamed from: isNightTheme, reason: from getter */
    public final boolean getIsNightTheme() {
        return this.isNightTheme;
    }

    public final String getDialogTitle() {
        return this.dialogTitle;
    }

    public final void setDialogTitle(String str) {
        this.dialogTitle = str;
    }

    public final boolean getForPickingFolder() {
        return this.forPickingFolder;
    }

    public final void setForPickingFolder(boolean z) {
        this.forPickingFolder = z;
        this.dialogTitle = this.context.getString(z ? R.string.pick_folder : R.string.pick_file);
    }

    public final File getHomeFolder() {
        return this.homeFolder;
    }

    public final void setHomeFolder(File file) {
        Intrinsics.checkNotNullParameter(file, "<set-?>");
        this.homeFolder = file;
    }

    public final OnSelectedListener getOnSelectedListener() {
        return this.onSelectedListener;
    }

    public final void setOnSelectedListener(OnSelectedListener onSelectedListener) {
        this.onSelectedListener = onSelectedListener;
    }

    public final AlertDialog getDialog() {
        return this.dialog;
    }

    public final void setDialog(AlertDialog alertDialog) {
        this.dialog = alertDialog;
    }

    private final int dp2px(float dpValue) {
        return (int) ((dpValue * this.context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    public final void show() {
        Log.i("OKK", String.valueOf(this.isNightTheme));
        int i = this.isNightTheme ? -1 : ViewCompat.MEASURED_STATE_MASK;
        AlertDialog.Builder builder = new AlertDialog.Builder(this.context);
        builder.setTitle(this.dialogTitle);
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        LinearLayout linearLayout2 = new LinearLayout(this.context);
        linearLayout2.setOrientation(0);
        linearLayout2.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout3 = linearLayout2;
        int iDp2px = dp2px(10.0f);
        linearLayout3.setPadding(iDp2px, iDp2px, iDp2px, iDp2px);
        linearLayout2.setGravity(17);
        EditText editText = new EditText(this.context);
        this.searchEditText = editText;
        editText.setLayoutParams(new LinearLayout.LayoutParams(-2, -2, 1.0f));
        EditText editText2 = this.searchEditText;
        if (editText2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
            editText2 = null;
        }
        editText2.setInputType(1);
        EditText editText3 = this.searchEditText;
        if (editText3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
            editText3 = null;
        }
        editText3.setTextColor(i);
        EditText editText4 = this.searchEditText;
        if (editText4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
            editText4 = null;
        }
        editText4.setGravity(3);
        EditText editText5 = this.searchEditText;
        if (editText5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
            editText5 = null;
        }
        editText5.addTextChangedListener(new TextWatcher() { // from class: com.venter.filepicker.FilePicker$show$$inlined$addTextChangedListener$default$1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence text, int start, int count, int after) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence text, int start, int before, int count) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable s) {
                EditText editText6 = this.this$0.searchEditText;
                if (editText6 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
                    editText6 = null;
                }
                if (editText6.getVisibility() == 0) {
                    FilePicker filePicker = this.this$0;
                    filePicker.m164goto(filePicker.currectFolder, StringsKt.trim((CharSequence) String.valueOf(s)).toString());
                }
            }
        });
        EditText editText6 = this.searchEditText;
        if (editText6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
            editText6 = null;
        }
        editText6.setVisibility(8);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.context);
        this.pathScrollView = horizontalScrollView;
        horizontalScrollView.setLayoutParams(new LinearLayout.LayoutParams(-2, -2, 1.0f));
        HorizontalScrollView horizontalScrollView2 = this.pathScrollView;
        if (horizontalScrollView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pathScrollView");
            horizontalScrollView2 = null;
        }
        horizontalScrollView2.setFillViewport(true);
        HorizontalScrollView horizontalScrollView3 = this.pathScrollView;
        if (horizontalScrollView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pathScrollView");
            horizontalScrollView3 = null;
        }
        int iDp2px2 = dp2px(10.0f);
        horizontalScrollView3.setPadding(iDp2px2, iDp2px2, iDp2px2, iDp2px2);
        TextView textView = new TextView(this.context);
        this.pathTextView = textView;
        textView.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
        TextView textView2 = this.pathTextView;
        if (textView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pathTextView");
            textView2 = null;
        }
        textView2.setTextColor(i);
        TextView textView3 = this.pathTextView;
        if (textView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pathTextView");
            textView3 = null;
        }
        textView3.setGravity(3);
        TextView textView4 = this.pathTextView;
        if (textView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pathTextView");
            textView4 = null;
        }
        textView4.setOnClickListener(new View.OnClickListener() { // from class: com.venter.filepicker.FilePicker$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FilePicker.show$lambda$2(this.f$0, view);
            }
        });
        HorizontalScrollView horizontalScrollView4 = this.pathScrollView;
        if (horizontalScrollView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pathScrollView");
            horizontalScrollView4 = null;
        }
        TextView textView5 = this.pathTextView;
        if (textView5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pathTextView");
            textView5 = null;
        }
        horizontalScrollView4.addView(textView5);
        ImageButton imageButton = new ImageButton(this.context);
        Drawable drawable = AppCompatResources.getDrawable(this.context, R.drawable.bookmarks);
        Intrinsics.checkNotNull(drawable);
        drawable.setTint(i);
        imageButton.setImageDrawable(drawable);
        imageButton.setBackground(new RippleDrawable(ColorStateList.valueOf(this.isNightTheme ? -1 : ViewCompat.MEASURED_STATE_MASK), null, null));
        imageButton.setLayoutParams(new LinearLayout.LayoutParams(dp2px(30.0f), dp2px(30.0f)));
        ImageButton imageButton2 = imageButton;
        int iDp2px3 = dp2px(5.0f);
        imageButton2.setPadding(iDp2px3, iDp2px3, iDp2px3, iDp2px3);
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.filepicker.FilePicker$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FilePicker.show$lambda$3(this.f$0, view);
            }
        });
        this.searchButton = new ImageButton(this.context);
        Drawable drawable2 = AppCompatResources.getDrawable(this.context, R.drawable.search);
        Intrinsics.checkNotNull(drawable2);
        drawable2.setTint(i);
        ImageButton imageButton3 = this.searchButton;
        if (imageButton3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchButton");
            imageButton3 = null;
        }
        imageButton3.setImageDrawable(drawable2);
        ImageButton imageButton4 = this.searchButton;
        if (imageButton4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchButton");
            imageButton4 = null;
        }
        imageButton4.setBackground(new RippleDrawable(ColorStateList.valueOf(this.isNightTheme ? -1 : ViewCompat.MEASURED_STATE_MASK), null, null));
        ImageButton imageButton5 = this.searchButton;
        if (imageButton5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchButton");
            imageButton5 = null;
        }
        imageButton5.setLayoutParams(new LinearLayout.LayoutParams(dp2px(30.0f), dp2px(30.0f)));
        ImageButton imageButton6 = this.searchButton;
        if (imageButton6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchButton");
            imageButton6 = null;
        }
        int iDp2px4 = dp2px(5.0f);
        imageButton6.setPadding(iDp2px4, iDp2px4, iDp2px4, iDp2px4);
        ImageButton imageButton7 = this.searchButton;
        if (imageButton7 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchButton");
            imageButton7 = null;
        }
        imageButton7.setOnClickListener(new View.OnClickListener() { // from class: com.venter.filepicker.FilePicker$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FilePicker.show$lambda$4(this.f$0, view);
            }
        });
        final ImageButton imageButton8 = new ImageButton(this.context);
        final Drawable drawable3 = AppCompatResources.getDrawable(this.context, R.drawable.staggeredgrid);
        Intrinsics.checkNotNull(drawable3);
        drawable3.setTint(i);
        final Drawable drawable4 = AppCompatResources.getDrawable(this.context, R.drawable.list);
        Intrinsics.checkNotNull(drawable4);
        drawable4.setTint(i);
        imageButton8.setImageDrawable(drawable3);
        imageButton8.setBackground(new RippleDrawable(ColorStateList.valueOf(this.isNightTheme ? -1 : ViewCompat.MEASURED_STATE_MASK), null, null));
        imageButton8.setLayoutParams(new LinearLayout.LayoutParams(dp2px(30.0f), dp2px(30.0f)));
        ImageButton imageButton9 = imageButton8;
        int iDp2px5 = dp2px(5.0f);
        imageButton9.setPadding(iDp2px5, iDp2px5, iDp2px5, iDp2px5);
        imageButton8.setOnClickListener(new View.OnClickListener() { // from class: com.venter.filepicker.FilePicker$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FilePicker.show$lambda$5(imageButton8, this, drawable4, drawable3, view);
            }
        });
        linearLayout2.addView(imageButton9);
        EditText editText7 = this.searchEditText;
        if (editText7 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
            editText7 = null;
        }
        linearLayout2.addView(editText7);
        HorizontalScrollView horizontalScrollView5 = this.pathScrollView;
        if (horizontalScrollView5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pathScrollView");
            horizontalScrollView5 = null;
        }
        linearLayout2.addView(horizontalScrollView5);
        ImageButton imageButton10 = this.searchButton;
        if (imageButton10 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchButton");
            imageButton10 = null;
        }
        linearLayout2.addView(imageButton10);
        linearLayout2.addView(imageButton2);
        linearLayout.addView(linearLayout3);
        View view = new View(this.context);
        view.setLayoutParams(new LinearLayout.LayoutParams(-1, dp2px(1.0f)));
        view.setBackgroundColor(this.isNightTheme ? Color.parseColor("#FF303030") : Color.parseColor("#FFE9E9E9"));
        linearLayout.addView(view);
        RecyclerView recyclerView = new RecyclerView(this.context);
        this.recycleView = recyclerView;
        recyclerView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2, 1.0f));
        RecyclerView recyclerView2 = this.recycleView;
        if (recyclerView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("recycleView");
            recyclerView2 = null;
        }
        recyclerView2.setPadding(dp2px(10.0f), 0, dp2px(10.0f), 0);
        RecyclerView recyclerView3 = this.recycleView;
        if (recyclerView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("recycleView");
            recyclerView3 = null;
        }
        linearLayout.addView(recyclerView3);
        View view2 = new View(this.context);
        view2.setLayoutParams(new LinearLayout.LayoutParams(-1, dp2px(1.0f)));
        view2.setBackgroundColor(this.isNightTheme ? Color.parseColor("#FF303030") : Color.parseColor("#FFE9E9E9"));
        linearLayout.addView(view2);
        builder.setView(linearLayout);
        if (this.forPickingFolder) {
            builder.setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        }
        builder.setNegativeButton(R.string.go_back, (DialogInterface.OnClickListener) null);
        builder.setNeutralButton(R.string.go_home, (DialogInterface.OnClickListener) null);
        AlertDialog alertDialogShow = builder.show();
        this.dialog = alertDialogShow;
        Intrinsics.checkNotNull(alertDialogShow);
        Window window = alertDialogShow.getWindow();
        Intrinsics.checkNotNull(window);
        window.setBackgroundDrawableResource(this.isNightTheme ? R.drawable.dialog_night : R.drawable.dialog);
        if (this.forPickingFolder) {
            AlertDialog alertDialog = this.dialog;
            Intrinsics.checkNotNull(alertDialog);
            alertDialog.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.venter.filepicker.FilePicker$$ExternalSyntheticLambda7
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    FilePicker.show$lambda$6(this.f$0, view3);
                }
            });
        }
        AlertDialog alertDialog2 = this.dialog;
        Intrinsics.checkNotNull(alertDialog2);
        alertDialog2.getButton(-2).setOnClickListener(new View.OnClickListener() { // from class: com.venter.filepicker.FilePicker$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                FilePicker.show$lambda$8(this.f$0, view3);
            }
        });
        AlertDialog alertDialog3 = this.dialog;
        Intrinsics.checkNotNull(alertDialog3);
        alertDialog3.getButton(-3).setOnClickListener(new View.OnClickListener() { // from class: com.venter.filepicker.FilePicker$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                FilePicker.show$lambda$9(this.f$0, view3);
            }
        });
        goto$default(this, null, null, 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void show$lambda$2(final FilePicker this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        AlertDialog.Builder builder = new AlertDialog.Builder(this$0.context);
        builder.setTitle(R.string.skip_path);
        final EditText editText = new EditText(this$0.context);
        editText.setText(new Editable.Factory().newEditable(this$0.currectFolder.getPath()));
        builder.setView(editText);
        builder.setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.filepicker.FilePicker$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                FilePicker.show$lambda$2$lambda$1(this.f$0, editText, dialogInterface, i);
            }
        });
        Window window = builder.show().getWindow();
        Intrinsics.checkNotNull(window);
        window.setBackgroundDrawableResource(this$0.isNightTheme ? R.drawable.dialog_night : R.drawable.dialog);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void show$lambda$2$lambda$1(FilePicker this$0, EditText pathEditText, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(pathEditText, "$pathEditText");
        try {
            goto$default(this$0, new File(pathEditText.getText().toString()), null, 2, null);
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void show$lambda$3(FilePicker this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.showBookmarks();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void show$lambda$4(FilePicker this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.searchMode(null, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void show$lambda$5(ImageButton viewModeButton, FilePicker this$0, Drawable drawable, Drawable drawable2, View view) {
        Intrinsics.checkNotNullParameter(viewModeButton, "$viewModeButton");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (!this$0.isViewModeList) {
            drawable = drawable2;
        }
        viewModeButton.setImageDrawable(drawable);
        this$0.isViewModeList = !this$0.isViewModeList;
        File file = this$0.currectFolder;
        EditText editText = this$0.searchEditText;
        String string = null;
        EditText editText2 = null;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
            editText = null;
        }
        if (editText.getVisibility() == 0) {
            EditText editText3 = this$0.searchEditText;
            if (editText3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
            } else {
                editText2 = editText3;
            }
            string = StringsKt.trim((CharSequence) editText2.getText().toString()).toString();
        }
        this$0.m164goto(file, string);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void show$lambda$6(FilePicker this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        OnSelectedListener onSelectedListener = this$0.onSelectedListener;
        if (onSelectedListener != null) {
            AlertDialog alertDialog = this$0.dialog;
            Intrinsics.checkNotNull(alertDialog);
            onSelectedListener.run(alertDialog, this$0.currectFolder);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void show$lambda$8(FilePicker this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        File parentFile = this$0.currectFolder.getParentFile();
        if (parentFile != null) {
            goto$default(this$0, parentFile, null, 2, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void show$lambda$9(FilePicker this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        goto$default(this$0, null, null, 3, null);
    }

    static /* synthetic */ void searchMode$default(FilePicker filePicker, Boolean bool, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = true;
        }
        filePicker.searchMode(bool, z);
    }

    private final void searchMode(Boolean openSearch, boolean isChangePath) {
        EditText editText = null;
        if (openSearch == null) {
            EditText editText2 = this.searchEditText;
            if (editText2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
                editText2 = null;
            }
            openSearch = Boolean.valueOf(editText2.getVisibility() == 8);
        }
        HorizontalScrollView horizontalScrollView = this.pathScrollView;
        if (horizontalScrollView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pathScrollView");
            horizontalScrollView = null;
        }
        horizontalScrollView.setVisibility(openSearch.booleanValue() ? 8 : 0);
        EditText editText3 = this.searchEditText;
        if (editText3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
            editText3 = null;
        }
        editText3.setVisibility(openSearch.booleanValue() ? 0 : 8);
        int i = this.isNightTheme ? -1 : ViewCompat.MEASURED_STATE_MASK;
        Drawable drawable = AppCompatResources.getDrawable(this.context, R.drawable.search);
        Intrinsics.checkNotNull(drawable);
        drawable.setTint(i);
        Drawable drawable2 = AppCompatResources.getDrawable(this.context, R.drawable.close);
        Intrinsics.checkNotNull(drawable2);
        drawable2.setTint(i);
        ImageButton imageButton = this.searchButton;
        if (imageButton == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchButton");
            imageButton = null;
        }
        if (openSearch.booleanValue()) {
            drawable = drawable2;
        }
        imageButton.setImageDrawable(drawable);
        if (openSearch.booleanValue()) {
            EditText editText4 = this.searchEditText;
            if (editText4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
                editText4 = null;
            }
            if (Intrinsics.areEqual(StringsKt.trim((CharSequence) editText4.getText().toString()).toString(), "")) {
                return;
            }
            File file = this.currectFolder;
            EditText editText5 = this.searchEditText;
            if (editText5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
            } else {
                editText = editText5;
            }
            m164goto(file, StringsKt.trim((CharSequence) editText.getText().toString()).toString());
            return;
        }
        EditText editText6 = this.searchEditText;
        if (editText6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
        } else {
            editText = editText6;
        }
        if (!Intrinsics.areEqual(StringsKt.trim((CharSequence) editText.getText().toString()).toString(), "") || isChangePath) {
            m164goto(this.currectFolder, "");
        }
    }

    static /* synthetic */ void goto$default(FilePicker filePicker, File file, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            file = filePicker.homeFolder;
        }
        if ((i & 2) != 0) {
            str = null;
        }
        filePicker.m164goto(file, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:42:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:44:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:45:0x00ff  */
    /* JADX INFO: renamed from: goto, reason: not valid java name */
    public final void m164goto(File targetFolder, String nameFilter) {
        FileModel fileModel;
        this.currectFolder = targetFolder;
        RecyclerView recyclerView = null;
        if (nameFilter == null) {
            EditText editText = this.searchEditText;
            if (editText == null) {
                Intrinsics.throwUninitializedPropertyAccessException("searchEditText");
                editText = null;
            }
            if (editText.getVisibility() == 0) {
                searchMode$default(this, false, false, 2, null);
                return;
            }
        }
        TextView textView = this.pathTextView;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pathTextView");
            textView = null;
        }
        textView.setText(this.currectFolder.getPath());
        HorizontalScrollView horizontalScrollView = this.pathScrollView;
        if (horizontalScrollView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pathScrollView");
            horizontalScrollView = null;
        }
        horizontalScrollView.post(new Runnable() { // from class: com.venter.filepicker.FilePicker$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                FilePicker.goto$lambda$10(this.f$0);
            }
        });
        RecyclerView recyclerView2 = this.recycleView;
        if (recyclerView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("recycleView");
            recyclerView2 = null;
        }
        recyclerView2.setLayoutManager(this.isViewModeList ? new LinearLayoutManager(this.context) : new StaggeredGridLayoutManager(2, 1));
        File[] fileArrListFiles = targetFolder.listFiles();
        if (fileArrListFiles != null && fileArrListFiles.length > 1) {
            ArraysKt.sortWith(fileArrListFiles, new Comparator() { // from class: com.venter.filepicker.FilePicker$goto$$inlined$sortBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(((File) t).getName(), ((File) t2).getName());
                }
            });
        }
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        if (fileArrListFiles != null) {
            for (File file : fileArrListFiles) {
                if (!this.forPickingFolder || !file.isFile()) {
                    if (nameFilter != null && !Intrinsics.areEqual(StringsKt.trim((CharSequence) nameFilter).toString(), "")) {
                        String name = file.getName();
                        Intrinsics.checkNotNullExpressionValue(name, "file.name");
                        String lowerCase = name.toLowerCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
                        String str = lowerCase;
                        String lowerCase2 = nameFilter.toLowerCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(lowerCase2, "this as java.lang.String).toLowerCase(Locale.ROOT)");
                        if (StringsKt.indexOf$default((CharSequence) str, lowerCase2, 0, false, 6, (Object) null) != -1) {
                            FileModel.Companion companion = FileModel.INSTANCE;
                            Intrinsics.checkNotNullExpressionValue(file, "file");
                            fileModel = companion.getFileModel(file);
                            if (fileModel.getType() == FileType.FOLDER) {
                                arrayList.add(fileModel);
                            } else {
                                arrayList2.add(fileModel);
                            }
                        }
                    } else {
                        FileModel.Companion companion2 = FileModel.INSTANCE;
                        Intrinsics.checkNotNullExpressionValue(file, "file");
                        fileModel = companion2.getFileModel(file);
                        if (fileModel.getType() == FileType.FOLDER) {
                            arrayList.add(fileModel);
                        } else {
                            arrayList2.add(fileModel);
                        }
                    }
                }
            }
        }
        FileAdapter fileAdapter = new FileAdapter(!this.isViewModeList, (FileModel[]) CollectionsKt.plus((Collection) arrayList, (Iterable) arrayList2).toArray(new FileModel[0]), this.isNightTheme, new OnItemClickListener() { // from class: com.venter.filepicker.FilePicker$goto$fileAdapter$1
            @Override // com.venter.filepicker.OnItemClickListener
            public void onClick(FileModel[] fileModelsArray, int position) {
                OnSelectedListener onSelectedListener;
                Intrinsics.checkNotNullParameter(fileModelsArray, "fileModelsArray");
                if (fileModelsArray[position].getType() == FileType.FOLDER) {
                    FilePicker.goto$default(this.this$0, new File(fileModelsArray[position].getPath()), null, 2, null);
                } else {
                    if (this.this$0.getForPickingFolder() || (onSelectedListener = this.this$0.getOnSelectedListener()) == null) {
                        return;
                    }
                    AlertDialog dialog = this.this$0.getDialog();
                    Intrinsics.checkNotNull(dialog);
                    onSelectedListener.run(dialog, new File(fileModelsArray[position].getPath()));
                }
            }
        }, new FilePicker$goto$fileAdapter$2(this));
        RecyclerView recyclerView3 = this.recycleView;
        if (recyclerView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("recycleView");
        } else {
            recyclerView = recyclerView3;
        }
        recyclerView.setAdapter(fileAdapter);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void goto$lambda$10(FilePicker this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        HorizontalScrollView horizontalScrollView = this$0.pathScrollView;
        if (horizontalScrollView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pathScrollView");
            horizontalScrollView = null;
        }
        horizontalScrollView.fullScroll(66);
    }

    private final void showBookmarks() {
        RecyclerView recyclerView = new RecyclerView(this.context);
        recyclerView.setLayoutManager(new LinearLayoutManager(this.context));
        AlertDialog.Builder builder = new AlertDialog.Builder(this.context);
        builder.setTitle(R.string.bookmark);
        builder.setView(recyclerView);
        builder.setPositiveButton(R.string.help, (DialogInterface.OnClickListener) null);
        final AlertDialog alertDialogShow = builder.show();
        Window window = alertDialogShow.getWindow();
        Intrinsics.checkNotNull(window);
        window.setBackgroundDrawableResource(this.isNightTheme ? R.drawable.dialog_night : R.drawable.dialog);
        alertDialogShow.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.venter.filepicker.FilePicker$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FilePicker.showBookmarks$lambda$12(this.f$0, view);
            }
        });
        recyclerView.setAdapter(new BookmarksAdapter(this.bookmarkManager.readBookmarksAsFileModelArray(), this.isNightTheme, new OnItemClickListener() { // from class: com.venter.filepicker.FilePicker.showBookmarks.2
            @Override // com.venter.filepicker.OnItemClickListener
            public void onClick(FileModel[] fileModelsArray, int position) {
                Intrinsics.checkNotNullParameter(fileModelsArray, "fileModelsArray");
                alertDialogShow.dismiss();
                FilePicker.goto$default(this, new File(fileModelsArray[position].getPath()), null, 2, null);
            }
        }, new AnonymousClass3(alertDialogShow)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showBookmarks$lambda$12(FilePicker this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        AlertDialog.Builder builder = new AlertDialog.Builder(this$0.context);
        builder.setTitle(R.string.help);
        builder.setMessage(R.string.bookmark_help);
        builder.setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        AlertDialog alertDialogShow = builder.show();
        Window window = alertDialogShow.getWindow();
        Intrinsics.checkNotNull(window);
        window.setBackgroundDrawableResource(this$0.isNightTheme ? R.drawable.dialog_night : R.drawable.dialog);
        alertDialogShow.show();
    }

    /* JADX INFO: renamed from: com.venter.filepicker.FilePicker$showBookmarks$3, reason: invalid class name */
    /* JADX INFO: compiled from: FilePicker.kt */
    @Metadata(d1 = {"\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J#\u0010\u0002\u001a\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\u0006\u0010\u0007\u001a\u00020\bH\u0016¢\u0006\u0002\u0010\t¨\u0006\n"}, d2 = {"com/venter/filepicker/FilePicker$showBookmarks$3", "Lcom/venter/filepicker/OnItemLongClickListener;", "onLongClick", "", "fileModelsArray", "", "Lcom/venter/filepicker/FileModel;", "position", "", "([Lcom/venter/filepicker/FileModel;I)Z", "VenterFilePicker_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class AnonymousClass3 implements OnItemLongClickListener {
        final /* synthetic */ AlertDialog $bookmarkDialog;

        AnonymousClass3(AlertDialog alertDialog) {
            this.$bookmarkDialog = alertDialog;
        }

        @Override // com.venter.filepicker.OnItemLongClickListener
        public boolean onLongClick(FileModel[] fileModelsArray, final int position) {
            Intrinsics.checkNotNullParameter(fileModelsArray, "fileModelsArray");
            AlertDialog.Builder builder = new AlertDialog.Builder(FilePicker.this.getContext());
            builder.setTitle(R.string.delete_bookmark_alert);
            builder.setMessage(fileModelsArray[position].getPath());
            final FilePicker filePicker = FilePicker.this;
            final AlertDialog alertDialog = this.$bookmarkDialog;
            builder.setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.filepicker.FilePicker$showBookmarks$3$$ExternalSyntheticLambda0
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) throws IOException {
                    FilePicker.AnonymousClass3.onLongClick$lambda$0(filePicker, position, alertDialog, dialogInterface, i);
                }
            });
            AlertDialog alertDialogShow = builder.show();
            Window window = alertDialogShow.getWindow();
            Intrinsics.checkNotNull(window);
            window.setBackgroundDrawableResource(FilePicker.this.getIsNightTheme() ? R.drawable.dialog_night : R.drawable.dialog);
            alertDialogShow.show();
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onLongClick$lambda$0(FilePicker this$0, int i, AlertDialog alertDialog, DialogInterface dialogInterface, int i2) throws IOException {
            Intrinsics.checkNotNullParameter(this$0, "this$0");
            this$0.bookmarkManager.remove(i);
            alertDialog.dismiss();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: FilePicker.kt */
    @Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u000e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0006J\u0011\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u000e0\r¢\u0006\u0002\u0010\u000fJ\u000e\u0010\u0010\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\u0012J\u0006\u0010\u0013\u001a\u00020\nJ\u0006\u0010\u0014\u001a\u00020\u0012J\u001a\u0010\u0015\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0006H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0019"}, d2 = {"Lcom/venter/filepicker/FilePicker$BookmarkManager;", "", d.R, "Landroid/content/Context;", "(Landroid/content/Context;)V", "bookmarksFile", "Ljava/io/File;", "bookmarksJsonArray", "Lcom/google/gson/JsonArray;", "add", "", "folder", "readBookmarksAsFileModelArray", "", "Lcom/venter/filepicker/FileModel;", "()[Lcom/venter/filepicker/FileModel;", "remove", ConfigConstants.CONFIG_INDEX_SECTION, "", "save", "size", "write", "text", "", "file", "VenterFilePicker_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    static final class BookmarkManager {
        private final File bookmarksFile;
        private JsonArray bookmarksJsonArray;

        public BookmarkManager(Context context) throws IOException {
            JsonArray jsonArray;
            Intrinsics.checkNotNullParameter(context, "context");
            File file = new File(context.getFilesDir(), "bookmark.json");
            this.bookmarksFile = file;
            try {
                JsonElement reader = JsonParser.parseReader(new FileReader(file));
                Intrinsics.checkNotNull(reader, "null cannot be cast to non-null type com.google.gson.JsonArray");
                jsonArray = (JsonArray) reader;
            } catch (Exception unused) {
                this.bookmarksFile.createNewFile();
                write(HttpUrl.PATH_SEGMENT_ENCODE_SET_URI, this.bookmarksFile);
                jsonArray = new JsonArray();
            }
            this.bookmarksJsonArray = jsonArray;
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

        public final int size() {
            return this.bookmarksJsonArray.size();
        }

        public final void save() throws IOException {
            String string = this.bookmarksJsonArray.toString();
            Intrinsics.checkNotNullExpressionValue(string, "bookmarksJsonArray.toString()");
            write(string, this.bookmarksFile);
        }

        public final void add(File folder) throws IOException {
            Intrinsics.checkNotNullParameter(folder, "folder");
            if (folder.isFile()) {
                return;
            }
            String path = folder.getPath();
            for (JsonElement bookmarksJsonArray : this.bookmarksJsonArray) {
                Intrinsics.checkNotNullExpressionValue(bookmarksJsonArray, "bookmarksJsonArray");
                if (bookmarksJsonArray.getAsString().equals(path)) {
                    return;
                }
            }
            this.bookmarksJsonArray.add(path);
            save();
        }

        public final void remove(int index) throws IOException {
            this.bookmarksJsonArray.remove(index);
            save();
        }

        public final FileModel[] readBookmarksAsFileModelArray() {
            int size = this.bookmarksJsonArray.size();
            FileModel[] fileModelArr = new FileModel[size];
            for (int i = 0; i < size; i++) {
                fileModelArr[i] = FileModel.INSTANCE.getFileModel(new File(this.bookmarksJsonArray.get(i).getAsString()));
            }
            return fileModelArr;
        }
    }
}
