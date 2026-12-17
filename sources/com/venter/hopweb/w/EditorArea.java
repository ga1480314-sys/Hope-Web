package com.venter.hopweb.w;

import android.content.Context;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.WindowInsets;
import android.widget.LinearLayout;

/* JADX INFO: loaded from: classes2.dex */
public class EditorArea extends LinearLayout {
    public EditorArea(Context context) {
        super(context);
    }

    public EditorArea(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public EditorArea(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    public EditorArea(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
    }

    @Override // android.view.View
    protected boolean fitSystemWindows(Rect rect) {
        rect.left = 0;
        rect.top = 0;
        rect.right = 0;
        return super.fitSystemWindows(rect);
    }

    @Override // android.view.View
    public WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        return super.onApplyWindowInsets(windowInsets.replaceSystemWindowInsets(0, 0, 0, windowInsets.getSystemWindowInsetBottom()));
    }
}
