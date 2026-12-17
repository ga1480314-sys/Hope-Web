package textwarrior.android;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.appcompat.content.res.AppCompatResources;

/* JADX INFO: loaded from: classes3.dex */
public class CopyBored extends LinearLayout {
    Context ctx;
    FreeScrollingTextField textField;

    public CopyBored(Context context, FreeScrollingTextField freeScrollingTextField) {
        super(context);
        this.ctx = context;
        this.textField = freeScrollingTextField;
        init();
    }

    private void init() {
        setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        setOrientation(0);
        setGravity(17);
        click(dp2px(this.ctx, 40.0f), dp2px(this.ctx, 40.0f), this.textField.isDark, new View.OnClickListener() { // from class: textwarrior.android.CopyBored.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                CopyBored.this.textField.selectAll();
            }
        }, new View.OnClickListener() { // from class: textwarrior.android.CopyBored.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                CopyBored.this.textField.cut();
            }
        }, new View.OnClickListener() { // from class: textwarrior.android.CopyBored.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                CopyBored.this.textField.copy();
            }
        }, new View.OnClickListener() { // from class: textwarrior.android.CopyBored.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                CopyBored.this.textField.paste();
            }
        }, new View.OnClickListener() { // from class: textwarrior.android.CopyBored.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                int iFindLineNumber = CopyBored.this.textField._hDoc.findLineNumber(CopyBored.this.textField._selectionAnchor);
                int iFindLineNumber2 = CopyBored.this.textField._hDoc.findLineNumber(CopyBored.this.textField._selectionEdge);
                int lineOffset = CopyBored.this.textField._hDoc.getLineOffset(iFindLineNumber);
                int rowSize = 0;
                for (int i = 0; i < (iFindLineNumber2 - iFindLineNumber) + 1; i++) {
                    rowSize += CopyBored.this.textField._hDoc.getRowSize(iFindLineNumber + i);
                }
                CopyBored.this.textField.setSelectionRange(lineOffset, rowSize - 1);
            }
        });
    }

    public void click(int i, int i2, boolean z, View.OnClickListener onClickListener, View.OnClickListener onClickListener2, View.OnClickListener onClickListener3, View.OnClickListener onClickListener4, View.OnClickListener onClickListener5) {
        removeAllViews();
        TypedArray typedArrayObtainStyledAttributes = this.ctx.getTheme().obtainStyledAttributes(new int[]{R.attr.actionModeSelectAllDrawable, R.attr.actionModeCutDrawable, R.attr.actionModeCopyDrawable, R.attr.actionModePasteDrawable});
        Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(0);
        drawable.setTint(z ? -1 : -16777216);
        ImageButton imageButton = new ImageButton(this.ctx);
        imageButton.setBackground(AppCompatResources.getDrawable(getContext(), com.venter.codeeditor.R.drawable.ripple_dark));
        imageButton.setLayoutParams(new LinearLayout.LayoutParams(i, i2));
        imageButton.setOnClickListener(onClickListener);
        imageButton.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        imageButton.setImageDrawable(drawable);
        addView(imageButton);
        Drawable drawable2 = typedArrayObtainStyledAttributes.getDrawable(1);
        drawable2.setTint(z ? -1 : -16777216);
        ImageButton imageButton2 = new ImageButton(this.ctx);
        imageButton2.setBackground(AppCompatResources.getDrawable(getContext(), com.venter.codeeditor.R.drawable.ripple_dark));
        imageButton2.setLayoutParams(new LinearLayout.LayoutParams(i, i2));
        imageButton2.setOnClickListener(onClickListener2);
        imageButton2.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        imageButton2.setImageDrawable(drawable2);
        addView(imageButton2);
        Drawable drawable3 = typedArrayObtainStyledAttributes.getDrawable(2);
        drawable3.setTint(z ? -1 : -16777216);
        ImageButton imageButton3 = new ImageButton(this.ctx);
        imageButton3.setBackground(AppCompatResources.getDrawable(getContext(), com.venter.codeeditor.R.drawable.ripple_dark));
        imageButton3.setLayoutParams(new LinearLayout.LayoutParams(i, i2));
        imageButton3.setOnClickListener(onClickListener3);
        imageButton3.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        imageButton3.setImageDrawable(drawable3);
        addView(imageButton3);
        Drawable drawable4 = typedArrayObtainStyledAttributes.getDrawable(3);
        drawable4.setTint(z ? -1 : -16777216);
        ImageButton imageButton4 = new ImageButton(this.ctx);
        imageButton4.setBackground(AppCompatResources.getDrawable(getContext(), com.venter.codeeditor.R.drawable.ripple_dark));
        imageButton4.setLayoutParams(new LinearLayout.LayoutParams(i, i2));
        imageButton4.setOnClickListener(onClickListener4);
        imageButton4.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        imageButton4.setImageDrawable(drawable4);
        addView(imageButton4);
        typedArrayObtainStyledAttributes.recycle();
        Drawable drawable5 = AppCompatResources.getDrawable(this.ctx, com.venter.codeeditor.R.drawable.select_line);
        drawable5.setTint(z ? -1 : -16777216);
        ImageButton imageButton5 = new ImageButton(this.ctx);
        imageButton5.setBackground(AppCompatResources.getDrawable(getContext(), com.venter.codeeditor.R.drawable.ripple_dark));
        imageButton5.setLayoutParams(new LinearLayout.LayoutParams(i, i2));
        imageButton5.setOnClickListener(onClickListener5);
        imageButton5.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        imageButton5.setImageDrawable(drawable5);
        addView(imageButton5);
    }

    public static int dp2px(Context context, float f) {
        return (int) ((f * context.getResources().getDisplayMetrics().density) + 0.5f);
    }
}
