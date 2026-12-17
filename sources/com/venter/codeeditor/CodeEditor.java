package com.venter.codeeditor;

import android.content.Context;
import com.umeng.analytics.pro.d;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import textwarrior.TextEditor;
import textwarrior.common.Language;
import textwarrior.onTextChangeEvent;

/* JADX INFO: compiled from: CodeEditor.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\b\u0017\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u000b¢\u0006\u0002\u0010\fJ\u000e\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\t¨\u0006\u0010"}, d2 = {"Lcom/venter/codeeditor/CodeEditor;", "Ltextwarrior/TextEditor;", "code", "", "mode", "Ltextwarrior/common/Language$Type;", d.R, "Landroid/content/Context;", "isDark", "", "onChange", "Ltextwarrior/onTextChangeEvent;", "(Ljava/lang/String;Ltextwarrior/common/Language$Type;Landroid/content/Context;ZLtextwarrior/onTextChangeEvent;)V", "moveCursor", "", "directionLeft", "VenterCodeEditor_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public class CodeEditor extends TextEditor {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CodeEditor(String code, Language.Type mode, Context context, boolean z, onTextChangeEvent onChange) {
        super(context, mode, z ? TextEditor.Themes.DARK : TextEditor.Themes.LIGHT);
        Intrinsics.checkNotNullParameter(code, "code");
        Intrinsics.checkNotNullParameter(mode, "mode");
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(onChange, "onChange");
        setText(code);
        setEvent(onChange);
    }

    public final void moveCursor(boolean directionLeft) {
        moveCaret(this._caretPosition + (directionLeft ? -1 : 1));
    }
}
