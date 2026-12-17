package textwarrior.android;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.Pair;
import android.util.TypedValue;
import android.view.MotionEvent;
import textwarrior.common.ColorScheme;

/* JADX INFO: loaded from: classes3.dex */
public class YoyoNavigationMethod extends TouchNavigationMethod {
    private boolean _isCaretHandleTouched;
    private boolean _isEndHandleTouched;
    private boolean _isShowYoyoCaret;
    private boolean _isStartHandleTouched;
    private final Yoyo _yoyoCaret;
    private final Yoyo _yoyoEnd;
    private int _yoyoSize;
    private final Yoyo _yoyoStart;

    public YoyoNavigationMethod(FreeScrollingTextField freeScrollingTextField) {
        super(freeScrollingTextField);
        this._isStartHandleTouched = false;
        this._isEndHandleTouched = false;
        this._isCaretHandleTouched = false;
        this._isShowYoyoCaret = false;
        this._yoyoSize = (int) TypedValue.applyDimension(2, (float) (((double) FreeScrollingTextField.BASE_TEXT_SIZE_PIXELS) * 1.5d), freeScrollingTextField.getContext().getResources().getDisplayMetrics());
        this._yoyoCaret = new Yoyo();
        this._yoyoStart = new Yoyo();
        this._yoyoEnd = new Yoyo();
    }

    @Override // textwarrior.android.TouchNavigationMethod, android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public boolean onDown(MotionEvent motionEvent) {
        super.onDown(motionEvent);
        if (!this._isCaretTouched) {
            int x = ((int) motionEvent.getX()) + this._textField.getScrollX();
            int y = ((int) motionEvent.getY()) + this._textField.getScrollY();
            this._isCaretHandleTouched = this._yoyoCaret.isInHandle(x, y);
            this._isStartHandleTouched = this._yoyoStart.isInHandle(x, y);
            boolean zIsInHandle = this._yoyoEnd.isInHandle(x, y);
            this._isEndHandleTouched = zIsInHandle;
            if (this._isCaretHandleTouched) {
                this._isShowYoyoCaret = true;
                this._yoyoCaret.setInitialTouch(x, y);
                this._yoyoCaret.invalidateHandle();
            } else if (this._isStartHandleTouched) {
                this._yoyoStart.setInitialTouch(x, y);
                this._textField.focusSelectionStart();
                this._yoyoStart.invalidateHandle();
            } else if (zIsInHandle) {
                this._yoyoEnd.setInitialTouch(x, y);
                this._textField.focusSelectionEnd();
                this._yoyoEnd.invalidateHandle();
            }
        }
        return true;
    }

    @Override // textwarrior.android.TouchNavigationMethod
    public boolean onUp(MotionEvent motionEvent) {
        this._isCaretHandleTouched = false;
        this._isStartHandleTouched = false;
        this._isEndHandleTouched = false;
        this._yoyoCaret.clearInitialTouch();
        this._yoyoStart.clearInitialTouch();
        this._yoyoEnd.clearInitialTouch();
        super.onUp(motionEvent);
        return true;
    }

    @Override // textwarrior.android.TouchNavigationMethod, android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public boolean onScroll(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
        if (this._isCaretHandleTouched) {
            if ((motionEvent2.getAction() & 255) == 1) {
                onUp(motionEvent2);
            } else {
                this._isShowYoyoCaret = true;
                moveHandle(this._yoyoCaret, motionEvent2);
            }
            return true;
        }
        if (this._isStartHandleTouched) {
            if ((motionEvent2.getAction() & 255) == 1) {
                onUp(motionEvent2);
            } else {
                moveHandle(this._yoyoStart, motionEvent2);
            }
            return true;
        }
        if (this._isEndHandleTouched) {
            if ((motionEvent2.getAction() & 255) == 1) {
                onUp(motionEvent2);
            } else {
                moveHandle(this._yoyoEnd, motionEvent2);
            }
            return true;
        }
        return super.onScroll(motionEvent, motionEvent2, f, f2);
    }

    private void moveHandle(Yoyo yoyo, MotionEvent motionEvent) {
        int iIntValue = ((Integer) yoyo.findNearestChar((int) motionEvent.getX(), (int) motionEvent.getY()).first).intValue();
        if (iIntValue >= 0) {
            this._textField.moveCaret(iIntValue);
            Rect boundingBox = this._textField.getBoundingBox(iIntValue);
            yoyo.attachYoyo(boundingBox.left + this._textField.getPaddingLeft(), boundingBox.bottom + this._textField.getPaddingTop());
        }
    }

    @Override // textwarrior.android.TouchNavigationMethod, android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public boolean onSingleTapUp(MotionEvent motionEvent) {
        int x = ((int) motionEvent.getX()) + this._textField.getScrollX();
        int y = ((int) motionEvent.getY()) + this._textField.getScrollY();
        if (this._yoyoCaret.isInHandle(x, y) || this._yoyoStart.isInHandle(x, y) || this._yoyoEnd.isInHandle(x, y)) {
            return true;
        }
        this._isShowYoyoCaret = true;
        return super.onSingleTapUp(motionEvent);
    }

    @Override // textwarrior.android.TouchNavigationMethod, android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
    public boolean onDoubleTap(MotionEvent motionEvent) {
        int x = ((int) motionEvent.getX()) + this._textField.getScrollX();
        int y = ((int) motionEvent.getY()) + this._textField.getScrollY();
        if (this._yoyoCaret.isInHandle(x, y)) {
            this._textField.selectText(true);
            return true;
        }
        if (this._yoyoStart.isInHandle(x, y)) {
            return true;
        }
        return super.onDoubleTap(motionEvent);
    }

    @Override // textwarrior.android.TouchNavigationMethod, android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public void onLongPress(MotionEvent motionEvent) {
        onDoubleTap(motionEvent);
    }

    @Override // textwarrior.android.TouchNavigationMethod, android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
        if (this._isCaretHandleTouched || this._isStartHandleTouched || this._isEndHandleTouched) {
            onUp(motionEvent2);
            return true;
        }
        return super.onFling(motionEvent, motionEvent2, f, f2);
    }

    @Override // textwarrior.android.TouchNavigationMethod
    public void onTextDrawComplete(Canvas canvas) {
        if (!this._textField.isSelectText2()) {
            this._yoyoCaret.show();
            this._yoyoStart.hide();
            this._yoyoEnd.hide();
            if (!this._isCaretHandleTouched) {
                Rect boundingBox = this._textField.getBoundingBox(this._textField.getCaretPosition());
                this._yoyoCaret.setRestingCoord(boundingBox.left + this._textField.getPaddingLeft(), boundingBox.bottom + this._textField.getPaddingTop());
            }
            if (this._isShowYoyoCaret) {
                this._yoyoCaret.draw(canvas, this._isCaretHandleTouched);
            }
            this._isShowYoyoCaret = false;
            return;
        }
        this._yoyoCaret.hide();
        this._yoyoStart.show();
        this._yoyoEnd.show();
        if (!this._isStartHandleTouched || !this._isEndHandleTouched) {
            Rect boundingBox2 = this._textField.getBoundingBox(this._textField.getSelectionStart());
            this._yoyoStart.setRestingCoord(boundingBox2.left + this._textField.getPaddingLeft(), boundingBox2.bottom + this._textField.getPaddingTop());
            Rect boundingBox3 = this._textField.getBoundingBox(this._textField.getSelectionEnd());
            this._yoyoEnd.setRestingCoord(boundingBox3.left + this._textField.getPaddingLeft(), boundingBox3.bottom + this._textField.getPaddingTop());
        }
        this._yoyoStart.draw(canvas, this._isStartHandleTouched);
        this._yoyoEnd.draw(canvas, this._isStartHandleTouched);
    }

    @Override // textwarrior.android.TouchNavigationMethod
    public Rect getCaretBloat() {
        return this._yoyoCaret.HANDLE_BLOAT;
    }

    @Override // textwarrior.android.TouchNavigationMethod
    public void onColorSchemeChanged(ColorScheme colorScheme) {
        this._yoyoCaret.setHandleColor(colorScheme.getColor(ColorScheme.Colorable.CARET_BACKGROUND));
    }

    private class Yoyo {
        private static final int YOYO_HANDLE_ALPHA = 180;
        private static final int YOYO_HANDLE_COLOR = -16776961;
        public final Rect HANDLE_BLOAT;
        private final Rect HANDLE_RECT;
        private final int YOYO_STRING_RESTING_HEIGHT;
        private int _anchorX;
        private int _anchorY;
        private final Paint _brush;
        private int _handleX;
        private int _handleY;
        private boolean _isShow;
        private int _xOffset;
        private int _yOffset;

        public Yoyo() {
            int i = YoyoNavigationMethod.this._yoyoSize / 3;
            this.YOYO_STRING_RESTING_HEIGHT = i;
            Rect rect = new Rect(0, 0, YoyoNavigationMethod.this._yoyoSize, YoyoNavigationMethod.this._yoyoSize);
            this.HANDLE_RECT = rect;
            this._anchorX = 0;
            this._anchorY = 0;
            this._handleX = 0;
            this._handleY = 0;
            this._xOffset = 0;
            this._yOffset = 0;
            this.HANDLE_BLOAT = new Rect(getRadius(), 0, 0, rect.bottom + i);
            Paint paint = new Paint();
            this._brush = paint;
            paint.setColor(YoyoNavigationMethod.this._textField.getColorScheme().getColor(ColorScheme.Colorable.CARET_BACKGROUND));
            paint.setAntiAlias(true);
        }

        public void setHandleColor(int i) {
            this._brush.setColor(i);
        }

        public void draw(Canvas canvas, boolean z) {
            int radius = getRadius();
            canvas.drawLine(this._anchorX, this._anchorY, this._handleX + radius, this._handleY + radius, this._brush);
            int i = radius / 2;
            canvas.drawArc(new RectF(this._anchorX - radius, (this._anchorY - i) - this.YOYO_STRING_RESTING_HEIGHT, this._handleX + (radius * 2), this._handleY + i), 60.0f, 60.0f, true, this._brush);
            int i2 = this._handleX;
            canvas.drawOval(new RectF(i2, this._handleY, i2 + this.HANDLE_RECT.right, this._handleY + this.HANDLE_RECT.bottom), this._brush);
        }

        public final int getRadius() {
            return this.HANDLE_RECT.right / 2;
        }

        public void attachYoyo(int i, int i2) {
            invalidateYoyo();
            setRestingCoord(i, i2);
            invalidateYoyo();
        }

        public void setRestingCoord(int i, int i2) {
            this._anchorX = i;
            this._anchorY = i2;
            this._handleX = i - getRadius();
            this._handleY = i2 + this.YOYO_STRING_RESTING_HEIGHT;
        }

        private void invalidateYoyo() {
            int i;
            int radius = this._handleX + getRadius();
            int i2 = this._anchorX;
            if (radius >= i2) {
                i = radius + 1;
                radius = i2;
            } else {
                i = i2 + 1;
            }
            int i3 = this._handleY;
            int i4 = this._anchorY;
            if (i3 >= i4) {
                i4 = i3;
                i3 = i4;
            }
            YoyoNavigationMethod.this._textField.invalidate(radius, i3, i, i4);
            invalidateHandle();
        }

        public void invalidateHandle() {
            int i = this._handleX;
            YoyoNavigationMethod.this._textField.invalidate(new Rect(i, this._handleY, this.HANDLE_RECT.right + i, this._handleY + this.HANDLE_RECT.bottom));
        }

        public Pair findNearestChar(int i, int i2) {
            int iScreenToViewX = (YoyoNavigationMethod.this.screenToViewX(i) - this._xOffset) + getRadius();
            int iScreenToViewY = ((YoyoNavigationMethod.this.screenToViewY(i2) - this._yOffset) - this.YOYO_STRING_RESTING_HEIGHT) - 2;
            return new Pair(Integer.valueOf(YoyoNavigationMethod.this._textField.coordToCharIndex(iScreenToViewX, iScreenToViewY)), Integer.valueOf(YoyoNavigationMethod.this._textField.coordToCharIndexStrict(iScreenToViewX, iScreenToViewY)));
        }

        public void setInitialTouch(int i, int i2) {
            this._xOffset = i - this._handleX;
            this._yOffset = i2 - this._handleY;
        }

        public void clearInitialTouch() {
            this._xOffset = 0;
            this._yOffset = 0;
        }

        public boolean isShow() {
            return this._isShow;
        }

        public void show() {
            this._isShow = true;
        }

        public void hide() {
            this._isShow = false;
        }

        public boolean isInHandle(int i, int i2) {
            int i3;
            int i4;
            return this._isShow && i >= (i3 = this._handleX) && i < i3 + this.HANDLE_RECT.right && i2 >= (i4 = this._handleY) && i2 < i4 + this.HANDLE_RECT.bottom;
        }
    }
}
