package textwarrior.android;

import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.widget.PopupWindow;
import com.venter.codeeditor.R;
import textwarrior.common.ColorScheme;

/* JADX INFO: loaded from: classes3.dex */
public class ClipboardPanel {
    private PopupWindow _clipboardPanel;
    private Context _context;
    protected FreeScrollingTextField _textField;

    public ClipboardPanel(FreeScrollingTextField freeScrollingTextField) {
        this._textField = freeScrollingTextField;
        this._context = freeScrollingTextField.getContext();
        PopupWindow popupWindow = new PopupWindow(freeScrollingTextField.vCopyBored);
        this._clipboardPanel = popupWindow;
        popupWindow.setWidth(CopyBored.dp2px(this._context, 200.0f));
        this._clipboardPanel.setHeight(CopyBored.dp2px(this._context, 50.0f));
        this._clipboardPanel.setOutsideTouchable(true);
        this._clipboardPanel.setAnimationStyle(R.style.AnimBottom);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setStroke(1, freeScrollingTextField._colorScheme.getColor(ColorScheme.Colorable.FOREGROUND));
        gradientDrawable.setCornerRadius(4.0f);
        gradientDrawable.setColor(freeScrollingTextField._colorScheme.getColor(ColorScheme.Colorable.BACKGROUND));
        this._clipboardPanel.setBackgroundDrawable(gradientDrawable);
    }

    public Context getContext() {
        return this._context;
    }

    public void show() {
        if (this._clipboardPanel.isShowing()) {
            return;
        }
        this._clipboardPanel.showAtLocation(this._textField, 48, 0, 0);
        PopupWindow popupWindow = this._clipboardPanel;
        FreeScrollingTextField freeScrollingTextField = this._textField;
        popupWindow.update(freeScrollingTextField, 0, (((freeScrollingTextField.getCaretY() - this._textField.rowHeight()) - this._textField.getScrollY()) - this._textField.getHeight()) - this._clipboardPanel.getHeight(), this._clipboardPanel.getWidth(), this._clipboardPanel.getHeight());
    }

    public static int dp2px(Context context, float f) {
        return (int) ((f * context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    public void hide() {
        if (this._clipboardPanel.isShowing()) {
            this._clipboardPanel.dismiss();
        }
    }
}
