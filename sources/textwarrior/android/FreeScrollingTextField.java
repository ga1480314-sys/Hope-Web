package textwarrior.android;

import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.ClipboardManager;
import android.text.Selection;
import android.text.SpannableStringBuilder;
import android.text.method.CharacterPickerDialog;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.AnimationUtils;
import android.view.inputmethod.BaseInputConnection;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.ExtractedText;
import android.view.inputmethod.ExtractedTextRequest;
import android.view.inputmethod.InputConnection;
import android.view.inputmethod.InputMethodManager;
import android.widget.Scroller;
import com.umeng.analytics.pro.bh;
import java.util.List;
import org.apache.commons.lang3.StringUtils;
import textwarrior.common.ColorScheme;
import textwarrior.common.ColorSchemeLight;
import textwarrior.common.Document;
import textwarrior.common.DocumentProvider;
import textwarrior.common.Language;
import textwarrior.common.LanguageCpp;
import textwarrior.common.Lexer;
import textwarrior.common.Pair;
import textwarrior.common.RowListener;
import textwarrior.common.TextWarriorException;

/* JADX INFO: loaded from: classes3.dex */
public class FreeScrollingTextField extends View implements Document.TextFieldMetrics {
    protected static int BASE_TEXT_SIZE_PIXELS = 16;
    protected static int DEFAULT_TAB_LENGTH_SPACES = 4;
    protected static float EMPTY_CARET_WIDTH_SCALE = 0.75f;
    private static SparseArray<String> PICKER_SETS = null;
    public static final int SCROLL_DOWN = 1;
    public static final int SCROLL_LEFT = 2;
    protected static long SCROLL_PERIOD = 250;
    public static final int SCROLL_RIGHT = 3;
    public static final int SCROLL_UP = 0;
    protected static float SEL_CARET_HEIGHT_SCALE = 0.5f;
    private int _alphaWidth;
    private boolean _autoCompete;
    protected AutoCompletePanel _autoCompletePanel;
    protected int _autoIndentWidth;
    private Typeface _boldTypeface;
    public Paint _brush;
    private Paint _brushLine;
    public int _caretPosition;
    private int _caretRow;
    private Pair _caretSpan;
    private int _caretX;
    private int _caretY;
    private ClipboardManager _clipboardManager;
    public ClipboardPanel _clipboardPanel;
    protected ColorScheme _colorScheme;
    private Typeface _defTypeface;
    private char _emoji;
    public TextFieldController _fieldController;
    protected DocumentProvider _hDoc;
    private TextFieldInputConnection _inputConnection;
    protected boolean _isAutoIndent;
    protected boolean _isEdited;
    protected boolean _isHighlightRow;
    private boolean _isLayout;
    protected boolean _isLongPressCaps;
    private Typeface _italicTypeface;
    private int _leftOffset;
    protected TouchNavigationMethod _navMethod;
    private RowListener _rowLis;
    private final Runnable _scrollCaretDownTask;
    private final Runnable _scrollCaretLeftTask;
    private final Runnable _scrollCaretRightTask;
    private final Runnable _scrollCaretUpTask;
    private final Scroller _scroller;
    private OnSelectionChangedListener _selModeLis;
    protected int _selectionAnchor;
    protected int _selectionEdge;
    private boolean _showLineNumbers;
    protected boolean _showNonPrinting;
    private int _spaceWidth;
    protected int _tabLength;
    public TextChangeListener _textLis;
    private int _topOffset;
    private int _xExtent;
    private float _zoomFactor;
    public boolean isDark;
    private long mLastScroll;
    public Language.Type nowLang;
    public int themeCode;
    private OnSelectionChangedListener userSelLis;
    public CopyBored vCopyBored;

    public void changeText() {
    }

    @Override // android.view.View
    public boolean isSaveEnabled() {
        return true;
    }

    @Override // android.view.View
    public boolean onCheckIsTextEditor() {
        return true;
    }

    public void showAutoComplateTip(boolean z) {
    }

    public void showFilePathTip() {
    }

    public FreeScrollingTextField(Context context) {
        super(context);
        this.nowLang = Language.Type.TEXT;
        this._isEdited = false;
        this._caretPosition = 0;
        this._caretRow = 0;
        this._selectionAnchor = -1;
        this._selectionEdge = -1;
        this._xExtent = 0;
        this._tabLength = DEFAULT_TAB_LENGTH_SPACES;
        this._colorScheme = new ColorSchemeLight();
        this._isHighlightRow = false;
        this._showNonPrinting = false;
        this._isAutoIndent = true;
        this._autoIndentWidth = 4;
        this._isLongPressCaps = false;
        this._leftOffset = 0;
        this._showLineNumbers = false;
        this._autoCompete = true;
        this._zoomFactor = 1.0f;
        this._defTypeface = Typeface.DEFAULT;
        this._boldTypeface = Typeface.DEFAULT_BOLD;
        this._italicTypeface = Typeface.create(Typeface.DEFAULT, 2);
        this._caretSpan = new Pair(0, 0);
        this.isDark = false;
        this.themeCode = -1;
        this._scrollCaretDownTask = new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.3
            @Override // java.lang.Runnable
            public void run() {
                FreeScrollingTextField.this._fieldController.moveCaretDown();
                if (FreeScrollingTextField.this.caretOnLastRowOfFile()) {
                    return;
                }
                FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                freeScrollingTextField.postDelayed(freeScrollingTextField._scrollCaretDownTask, FreeScrollingTextField.SCROLL_PERIOD);
            }
        };
        this._scrollCaretUpTask = new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.4
            @Override // java.lang.Runnable
            public void run() {
                FreeScrollingTextField.this._fieldController.moveCaretUp();
                if (FreeScrollingTextField.this.caretOnFirstRowOfFile()) {
                    return;
                }
                FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                freeScrollingTextField.postDelayed(freeScrollingTextField._scrollCaretUpTask, FreeScrollingTextField.SCROLL_PERIOD);
            }
        };
        this._scrollCaretLeftTask = new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.5
            @Override // java.lang.Runnable
            public void run() {
                FreeScrollingTextField.this._fieldController.moveCaretLeft(false);
                if (FreeScrollingTextField.this._caretPosition <= 0 || FreeScrollingTextField.this._caretRow != FreeScrollingTextField.this._hDoc.findRowNumber(FreeScrollingTextField.this._caretPosition - 1)) {
                    return;
                }
                FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                freeScrollingTextField.postDelayed(freeScrollingTextField._scrollCaretLeftTask, FreeScrollingTextField.SCROLL_PERIOD);
            }
        };
        this._scrollCaretRightTask = new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.6
            @Override // java.lang.Runnable
            public void run() {
                FreeScrollingTextField.this._fieldController.moveCaretRight(false);
                if (FreeScrollingTextField.this.caretOnEOF() || FreeScrollingTextField.this._caretRow != FreeScrollingTextField.this._hDoc.findRowNumber(FreeScrollingTextField.this._caretPosition + 1)) {
                    return;
                }
                FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                freeScrollingTextField.postDelayed(freeScrollingTextField._scrollCaretRightTask, FreeScrollingTextField.SCROLL_PERIOD);
            }
        };
        this._hDoc = new DocumentProvider(this);
        this._navMethod = new TouchNavigationMethod(this);
        this._scroller = new Scroller(context);
    }

    public FreeScrollingTextField(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.nowLang = Language.Type.TEXT;
        this._isEdited = false;
        this._caretPosition = 0;
        this._caretRow = 0;
        this._selectionAnchor = -1;
        this._selectionEdge = -1;
        this._xExtent = 0;
        this._tabLength = DEFAULT_TAB_LENGTH_SPACES;
        this._colorScheme = new ColorSchemeLight();
        this._isHighlightRow = false;
        this._showNonPrinting = false;
        this._isAutoIndent = true;
        this._autoIndentWidth = 4;
        this._isLongPressCaps = false;
        this._leftOffset = 0;
        this._showLineNumbers = false;
        this._autoCompete = true;
        this._zoomFactor = 1.0f;
        this._defTypeface = Typeface.DEFAULT;
        this._boldTypeface = Typeface.DEFAULT_BOLD;
        this._italicTypeface = Typeface.create(Typeface.DEFAULT, 2);
        this._caretSpan = new Pair(0, 0);
        this.isDark = false;
        this.themeCode = -1;
        this._scrollCaretDownTask = new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.3
            @Override // java.lang.Runnable
            public void run() {
                FreeScrollingTextField.this._fieldController.moveCaretDown();
                if (FreeScrollingTextField.this.caretOnLastRowOfFile()) {
                    return;
                }
                FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                freeScrollingTextField.postDelayed(freeScrollingTextField._scrollCaretDownTask, FreeScrollingTextField.SCROLL_PERIOD);
            }
        };
        this._scrollCaretUpTask = new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.4
            @Override // java.lang.Runnable
            public void run() {
                FreeScrollingTextField.this._fieldController.moveCaretUp();
                if (FreeScrollingTextField.this.caretOnFirstRowOfFile()) {
                    return;
                }
                FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                freeScrollingTextField.postDelayed(freeScrollingTextField._scrollCaretUpTask, FreeScrollingTextField.SCROLL_PERIOD);
            }
        };
        this._scrollCaretLeftTask = new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.5
            @Override // java.lang.Runnable
            public void run() {
                FreeScrollingTextField.this._fieldController.moveCaretLeft(false);
                if (FreeScrollingTextField.this._caretPosition <= 0 || FreeScrollingTextField.this._caretRow != FreeScrollingTextField.this._hDoc.findRowNumber(FreeScrollingTextField.this._caretPosition - 1)) {
                    return;
                }
                FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                freeScrollingTextField.postDelayed(freeScrollingTextField._scrollCaretLeftTask, FreeScrollingTextField.SCROLL_PERIOD);
            }
        };
        this._scrollCaretRightTask = new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.6
            @Override // java.lang.Runnable
            public void run() {
                FreeScrollingTextField.this._fieldController.moveCaretRight(false);
                if (FreeScrollingTextField.this.caretOnEOF() || FreeScrollingTextField.this._caretRow != FreeScrollingTextField.this._hDoc.findRowNumber(FreeScrollingTextField.this._caretPosition + 1)) {
                    return;
                }
                FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                freeScrollingTextField.postDelayed(freeScrollingTextField._scrollCaretRightTask, FreeScrollingTextField.SCROLL_PERIOD);
            }
        };
        this._hDoc = new DocumentProvider(this);
        this._navMethod = new TouchNavigationMethod(this);
        this._scroller = new Scroller(context);
    }

    public FreeScrollingTextField(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.nowLang = Language.Type.TEXT;
        this._isEdited = false;
        this._caretPosition = 0;
        this._caretRow = 0;
        this._selectionAnchor = -1;
        this._selectionEdge = -1;
        this._xExtent = 0;
        this._tabLength = DEFAULT_TAB_LENGTH_SPACES;
        this._colorScheme = new ColorSchemeLight();
        this._isHighlightRow = false;
        this._showNonPrinting = false;
        this._isAutoIndent = true;
        this._autoIndentWidth = 4;
        this._isLongPressCaps = false;
        this._leftOffset = 0;
        this._showLineNumbers = false;
        this._autoCompete = true;
        this._zoomFactor = 1.0f;
        this._defTypeface = Typeface.DEFAULT;
        this._boldTypeface = Typeface.DEFAULT_BOLD;
        this._italicTypeface = Typeface.create(Typeface.DEFAULT, 2);
        this._caretSpan = new Pair(0, 0);
        this.isDark = false;
        this.themeCode = -1;
        this._scrollCaretDownTask = new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.3
            @Override // java.lang.Runnable
            public void run() {
                FreeScrollingTextField.this._fieldController.moveCaretDown();
                if (FreeScrollingTextField.this.caretOnLastRowOfFile()) {
                    return;
                }
                FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                freeScrollingTextField.postDelayed(freeScrollingTextField._scrollCaretDownTask, FreeScrollingTextField.SCROLL_PERIOD);
            }
        };
        this._scrollCaretUpTask = new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.4
            @Override // java.lang.Runnable
            public void run() {
                FreeScrollingTextField.this._fieldController.moveCaretUp();
                if (FreeScrollingTextField.this.caretOnFirstRowOfFile()) {
                    return;
                }
                FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                freeScrollingTextField.postDelayed(freeScrollingTextField._scrollCaretUpTask, FreeScrollingTextField.SCROLL_PERIOD);
            }
        };
        this._scrollCaretLeftTask = new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.5
            @Override // java.lang.Runnable
            public void run() {
                FreeScrollingTextField.this._fieldController.moveCaretLeft(false);
                if (FreeScrollingTextField.this._caretPosition <= 0 || FreeScrollingTextField.this._caretRow != FreeScrollingTextField.this._hDoc.findRowNumber(FreeScrollingTextField.this._caretPosition - 1)) {
                    return;
                }
                FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                freeScrollingTextField.postDelayed(freeScrollingTextField._scrollCaretLeftTask, FreeScrollingTextField.SCROLL_PERIOD);
            }
        };
        this._scrollCaretRightTask = new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.6
            @Override // java.lang.Runnable
            public void run() {
                FreeScrollingTextField.this._fieldController.moveCaretRight(false);
                if (FreeScrollingTextField.this.caretOnEOF() || FreeScrollingTextField.this._caretRow != FreeScrollingTextField.this._hDoc.findRowNumber(FreeScrollingTextField.this._caretPosition + 1)) {
                    return;
                }
                FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                freeScrollingTextField.postDelayed(freeScrollingTextField._scrollCaretRightTask, FreeScrollingTextField.SCROLL_PERIOD);
            }
        };
        this._hDoc = new DocumentProvider(this);
        this._navMethod = new TouchNavigationMethod(this);
        this._scroller = new Scroller(context);
    }

    public int getTopOffset() {
        return this._topOffset;
    }

    public void setAutoIndentWidth(int i) {
        this._autoIndentWidth = i;
    }

    public int getAutoIndentWidth() {
        return this._autoIndentWidth;
    }

    public int getCaretY() {
        return this._caretY;
    }

    public int getCaretX() {
        return this._caretX;
    }

    public void setShowLineNumbers(boolean z) {
        this._showLineNumbers = z;
    }

    public boolean isShowLineNumbers() {
        return this._showLineNumbers;
    }

    public boolean isAutoCompete() {
        return this._autoCompete;
    }

    public void setAutoCompete(boolean z) {
        this._autoCompete = z;
    }

    public int getLeftOffset() {
        return this._leftOffset;
    }

    public float getTextSize() {
        return this._brush.getTextSize();
    }

    public void replaceText(int i, int i2, String str) {
        this._hDoc.beginBatchEdit();
        this._fieldController.replaceText(i, i2, str);
        this._fieldController.stopTextComposing();
        this._hDoc.endBatchEdit();
    }

    public void format() {
        selectText(false);
        this._hDoc.beginBatchEdit();
        DocumentProvider documentProvider = this._hDoc;
        documentProvider.deleteAt(0, documentProvider.docLength() - 1, System.nanoTime());
        this._hDoc.insertBefore("".toString().toCharArray(), 0, System.nanoTime());
        this._hDoc.endBatchEdit();
        respan();
        invalidate();
    }

    public int getLength() {
        return this._hDoc.docLength();
    }

    public void initView() {
        this._fieldController = new TextFieldController();
        this._clipboardManager = (ClipboardManager) getContext().getSystemService("clipboard");
        Paint paint = new Paint();
        this._brush = paint;
        paint.setAntiAlias(true);
        this._brush.setTextSize(BASE_TEXT_SIZE_PIXELS);
        Paint paint2 = new Paint();
        this._brushLine = paint2;
        paint2.setAntiAlias(true);
        this._brushLine.setTextSize(BASE_TEXT_SIZE_PIXELS);
        setLongClickable(true);
        setFocusableInTouchMode(true);
        setHapticFeedbackEnabled(true);
        this._rowLis = new RowListener() { // from class: textwarrior.android.FreeScrollingTextField.1
            @Override // textwarrior.common.RowListener
            public void onRowChange(int i) {
            }
        };
        this._selModeLis = new OnSelectionChangedListener() { // from class: textwarrior.android.FreeScrollingTextField$$ExternalSyntheticLambda0
            @Override // textwarrior.android.OnSelectionChangedListener
            public final void onSelectionChanged(boolean z, int i, int i2) {
                this.f$0.lambda$initView$0(z, i, i2);
            }
        };
        this._textLis = new TextChangeListener() { // from class: textwarrior.android.FreeScrollingTextField.2
            @Override // textwarrior.android.TextChangeListener
            public void onNewLine(String str, int i, int i2) {
                FreeScrollingTextField.this._caretSpan.setFirst(FreeScrollingTextField.this._caretSpan.getFirst() + 1);
                FreeScrollingTextField.this.changeText();
                FreeScrollingTextField.this._autoCompletePanel.dismiss();
            }

            @Override // textwarrior.android.TextChangeListener
            public void onDel(CharSequence charSequence, int i, int i2) {
                if (i2 <= FreeScrollingTextField.this._caretSpan.getFirst()) {
                    FreeScrollingTextField.this._caretSpan.setFirst(FreeScrollingTextField.this._caretSpan.getFirst() - 1);
                }
                FreeScrollingTextField.this.changeText();
                FreeScrollingTextField.this._autoCompletePanel.dismiss();
            }

            /* JADX WARN: Code duplicated, block: B:24:0x005a  */
            /* JADX WARN: Code duplicated, block: B:25:0x006a  */
            @Override // textwarrior.android.TextChangeListener
            public void onAdd(CharSequence charSequence, int i, int i2) {
                int i3;
                int i4;
                FreeScrollingTextField.this._caretSpan.setFirst(FreeScrollingTextField.this._caretSpan.getFirst() + i2);
                if (charSequence.length() != 0 && FreeScrollingTextField.this._autoCompete) {
                    int i5 = i;
                    while (true) {
                        if (i5 >= 0) {
                            i3 = i5 - 1;
                            char cCharAt = FreeScrollingTextField.this._hDoc.charAt(i3);
                            if ((!Character.isLetterOrDigit(cCharAt) && cCharAt != '_' && cCharAt != '.' && cCharAt != '-') || cCharAt == '<') {
                                if (cCharAt != '<') {
                                }
                                charSequence.charAt(0);
                                FreeScrollingTextField.this.changeText();
                                i4 = i - i5;
                                if (i4 > 0) {
                                    FreeScrollingTextField.this._autoCompletePanel.update(FreeScrollingTextField.this._hDoc.subSequence(i5, i4), i3);
                                    return;
                                } else {
                                    FreeScrollingTextField.this._autoCompletePanel.dismiss();
                                    return;
                                }
                            }
                            i5--;
                        }
                        i3 = -100;
                        charSequence.charAt(0);
                        FreeScrollingTextField.this.changeText();
                        i4 = i - i5;
                        if (i4 > 0) {
                            FreeScrollingTextField.this._autoCompletePanel.update(FreeScrollingTextField.this._hDoc.subSequence(i5, i4), i3);
                            return;
                        } else {
                            FreeScrollingTextField.this._autoCompletePanel.dismiss();
                            return;
                        }
                    }
                }
            }
        };
        resetView();
        this._clipboardPanel = new ClipboardPanel(this);
        AutoCompletePanel autoCompletePanel = new AutoCompletePanel(this);
        this._autoCompletePanel = autoCompletePanel;
        autoCompletePanel.setLanguage(LanguageCpp.getInstance());
        invalidate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$initView$0(boolean z, int i, int i2) {
        this.userSelLis.onSelectionChanged(z, i, i2);
        if (z) {
            this._clipboardPanel.show();
        } else {
            this._clipboardPanel.hide();
        }
    }

    private void resetView() {
        this._caretPosition = 0;
        this._caretRow = 0;
        this._xExtent = 0;
        this._fieldController.setSelectText(false);
        this._fieldController.stopTextComposing();
        this._hDoc.clearSpans();
        if (getContentWidth() > 0 || !this._hDoc.isWordWrap()) {
            this._hDoc.analyzeWordWrap();
        }
        this._rowLis.onRowChange(0);
        scrollTo(0, 0);
    }

    public void setDocumentProvider(DocumentProvider documentProvider) {
        this._hDoc = documentProvider;
        resetView();
        this._fieldController.cancelSpanning();
        this._fieldController.determineSpans();
        invalidate();
    }

    public DocumentProvider createDocumentProvider() {
        return new DocumentProvider(this._hDoc);
    }

    public void setRowListener(RowListener rowListener) {
        this._rowLis = rowListener;
    }

    public void setOnSelectionChangedListener(OnSelectionChangedListener onSelectionChangedListener) {
        this.userSelLis = onSelectionChangedListener;
    }

    public void setNavigationMethod(TouchNavigationMethod touchNavigationMethod) {
        this._navMethod = touchNavigationMethod;
    }

    public void setChirality(boolean z) {
        this._navMethod.onChiralityChanged(z);
    }

    public void setEdited(boolean z) {
        this._isEdited = z;
    }

    public boolean isEdited() {
        return this._isEdited;
    }

    @Override // android.view.View
    public InputConnection onCreateInputConnection(EditorInfo editorInfo) {
        editorInfo.inputType = 131073;
        editorInfo.imeOptions = 1342177286;
        TextFieldInputConnection textFieldInputConnection = this._inputConnection;
        if (textFieldInputConnection == null) {
            this._inputConnection = new TextFieldInputConnection(this);
        } else {
            textFieldInputConnection.resetComposingState();
        }
        return this._inputConnection;
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(useAllDimensions(i), useAllDimensions(i2));
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        if (z) {
            Rect rect = new Rect();
            getWindowVisibleDisplayFrame(rect);
            this._topOffset = (rect.top + rect.height()) - getHeight();
            if (!this._isLayout) {
                respan();
            }
            this._isLayout = i3 > 0;
            invalidate();
            this._autoCompletePanel.setWidth(getWidth() / 2);
        }
        super.onLayout(z, i, i2, i3, i4);
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        if (this._hDoc.isWordWrap() && i3 != i) {
            this._hDoc.analyzeWordWrap();
        }
        this._fieldController.updateCaretRow();
        if (i2 < i4) {
            makeCharVisible(this._caretPosition);
        }
    }

    private int useAllDimensions(int i) {
        int mode = View.MeasureSpec.getMode(i);
        int size = View.MeasureSpec.getSize(i);
        if (mode == 1073741824 || mode == Integer.MIN_VALUE) {
            return size;
        }
        TextWarriorException.fail("MeasureSpec cannot be UNSPECIFIED. Setting dimensions to max.");
        return Integer.MAX_VALUE;
    }

    protected int getNumVisibleRows() {
        return (int) Math.ceil(((double) getContentHeight()) / ((double) rowHeight()));
    }

    protected int rowHeight() {
        Paint.FontMetricsInt fontMetricsInt = this._brush.getFontMetricsInt();
        return fontMetricsInt.descent - fontMetricsInt.ascent;
    }

    protected int getContentHeight() {
        return (getHeight() - getPaddingTop()) - getPaddingBottom();
    }

    protected int getContentWidth() {
        return (getWidth() - getPaddingLeft()) - getPaddingRight();
    }

    public boolean hasLayout() {
        return getWidth() == 0;
    }

    private int getBeginPaintRow(Canvas canvas) {
        return canvas.getClipBounds().top / rowHeight();
    }

    private int getEndPaintRow(Canvas canvas) {
        return (canvas.getClipBounds().bottom - 1) / rowHeight();
    }

    public int getPaintBaseline(int i) {
        return ((i + 1) * rowHeight()) - this._brush.getFontMetricsInt().descent;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        canvas.save();
        canvas.clipRect(getScrollX() + getPaddingLeft(), getScrollY() + getPaddingTop(), (getScrollX() + getWidth()) - getPaddingRight(), (getScrollY() + getHeight()) - getPaddingBottom());
        canvas.translate(getPaddingLeft(), getPaddingTop());
        realDraw(canvas);
        canvas.restore();
        this._navMethod.onTextDrawComplete(canvas);
    }

    private void realDraw(Canvas canvas) {
        int i;
        Pair pair;
        int i2;
        Typeface typeface;
        Typeface typeface2;
        int iDrawChar;
        Typeface typeface3;
        int beginPaintRow = getBeginPaintRow(canvas);
        int lineOffset = this._hDoc.getLineOffset(beginPaintRow);
        if (lineOffset < 0) {
            return;
        }
        int beginPaintRow2 = getBeginPaintRow(canvas);
        int iFindLineNumber = isWordWrap() ? this._hDoc.findLineNumber(lineOffset) + 1 : beginPaintRow2 + 1;
        if (this._showLineNumbers) {
            this._leftOffset = (int) this._brushLine.measureText(StringUtils.SPACE + this._hDoc.getRowCount());
        } else {
            this._leftOffset = 0;
        }
        List<Pair> spans = this._hDoc.getSpans();
        TextWarriorException.assertVerbose(!spans.isEmpty(), "No spans to paint in TextWarrior.paint()");
        if (spans.isEmpty()) {
            spans.add(new Pair(0, 0));
        }
        Pair pair2 = spans.get(0);
        int i3 = 1;
        while (true) {
            if (i3 < spans.size()) {
                pair = spans.get(i3);
                i = i3 + 1;
            } else {
                i = i3;
                pair = null;
            }
            if (pair == null || pair.getFirst() > lineOffset) {
                break;
            }
            pair2 = pair;
            i3 = i;
        }
        int second = pair2.getSecond();
        int second2 = pair2.getSecond();
        if (second2 == 1) {
            this._brush.setTypeface(this._boldTypeface);
        } else if (second2 == 30) {
            this._brush.setTypeface(this._italicTypeface);
        } else {
            this._brush.setTypeface(this._defTypeface);
        }
        this._brush.setColor(this._colorScheme.getTokenColor(pair2.getSecond()));
        int endPaintRow = getEndPaintRow(canvas);
        int paintBaseline = getPaintBaseline(beginPaintRow);
        getPaintBaseline(getEndPaintRow(canvas));
        spans.size();
        canvas.drawColor(this._colorScheme.getColor(ColorScheme.Colorable.BACKGROUND));
        int rowCount = this._hDoc.getRowCount();
        if (this._showLineNumbers) {
            this._brushLine.setColor(this._colorScheme.getColor(ColorScheme.Colorable.NON_PRINTING_GLYPH));
            this._brushLine.setStrokeWidth(3.0f);
            this._brushLine.setFakeBoldText(true);
            i2 = endPaintRow;
            canvas.drawLine(this._leftOffset - (this._spaceWidth / 2), getScrollY(), this._leftOffset - (this._spaceWidth / 2), getScrollY() + getHeight(), this._brushLine);
        } else {
            i2 = endPaintRow;
        }
        this._hDoc.seekChar(lineOffset);
        if (second == 1) {
            typeface = this._boldTypeface;
        } else if (second == 30) {
            typeface = this._italicTypeface;
        } else {
            typeface = this._defTypeface;
        }
        this._brush.setTypeface(typeface);
        int i4 = second;
        int iRowHeight = paintBaseline;
        int i5 = beginPaintRow2;
        int i6 = 0;
        while (i5 <= i2) {
            int rowSize = this._hDoc.getRowSize(i5);
            int i7 = rowCount;
            if (i5 >= i7) {
                break;
            }
            if (this._showLineNumbers && iFindLineNumber != i6) {
                drawLineNum(canvas, String.valueOf(iFindLineNumber), 0, iRowHeight);
                i6 = iFindLineNumber;
            }
            int i8 = this._leftOffset;
            int i9 = i6;
            Pair pair3 = pair;
            int i10 = i;
            int i11 = lineOffset;
            int i12 = i4;
            int i13 = 0;
            while (i13 < rowSize) {
                if (reachedNextSpan(i11, pair3)) {
                    int second3 = pair3.getSecond();
                    if (i12 != second3) {
                        if (second3 == 1) {
                            typeface3 = this._boldTypeface;
                        } else if (second3 == 30) {
                            typeface3 = this._italicTypeface;
                        } else {
                            typeface3 = this._defTypeface;
                        }
                        if (typeface != typeface3) {
                            this._brush.setTypeface(typeface3);
                            typeface = typeface3;
                        }
                        this._brush.setColor(this._colorScheme.getTokenColor(second3));
                        typeface = typeface;
                    }
                    if (i10 < spans.size()) {
                        typeface2 = typeface;
                        pair3 = spans.get(i10);
                        i10++;
                        i12 = second3;
                    } else {
                        typeface2 = typeface;
                        i12 = second3;
                        pair3 = null;
                    }
                } else {
                    typeface2 = typeface;
                }
                if (i11 == this._caretPosition) {
                    drawCaret(canvas, i8, iRowHeight);
                }
                char cCharAt = this._hDoc.charAt(i11);
                int i14 = i10;
                if (this._fieldController.inSelectionRange(i11)) {
                    iDrawChar = drawSelectedText(canvas, cCharAt, i8, iRowHeight);
                } else {
                    iDrawChar = drawChar(canvas, cCharAt, i8, iRowHeight);
                }
                i8 += iDrawChar;
                i11++;
                i13++;
                typeface = typeface2;
                i10 = i14;
            }
            if (this._hDoc.charAt(i11 - 1) == '\n') {
                iFindLineNumber++;
            }
            iRowHeight += rowHeight();
            if (i8 > this._xExtent) {
                this._xExtent = i8;
            }
            i5++;
            i4 = i12;
            rowCount = i7;
            lineOffset = i11;
            pair = pair3;
            i = i10;
            i6 = i9;
        }
        doOptionHighlightRow(canvas);
    }

    private void doOptionHighlightRow(Canvas canvas) {
        if (this._isHighlightRow) {
            getPaintBaseline(this._caretRow);
            int color = this._brush.getColor();
            this._brush.setColor(this._colorScheme.getColor(ColorScheme.Colorable.LINE_HIGHLIGHT));
            drawTextBackground(canvas, 0, this._caretY, Math.max(this._xExtent, getContentWidth()));
            this._brush.setColor(-2013265920);
            this._brush.setColor(color);
        }
    }

    private int drawChar(Canvas canvas, char c, int i, int i2) {
        int color = this._brush.getColor();
        int advance = getAdvance(c, i);
        if (i > getScrollX() || i < getScrollX() + getContentWidth()) {
            switch (c) {
                case '\t':
                    if (this._showNonPrinting) {
                        this._brush.setColor(this._colorScheme.getColor(ColorScheme.Colorable.NON_PRINTING_GLYPH));
                        canvas.drawText(Language.GLYPH_TAB, 0, 1, i, i2, this._brush);
                        this._brush.setColor(color);
                    }
                    break;
                case '\n':
                case 65535:
                    if (this._showNonPrinting) {
                        this._brush.setColor(this._colorScheme.getColor(ColorScheme.Colorable.NON_PRINTING_GLYPH));
                        canvas.drawText(Language.GLYPH_NEWLINE, 0, 1, i, i2, this._brush);
                        this._brush.setColor(color);
                    }
                    break;
                case ' ':
                    if (this._showNonPrinting) {
                        this._brush.setColor(this._colorScheme.getColor(ColorScheme.Colorable.NON_PRINTING_GLYPH));
                        canvas.drawText(Language.GLYPH_SPACE, 0, 1, i, i2, this._brush);
                        this._brush.setColor(color);
                    } else {
                        canvas.drawText(StringUtils.SPACE, 0, 1, i, i2, this._brush);
                    }
                    break;
                case 55356:
                case 55357:
                    this._emoji = c;
                    break;
                default:
                    char c2 = this._emoji;
                    if (c2 != 0) {
                        canvas.drawText(new char[]{c2, c}, 0, 2, i, i2, this._brush);
                        this._emoji = (char) 0;
                    } else {
                        canvas.drawText(new char[]{c}, 0, 1, i, i2, this._brush);
                    }
                    break;
            }
        }
        return advance;
    }

    private void drawTextBackground(Canvas canvas, int i, int i2, int i3) {
        Paint.FontMetricsInt fontMetricsInt = this._brush.getFontMetricsInt();
        canvas.drawRect(i, fontMetricsInt.ascent + i2, i + i3, i2 + fontMetricsInt.descent, this._brush);
    }

    private int drawSelectedText(Canvas canvas, char c, int i, int i2) {
        int color = this._brush.getColor();
        int advance = getAdvance(c);
        this._brush.setColor(this._colorScheme.getColor(ColorScheme.Colorable.SELECTION_BACKGROUND));
        drawTextBackground(canvas, i, i2, advance);
        this._brush.setColor(this._colorScheme.getColor(ColorScheme.Colorable.SELECTION_FOREGROUND));
        drawChar(canvas, c, i, i2);
        this._brush.setColor(color);
        return advance;
    }

    private void drawCaret(Canvas canvas, int i, int i2) {
        int color = this._brush.getColor();
        this._caretX = i;
        this._caretY = i2;
        this._brush.setColor(this._colorScheme.getColor(ColorScheme.Colorable.CARET_DISABLED));
        drawTextBackground(canvas, i - 1, i2, getWidth() > 720 ? 4 : 3);
        this._brush.setColor(color);
    }

    private int drawLineNum(Canvas canvas, String str, int i, int i2) {
        canvas.drawText(str, i, i2, this._brushLine);
        return 0;
    }

    @Override // textwarrior.common.Document.TextFieldMetrics
    public final int getRowWidth() {
        return getContentWidth() - this._leftOffset;
    }

    @Override // textwarrior.common.Document.TextFieldMetrics
    public int getAdvance(char c) {
        float fMeasureText;
        switch (c) {
            case '\t':
                return getTabAdvance();
            case '\n':
            case 65535:
                return getEOLAdvance();
            case ' ':
                return getSpaceAdvance();
            case 55356:
            case 55357:
                return 0;
            default:
                char c2 = this._emoji;
                if (c2 != 0) {
                    fMeasureText = this._brush.measureText(new char[]{c2, c}, 0, 2);
                } else {
                    fMeasureText = this._brush.measureText(new char[]{c}, 0, 1);
                }
                return (int) fMeasureText;
        }
    }

    public int getAdvance(char c, int i) {
        float fMeasureText;
        switch (c) {
            case '\t':
                return getTabAdvance(i);
            case '\n':
            case 65535:
                return getEOLAdvance();
            case ' ':
                return getSpaceAdvance();
            case 55356:
            case 55357:
                return 0;
            default:
                char c2 = this._emoji;
                if (c2 != 0) {
                    fMeasureText = this._brush.measureText(new char[]{c2, c}, 0, 2);
                } else {
                    fMeasureText = this._brush.measureText(new char[]{c}, 0, 1);
                }
                return (int) fMeasureText;
        }
    }

    public int getCharAdvance(char c) {
        return (int) this._brush.measureText(new char[]{c}, 0, 1);
    }

    protected int getSpaceAdvance() {
        if (this._showNonPrinting) {
            return (int) this._brush.measureText(Language.GLYPH_SPACE, 0, 1);
        }
        return this._spaceWidth;
    }

    protected int getEOLAdvance() {
        float fMeasureText;
        if (this._showNonPrinting) {
            fMeasureText = this._brush.measureText(Language.GLYPH_NEWLINE, 0, 1);
        } else {
            fMeasureText = EMPTY_CARET_WIDTH_SCALE * this._brush.measureText(StringUtils.SPACE, 0, 1);
        }
        return (int) fMeasureText;
    }

    protected int getTabAdvance() {
        int i;
        int iMeasureText;
        if (this._showNonPrinting) {
            i = this._tabLength;
            iMeasureText = (int) this._brush.measureText(Language.GLYPH_SPACE, 0, 1);
        } else {
            i = this._tabLength;
            iMeasureText = this._spaceWidth;
        }
        return i * iMeasureText;
    }

    protected int getTabAdvance(int i) {
        int i2;
        int iMeasureText;
        if (this._showNonPrinting) {
            i2 = this._tabLength;
            iMeasureText = (int) this._brush.measureText(Language.GLYPH_SPACE, 0, 1);
        } else {
            try {
                int i3 = i - this._leftOffset;
                int i4 = this._spaceWidth;
                int i5 = this._tabLength;
                return (i5 - ((i3 / i4) % i5)) * i4;
            } catch (ArithmeticException unused) {
                i2 = this._tabLength;
                iMeasureText = this._spaceWidth;
            }
        }
        return i2 * iMeasureText;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void invalidateRows(int i, int i2) {
        TextWarriorException.assertVerbose(i <= i2 && i >= 0, "Invalid startRow and/or endRow");
        Rect caretBloat = this._navMethod.getCaretBloat();
        super.invalidate(0, Math.max(0, ((i * rowHeight()) + getPaddingTop()) - Math.max(caretBloat.top, this._brush.getFontMetricsInt().descent)), getScrollX() + getWidth(), (i2 * rowHeight()) + getPaddingTop() + caretBloat.bottom);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void invalidateFromRow(int i) {
        TextWarriorException.assertVerbose(i >= 0, "Invalid startRow");
        super.invalidate(0, Math.max(0, ((i * rowHeight()) + getPaddingTop()) - Math.max(this._navMethod.getCaretBloat().top, this._brush.getFontMetricsInt().descent)), getScrollX() + getWidth(), getScrollY() + getHeight());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void invalidateCaretRow() {
        int i = this._caretRow;
        invalidateRows(i, i + 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void invalidateSelectionRows() {
        invalidateRows(this._hDoc.findRowNumber(this._selectionAnchor), this._hDoc.findRowNumber(this._selectionEdge) + 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean makeCharVisible(int i) {
        TextWarriorException.assertVerbose(i >= 0 && i < this._hDoc.docLength(), "Invalid charOffset given");
        int iMakeCharRowVisible = makeCharRowVisible(i);
        int iMakeCharColumnVisible = makeCharColumnVisible(i);
        if (iMakeCharRowVisible == 0 && iMakeCharColumnVisible == 0) {
            return false;
        }
        if (i != 0) {
            scrollBy(iMakeCharColumnVisible, iMakeCharRowVisible);
        }
        return true;
    }

    private int makeCharRowVisible(int i) {
        int iFindRowNumber = this._hDoc.findRowNumber(i) * rowHeight();
        int iRowHeight = rowHeight() + iFindRowNumber;
        if (iFindRowNumber < getScrollY()) {
            return iFindRowNumber - getScrollY();
        }
        if (iRowHeight > getScrollY() + getContentHeight()) {
            return (iRowHeight - getScrollY()) - getContentHeight();
        }
        return 0;
    }

    private int makeCharColumnVisible(int i) {
        Pair charExtent = getCharExtent(i);
        int first = charExtent.getFirst();
        int second = charExtent.getSecond();
        return first < getScrollX() + this._alphaWidth ? (first - getScrollX()) - this._alphaWidth : second > getScrollX() + getContentWidth() ? (second - getScrollX()) - getContentWidth() : 0;
    }

    protected Pair getCharExtent(int i) {
        int tabAdvance;
        int iMeasureText;
        int iFindRowNumber = this._hDoc.findRowNumber(i);
        int rowOffset = this._hDoc.getRowOffset(iFindRowNumber);
        int i2 = this._leftOffset;
        String row = this._hDoc.getRow(iFindRowNumber);
        int length = row.length();
        int i3 = i2;
        int i4 = 0;
        boolean z = false;
        while (rowOffset + i4 <= i && i4 < length) {
            char cCharAt = row.charAt(i4);
            switch (cCharAt) {
                case '\t':
                    tabAdvance = getTabAdvance(i3);
                    break;
                case '\n':
                case 65535:
                    tabAdvance = getEOLAdvance();
                    break;
                case ' ':
                    tabAdvance = getSpaceAdvance();
                    break;
                case 55356:
                case 55357:
                    iMeasureText = ((int) this._brush.measureText(new char[]{cCharAt, row.charAt(i4 + 1)}, 0, 2)) + i3;
                    z = true;
                    continue;
                    i4++;
                    int i5 = i3;
                    i3 = iMeasureText;
                    i2 = i5;
                    break;
                default:
                    if (!z) {
                        tabAdvance = getCharAdvance(cCharAt);
                    } else {
                        z = false;
                        iMeasureText = i3;
                    }
                    i4++;
                    int i6 = i3;
                    i3 = iMeasureText;
                    i2 = i6;
                    break;
            }
            iMeasureText = tabAdvance + i3;
            i4++;
            int i7 = i3;
            i3 = iMeasureText;
            i2 = i7;
        }
        return new Pair(i2, i3);
    }

    Rect getBoundingBox(int i) {
        if (i < 0 || i >= this._hDoc.docLength()) {
            return new Rect(-1, -1, -1, -1);
        }
        int iFindRowNumber = this._hDoc.findRowNumber(i) * rowHeight();
        int iRowHeight = rowHeight() + iFindRowNumber;
        Pair charExtent = getCharExtent(i);
        return new Rect(charExtent.getFirst(), iFindRowNumber, charExtent.getSecond(), iRowHeight);
    }

    public ColorScheme getColorScheme() {
        return this._colorScheme;
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0077  */
    /* JADX WARN: Code duplicated, block: B:31:0x0079  */
    int coordToCharIndex(int i, int i2) {
        int tabAdvance;
        int iRowHeight = i2 / rowHeight();
        if (iRowHeight > this._hDoc.getRowCount()) {
            return this._hDoc.docLength() - 1;
        }
        int rowOffset = this._hDoc.getRowOffset(iRowHeight);
        if (rowOffset < 0) {
            return -1;
        }
        if (i < 0) {
            return rowOffset;
        }
        String row = this._hDoc.getRow(iRowHeight);
        int iMeasureText = this._leftOffset;
        int length = row.length();
        int i3 = 0;
        boolean z = false;
        while (i3 < length) {
            char cCharAt = row.charAt(i3);
            switch (cCharAt) {
                case '\t':
                    tabAdvance = getTabAdvance(iMeasureText);
                    iMeasureText += tabAdvance;
                    break;
                case '\n':
                case 65535:
                    tabAdvance = getEOLAdvance();
                    iMeasureText += tabAdvance;
                    break;
                case ' ':
                    tabAdvance = getSpaceAdvance();
                    iMeasureText += tabAdvance;
                    break;
                case 55356:
                case 55357:
                    iMeasureText += (int) this._brush.measureText(new char[]{cCharAt, row.charAt(i3 + 1)}, 0, 2);
                    z = true;
                    break;
                default:
                    if (!z) {
                        tabAdvance = getCharAdvance(cCharAt);
                        iMeasureText += tabAdvance;
                    } else {
                        z = false;
                    }
                    break;
            }
            if (iMeasureText >= i) {
                return i3 < row.length() ? rowOffset + i3 : (rowOffset + i3) - 1;
            }
            i3++;
        }
        if (i3 < row.length()) {
        }
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0065  */
    int coordToCharIndexStrict(int i, int i2) {
        int tabAdvance;
        int iRowHeight = i2 / rowHeight();
        int rowOffset = this._hDoc.getRowOffset(iRowHeight);
        if (rowOffset >= 0 && i >= 0) {
            String row = this._hDoc.getRow(iRowHeight);
            int length = row.length();
            int iMeasureText = 0;
            boolean z = false;
            for (int i3 = 0; i3 < length; i3++) {
                char cCharAt = row.charAt(i3);
                switch (cCharAt) {
                    case '\t':
                        tabAdvance = getTabAdvance(iMeasureText);
                        iMeasureText += tabAdvance;
                        break;
                    case '\n':
                    case 65535:
                        tabAdvance = getEOLAdvance();
                        iMeasureText += tabAdvance;
                        break;
                    case ' ':
                        tabAdvance = getSpaceAdvance();
                        iMeasureText += tabAdvance;
                        break;
                    case 55356:
                    case 55357:
                        iMeasureText += (int) this._brush.measureText(new char[]{cCharAt, row.charAt(i3 + 1)}, 0, 2);
                        z = true;
                        break;
                    default:
                        if (z) {
                            z = false;
                        } else {
                            tabAdvance = getCharAdvance(cCharAt);
                            iMeasureText += tabAdvance;
                        }
                        break;
                }
                if (iMeasureText >= i) {
                    if (i3 < row.length()) {
                        return rowOffset + i3;
                    }
                }
            }
            if (i3 < row.length()) {
                return rowOffset + i3;
            }
        }
        return -1;
    }

    int getMaxScrollX() {
        if (isWordWrap()) {
            return this._leftOffset;
        }
        return Math.max(0, (this._xExtent - getContentWidth()) + this._navMethod.getCaretBloat().right + this._alphaWidth);
    }

    int getMaxScrollY() {
        return Math.max(0, ((this._hDoc.getRowCount() * rowHeight()) - (getContentHeight() / 2)) + this._navMethod.getCaretBloat().bottom);
    }

    @Override // android.view.View
    protected int computeVerticalScrollOffset() {
        return getScrollY();
    }

    @Override // android.view.View
    protected int computeVerticalScrollRange() {
        return (this._hDoc.getRowCount() * rowHeight()) + getPaddingTop() + getPaddingBottom();
    }

    @Override // android.view.View
    public void computeScroll() {
        if (this._scroller.computeScrollOffset()) {
            scrollTo(this._scroller.getCurrX(), this._scroller.getCurrY());
            postInvalidate();
        }
    }

    public final void smoothScrollBy(int i, int i2) {
        if (getHeight() == 0) {
            return;
        }
        if (AnimationUtils.currentAnimationTimeMillis() - this.mLastScroll > 250) {
            int scrollY = getScrollY();
            this._scroller.startScroll(getScrollX(), scrollY, i, i2);
            postInvalidate();
        } else {
            if (!this._scroller.isFinished()) {
                this._scroller.abortAnimation();
            }
            scrollBy(i, i2);
        }
        this.mLastScroll = AnimationUtils.currentAnimationTimeMillis();
    }

    public final void smoothScrollTo(int i, int i2) {
        smoothScrollBy(i - getScrollX(), i2 - getScrollY());
    }

    void flingScroll(int i, int i2) {
        this._scroller.fling(getScrollX(), getScrollY(), i, i2, 0, getMaxScrollX(), 0, getMaxScrollY());
        postInvalidate();
    }

    public boolean isFlingScrolling() {
        return !this._scroller.isFinished();
    }

    public void stopFlingScrolling() {
        this._scroller.forceFinished(true);
    }

    boolean autoScrollCaret(int i) {
        if (i == 0) {
            removeCallbacks(this._scrollCaretUpTask);
            if (!caretOnFirstRowOfFile()) {
                post(this._scrollCaretUpTask);
                return true;
            }
        } else if (i == 1) {
            removeCallbacks(this._scrollCaretDownTask);
            if (!caretOnLastRowOfFile()) {
                post(this._scrollCaretDownTask);
                return true;
            }
        } else if (i == 2) {
            removeCallbacks(this._scrollCaretLeftTask);
            int i2 = this._caretPosition;
            if (i2 > 0 && this._caretRow == this._hDoc.findRowNumber(i2 - 1)) {
                post(this._scrollCaretLeftTask);
                return true;
            }
        } else if (i == 3) {
            removeCallbacks(this._scrollCaretRightTask);
            if (!caretOnEOF() && this._caretRow == this._hDoc.findRowNumber(this._caretPosition + 1)) {
                post(this._scrollCaretRightTask);
                return true;
            }
        } else {
            TextWarriorException.fail("Invalid scroll direction");
        }
        return false;
    }

    void stopAutoScrollCaret() {
        removeCallbacks(this._scrollCaretDownTask);
        removeCallbacks(this._scrollCaretUpTask);
        removeCallbacks(this._scrollCaretLeftTask);
        removeCallbacks(this._scrollCaretRightTask);
    }

    void stopAutoScrollCaret(int i) {
        if (i == 0) {
            removeCallbacks(this._scrollCaretUpTask);
            return;
        }
        if (i == 1) {
            removeCallbacks(this._scrollCaretDownTask);
            return;
        }
        if (i == 2) {
            removeCallbacks(this._scrollCaretLeftTask);
        } else if (i == 3) {
            removeCallbacks(this._scrollCaretRightTask);
        } else {
            TextWarriorException.fail("Invalid scroll direction");
        }
    }

    public int getCaretRow() {
        return this._caretRow;
    }

    public int getCaretPosition() {
        return this._caretPosition;
    }

    public void moveCaret(int i) {
        this._fieldController.moveCaret(i);
    }

    public void moveCaretLeft() {
        this._fieldController.moveCaretLeft(false);
    }

    public void moveCaretRight() {
        this._fieldController.moveCaretRight(false);
    }

    public void moveCaretDown() {
        this._fieldController.moveCaretDown();
    }

    public void moveCaretUp() {
        this._fieldController.moveCaretUp();
    }

    public void focusCaret() {
        makeCharVisible(this._caretPosition);
    }

    protected int getColumn(int i) {
        int iFindRowNumber = this._hDoc.findRowNumber(i);
        TextWarriorException.assertVerbose(iFindRowNumber >= 0, "Invalid char offset given to getColumn");
        return i - this._hDoc.getRowOffset(iFindRowNumber);
    }

    protected boolean caretOnFirstRowOfFile() {
        return this._caretRow == 0;
    }

    protected boolean caretOnLastRowOfFile() {
        return this._caretRow == this._hDoc.getRowCount() - 1;
    }

    protected boolean caretOnEOF() {
        return this._caretPosition == this._hDoc.docLength() - 1;
    }

    public final boolean isSelectText() {
        return this._fieldController.isSelectText();
    }

    public final boolean isSelectText2() {
        return this._fieldController.isSelectText2();
    }

    public void selectText(boolean z) {
        if (this._fieldController.isSelectText() && !z) {
            invalidateSelectionRows();
            this._fieldController.setSelectText(false);
        } else {
            if (this._fieldController.isSelectText() || !z) {
                return;
            }
            invalidateCaretRow();
            this._fieldController.setSelectText(true);
        }
    }

    public void selectAll() {
        this._fieldController.setSelectionRange(0, this._hDoc.docLength() - 1, false, true);
    }

    public void setSelection(int i, int i2) {
        this._fieldController.setSelectionRange(i, i2, true, false);
    }

    public void setSelectionRange(int i, int i2) {
        this._fieldController.setSelectionRange(i, i2, true, true);
    }

    public boolean inSelectionRange(int i) {
        return this._fieldController.inSelectionRange(i);
    }

    public int getSelectionStart() {
        int i = this._selectionAnchor;
        return i < 0 ? this._caretPosition : i;
    }

    public int getSelectionEnd() {
        int i = this._selectionEdge;
        return i < 0 ? this._caretPosition : i;
    }

    public void focusSelectionStart() {
        this._fieldController.focusSelection(true);
    }

    public void focusSelectionEnd() {
        this._fieldController.focusSelection(false);
    }

    public void cut() {
        if (this._selectionAnchor != this._selectionEdge) {
            this._fieldController.cut(this._clipboardManager);
        }
    }

    public void copy() {
        if (this._selectionAnchor != this._selectionEdge) {
            this._fieldController.copy(this._clipboardManager);
        }
        selectText(false);
    }

    public void paste() {
        CharSequence text = this._clipboardManager.getText();
        if (text != null) {
            this._fieldController.paste(text.toString());
        }
    }

    public void cut(ClipboardManager clipboardManager) {
        this._fieldController.cut(clipboardManager);
    }

    public void copy(ClipboardManager clipboardManager) {
        this._fieldController.copy(clipboardManager);
    }

    public void paste(String str) {
        this._fieldController.paste(str);
    }

    private boolean reachedNextSpan(int i, Pair pair) {
        return pair != null && i == pair.getFirst();
    }

    public void respan() {
        this._fieldController.determineSpans();
    }

    public void cancelSpanning() {
        this._fieldController.cancelSpanning();
    }

    public void setTypeface(Typeface typeface) {
        this._defTypeface = typeface;
        this._boldTypeface = Typeface.create(typeface, 1);
        this._italicTypeface = Typeface.create(typeface, 2);
        this._brush.setTypeface(typeface);
        this._brushLine.setTypeface(typeface);
        if (this._hDoc.isWordWrap()) {
            this._hDoc.analyzeWordWrap();
        }
        this._fieldController.updateCaretRow();
        if (makeCharVisible(this._caretPosition)) {
            return;
        }
        invalidate();
    }

    public void setItalicTypeface(Typeface typeface) {
        this._italicTypeface = typeface;
    }

    public void setBoldTypeface(Typeface typeface) {
        this._boldTypeface = typeface;
    }

    public void setWordWrap(boolean z) {
        this._hDoc.setWordWrap(z);
        if (z) {
            this._xExtent = 0;
            scrollTo(0, 0);
        }
        this._fieldController.updateCaretRow();
        if (makeCharVisible(this._caretPosition)) {
            return;
        }
        invalidate();
    }

    public boolean isWordWrap() {
        return this._hDoc.isWordWrap();
    }

    public void setZoom(float f) {
        if (f <= 0.5d || f >= 5.0f || f == this._zoomFactor) {
            return;
        }
        this._zoomFactor = f;
        float f2 = (int) (f * BASE_TEXT_SIZE_PIXELS);
        this._brush.setTextSize(f2);
        this._brushLine.setTextSize(f2);
        if (this._hDoc.isWordWrap()) {
            this._hDoc.analyzeWordWrap();
        }
        this._fieldController.updateCaretRow();
        this._alphaWidth = (int) this._brush.measureText(bh.ay);
        invalidate();
    }

    public float getZoom() {
        return this._zoomFactor;
    }

    public void setTextSize(int i) {
        if (i <= 8 || i >= 80) {
            return;
        }
        double dRowHeight = rowHeight();
        double advance = getAdvance('a');
        this._zoomFactor = i / BASE_TEXT_SIZE_PIXELS;
        float f = i;
        this._brush.setTextSize(f);
        this._brushLine.setTextSize(f);
        if (this._hDoc.isWordWrap()) {
            this._hDoc.analyzeWordWrap();
        }
        this._fieldController.updateCaretRow();
        scrollTo((int) (((double) getScrollX()) * (((double) getAdvance('a')) / advance)), (int) (((double) getScrollY()) * (((double) rowHeight()) / dRowHeight)));
        this._alphaWidth = (int) this._brush.measureText(bh.ay);
        this._spaceWidth = (int) this._brush.measureText(StringUtils.SPACE);
        invalidate();
    }

    public void setTabSpaces(int i) {
        if (i < 0) {
            return;
        }
        this._tabLength = i;
        if (this._hDoc.isWordWrap()) {
            this._hDoc.analyzeWordWrap();
        }
        this._fieldController.updateCaretRow();
        if (makeCharVisible(this._caretPosition)) {
            return;
        }
        invalidate();
    }

    public void setAutoIndent(boolean z) {
        this._isAutoIndent = z;
    }

    public void setColorScheme(ColorScheme colorScheme) {
        this._colorScheme = colorScheme;
        this._navMethod.onColorSchemeChanged(colorScheme);
        setBackgroundColor(colorScheme.getColor(ColorScheme.Colorable.BACKGROUND));
    }

    public void setLongPressCaps(boolean z) {
        this._isLongPressCaps = z;
    }

    public void setHighlightCurrentRow(boolean z) {
        this._isHighlightRow = z;
        invalidateCaretRow();
    }

    public void setNonPrintingCharVisibility(boolean z) {
        if (this._showNonPrinting ^ z) {
            this._showNonPrinting = z;
            if (this._hDoc.isWordWrap()) {
                this._hDoc.analyzeWordWrap();
            }
            this._fieldController.updateCaretRow();
            if (makeCharVisible(this._caretPosition)) {
                return;
            }
            invalidate();
        }
    }

    @Override // android.view.View
    public boolean onKeyPreIme(int i, KeyEvent keyEvent) {
        Log.e("keypre", "" + i + " action:" + keyEvent.getAction());
        if (isSelectText() && (i == 19 || i == 20)) {
            return false;
        }
        if (this._isLongPressCaps && keyEvent.getRepeatCount() == 1 && keyEvent.getAction() == 0) {
            char cKeyEventToPrintableChar = KeysInterpreter.keyEventToPrintableChar(keyEvent);
            if (Character.isLowerCase(cKeyEventToPrintableChar) && cKeyEventToPrintableChar == Character.toLowerCase(this._hDoc.charAt(this._caretPosition - 1))) {
                this._fieldController.onPrintableChar('\b');
                this._fieldController.onPrintableChar(Character.toUpperCase(cKeyEventToPrintableChar));
                return true;
            }
        }
        return super.onKeyPreIme(i, keyEvent);
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (this._navMethod.onKeyDown(i, keyEvent)) {
            return true;
        }
        if (KeysInterpreter.isNavigationKey(keyEvent)) {
            handleNavigationKey(i, keyEvent);
            return true;
        }
        if (i == 63 || i == 61185) {
            showCharacterPicker(PICKER_SETS.get(61185), false);
            return true;
        }
        char cKeyEventToPrintableChar = KeysInterpreter.keyEventToPrintableChar(keyEvent);
        if (cKeyEventToPrintableChar == 0) {
            return super.onKeyDown(i, keyEvent);
        }
        int repeatCount = keyEvent.getRepeatCount();
        try {
            if (repeatCount == 1) {
                if (this._isLongPressCaps) {
                    handleLongPressCaps(cKeyEventToPrintableChar);
                } else {
                    handleLongPressDialogDisplay(cKeyEventToPrintableChar);
                }
            } else if (repeatCount == 0 || ((this._isLongPressCaps && !Character.isLowerCase(cKeyEventToPrintableChar)) || (!this._isLongPressCaps && PICKER_SETS.get(cKeyEventToPrintableChar) == null))) {
                this._fieldController.onPrintableChar(cKeyEventToPrintableChar);
            }
        } catch (Exception unused) {
        }
        return true;
    }

    private void handleNavigationKey(int i, KeyEvent keyEvent) {
        if (keyEvent.isShiftPressed() && !isSelectText()) {
            invalidateCaretRow();
            this._fieldController.setSelectText(true);
        } else if (!keyEvent.isShiftPressed() && isSelectText()) {
            invalidateSelectionRows();
            this._fieldController.setSelectText(false);
        }
        switch (i) {
            case 19:
                this._fieldController.moveCaretUp();
                break;
            case 20:
                this._fieldController.moveCaretDown();
                break;
            case 21:
                this._fieldController.moveCaretLeft(false);
                break;
            case 22:
                this._fieldController.moveCaretRight(false);
                break;
        }
    }

    private void handleLongPressCaps(char c) {
        if (Character.isLowerCase(c) && c == this._hDoc.charAt(this._caretPosition - 1)) {
            this._fieldController.onPrintableChar('\b');
            this._fieldController.onPrintableChar(Character.toUpperCase(c));
        } else {
            this._fieldController.onPrintableChar(c);
        }
    }

    private void handleLongPressDialogDisplay(char c) {
        String str = PICKER_SETS.get(Character.isUpperCase(this._hDoc.charAt(this._caretPosition - 1)) ? Character.toUpperCase(c) : c);
        if (str != null) {
            this._fieldController.stopTextComposing();
            showCharacterPicker(str, true);
        } else {
            this._fieldController.onPrintableChar(c);
        }
    }

    private void showCharacterPicker(String str, final boolean z) {
        final SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        Selection.setSelection(spannableStringBuilder, 0);
        CharacterPickerDialog characterPickerDialog = new CharacterPickerDialog(getContext(), this, spannableStringBuilder, str, true);
        characterPickerDialog.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: textwarrior.android.FreeScrollingTextField.7
            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(DialogInterface dialogInterface) {
                if (spannableStringBuilder.length() > 0) {
                    if (z) {
                        FreeScrollingTextField.this._fieldController.onPrintableChar('\b');
                    }
                    FreeScrollingTextField.this._fieldController.onPrintableChar(spannableStringBuilder.charAt(0));
                }
            }
        });
        characterPickerDialog.show();
    }

    @Override // android.view.View
    public boolean onTrackballEvent(MotionEvent motionEvent) {
        int iRound = Math.round(motionEvent.getX());
        int iRound2 = Math.round(motionEvent.getY());
        while (iRound > 0) {
            this._fieldController.moveCaretRight(false);
            iRound--;
        }
        while (iRound < 0) {
            this._fieldController.moveCaretLeft(false);
            iRound++;
        }
        while (iRound2 > 0) {
            this._fieldController.moveCaretDown();
            iRound2--;
        }
        while (iRound2 < 0) {
            this._fieldController.moveCaretUp();
            iRound2++;
        }
        return true;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (isFocused()) {
            this._navMethod.onTouchEvent(motionEvent);
        } else if ((motionEvent.getAction() & 255) == 1 && isPointInView((int) motionEvent.getX(), (int) motionEvent.getY())) {
            requestFocus();
        }
        return true;
    }

    private final boolean isPointInView(int i, int i2) {
        return i >= 0 && i < getWidth() && i2 >= 0 && i2 < getHeight();
    }

    @Override // android.view.View
    protected void onFocusChanged(boolean z, int i, Rect rect) {
        super.onFocusChanged(z, i, rect);
        invalidateCaretRow();
    }

    void showIME(boolean z) {
        InputMethodManager inputMethodManager = (InputMethodManager) getContext().getSystemService("input_method");
        if (z) {
            inputMethodManager.showSoftInput(this, 0);
        } else {
            inputMethodManager.hideSoftInputFromWindow(getWindowToken(), 0);
        }
    }

    void onPause() {
        this._navMethod.onPause();
    }

    void onResume() {
        this._navMethod.onResume();
    }

    void onDestroy() {
        this._fieldController.cancelSpanning();
    }

    public Parcelable getUiState() {
        return new TextFieldUiState(this);
    }

    public void restoreUiState(Parcelable parcelable) {
        TextFieldUiState textFieldUiState = (TextFieldUiState) parcelable;
        final int i = textFieldUiState._caretPosition;
        if (textFieldUiState._selectMode) {
            final int i2 = textFieldUiState._selectBegin;
            final int i3 = textFieldUiState._selectEnd;
            post(new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.8
                @Override // java.lang.Runnable
                public void run() {
                    FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                    int i4 = i2;
                    freeScrollingTextField.setSelectionRange(i4, i3 - i4);
                    if (i < i3) {
                        FreeScrollingTextField.this.focusSelectionStart();
                    }
                }
            });
            return;
        }
        post(new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.9
            @Override // java.lang.Runnable
            public void run() {
                FreeScrollingTextField.this.moveCaret(i);
            }
        });
    }

    public class TextFieldController implements Lexer.LexCallback {
        private boolean _isInSelectionMode2;
        private boolean _isInSelectionMode = false;
        private final Lexer _lexer = new Lexer(this);

        public TextFieldController() {
        }

        public void determineSpans() {
            this._lexer.tokenize(FreeScrollingTextField.this._hDoc, FreeScrollingTextField.this.nowLang);
        }

        public void cancelSpanning() {
            this._lexer.cancelTokenize();
        }

        @Override // textwarrior.common.Lexer.LexCallback
        public void lexDone(final List<Pair> list) {
            FreeScrollingTextField.this.post(new Runnable() { // from class: textwarrior.android.FreeScrollingTextField.TextFieldController.1
                @Override // java.lang.Runnable
                public void run() {
                    FreeScrollingTextField.this._hDoc.setSpans(list);
                    FreeScrollingTextField.this.invalidate();
                }
            });
        }

        public void onPrintableChar(char c) {
            boolean z;
            if (this._isInSelectionMode) {
                selectionDelete();
                z = true;
            } else {
                z = false;
            }
            int i = FreeScrollingTextField.this._caretRow;
            int rowOffset = FreeScrollingTextField.this._hDoc.getRowOffset(i);
            if (c != '\b') {
                if (c == '\n') {
                    if (FreeScrollingTextField.this._isAutoIndent) {
                        char[] cArrCreateAutoIndent = createAutoIndent();
                        FreeScrollingTextField.this._hDoc.insertBefore(cArrCreateAutoIndent, FreeScrollingTextField.this._caretPosition, System.nanoTime());
                        moveCaret(FreeScrollingTextField.this._caretPosition + cArrCreateAutoIndent.length);
                    } else {
                        FreeScrollingTextField.this._hDoc.insertBefore(c, FreeScrollingTextField.this._caretPosition, System.nanoTime());
                        moveCaretRight(true);
                    }
                    if (FreeScrollingTextField.this._hDoc.isWordWrap() && rowOffset != FreeScrollingTextField.this._hDoc.getRowOffset(i)) {
                        i--;
                    }
                    FreeScrollingTextField.this._textLis.onNewLine(c + "", FreeScrollingTextField.this._caretPosition, 1);
                    FreeScrollingTextField.this.invalidateFromRow(i);
                } else {
                    FreeScrollingTextField.this._hDoc.insertBefore(c, FreeScrollingTextField.this._caretPosition, System.nanoTime());
                    moveCaretRight(true);
                    FreeScrollingTextField.this._textLis.onAdd(c + "", FreeScrollingTextField.this._caretPosition, 1);
                    if (FreeScrollingTextField.this._hDoc.isWordWrap()) {
                        if (rowOffset != FreeScrollingTextField.this._hDoc.getRowOffset(i)) {
                            i--;
                        }
                        FreeScrollingTextField.this.invalidateFromRow(i);
                    }
                }
            } else if (!z && FreeScrollingTextField.this._caretPosition > 0) {
                FreeScrollingTextField.this._hDoc.deleteAt(FreeScrollingTextField.this._caretPosition - 1, System.nanoTime());
                if (FreeScrollingTextField.this._hDoc.charAt(FreeScrollingTextField.this._caretPosition - 2) == 55357 || FreeScrollingTextField.this._hDoc.charAt(FreeScrollingTextField.this._caretPosition - 2) == 55356) {
                    FreeScrollingTextField.this._hDoc.deleteAt(FreeScrollingTextField.this._caretPosition - 2, System.nanoTime());
                    moveCaretLeft(true);
                }
                FreeScrollingTextField.this._textLis.onDel(c + "", FreeScrollingTextField.this._caretPosition, 1);
                moveCaretLeft(true);
                if (FreeScrollingTextField.this._caretRow < i) {
                    FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                    freeScrollingTextField.invalidateFromRow(freeScrollingTextField._caretRow);
                } else if (FreeScrollingTextField.this._hDoc.isWordWrap()) {
                    if (rowOffset != FreeScrollingTextField.this._hDoc.getRowOffset(i)) {
                        i--;
                    }
                    FreeScrollingTextField.this.invalidateFromRow(i);
                }
            }
            FreeScrollingTextField.this.setEdited(true);
            determineSpans();
        }

        private char[] createAutoIndent() {
            char next;
            char next2;
            int lineOffset = FreeScrollingTextField.this._hDoc.getLineOffset(FreeScrollingTextField.this._hDoc.findLineNumber(FreeScrollingTextField.this._caretPosition));
            FreeScrollingTextField.this._hDoc.seekChar(lineOffset);
            int i = 0;
            int autoIndentWidth = 0;
            while (FreeScrollingTextField.this._hDoc.hasNext() && (((next2 = FreeScrollingTextField.this._hDoc.next()) == ' ' || next2 == '\t') && lineOffset + autoIndentWidth < FreeScrollingTextField.this._caretPosition)) {
                if (next2 == '\t') {
                    autoIndentWidth += FreeScrollingTextField.this.getAutoIndentWidth() - 1;
                }
                if (next2 == ' ') {
                    autoIndentWidth++;
                }
            }
            FreeScrollingTextField.this._hDoc.seekChar(lineOffset);
            char c = 0;
            while (FreeScrollingTextField.this._hDoc.hasNext() && (next = FreeScrollingTextField.this._hDoc.next()) != '\n') {
                c = next;
            }
            if (c == '{') {
                autoIndentWidth += FreeScrollingTextField.this.getAutoIndentWidth();
            }
            if (autoIndentWidth < 0) {
                return new char[]{'\n'};
            }
            char[] cArr = new char[autoIndentWidth + 1];
            cArr[0] = '\n';
            FreeScrollingTextField.this._hDoc.seekChar(lineOffset);
            while (i < autoIndentWidth) {
                i++;
                cArr[i] = ' ';
            }
            return cArr;
        }

        public void moveCaretDown() {
            if (FreeScrollingTextField.this.caretOnLastRowOfFile()) {
                return;
            }
            int i = FreeScrollingTextField.this._caretPosition;
            int i2 = FreeScrollingTextField.this._caretRow;
            int i3 = i2 + 1;
            int column = FreeScrollingTextField.this.getColumn(i);
            int rowSize = FreeScrollingTextField.this._hDoc.getRowSize(i2);
            int rowSize2 = FreeScrollingTextField.this._hDoc.getRowSize(i3);
            if (column < rowSize2) {
                FreeScrollingTextField.this._caretPosition += rowSize;
            } else {
                FreeScrollingTextField.this._caretPosition += ((rowSize - column) + rowSize2) - 1;
            }
            FreeScrollingTextField.this._caretRow++;
            updateSelectionRange(i, FreeScrollingTextField.this._caretPosition);
            FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
            if (!freeScrollingTextField.makeCharVisible(freeScrollingTextField._caretPosition)) {
                FreeScrollingTextField.this.invalidateRows(i2, i3 + 1);
            }
            FreeScrollingTextField.this._rowLis.onRowChange(i3);
        }

        public void moveCaretUp() {
            if (FreeScrollingTextField.this.caretOnFirstRowOfFile()) {
                return;
            }
            int i = FreeScrollingTextField.this._caretPosition;
            int i2 = FreeScrollingTextField.this._caretRow;
            int i3 = i2 - 1;
            int column = FreeScrollingTextField.this.getColumn(i);
            int rowSize = FreeScrollingTextField.this._hDoc.getRowSize(i3);
            if (column < rowSize) {
                FreeScrollingTextField.this._caretPosition -= rowSize;
            } else {
                FreeScrollingTextField.this._caretPosition -= column + 1;
            }
            FreeScrollingTextField.this._caretRow--;
            updateSelectionRange(i, FreeScrollingTextField.this._caretPosition);
            FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
            if (!freeScrollingTextField.makeCharVisible(freeScrollingTextField._caretPosition)) {
                FreeScrollingTextField.this.invalidateRows(i3, i2 + 1);
            }
            FreeScrollingTextField.this._rowLis.onRowChange(i3);
        }

        public void moveCaretRight(boolean z) {
            if (FreeScrollingTextField.this.caretOnEOF()) {
                return;
            }
            int i = FreeScrollingTextField.this._caretRow;
            FreeScrollingTextField.this._caretPosition++;
            updateCaretRow();
            updateSelectionRange(FreeScrollingTextField.this._caretPosition - 1, FreeScrollingTextField.this._caretPosition);
            FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
            if (!freeScrollingTextField.makeCharVisible(freeScrollingTextField._caretPosition)) {
                FreeScrollingTextField freeScrollingTextField2 = FreeScrollingTextField.this;
                freeScrollingTextField2.invalidateRows(i, freeScrollingTextField2._caretRow + 1);
            }
            if (z) {
                return;
            }
            stopTextComposing();
        }

        public void moveCaretLeft(boolean z) {
            if (FreeScrollingTextField.this._caretPosition > 0) {
                int i = FreeScrollingTextField.this._caretRow;
                FreeScrollingTextField.this._caretPosition--;
                updateCaretRow();
                updateSelectionRange(FreeScrollingTextField.this._caretPosition + 1, FreeScrollingTextField.this._caretPosition);
                FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                if (!freeScrollingTextField.makeCharVisible(freeScrollingTextField._caretPosition)) {
                    FreeScrollingTextField freeScrollingTextField2 = FreeScrollingTextField.this;
                    freeScrollingTextField2.invalidateRows(freeScrollingTextField2._caretRow, i + 1);
                }
                if (z) {
                    return;
                }
                stopTextComposing();
            }
        }

        public void moveCaret(int i) {
            if (i < 0 || i >= FreeScrollingTextField.this._hDoc.docLength()) {
                TextWarriorException.fail("Invalid caret position");
                return;
            }
            updateSelectionRange(FreeScrollingTextField.this._caretPosition, i);
            FreeScrollingTextField.this._caretPosition = i;
            updateAfterCaretJump();
            if (this._isInSelectionMode) {
                return;
            }
            FreeScrollingTextField.this._selModeLis.onSelectionChanged(isSelectText(), FreeScrollingTextField.this._caretPosition, FreeScrollingTextField.this._caretPosition);
        }

        private void updateAfterCaretJump() {
            int i = FreeScrollingTextField.this._caretRow;
            updateCaretRow();
            FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
            if (!freeScrollingTextField.makeCharVisible(freeScrollingTextField._caretPosition)) {
                FreeScrollingTextField.this.invalidateRows(i, i + 1);
                FreeScrollingTextField.this.invalidateCaretRow();
            }
            stopTextComposing();
        }

        void updateCaretRow() {
            int iFindRowNumber = FreeScrollingTextField.this._hDoc.findRowNumber(FreeScrollingTextField.this._caretPosition);
            if (FreeScrollingTextField.this._caretRow != iFindRowNumber) {
                FreeScrollingTextField.this._caretRow = iFindRowNumber;
                FreeScrollingTextField.this._rowLis.onRowChange(iFindRowNumber);
            }
        }

        public void stopTextComposing() {
            ((InputMethodManager) FreeScrollingTextField.this.getContext().getSystemService("input_method")).restartInput(FreeScrollingTextField.this);
            if (FreeScrollingTextField.this._inputConnection == null || !FreeScrollingTextField.this._inputConnection.isComposingStarted()) {
                return;
            }
            FreeScrollingTextField.this._inputConnection.resetComposingState();
        }

        public final boolean isSelectText() {
            return this._isInSelectionMode;
        }

        public final boolean isSelectText2() {
            return this._isInSelectionMode2;
        }

        public void setSelectText(boolean z) {
            if (this._isInSelectionMode ^ z) {
                if (z) {
                    FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                    freeScrollingTextField._selectionAnchor = freeScrollingTextField._caretPosition;
                    FreeScrollingTextField freeScrollingTextField2 = FreeScrollingTextField.this;
                    freeScrollingTextField2._selectionEdge = freeScrollingTextField2._caretPosition;
                } else {
                    FreeScrollingTextField.this._selectionAnchor = -1;
                    FreeScrollingTextField.this._selectionEdge = -1;
                }
                this._isInSelectionMode = z;
                this._isInSelectionMode2 = z;
                FreeScrollingTextField.this._selModeLis.onSelectionChanged(z, FreeScrollingTextField.this.getSelectionStart(), FreeScrollingTextField.this.getSelectionEnd());
            }
        }

        public boolean inSelectionRange(int i) {
            return FreeScrollingTextField.this._selectionAnchor >= 0 && FreeScrollingTextField.this._selectionAnchor <= i && i < FreeScrollingTextField.this._selectionEdge;
        }

        public void setSelectionRange(int i, int i2, boolean z, boolean z2) {
            TextWarriorException.assertVerbose(i >= 0 && i2 <= FreeScrollingTextField.this._hDoc.docLength() - 1 && i2 >= 0, "Invalid range to select");
            if (this._isInSelectionMode) {
                FreeScrollingTextField.this.invalidateSelectionRows();
            } else {
                FreeScrollingTextField.this.invalidateCaretRow();
                if (z2) {
                    setSelectText(true);
                } else {
                    this._isInSelectionMode = true;
                }
            }
            FreeScrollingTextField.this._selectionAnchor = i;
            FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
            freeScrollingTextField._selectionEdge = freeScrollingTextField._selectionAnchor + i2;
            FreeScrollingTextField freeScrollingTextField2 = FreeScrollingTextField.this;
            freeScrollingTextField2._caretPosition = freeScrollingTextField2._selectionEdge;
            updateCaretRow();
            if (z2) {
                FreeScrollingTextField.this._selModeLis.onSelectionChanged(isSelectText(), FreeScrollingTextField.this._selectionAnchor, FreeScrollingTextField.this._selectionEdge);
            }
            FreeScrollingTextField freeScrollingTextField3 = FreeScrollingTextField.this;
            boolean zMakeCharVisible = freeScrollingTextField3.makeCharVisible(freeScrollingTextField3._selectionEdge);
            if (z) {
                FreeScrollingTextField freeScrollingTextField4 = FreeScrollingTextField.this;
                zMakeCharVisible = freeScrollingTextField4.makeCharVisible(freeScrollingTextField4._selectionAnchor);
            }
            if (zMakeCharVisible) {
                return;
            }
            FreeScrollingTextField.this.invalidateSelectionRows();
        }

        public void focusSelection(boolean z) {
            if (this._isInSelectionMode) {
                if (z && FreeScrollingTextField.this._caretPosition != FreeScrollingTextField.this._selectionAnchor) {
                    FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                    freeScrollingTextField._caretPosition = freeScrollingTextField._selectionAnchor;
                    updateAfterCaretJump();
                } else {
                    if (z || FreeScrollingTextField.this._caretPosition == FreeScrollingTextField.this._selectionEdge) {
                        return;
                    }
                    FreeScrollingTextField freeScrollingTextField2 = FreeScrollingTextField.this;
                    freeScrollingTextField2._caretPosition = freeScrollingTextField2._selectionEdge;
                    updateAfterCaretJump();
                }
            }
        }

        public void updateSelectionRange(int i, int i2) {
            if (this._isInSelectionMode) {
                if (i < FreeScrollingTextField.this._selectionEdge) {
                    if (i2 > FreeScrollingTextField.this._selectionEdge) {
                        FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                        freeScrollingTextField._selectionAnchor = freeScrollingTextField._selectionEdge;
                        FreeScrollingTextField.this._selectionEdge = i2;
                    } else {
                        FreeScrollingTextField.this._selectionAnchor = i2;
                    }
                } else if (i2 < FreeScrollingTextField.this._selectionAnchor) {
                    FreeScrollingTextField freeScrollingTextField2 = FreeScrollingTextField.this;
                    freeScrollingTextField2._selectionEdge = freeScrollingTextField2._selectionAnchor;
                    FreeScrollingTextField.this._selectionAnchor = i2;
                } else {
                    FreeScrollingTextField.this._selectionEdge = i2;
                }
                FreeScrollingTextField.this._selModeLis.onSelectionChanged(isSelectText(), FreeScrollingTextField.this._selectionAnchor, FreeScrollingTextField.this._selectionEdge);
            }
        }

        public void cut(ClipboardManager clipboardManager) {
            copy(clipboardManager);
            selectionDelete();
        }

        public void copy(ClipboardManager clipboardManager) {
            if (!this._isInSelectionMode || FreeScrollingTextField.this._selectionAnchor >= FreeScrollingTextField.this._selectionEdge) {
                return;
            }
            clipboardManager.setText(FreeScrollingTextField.this._hDoc.subSequence(FreeScrollingTextField.this._selectionAnchor, FreeScrollingTextField.this._selectionEdge - FreeScrollingTextField.this._selectionAnchor));
        }

        public void paste(String str) {
            if (str == null) {
                return;
            }
            FreeScrollingTextField.this._hDoc.beginBatchEdit();
            selectionDelete();
            int i = FreeScrollingTextField.this._caretRow;
            int rowOffset = FreeScrollingTextField.this._hDoc.getRowOffset(i);
            FreeScrollingTextField.this._hDoc.insertBefore(str.toCharArray(), FreeScrollingTextField.this._caretPosition, System.nanoTime());
            FreeScrollingTextField.this._textLis.onAdd(str, FreeScrollingTextField.this._caretPosition, str.length());
            FreeScrollingTextField.this._hDoc.endBatchEdit();
            FreeScrollingTextField.this._caretPosition += str.length();
            updateCaretRow();
            FreeScrollingTextField.this.setEdited(true);
            determineSpans();
            stopTextComposing();
            FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
            if (freeScrollingTextField.makeCharVisible(freeScrollingTextField._caretPosition)) {
                return;
            }
            int i2 = (!FreeScrollingTextField.this._hDoc.isWordWrap() || rowOffset == FreeScrollingTextField.this._hDoc.getRowOffset(i)) ? i : i - 1;
            if (i == FreeScrollingTextField.this._caretRow && !FreeScrollingTextField.this._hDoc.isWordWrap()) {
                FreeScrollingTextField.this.invalidateRows(i2, i2 + 1);
            } else {
                FreeScrollingTextField.this.invalidateFromRow(i2);
            }
        }

        public void selectionDelete() {
            if (this._isInSelectionMode) {
                int i = FreeScrollingTextField.this._selectionEdge - FreeScrollingTextField.this._selectionAnchor;
                if (i > 0) {
                    int iFindRowNumber = FreeScrollingTextField.this._hDoc.findRowNumber(FreeScrollingTextField.this._selectionAnchor);
                    int rowOffset = FreeScrollingTextField.this._hDoc.getRowOffset(iFindRowNumber);
                    boolean z = FreeScrollingTextField.this._hDoc.findRowNumber(FreeScrollingTextField.this._selectionEdge) == iFindRowNumber;
                    FreeScrollingTextField.this._hDoc.deleteAt(FreeScrollingTextField.this._selectionAnchor, i, System.nanoTime());
                    FreeScrollingTextField.this._textLis.onDel("", FreeScrollingTextField.this._caretPosition, i);
                    FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                    freeScrollingTextField._caretPosition = freeScrollingTextField._selectionAnchor;
                    updateCaretRow();
                    FreeScrollingTextField.this.setEdited(true);
                    determineSpans();
                    setSelectText(false);
                    stopTextComposing();
                    FreeScrollingTextField freeScrollingTextField2 = FreeScrollingTextField.this;
                    if (freeScrollingTextField2.makeCharVisible(freeScrollingTextField2._caretPosition)) {
                        return;
                    }
                    if (FreeScrollingTextField.this._hDoc.isWordWrap() && rowOffset != FreeScrollingTextField.this._hDoc.getRowOffset(iFindRowNumber)) {
                        iFindRowNumber--;
                    }
                    if (z && !FreeScrollingTextField.this._hDoc.isWordWrap()) {
                        FreeScrollingTextField.this.invalidateRows(iFindRowNumber, iFindRowNumber + 1);
                        return;
                    } else {
                        FreeScrollingTextField.this.invalidateFromRow(iFindRowNumber);
                        return;
                    }
                }
                setSelectText(false);
                FreeScrollingTextField.this.invalidateCaretRow();
            }
        }

        void replaceText(int i, int i2, String str) {
            int iFindRowNumber;
            int rowOffset;
            boolean z;
            boolean z2;
            if (this._isInSelectionMode) {
                iFindRowNumber = FreeScrollingTextField.this._hDoc.findRowNumber(FreeScrollingTextField.this._selectionAnchor);
                rowOffset = FreeScrollingTextField.this._hDoc.getRowOffset(iFindRowNumber);
                int i3 = FreeScrollingTextField.this._selectionEdge - FreeScrollingTextField.this._selectionAnchor;
                if (i3 > 0) {
                    FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                    freeScrollingTextField._caretPosition = freeScrollingTextField._selectionAnchor;
                    FreeScrollingTextField.this._hDoc.deleteAt(FreeScrollingTextField.this._selectionAnchor, i3, System.nanoTime());
                    z = iFindRowNumber == FreeScrollingTextField.this._caretRow;
                    z2 = true;
                } else {
                    z = true;
                    z2 = false;
                }
                setSelectText(false);
            } else {
                iFindRowNumber = FreeScrollingTextField.this._caretRow;
                rowOffset = FreeScrollingTextField.this._hDoc.getRowOffset(FreeScrollingTextField.this._caretRow);
                z = true;
                z2 = false;
            }
            if (i2 > 0) {
                int iFindRowNumber2 = FreeScrollingTextField.this._hDoc.findRowNumber(i);
                if (iFindRowNumber2 < iFindRowNumber) {
                    rowOffset = FreeScrollingTextField.this._hDoc.getRowOffset(iFindRowNumber2);
                    iFindRowNumber = iFindRowNumber2;
                }
                if (iFindRowNumber != FreeScrollingTextField.this._caretRow) {
                    z = false;
                }
                FreeScrollingTextField.this._caretPosition = i;
                FreeScrollingTextField.this._hDoc.deleteAt(i, i2, System.nanoTime());
                z2 = true;
            }
            if (str != null && str.length() > 0) {
                int iFindRowNumber3 = FreeScrollingTextField.this._hDoc.findRowNumber(i);
                if (iFindRowNumber3 < iFindRowNumber) {
                    rowOffset = FreeScrollingTextField.this._hDoc.getRowOffset(iFindRowNumber3);
                    iFindRowNumber = iFindRowNumber3;
                }
                FreeScrollingTextField.this._hDoc.insertBefore(str.toCharArray(), FreeScrollingTextField.this._caretPosition, System.nanoTime());
                FreeScrollingTextField.this._caretPosition += str.length();
                z2 = true;
            }
            if (z2) {
                FreeScrollingTextField.this.setEdited(true);
                determineSpans();
            }
            int i4 = FreeScrollingTextField.this._caretRow;
            updateCaretRow();
            boolean z3 = i4 == FreeScrollingTextField.this._caretRow ? z : false;
            FreeScrollingTextField freeScrollingTextField2 = FreeScrollingTextField.this;
            if (freeScrollingTextField2.makeCharVisible(freeScrollingTextField2._caretPosition)) {
                return;
            }
            if (FreeScrollingTextField.this._hDoc.isWordWrap() && rowOffset != FreeScrollingTextField.this._hDoc.getRowOffset(iFindRowNumber)) {
                iFindRowNumber--;
            }
            if (z3 && !FreeScrollingTextField.this._hDoc.isWordWrap()) {
                FreeScrollingTextField freeScrollingTextField3 = FreeScrollingTextField.this;
                freeScrollingTextField3.invalidateRows(freeScrollingTextField3._caretRow, FreeScrollingTextField.this._caretRow + 1);
            } else {
                FreeScrollingTextField.this.invalidateFromRow(iFindRowNumber);
            }
        }

        void replaceComposingText(int i, int i2, String str) {
            int iFindRowNumber;
            int rowOffset;
            boolean z;
            boolean z2;
            if (this._isInSelectionMode) {
                iFindRowNumber = FreeScrollingTextField.this._hDoc.findRowNumber(FreeScrollingTextField.this._selectionAnchor);
                rowOffset = FreeScrollingTextField.this._hDoc.getRowOffset(iFindRowNumber);
                int i3 = FreeScrollingTextField.this._selectionEdge - FreeScrollingTextField.this._selectionAnchor;
                if (i3 > 0) {
                    FreeScrollingTextField freeScrollingTextField = FreeScrollingTextField.this;
                    freeScrollingTextField._caretPosition = freeScrollingTextField._selectionAnchor;
                    FreeScrollingTextField.this._hDoc.deleteAt(FreeScrollingTextField.this._selectionAnchor, i3, System.nanoTime());
                    z = iFindRowNumber == FreeScrollingTextField.this._caretRow;
                    z2 = true;
                } else {
                    z = true;
                    z2 = false;
                }
                setSelectText(false);
            } else {
                iFindRowNumber = FreeScrollingTextField.this._caretRow;
                rowOffset = FreeScrollingTextField.this._hDoc.getRowOffset(FreeScrollingTextField.this._caretRow);
                z = true;
                z2 = false;
            }
            if (i2 > 0) {
                int iFindRowNumber2 = FreeScrollingTextField.this._hDoc.findRowNumber(i);
                if (iFindRowNumber2 < iFindRowNumber) {
                    rowOffset = FreeScrollingTextField.this._hDoc.getRowOffset(iFindRowNumber2);
                    iFindRowNumber = iFindRowNumber2;
                }
                if (iFindRowNumber != FreeScrollingTextField.this._caretRow) {
                    z = false;
                }
                FreeScrollingTextField.this._caretPosition = i;
                FreeScrollingTextField.this._hDoc.deleteAt(i, i2, System.nanoTime());
                z2 = true;
            }
            if (str != null && str.length() > 0) {
                int iFindRowNumber3 = FreeScrollingTextField.this._hDoc.findRowNumber(i);
                if (iFindRowNumber3 < iFindRowNumber) {
                    rowOffset = FreeScrollingTextField.this._hDoc.getRowOffset(iFindRowNumber3);
                    iFindRowNumber = iFindRowNumber3;
                }
                FreeScrollingTextField.this._hDoc.insertBefore(str.toCharArray(), FreeScrollingTextField.this._caretPosition, System.nanoTime());
                FreeScrollingTextField.this._caretPosition += str.length();
                z2 = true;
            }
            FreeScrollingTextField.this._textLis.onAdd(str, FreeScrollingTextField.this._caretPosition, str.length() - i2);
            if (z2) {
                FreeScrollingTextField.this.setEdited(true);
                determineSpans();
            }
            int i4 = FreeScrollingTextField.this._caretRow;
            updateCaretRow();
            boolean z3 = i4 == FreeScrollingTextField.this._caretRow ? z : false;
            FreeScrollingTextField freeScrollingTextField2 = FreeScrollingTextField.this;
            if (freeScrollingTextField2.makeCharVisible(freeScrollingTextField2._caretPosition)) {
                return;
            }
            if (FreeScrollingTextField.this._hDoc.isWordWrap() && rowOffset != FreeScrollingTextField.this._hDoc.getRowOffset(iFindRowNumber)) {
                iFindRowNumber--;
            }
            if (z3 && !FreeScrollingTextField.this._hDoc.isWordWrap()) {
                FreeScrollingTextField freeScrollingTextField3 = FreeScrollingTextField.this;
                freeScrollingTextField3.invalidateRows(freeScrollingTextField3._caretRow, FreeScrollingTextField.this._caretRow + 1);
            } else {
                FreeScrollingTextField.this.invalidateFromRow(iFindRowNumber);
            }
        }

        void deleteAroundComposingText(int i, int i2) {
            int i3 = FreeScrollingTextField.this._caretPosition - i;
            if (i3 < 0) {
                i3 = 0;
            }
            int i4 = FreeScrollingTextField.this._caretPosition + i2;
            int iDocLength = FreeScrollingTextField.this._hDoc.docLength() - 1;
            if (i4 > iDocLength) {
                i4 = iDocLength;
            }
            replaceComposingText(i3, i4 - i3, "");
        }

        String getTextAfterCursor(int i) {
            int iDocLength = FreeScrollingTextField.this._hDoc.docLength();
            if (FreeScrollingTextField.this._caretPosition + i > iDocLength - 1) {
                return FreeScrollingTextField.this._hDoc.subSequence(FreeScrollingTextField.this._caretPosition, (iDocLength - FreeScrollingTextField.this._caretPosition) - 1).toString();
            }
            return FreeScrollingTextField.this._hDoc.subSequence(FreeScrollingTextField.this._caretPosition, i).toString();
        }

        String getTextBeforeCursor(int i) {
            int i2 = FreeScrollingTextField.this._caretPosition - i;
            if (i2 < 0) {
                i2 = 0;
            }
            return FreeScrollingTextField.this._hDoc.subSequence(i2, FreeScrollingTextField.this._caretPosition - i2).toString();
        }
    }

    public static class TextFieldUiState implements Parcelable {
        public static final Parcelable.Creator<TextFieldUiState> CREATOR = new Parcelable.Creator<TextFieldUiState>() { // from class: textwarrior.android.FreeScrollingTextField.TextFieldUiState.1
            @Override // android.os.Parcelable.Creator
            public TextFieldUiState createFromParcel(Parcel parcel) {
                return new TextFieldUiState(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public TextFieldUiState[] newArray(int i) {
                return new TextFieldUiState[i];
            }
        };
        final int _caretPosition;
        final int _scrollX;
        final int _scrollY;
        final int _selectBegin;
        final int _selectEnd;
        final boolean _selectMode;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public TextFieldUiState(FreeScrollingTextField freeScrollingTextField) {
            this._caretPosition = freeScrollingTextField.getCaretPosition();
            this._scrollX = freeScrollingTextField.getScrollX();
            this._scrollY = freeScrollingTextField.getScrollY();
            this._selectMode = freeScrollingTextField.isSelectText();
            this._selectBegin = freeScrollingTextField.getSelectionStart();
            this._selectEnd = freeScrollingTextField.getSelectionEnd();
        }

        private TextFieldUiState(Parcel parcel) {
            this._caretPosition = parcel.readInt();
            this._scrollX = parcel.readInt();
            this._scrollY = parcel.readInt();
            this._selectMode = parcel.readInt() != 0;
            this._selectBegin = parcel.readInt();
            this._selectEnd = parcel.readInt();
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeInt(this._caretPosition);
            parcel.writeInt(this._scrollX);
            parcel.writeInt(this._scrollY);
            parcel.writeInt(this._selectMode ? 1 : 0);
            parcel.writeInt(this._selectBegin);
            parcel.writeInt(this._selectEnd);
        }
    }

    private class TextFieldInputConnection extends BaseInputConnection {
        private int _composingCharCount;
        private boolean _isComposing;

        public TextFieldInputConnection(FreeScrollingTextField freeScrollingTextField) {
            super(freeScrollingTextField, true);
            this._isComposing = false;
            this._composingCharCount = 0;
        }

        public void resetComposingState() {
            this._composingCharCount = 0;
            this._isComposing = false;
            FreeScrollingTextField.this._hDoc.endBatchEdit();
        }

        /*  JADX ERROR: UnsupportedOperationException in pass: RegionMakerVisitor
            java.lang.UnsupportedOperationException
            	at java.base/java.util.Collections$UnmodifiableCollection.add(Collections.java:1091)
            	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker$1.leaveRegion(SwitchRegionMaker.java:419)
            	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:91)
            	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:31)
            	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.insertBreaksForCase(SwitchRegionMaker.java:399)
            	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.insertBreaks(SwitchRegionMaker.java:89)
            	at jadx.core.dex.visitors.regions.PostProcessRegions.leaveRegion(PostProcessRegions.java:31)
            	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:91)
            	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:27)
            	at jadx.core.dex.visitors.regions.PostProcessRegions.process(PostProcessRegions.java:21)
            	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:31)
            */
        @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
        public boolean performContextMenuAction(int r1) {
            /*
                r0 = this;
                switch(r1) {
                    case 16908319: goto L19;
                    case 16908320: goto L13;
                    case 16908321: goto Ld;
                    case 16908322: goto L7;
                    default: goto L3;
                }
            L3:
                switch(r1) {
                    case 16908328: goto L19;
                    case 16908329: goto L19;
                    default: goto L6;
                }
            L6:
                goto L1e
            L7:
                textwarrior.android.FreeScrollingTextField r1 = textwarrior.android.FreeScrollingTextField.this
                r1.paste()
                goto L1e
            Ld:
                textwarrior.android.FreeScrollingTextField r1 = textwarrior.android.FreeScrollingTextField.this
                r1.copy()
                goto L1e
            L13:
                textwarrior.android.FreeScrollingTextField r1 = textwarrior.android.FreeScrollingTextField.this
                r1.cut()
                goto L1e
            L19:
                textwarrior.android.FreeScrollingTextField r1 = textwarrior.android.FreeScrollingTextField.this
                r1.selectAll()
            L1e:
                r1 = 0
                return r1
            */
            throw new UnsupportedOperationException("Method not decompiled: textwarrior.android.FreeScrollingTextField.TextFieldInputConnection.performContextMenuAction(int):boolean");
        }

        public boolean isComposingStarted() {
            return this._isComposing;
        }

        @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
        public boolean setComposingText(CharSequence charSequence, int i) {
            Log.e("seComposing", "");
            this._isComposing = true;
            if (!FreeScrollingTextField.this._hDoc.isBatchEdit()) {
                FreeScrollingTextField.this._hDoc.beginBatchEdit();
            }
            TextFieldController textFieldController = FreeScrollingTextField.this._fieldController;
            int caretPosition = FreeScrollingTextField.this.getCaretPosition();
            int i2 = this._composingCharCount;
            textFieldController.replaceComposingText(caretPosition - i2, i2, charSequence.toString());
            this._composingCharCount = charSequence.length();
            if (i > 1) {
                FreeScrollingTextField.this._fieldController.moveCaret((FreeScrollingTextField.this._caretPosition + i) - 1);
            } else if (i <= 0) {
                FreeScrollingTextField.this._fieldController.moveCaret((FreeScrollingTextField.this._caretPosition - charSequence.length()) - i);
            }
            return true;
        }

        @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
        public boolean commitText(CharSequence charSequence, int i) {
            Log.e("commitText:", ((Object) charSequence) + "," + i + "," + this._composingCharCount);
            TextFieldController textFieldController = FreeScrollingTextField.this._fieldController;
            int caretPosition = FreeScrollingTextField.this.getCaretPosition();
            int i2 = this._composingCharCount;
            textFieldController.replaceComposingText(caretPosition - i2, i2, charSequence.toString());
            this._composingCharCount = 0;
            FreeScrollingTextField.this._hDoc.endBatchEdit();
            if (i > 1) {
                FreeScrollingTextField.this._fieldController.moveCaret((FreeScrollingTextField.this._caretPosition + i) - 1);
            } else if (i <= 0) {
                FreeScrollingTextField.this._fieldController.moveCaret((FreeScrollingTextField.this._caretPosition - charSequence.length()) - i);
            }
            this._isComposing = false;
            return true;
        }

        @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
        public boolean deleteSurroundingText(int i, int i2) {
            if (this._composingCharCount != 0) {
                Log.d("lua", "Warning: Implmentation of InputConnection.deleteSurroundingText will not skip composing text");
            }
            FreeScrollingTextField.this._fieldController.deleteAroundComposingText(i, i2);
            return true;
        }

        @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
        public boolean finishComposingText() {
            Log.e("finishComposing", "");
            resetComposingState();
            return true;
        }

        @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
        public int getCursorCapsMode(int i) {
            boolean z = true;
            if ((i & 8192) == 8192) {
                int i2 = FreeScrollingTextField.this._caretPosition - 1;
                if (i2 < 0 || Lexer.getLanguage().isWhitespace(FreeScrollingTextField.this._hDoc.charAt(i2))) {
                    return (i & 16384) == 16384 ? 24576 : 8192;
                }
            } else {
                Language language = Lexer.getLanguage();
                int i3 = 0;
                for (int i4 = FreeScrollingTextField.this._caretPosition - 1; i4 >= 0; i4--) {
                    char cCharAt = FreeScrollingTextField.this._hDoc.charAt(i4);
                    if (cCharAt == '\n') {
                        break;
                    }
                    if (!language.isWhitespace(cCharAt)) {
                        if (i3 != 0 && language.isSentenceTerminator(cCharAt)) {
                            break;
                        }
                        z = false;
                        break;
                    }
                    i3++;
                }
                if (z) {
                    return 16384;
                }
            }
            return 0;
        }

        @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
        public boolean beginBatchEdit() {
            Log.e("beginBatch", "");
            return super.beginBatchEdit();
        }

        @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
        public boolean endBatchEdit() {
            Log.e("endBatch", "");
            return super.endBatchEdit();
        }

        @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
        public boolean setSelection(int i, int i2) {
            Log.e("input", "setSelection:" + i + "," + i2);
            if (i == i2) {
                FreeScrollingTextField.this._fieldController.moveCaret(i);
            } else {
                FreeScrollingTextField.this._fieldController.setSelectionRange(i, i2 - i, false, true);
            }
            return true;
        }

        @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
        public ExtractedText getExtractedText(ExtractedTextRequest extractedTextRequest, int i) {
            ExtractedText extractedText = new ExtractedText();
            extractedText.selectionStart = FreeScrollingTextField.this.getSelectionStart();
            extractedText.selectionEnd = FreeScrollingTextField.this.getSelectionEnd();
            extractedText.flags = 1;
            extractedText.text = FreeScrollingTextField.this._hDoc;
            extractedText.startOffset = 2;
            return extractedText;
        }
    }

    static {
        SparseArray<String> sparseArray = new SparseArray<>();
        PICKER_SETS = sparseArray;
        sparseArray.put(65, "ÀÁÂÄÆÃÅĄĀ");
        PICKER_SETS.put(67, "ÇĆČ");
        PICKER_SETS.put(68, "Ď");
        PICKER_SETS.put(69, "ÈÉÊËĘĚĒ");
        PICKER_SETS.put(71, "Ğ");
        PICKER_SETS.put(76, "Ł");
        PICKER_SETS.put(73, "ÌÍÎÏĪİ");
        PICKER_SETS.put(78, "ÑŃŇ");
        PICKER_SETS.put(79, "ØŒÕÒÓÔÖŌ");
        PICKER_SETS.put(82, "Ř");
        PICKER_SETS.put(83, "ŚŠŞ");
        PICKER_SETS.put(84, "Ť");
        PICKER_SETS.put(85, "ÙÚÛÜŮŪ");
        PICKER_SETS.put(89, "ÝŸ");
        PICKER_SETS.put(90, "ŹŻŽ");
        PICKER_SETS.put(97, "àáâäæãåąā");
        PICKER_SETS.put(99, "çćč");
        PICKER_SETS.put(100, "ď");
        PICKER_SETS.put(101, "èéêëęěē");
        PICKER_SETS.put(103, "ğ");
        PICKER_SETS.put(105, "ìíîïīı");
        PICKER_SETS.put(108, "ł");
        PICKER_SETS.put(110, "ñńň");
        PICKER_SETS.put(111, "øœõòóôöō");
        PICKER_SETS.put(114, "ř");
        PICKER_SETS.put(115, "§ßśšş");
        PICKER_SETS.put(116, "ť");
        PICKER_SETS.put(117, "ùúûüůū");
        PICKER_SETS.put(121, "ýÿ");
        PICKER_SETS.put(122, "źżž");
        PICKER_SETS.put(61185, "…¥•®©±[]{}\\|");
        PICKER_SETS.put(47, "\\");
        PICKER_SETS.put(49, "¹½⅓¼⅛");
        PICKER_SETS.put(50, "²⅔");
        PICKER_SETS.put(51, "³¾⅜");
        PICKER_SETS.put(52, "⁴");
        PICKER_SETS.put(53, "⅝");
        PICKER_SETS.put(55, "⅞");
        PICKER_SETS.put(48, "ⁿ∅");
        PICKER_SETS.put(36, "¢£€¥₣₤₱");
        PICKER_SETS.put(37, "‰");
        PICKER_SETS.put(42, "†‡");
        PICKER_SETS.put(45, "–—");
        PICKER_SETS.put(43, "±");
        PICKER_SETS.put(40, "[{<");
        PICKER_SETS.put(41, "]}>");
        PICKER_SETS.put(33, "¡");
        PICKER_SETS.put(34, "“”«»˝");
        PICKER_SETS.put(63, "¿");
        PICKER_SETS.put(44, "‚„");
        PICKER_SETS.put(61, "≠≈∞");
        PICKER_SETS.put(60, "≤«‹");
        PICKER_SETS.put(62, "≥»›");
    }
}
