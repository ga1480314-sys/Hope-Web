package com.venter.hopweb.w;

import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.core.content.ContextCompat;
import com.flask.colorpicker.ColorPickerView;
import com.flask.colorpicker.OnColorSelectedListener;
import com.flask.colorpicker.builder.ColorPickerClickListener;
import com.flask.colorpicker.builder.ColorPickerDialogBuilder;
import com.venter.filepicker.FilePicker;
import com.venter.filepicker.OnSelectedListener;
import com.venter.hopweb.EditorManager;
import com.venter.hopweb.ExplorerManager;
import com.venter.hopweb.R;
import com.venter.hopweb.u.Settings;
import com.venter.hopweb.u.TipsManager;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.u.add.AddCSS;
import com.venter.hopweb.u.add.AddClass;
import com.venter.hopweb.u.add.AddScript;
import com.venter.hopweb.u.add.ChooseColor;
import com.venter.hopweb.w.base.StyleLayout;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import okhttp3.HttpUrl;
import org.apache.commons.lang3.StringUtils;
import textwarrior.common.Language;

/* JADX INFO: loaded from: classes2.dex */
public class CharsAdder extends LinearLayout {
    public LinearLayout previewLayout;
    public TextView previewTipTextView;

    public CharsAdder(Context context) {
        super(context);
        init();
    }

    public CharsAdder(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init();
    }

    public CharsAdder(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        init();
    }

    public CharsAdder(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
        init();
    }

    private CharButton getCharButton(String str, View.OnClickListener onClickListener) {
        CharButton charButton = new CharButton(getContext());
        charButton.setText(str);
        charButton.setOnClickListener(onClickListener);
        return charButton;
    }

    private CharButton getCharButton(int i, View.OnClickListener onClickListener) {
        return getCharButton(getContext().getResources().getString(i), onClickListener);
    }

    private void init() {
        setOrientation(1);
        setBackgroundColor(ContextCompat.getColor(getContext(), R.color.activityBackground));
        setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout = new LinearLayout(getContext());
        final HorizontalScrollView horizontalScrollView = new HorizontalScrollView(getContext());
        linearLayout.setLayoutParams(new FrameLayout.LayoutParams(-1, -2));
        linearLayout.setGravity(8388627);
        horizontalScrollView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        horizontalScrollView.setFillViewport(true);
        horizontalScrollView.addView(linearLayout);
        View view = new View(getContext());
        view.setBackgroundColor(ContextCompat.getColor(getContext(), R.color.deep_ash));
        view.setLayoutParams(new LinearLayout.LayoutParams(-1, Utils.dp2px(getContext(), 1.0f)));
        final View view2 = new View(getContext());
        view2.setBackgroundColor(ContextCompat.getColor(getContext(), R.color.deep_ash));
        view2.setLayoutParams(new LinearLayout.LayoutParams(-1, Utils.dp2px(getContext(), 1.0f)));
        addView(view2);
        addView(horizontalScrollView);
        addView(view);
        LinearLayout linearLayout2 = new LinearLayout(getContext());
        linearLayout2.setLayoutParams(new FrameLayout.LayoutParams(-1, -2));
        linearLayout2.setGravity(17);
        linearLayout2.setOrientation(0);
        LinearLayout linearLayout3 = new LinearLayout(getContext());
        HorizontalScrollView horizontalScrollView2 = new HorizontalScrollView(getContext());
        linearLayout3.setLayoutParams(new FrameLayout.LayoutParams(-1, -2));
        linearLayout3.setGravity(8388627);
        horizontalScrollView2.setLayoutParams(new LinearLayout.LayoutParams(-1, -2, 1.0f));
        horizontalScrollView2.setFillViewport(true);
        horizontalScrollView2.addView(linearLayout3);
        linearLayout2.addView(horizontalScrollView2);
        LinearLayout linearLayout4 = new LinearLayout(getContext());
        this.previewLayout = linearLayout4;
        linearLayout4.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
        float fDp2px = Utils.dp2px(getContext(), 5.0f);
        this.previewLayout.setBackground(Utils.getSpecialRippleDrawable(getContext(), ContextCompat.getColor(getContext(), R.color.ash), ContextCompat.getColor(getContext(), R.color.ripple_ash), new float[]{fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px}));
        this.previewLayout.setOrientation(0);
        this.previewLayout.setGravity(17);
        this.previewLayout.setPadding(Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f));
        ImageView imageView = new ImageView(getContext());
        Drawable drawable = AppCompatResources.getDrawable(getContext(), R.drawable.preview);
        drawable.mutate();
        drawable.setTint(Color.parseColor("#309E2B"));
        imageView.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(getContext(), 15.0f), Utils.dp2px(getContext(), 15.0f)));
        imageView.setImageDrawable(drawable);
        imageView.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        this.previewLayout.addView(imageView);
        TextView textView = new TextView(getContext());
        this.previewTipTextView = textView;
        textView.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
        this.previewTipTextView.setTextSize(10.0f);
        this.previewTipTextView.setTextColor(ContextCompat.getColor(getContext(), R.color.activityForeground));
        this.previewTipTextView.setText(R.string.preview);
        this.previewTipTextView.setPadding(Utils.dp2px(getContext(), 10.0f), 0, 0, 0);
        this.previewLayout.addView(this.previewTipTextView);
        if (TipsManager.has("preview_button_text", getContext())) {
            this.previewTipTextView.setVisibility(8);
        }
        Utils.setMargin(this.previewLayout, Utils.dp2px(getContext(), 0.0f), Utils.dp2px(getContext(), 5.0f), Utils.dp2px(getContext(), 5.0f), Utils.dp2px(getContext(), 5.0f));
        linearLayout2.addView(this.previewLayout);
        addView(linearLayout2);
        horizontalScrollView.setVisibility(8);
        view2.setVisibility(8);
        Language.Type mode = EditorManager.getMode(EditorManager.nowEditingFile);
        ArrayList arrayList = new ArrayList();
        final String[] strArrSplit = Settings.i.input_chars.split(StringUtils.SPACE);
        arrayList.add(getCharButton("←", new View.OnClickListener() { // from class: com.venter.hopweb.w.CharsAdder.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view3) {
                EditorManager.nowEditor.moveCursor(true);
            }
        }));
        arrayList.add(getCharButton("→", new View.OnClickListener() { // from class: com.venter.hopweb.w.CharsAdder.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view3) {
                EditorManager.nowEditor.moveCursor(false);
            }
        }));
        if (mode == Language.Type.HTML) {
            arrayList.add(getCharButton(R.string.insert, new View.OnClickListener() { // from class: com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    this.f$0.lambda$init$0(view3);
                }
            }));
        }
        if (mode == Language.Type.CSS) {
            arrayList.add(getCharButton(R.string.insert, new View.OnClickListener() { // from class: com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    this.f$0.lambda$init$1(view3);
                }
            }));
        }
        if (mode == Language.Type.JS) {
            arrayList.add(getCharButton(R.string.insert, new View.OnClickListener() { // from class: com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    this.f$0.lambda$init$2(view3);
                }
            }));
        }
        arrayList.add(getCharButton(R.string.color, new View.OnClickListener() { // from class: com.venter.hopweb.w.CharsAdder.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view3) {
                ColorPickerDialogBuilder.with(CharsAdder.this.getContext()).setTitle(R.string.choose_color).initialColor(-1).wheelType(ColorPickerView.WHEEL_TYPE.CIRCLE).density(12).lightnessSliderOnly().setOnColorSelectedListener(new OnColorSelectedListener() { // from class: com.venter.hopweb.w.CharsAdder.4.2
                    @Override // com.flask.colorpicker.OnColorSelectedListener
                    public void onColorSelected(int i) {
                        ChooseColor.convertToRGB(i, true);
                    }
                }).setPositiveButton(android.R.string.ok, new ColorPickerClickListener() { // from class: com.venter.hopweb.w.CharsAdder.4.1
                    @Override // com.flask.colorpicker.builder.ColorPickerClickListener
                    public void onClick(DialogInterface dialogInterface, int i, Integer[] numArr) {
                        EditorManager.nowEditor.insert(ChooseColor.convertToRGB(i, true));
                    }
                }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null).build().show();
            }
        }));
        if (mode == Language.Type.HTML || mode == Language.Type.CSS || mode == Language.Type.PHP) {
            arrayList.add(getCharButton(R.string.style, new View.OnClickListener() { // from class: com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    this.f$0.lambda$init$3(view3);
                }
            }));
            arrayList.add(getCharButton(R.string.file, new AnonymousClass6()));
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            linearLayout.addView((CharButton) it.next());
        }
        linearLayout3.addView(getCharButton(getContext().getString(R.string.functions), new View.OnClickListener() { // from class: com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                this.f$0.lambda$init$4(horizontalScrollView, view2, view3);
            }
        }));
        linearLayout3.addView(getCharButton("↹", new View.OnClickListener() { // from class: com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                EditorManager.nowEditor.insert("    ");
            }
        }));
        for (final int i = 0; i < strArrSplit.length; i++) {
            linearLayout3.addView(getCharButton(strArrSplit[i], new View.OnClickListener() { // from class: com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda6
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    CharsAdder.lambda$init$6(strArrSplit, i, view3);
                }
            }));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$init$0(View view) {
        new AddClass(getContext(), EditorManager.nowEditor).builder();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$init$1(View view) {
        Dl dl = new Dl(getContext());
        dl.builder.setTitle(R.string.insert);
        dl.builder.setItems(new String[]{getContext().getString(((Integer) Vers.i.OaAdd[10][0]).intValue()) + "(" + Vers.i.OaAdd[10][1] + ")"}, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.w.CharsAdder.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                new AddCSS(CharsAdder.this.getContext(), EditorManager.nowEditor);
            }
        });
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$init$2(View view) {
        new AddScript(getContext(), Vers.i.OaAddJS);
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
    public /* synthetic */ void lambda$init$3(View view) {
        Dl dl = new Dl(getContext());
        dl.builder.setTitle(R.string.add_style);
        LinearLayout linearLayout = new LinearLayout(getContext());
        linearLayout.setPadding(Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f));
        final StyleLayout styleLayout = new StyleLayout(getContext());
        styleLayout.build(0, null, -1, null);
        linearLayout.addView(styleLayout);
        dl.builder.setView(linearLayout);
        dl.builder.setPositiveButton(R.string.insert, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.w.CharsAdder.5
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                EditorManager.nowEditor.insert(styleLayout.Acet.getText().toString());
            }
        });
        dl.show();
    }

    /* JADX INFO: renamed from: com.venter.hopweb.w.CharsAdder$6, reason: invalid class name */
    class AnonymousClass6 implements View.OnClickListener {
        AnonymousClass6() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            final FilePicker filePicker = new FilePicker(CharsAdder.this.getContext(), EditorManager.activity.isNightMode);
            filePicker.setForPickingFolder(false);
            filePicker.setHomeFolder(ExplorerManager.explorerView.nowDirectoryFile);
            filePicker.setOnSelectedListener(new OnSelectedListener() { // from class: com.venter.hopweb.w.CharsAdder$6$$ExternalSyntheticLambda3
                @Override // com.venter.filepicker.OnSelectedListener
                public final void run(AlertDialog alertDialog, File file) {
                    this.f$0.lambda$onClick$3(filePicker, alertDialog, file);
                }
            });
            filePicker.show();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onClick$3(final FilePicker filePicker, final AlertDialog alertDialog, final File file) {
            if (file.getPath().startsWith(ExplorerManager.projectFile.getPath() + "/")) {
                alertDialog.dismiss();
                EditorManager.nowEditor.insert(Utils.getRelativePath(EditorManager.nowEditingFile.getPath(), file.getPath()));
            } else {
                Dl dl = new Dl(CharsAdder.this.getContext());
                dl.builder.setTitle(R.string.file_not_in_proj).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.w.CharsAdder$6$$ExternalSyntheticLambda0
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) {
                        this.f$0.lambda$onClick$1(filePicker, file, alertDialog, dialogInterface, i);
                    }
                }).setNegativeButton(R.string.do_not_import, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.w.CharsAdder$6$$ExternalSyntheticLambda1
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) {
                        CharsAdder.AnonymousClass6.lambda$onClick$2(alertDialog, file, dialogInterface, i);
                    }
                });
                dl.show();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onClick$1(FilePicker filePicker, final File file, final AlertDialog alertDialog, DialogInterface dialogInterface, int i) {
            FilePicker filePicker2 = new FilePicker(CharsAdder.this.getContext(), filePicker.getIsNightTheme());
            filePicker2.setForPickingFolder(true);
            filePicker2.setDialogTitle(CharsAdder.this.getContext().getString(R.string.where_to_import));
            filePicker2.setHomeFolder(ExplorerManager.projectFile);
            filePicker2.setOnSelectedListener(new OnSelectedListener() { // from class: com.venter.hopweb.w.CharsAdder$6$$ExternalSyntheticLambda2
                @Override // com.venter.filepicker.OnSelectedListener
                public final void run(AlertDialog alertDialog2, File file2) {
                    this.f$0.lambda$onClick$0(file, alertDialog, alertDialog2, file2);
                }
            });
            filePicker2.show();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onClick$0(File file, AlertDialog alertDialog, AlertDialog alertDialog2, File file2) {
            File file3 = new File(file2, file.getName());
            if (!(file2.getPath() + "/").startsWith(ExplorerManager.projectFile.getPath() + "/")) {
                Utils.toast(CharsAdder.this.getContext(), R.string.only_project_child_file);
                return;
            }
            if (file3.exists()) {
                Utils.toast(CharsAdder.this.getContext(), R.string.has_same_file);
                return;
            }
            alertDialog2.dismiss();
            alertDialog.dismiss();
            try {
                Utils.copyFile(file.getPath(), file3.getPath());
                if (file2.getPath().equals(ExplorerManager.explorerView.nowDirectoryFile.getPath())) {
                    ExplorerManager.explorerView.refresh();
                }
                EditorManager.nowEditor.insert(Utils.getRelativePath(EditorManager.nowEditingFile.getPath(), file3.getPath()));
            } catch (Exception e) {
                Utils.showError(CharsAdder.this.getContext(), e);
            }
        }

        static /* synthetic */ void lambda$onClick$2(AlertDialog alertDialog, File file, DialogInterface dialogInterface, int i) {
            alertDialog.dismiss();
            EditorManager.nowEditor.insert(Utils.getRelativePath(EditorManager.nowEditingFile.getPath(), file.getPath()));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$init$4(HorizontalScrollView horizontalScrollView, View view, View view2) {
        ((CharButton) view2).setTextColor(horizontalScrollView.getVisibility() == 0 ? ContextCompat.getColor(getContext(), R.color.opposition) : Color.parseColor("#335FFF"));
        horizontalScrollView.setVisibility(horizontalScrollView.getVisibility() == 0 ? 8 : 0);
        view.setVisibility(view.getVisibility() != 0 ? 0 : 8);
    }

    static /* synthetic */ void lambda$init$6(String[] strArr, int i, View view) {
        boolean z = false;
        String[][] strArr2 = {new String[]{"{", "{}"}, new String[]{"(", "()"}, new String[]{"[", HttpUrl.PATH_SEGMENT_ENCODE_SET_URI}, new String[]{"\"", "\"\""}, new String[]{"'", "''"}, new String[]{"`", "``"}};
        for (int i2 = 0; i2 < 6; i2++) {
            String[] strArr3 = strArr2[i2];
            if (strArr[i].equals(strArr3[0])) {
                EditorManager.nowEditor.insert(strArr3[1]);
                EditorManager.nowEditor.moveCaretLeft();
                z = true;
                break;
            }
        }
        if (z) {
            return;
        }
        EditorManager.nowEditor.insert(strArr[i]);
    }

    private class CharButton extends AppCompatTextView {
        public CharButton(Context context) {
            super(context);
            setBackground(AppCompatResources.getDrawable(context, R.drawable.ripple_dark));
            setLayoutParams(new LinearLayout.LayoutParams(-2, Utils.dp2px(getContext(), 45.0f)));
            setPadding(Utils.dp2px(getContext(), 12.0f), 0, Utils.dp2px(getContext(), 12.0f), 0);
            setTextSize(16.0f);
            setGravity(17);
            setTextColor(ContextCompat.getColor(getContext(), R.color.activityForeground));
        }
    }
}
