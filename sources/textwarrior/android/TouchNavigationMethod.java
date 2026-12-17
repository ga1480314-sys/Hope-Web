package textwarrior.android;

import android.graphics.Canvas;
import android.graphics.Rect;
import android.view.GestureDetector;
import android.view.KeyEvent;
import android.view.MotionEvent;
import androidx.core.view.MotionEventCompat;
import textwarrior.common.ColorScheme;
import textwarrior.common.DocumentProvider;

/* JADX INFO: loaded from: classes3.dex */
public class TouchNavigationMethod extends GestureDetector.SimpleOnGestureListener {
    private static final boolean DEBUG = true;
    protected static int SCROLL_EDGE_SLOP = 10;
    private GestureDetector _gestureDetector;
    protected boolean _isCaretTouched = false;
    protected FreeScrollingTextField _textField;
    private int fling;
    private float lastDist;
    private float lastSize;
    private float lastX;
    private float lastY;
    private static final Rect _caretBloat = new Rect(0, 0, 0, 0);
    protected static int TOUCH_SLOP = 12;

    private final boolean isDragSelect() {
        return false;
    }

    private void log() {
    }

    public final boolean isRightHanded() {
        return true;
    }

    public void onChiralityChanged(boolean z) {
    }

    public void onColorSchemeChanged(ColorScheme colorScheme) {
    }

    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        return false;
    }

    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        return false;
    }

    void onPause() {
    }

    void onResume() {
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public void onShowPress(MotionEvent motionEvent) {
    }

    public void onTextDrawComplete(Canvas canvas) {
    }

    public TouchNavigationMethod(FreeScrollingTextField freeScrollingTextField) {
        this._textField = freeScrollingTextField;
        GestureDetector gestureDetector = new GestureDetector(freeScrollingTextField.getContext(), this);
        this._gestureDetector = gestureDetector;
        gestureDetector.setIsLongpressEnabled(true);
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public boolean onDown(MotionEvent motionEvent) {
        int iScreenToViewX = screenToViewX((int) motionEvent.getX());
        int iScreenToViewY = screenToViewY((int) motionEvent.getY());
        this._isCaretTouched = isNearChar(iScreenToViewX, iScreenToViewY, this._textField.getCaretPosition());
        if (this._textField.isFlingScrolling()) {
            this._textField.stopFlingScrolling();
        } else if (this._textField.isSelectText()) {
            if (isNearChar(iScreenToViewX, iScreenToViewY, this._textField.getSelectionStart())) {
                this._textField.focusSelectionStart();
                this._textField.performHapticFeedback(0);
                this._isCaretTouched = true;
            } else if (isNearChar(iScreenToViewX, iScreenToViewY, this._textField.getSelectionEnd())) {
                this._textField.focusSelectionEnd();
                this._textField.performHapticFeedback(0);
                this._isCaretTouched = true;
            }
        }
        if (this._isCaretTouched) {
            this._textField.performHapticFeedback(0);
        }
        return true;
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public boolean onSingleTapUp(MotionEvent motionEvent) {
        int iScreenToViewX = screenToViewX((int) motionEvent.getX());
        int iScreenToViewY = screenToViewY((int) motionEvent.getY());
        int iCoordToCharIndex = this._textField.coordToCharIndex(iScreenToViewX, iScreenToViewY);
        if (this._textField.isSelectText()) {
            int iCoordToCharIndexStrict = this._textField.coordToCharIndexStrict(iScreenToViewX, iScreenToViewY);
            if (!this._textField.inSelectionRange(iCoordToCharIndexStrict) && !isNearChar(iScreenToViewX, iScreenToViewY, this._textField.getSelectionStart()) && !isNearChar(iScreenToViewX, iScreenToViewY, this._textField.getSelectionEnd())) {
                this._textField.selectText(false);
                if (iCoordToCharIndexStrict >= 0) {
                    this._textField.moveCaret(iCoordToCharIndex);
                }
            }
        } else if (iCoordToCharIndex >= 0) {
            this._textField.moveCaret(iCoordToCharIndex);
        }
        this._textField.showIME(true);
        return true;
    }

    public boolean onUp(MotionEvent motionEvent) {
        this._textField.stopAutoScrollCaret();
        this._isCaretTouched = false;
        this.lastDist = 0.0f;
        this.fling = 0;
        if (!this._textField.isSelectText()) {
            return true;
        }
        this._textField._clipboardPanel.show();
        return true;
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public boolean onScroll(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
        if (this._isCaretTouched) {
            dragCaret(motionEvent2);
        } else if (motionEvent2.getPointerCount() == 1) {
            if (this.fling == 0) {
                if (Math.abs(f) > Math.abs(f2)) {
                    this.fling = 1;
                } else {
                    this.fling = -1;
                }
            }
            int i = this.fling;
            if (i == 1) {
                f2 = 0.0f;
            } else if (i == -1) {
                f = 0.0f;
            }
            scrollView(f, f2);
        }
        if ((motionEvent2.getAction() & 255) == 1) {
            onUp(motionEvent2);
        }
        return true;
    }

    private void dragCaret(MotionEvent motionEvent) {
        boolean zAutoScrollCaret;
        if (!this._textField.isSelectText() && isDragSelect()) {
            this._textField.selectText(true);
        }
        int x = ((int) motionEvent.getX()) - this._textField.getPaddingLeft();
        int y = ((int) motionEvent.getY()) - this._textField.getPaddingTop();
        if (x < SCROLL_EDGE_SLOP) {
            zAutoScrollCaret = this._textField.autoScrollCaret(2);
        } else {
            int contentWidth = this._textField.getContentWidth();
            int i = SCROLL_EDGE_SLOP;
            if (x >= contentWidth - i) {
                zAutoScrollCaret = this._textField.autoScrollCaret(3);
            } else {
                zAutoScrollCaret = false;
                if (y < i) {
                    zAutoScrollCaret = this._textField.autoScrollCaret(0);
                } else if (y >= this._textField.getContentHeight() - SCROLL_EDGE_SLOP) {
                    zAutoScrollCaret = this._textField.autoScrollCaret(1);
                }
            }
        }
        if (zAutoScrollCaret) {
            return;
        }
        this._textField.stopAutoScrollCaret();
        int iCoordToCharIndex = this._textField.coordToCharIndex(screenToViewX((int) motionEvent.getX()), screenToViewY((int) motionEvent.getY()));
        if (iCoordToCharIndex >= 0) {
            this._textField.moveCaret(iCoordToCharIndex);
        }
    }

    private void scrollView(float f, float f2) {
        int scrollX = ((int) f) + this._textField.getScrollX();
        int scrollY = ((int) f2) + this._textField.getScrollY();
        int iMax = Math.max(this._textField.getMaxScrollX(), this._textField.getScrollX());
        if (scrollX > iMax) {
            scrollX = iMax;
        } else if (scrollX < 0) {
            scrollX = 0;
        }
        int iMax2 = Math.max(this._textField.getMaxScrollY(), this._textField.getScrollY());
        if (scrollY > iMax2) {
            scrollY = iMax2;
        } else if (scrollY < 0) {
            scrollY = 0;
        }
        this._textField.smoothScrollTo(scrollX, scrollY);
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
        if (!this._isCaretTouched) {
            int i = this.fling;
            if (i == 1) {
                f2 = 0.0f;
            } else if (i == -1) {
                f = 0.0f;
            }
            this._textField.flingScroll((int) (-f), (int) (-f2));
        }
        onUp(motionEvent2);
        return true;
    }

    private float spacing(MotionEvent motionEvent) {
        float x = motionEvent.getX(0) - motionEvent.getX(1);
        float y = motionEvent.getY(0) - motionEvent.getY(1);
        return (float) Math.sqrt((x * x) + (y * y));
    }

    private boolean onTouchZoon(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 2 && motionEvent.getPointerCount() == 2) {
            if (this.lastDist == 0.0f) {
                float x = motionEvent.getX(0) - motionEvent.getX(1);
                float y = motionEvent.getY(0) - motionEvent.getY(1);
                this.lastDist = (float) Math.sqrt((x * x) + (y * y));
                this.lastX = (motionEvent.getX(0) + motionEvent.getX(1)) / 2.0f;
                this.lastY = (motionEvent.getY(0) + motionEvent.getY(1)) / 2.0f;
                this.lastSize = this._textField.getTextSize();
            }
            float fSpacing = spacing(motionEvent);
            float f = this.lastDist;
            if (f != 0.0f) {
                this._textField.setTextSize((int) (this.lastSize * (fSpacing / f)));
            }
            return true;
        }
        this.lastDist = 0.0f;
        return false;
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        onTouchZoon(motionEvent);
        boolean zOnTouchEvent = this._gestureDetector.onTouchEvent(motionEvent);
        return (zOnTouchEvent || (motionEvent.getAction() & 255) != 1) ? zOnTouchEvent : onUp(motionEvent);
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public void onLongPress(MotionEvent motionEvent) {
        onDoubleTap(motionEvent);
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
    public boolean onDoubleTap(MotionEvent motionEvent) {
        this._isCaretTouched = true;
        int iCoordToCharIndex = this._textField.coordToCharIndex(screenToViewX((int) motionEvent.getX()), screenToViewY((int) motionEvent.getY()));
        if (iCoordToCharIndex >= 0) {
            this._textField.moveCaret(iCoordToCharIndex);
            DocumentProvider documentProviderCreateDocumentProvider = this._textField.createDocumentProvider();
            int i = iCoordToCharIndex;
            while (i >= 0 && Character.isJavaIdentifierPart(documentProviderCreateDocumentProvider.charAt(i))) {
                i--;
            }
            if (i != iCoordToCharIndex) {
                i++;
            }
            while (iCoordToCharIndex >= 0 && Character.isJavaIdentifierPart(documentProviderCreateDocumentProvider.charAt(iCoordToCharIndex))) {
                iCoordToCharIndex++;
            }
            this._textField.selectText(true);
            this._textField.setSelectionRange(i, iCoordToCharIndex - i);
        }
        return true;
    }

    public Rect getCaretBloat() {
        return _caretBloat;
    }

    protected final int getPointerId(MotionEvent motionEvent) {
        return (motionEvent.getAction() & MotionEventCompat.ACTION_POINTER_INDEX_MASK) >> 8;
    }

    protected final int screenToViewX(int i) {
        return (i - this._textField.getPaddingLeft()) + this._textField.getScrollX();
    }

    protected final int screenToViewY(int i) {
        return (i - this._textField.getPaddingTop()) + this._textField.getScrollY();
    }

    public boolean isNearChar(int i, int i2, int i3) {
        Rect boundingBox = this._textField.getBoundingBox(i3);
        return i2 >= boundingBox.top - TOUCH_SLOP && i2 < boundingBox.bottom + TOUCH_SLOP && i >= boundingBox.left - TOUCH_SLOP && i < boundingBox.right + TOUCH_SLOP;
    }

    private TouchNavigationMethod() {
    }

    private void log(String str) {
        System.out.println("------------------>TouchNavigationMethod:" + str);
    }
}
