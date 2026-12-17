package com.venter.hopweb.w;

import android.content.Context;
import android.content.DialogInterface;
import android.widget.LinearLayout;
import com.umeng.analytics.pro.d;
import com.venter.codeeditor.CodeEditor;
import com.venter.hopweb.EditorManager;
import com.venter.hopweb.R;
import com.venter.hopweb.w.base.NumLayout;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import textwarrior.android.OnSelectionChangedListener;
import textwarrior.common.Language;
import textwarrior.onTextChangeEvent;

/* JADX INFO: compiled from: Editor.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u000b¢\u0006\u0002\u0010\fJ\u0006\u0010\r\u001a\u00020\u000eR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000f"}, d2 = {"Lcom/venter/hopweb/w/Editor;", "Lcom/venter/codeeditor/CodeEditor;", "code", "", "mode", "Ltextwarrior/common/Language$Type;", d.R, "Landroid/content/Context;", "isDark", "", "onChange", "Ltextwarrior/onTextChangeEvent;", "(Ljava/lang/String;Ltextwarrior/common/Language$Type;Landroid/content/Context;ZLtextwarrior/onTextChangeEvent;)V", "jumpToLine", "", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class Editor extends CodeEditor {
    private final String code;
    private final boolean isDark;
    private final Language.Type mode;
    private final onTextChangeEvent onChange;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public Editor(String code, Language.Type mode, final Context context, boolean z, onTextChangeEvent onChange) {
        super(code, mode, context, z, onChange);
        Intrinsics.checkNotNullParameter(code, "code");
        Intrinsics.checkNotNullParameter(mode, "mode");
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(onChange, "onChange");
        this.code = code;
        this.mode = mode;
        this.isDark = z;
        this.onChange = onChange;
        setLayoutParams(new LinearLayout.LayoutParams(-1, -1));
        setOnSelectionChangedListener(new OnSelectionChangedListener() { // from class: com.venter.hopweb.w.Editor$$ExternalSyntheticLambda0
            @Override // textwarrior.android.OnSelectionChangedListener
            public final void onSelectionChanged(boolean z2, int i, int i2) {
                Editor._init_$lambda$0(this.f$0, context, z2, i, i2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void _init_$lambda$0(Editor this$0, Context context, boolean z, int i, int i2) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(context, "$context");
        if (i == i2) {
            EditorManager.toolbar.setSubtitle((this$0.getCaretRow() + 1) + ":" + ((this$0.getCaretPosition() - this$0._hDoc.getRowOffset(this$0.getCaretRow())) + 1));
            return;
        }
        EditorManager.toolbar.setSubtitle(context.getString(R.string.selected_text, Integer.valueOf(i2 - i), Integer.valueOf((this$0._hDoc.findRowNumber(this$0._selectionEdge) - this$0._hDoc.findRowNumber(this$0._selectionAnchor)) + 1)));
    }

    public final void jumpToLine() {
        final NumLayout numLayout = new NumLayout(getContext());
        numLayout.build(false, -1, null, R.string.line_number, null);
        Dl dl = new Dl(getContext());
        dl.builder.setTitle(R.string.skip_line);
        dl.builder.setView(numLayout);
        dl.builder.setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.w.Editor$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                Editor.jumpToLine$lambda$2(numLayout, this, dialogInterface, i);
            }
        });
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void jumpToLine$lambda$2(NumLayout numLayout, Editor this$0, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(numLayout, "$numLayout");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        String text = numLayout.getText("$");
        if (text != null) {
            this$0.gotoLine(Integer.parseInt(text));
        }
    }
}
