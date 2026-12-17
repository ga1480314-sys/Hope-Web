###### Class textwarrior.android.FreeScrollingTextField (textwarrior.android.FreeScrollingTextField)
.class public Ltextwarrior/android/FreeScrollingTextField;
.super Landroid/view/View;
.source "FreeScrollingTextField.java"

# interfaces
.implements Ltextwarrior/common/Document$TextFieldMetrics;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltextwarrior/android/FreeScrollingTextField$TextFieldController;,
        Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;,
        Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;
    }
.end annotation


# static fields
.field protected static BASE_TEXT_SIZE_PIXELS:I = 0x10

.field protected static DEFAULT_TAB_LENGTH_SPACES:I = 0x4

.field protected static EMPTY_CARET_WIDTH_SCALE:F = 0.75f

.field private static PICKER_SETS:Landroid/util/SparseArray; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SCROLL_DOWN:I = 0x1

.field public static final SCROLL_LEFT:I = 0x2

.field protected static SCROLL_PERIOD:J = 0xfaL

.field public static final SCROLL_RIGHT:I = 0x3

.field public static final SCROLL_UP:I = 0x0

.field protected static SEL_CARET_HEIGHT_SCALE:F = 0.5f


# instance fields
.field private _alphaWidth:I

.field private _autoCompete:Z

.field protected _autoCompletePanel:Ltextwarrior/android/AutoCompletePanel;

.field protected _autoIndentWidth:I

.field private _boldTypeface:Landroid/graphics/Typeface;

.field public _brush:Landroid/graphics/Paint;

.field private _brushLine:Landroid/graphics/Paint;

.field public _caretPosition:I

.field private _caretRow:I

.field private _caretSpan:Ltextwarrior/common/Pair;

.field private _caretX:I

.field private _caretY:I

.field private _clipboardManager:Landroid/text/ClipboardManager;

.field public _clipboardPanel:Ltextwarrior/android/ClipboardPanel;

.field protected _colorScheme:Ltextwarrior/common/ColorScheme;

.field private _defTypeface:Landroid/graphics/Typeface;

.field private _emoji:C

.field public _fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

.field protected _hDoc:Ltextwarrior/common/DocumentProvider;

.field private _inputConnection:Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;

.field protected _isAutoIndent:Z

.field protected _isEdited:Z

.field protected _isHighlightRow:Z

.field private _isLayout:Z

.field protected _isLongPressCaps:Z

.field private _italicTypeface:Landroid/graphics/Typeface;

.field private _leftOffset:I

.field protected _navMethod:Ltextwarrior/android/TouchNavigationMethod;

.field private _rowLis:Ltextwarrior/common/RowListener;

.field private final _scrollCaretDownTask:Ljava/lang/Runnable;

.field private final _scrollCaretLeftTask:Ljava/lang/Runnable;

.field private final _scrollCaretRightTask:Ljava/lang/Runnable;

.field private final _scrollCaretUpTask:Ljava/lang/Runnable;

.field private final _scroller:Landroid/widget/Scroller;

.field private _selModeLis:Ltextwarrior/android/OnSelectionChangedListener;

.field protected _selectionAnchor:I

.field protected _selectionEdge:I

.field private _showLineNumbers:Z

.field protected _showNonPrinting:Z

.field private _spaceWidth:I

.field protected _tabLength:I

.field public _textLis:Ltextwarrior/android/TextChangeListener;

.field private _topOffset:I

.field private _xExtent:I

.field private _zoomFactor:F

.field public isDark:Z

.field private mLastScroll:J

.field public nowLang:Ltextwarrior/common/Language$Type;

.field public themeCode:I

.field private userSelLis:Ltextwarrior/android/OnSelectionChangedListener;

.field public vCopyBored:Ltextwarrior/android/CopyBored;


# direct methods
.method public static synthetic $r8$lambda$KsfXk0pqWxfogJjXJ0jFxUH7n4w(Ltextwarrior/android/FreeScrollingTextField;ZII)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ltextwarrior/android/FreeScrollingTextField;->lambda$initView$0(ZII)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fget_autoCompete(Ltextwarrior/android/FreeScrollingTextField;)Z
    .registers 1

    iget-boolean p0, p0, Ltextwarrior/android/FreeScrollingTextField;->_autoCompete:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I
    .registers 1

    iget p0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretRow:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fget_caretSpan(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/common/Pair;
    .registers 1

    iget-object p0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretSpan:Ltextwarrior/common/Pair;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget_inputConnection(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;
    .registers 1

    iget-object p0, p0, Ltextwarrior/android/FreeScrollingTextField;->_inputConnection:Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget_rowLis(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/common/RowListener;
    .registers 1

    iget-object p0, p0, Ltextwarrior/android/FreeScrollingTextField;->_rowLis:Ltextwarrior/common/RowListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget_scrollCaretDownTask(Ltextwarrior/android/FreeScrollingTextField;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretDownTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget_scrollCaretLeftTask(Ltextwarrior/android/FreeScrollingTextField;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretLeftTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget_scrollCaretRightTask(Ltextwarrior/android/FreeScrollingTextField;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretRightTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget_scrollCaretUpTask(Ltextwarrior/android/FreeScrollingTextField;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretUpTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget_selModeLis(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/android/OnSelectionChangedListener;
    .registers 1

    iget-object p0, p0, Ltextwarrior/android/FreeScrollingTextField;->_selModeLis:Ltextwarrior/android/OnSelectionChangedListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fput_caretRow(Ltextwarrior/android/FreeScrollingTextField;I)V
    .registers 2

    iput p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretRow:I

    return-void
.end method

.method static bridge synthetic -$$Nest$minvalidateCaretRow(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 1

    invoke-direct {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidateCaretRow()V

    return-void
.end method

.method static bridge synthetic -$$Nest$minvalidateFromRow(Ltextwarrior/android/FreeScrollingTextField;I)V
    .registers 2

    invoke-direct {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->invalidateFromRow(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minvalidateRows(Ltextwarrior/android/FreeScrollingTextField;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->invalidateRows(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minvalidateSelectionRows(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 1

    invoke-direct {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidateSelectionRows()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmakeCharVisible(Ltextwarrior/android/FreeScrollingTextField;I)Z
    .registers 2

    invoke-direct {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->makeCharVisible(I)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 3489
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x41

    const-string v2, "\u00c0\u00c1\u00c2\u00c4\u00c6\u00c3\u00c5\u0104\u0100"

    .line 3492
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3493
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x43

    const-string v2, "\u00c7\u0106\u010c"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3494
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x44

    const-string v2, "\u010e"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3495
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x45

    const-string v2, "\u00c8\u00c9\u00ca\u00cb\u0118\u011a\u0112"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3496
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x47

    const-string v2, "\u011e"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3497
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x4c

    const-string v2, "\u0141"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3498
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x49

    const-string v2, "\u00cc\u00cd\u00ce\u00cf\u012a\u0130"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3499
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x4e

    const-string v2, "\u00d1\u0143\u0147"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3500
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x4f

    const-string v2, "\u00d8\u0152\u00d5\u00d2\u00d3\u00d4\u00d6\u014c"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3501
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x52

    const-string v2, "\u0158"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3502
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x53

    const-string v2, "\u015a\u0160\u015e"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3503
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x54

    const-string v2, "\u0164"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3504
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x55

    const-string v2, "\u00d9\u00da\u00db\u00dc\u016e\u016a"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3505
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x59

    const-string v2, "\u00dd\u0178"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3506
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x5a

    const-string v2, "\u0179\u017b\u017d"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3507
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x61

    const-string v2, "\u00e0\u00e1\u00e2\u00e4\u00e6\u00e3\u00e5\u0105\u0101"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3508
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x63

    const-string v2, "\u00e7\u0107\u010d"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3509
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x64

    const-string v2, "\u010f"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3510
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x65

    const-string v2, "\u00e8\u00e9\u00ea\u00eb\u0119\u011b\u0113"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3511
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x67

    const-string v2, "\u011f"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3512
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x69

    const-string v2, "\u00ec\u00ed\u00ee\u00ef\u012b\u0131"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3513
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x6c

    const-string v2, "\u0142"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3514
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x6e

    const-string v2, "\u00f1\u0144\u0148"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3515
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x6f

    const-string v2, "\u00f8\u0153\u00f5\u00f2\u00f3\u00f4\u00f6\u014d"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3516
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x72

    const-string v2, "\u0159"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3517
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x73

    const-string v2, "\u00a7\u00df\u015b\u0161\u015f"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3518
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x74

    const-string v2, "\u0165"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3519
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x75

    const-string v2, "\u00f9\u00fa\u00fb\u00fc\u016f\u016b"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3520
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x79

    const-string v2, "\u00fd\u00ff"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3521
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x7a

    const-string v2, "\u017a\u017c\u017e"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3522
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const v1, 0xef01

    const-string v2, "\u2026\u00a5\u2022\u00ae\u00a9\u00b1[]{}\\|"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3524
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x2f

    const-string v2, "\\"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3528
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x31

    const-string v2, "\u00b9\u00bd\u2153\u00bc\u215b"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3529
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x32

    const-string v2, "\u00b2\u2154"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3530
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x33

    const-string v2, "\u00b3\u00be\u215c"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3531
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x34

    const-string v2, "\u2074"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3532
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x35

    const-string v2, "\u215d"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3533
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x37

    const-string v2, "\u215e"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3534
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x30

    const-string v2, "\u207f\u2205"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3535
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x24

    const-string v2, "\u00a2\u00a3\u20ac\u00a5\u20a3\u20a4\u20b1"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3536
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x25

    const-string v2, "\u2030"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3537
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x2a

    const-string v2, "\u2020\u2021"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3538
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x2d

    const-string v2, "\u2013\u2014"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3539
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x2b

    const-string v2, "\u00b1"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3540
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x28

    const-string v2, "[{<"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3541
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x29

    const-string v2, "]}>"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3542
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x21

    const-string v2, "\u00a1"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3543
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x22

    const-string v2, "\u201c\u201d\u00ab\u00bb\u02dd"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3544
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x3f

    const-string v2, "\u00bf"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3545
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x2c

    const-string v2, "\u201a\u201e"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3549
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x3d

    const-string v2, "\u2260\u2248\u221e"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3550
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x3c

    const-string v2, "\u2264\u00ab\u2039"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3551
    sget-object v0, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    const/16 v1, 0x3e

    const-string v2, "\u2265\u00bb\u203a"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 211
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 129
    sget-object v0, Ltextwarrior/common/Language$Type;->TEXT:Ltextwarrior/common/Language$Type;

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->nowLang:Ltextwarrior/common/Language$Type;

    const/4 v0, 0x0

    .line 130
    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_isEdited:Z

    .line 140
    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 141
    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretRow:I

    const/4 v1, -0x1

    .line 142
    iput v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    .line 143
    iput v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    .line 148
    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_xExtent:I

    .line 149
    sget v2, Ltextwarrior/android/FreeScrollingTextField;->DEFAULT_TAB_LENGTH_SPACES:I

    iput v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_tabLength:I

    .line 150
    new-instance v2, Ltextwarrior/common/ColorSchemeLight;

    invoke-direct {v2}, Ltextwarrior/common/ColorSchemeLight;-><init>()V

    iput-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    .line 151
    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_isHighlightRow:Z

    .line 152
    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_showNonPrinting:Z

    const/4 v2, 0x1

    .line 154
    iput-boolean v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_isAutoIndent:Z

    const/4 v3, 0x4

    .line 155
    iput v3, p0, Ltextwarrior/android/FreeScrollingTextField;->_autoIndentWidth:I

    .line 156
    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_isLongPressCaps:Z

    .line 167
    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_leftOffset:I

    .line 169
    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_showLineNumbers:Z

    .line 171
    iput-boolean v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_autoCompete:Z

    const/high16 v2, 0x3f800000    # 1.0f

    .line 176
    iput v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_zoomFactor:F

    .line 186
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    iput-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_defTypeface:Landroid/graphics/Typeface;

    .line 188
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    iput-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_boldTypeface:Landroid/graphics/Typeface;

    .line 190
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v3, 0x2

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    iput-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_italicTypeface:Landroid/graphics/Typeface;

    .line 192
    new-instance v2, Ltextwarrior/common/Pair;

    invoke-direct {v2, v0, v0}, Ltextwarrior/common/Pair;-><init>(II)V

    iput-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretSpan:Ltextwarrior/common/Pair;

    .line 206
    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->isDark:Z

    .line 208
    iput v1, p0, Ltextwarrior/android/FreeScrollingTextField;->themeCode:I

    .line 1642
    new-instance v0, Ltextwarrior/android/FreeScrollingTextField$3;

    invoke-direct {v0, p0}, Ltextwarrior/android/FreeScrollingTextField$3;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretDownTask:Ljava/lang/Runnable;

    .line 1652
    new-instance v0, Ltextwarrior/android/FreeScrollingTextField$4;

    invoke-direct {v0, p0}, Ltextwarrior/android/FreeScrollingTextField$4;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretUpTask:Ljava/lang/Runnable;

    .line 1662
    new-instance v0, Ltextwarrior/android/FreeScrollingTextField$5;

    invoke-direct {v0, p0}, Ltextwarrior/android/FreeScrollingTextField$5;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretLeftTask:Ljava/lang/Runnable;

    .line 1673
    new-instance v0, Ltextwarrior/android/FreeScrollingTextField$6;

    invoke-direct {v0, p0}, Ltextwarrior/android/FreeScrollingTextField$6;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretRightTask:Ljava/lang/Runnable;

    .line 212
    new-instance v0, Ltextwarrior/common/DocumentProvider;

    invoke-direct {v0, p0}, Ltextwarrior/common/DocumentProvider;-><init>(Ltextwarrior/common/Document$TextFieldMetrics;)V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    .line 213
    new-instance v0, Ltextwarrior/android/TouchNavigationMethod;

    invoke-direct {v0, p0}, Ltextwarrior/android/TouchNavigationMethod;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    .line 214
    new-instance v0, Landroid/widget/Scroller;

    invoke-direct {v0, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scroller:Landroid/widget/Scroller;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    .line 218
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 129
    sget-object p2, Ltextwarrior/common/Language$Type;->TEXT:Ltextwarrior/common/Language$Type;

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->nowLang:Ltextwarrior/common/Language$Type;

    const/4 p2, 0x0

    .line 130
    iput-boolean p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_isEdited:Z

    .line 140
    iput p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 141
    iput p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretRow:I

    const/4 v0, -0x1

    .line 142
    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    .line 143
    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    .line 148
    iput p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_xExtent:I

    .line 149
    sget v1, Ltextwarrior/android/FreeScrollingTextField;->DEFAULT_TAB_LENGTH_SPACES:I

    iput v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_tabLength:I

    .line 150
    new-instance v1, Ltextwarrior/common/ColorSchemeLight;

    invoke-direct {v1}, Ltextwarrior/common/ColorSchemeLight;-><init>()V

    iput-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    .line 151
    iput-boolean p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_isHighlightRow:Z

    .line 152
    iput-boolean p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_showNonPrinting:Z

    const/4 v1, 0x1

    .line 154
    iput-boolean v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_isAutoIndent:Z

    const/4 v2, 0x4

    .line 155
    iput v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_autoIndentWidth:I

    .line 156
    iput-boolean p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_isLongPressCaps:Z

    .line 167
    iput p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_leftOffset:I

    .line 169
    iput-boolean p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_showLineNumbers:Z

    .line 171
    iput-boolean v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_autoCompete:Z

    const/high16 v1, 0x3f800000    # 1.0f

    .line 176
    iput v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_zoomFactor:F

    .line 186
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    iput-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_defTypeface:Landroid/graphics/Typeface;

    .line 188
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    iput-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_boldTypeface:Landroid/graphics/Typeface;

    .line 190
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_italicTypeface:Landroid/graphics/Typeface;

    .line 192
    new-instance v1, Ltextwarrior/common/Pair;

    invoke-direct {v1, p2, p2}, Ltextwarrior/common/Pair;-><init>(II)V

    iput-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretSpan:Ltextwarrior/common/Pair;

    .line 206
    iput-boolean p2, p0, Ltextwarrior/android/FreeScrollingTextField;->isDark:Z

    .line 208
    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField;->themeCode:I

    .line 1642
    new-instance p2, Ltextwarrior/android/FreeScrollingTextField$3;

    invoke-direct {p2, p0}, Ltextwarrior/android/FreeScrollingTextField$3;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretDownTask:Ljava/lang/Runnable;

    .line 1652
    new-instance p2, Ltextwarrior/android/FreeScrollingTextField$4;

    invoke-direct {p2, p0}, Ltextwarrior/android/FreeScrollingTextField$4;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretUpTask:Ljava/lang/Runnable;

    .line 1662
    new-instance p2, Ltextwarrior/android/FreeScrollingTextField$5;

    invoke-direct {p2, p0}, Ltextwarrior/android/FreeScrollingTextField$5;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretLeftTask:Ljava/lang/Runnable;

    .line 1673
    new-instance p2, Ltextwarrior/android/FreeScrollingTextField$6;

    invoke-direct {p2, p0}, Ltextwarrior/android/FreeScrollingTextField$6;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretRightTask:Ljava/lang/Runnable;

    .line 219
    new-instance p2, Ltextwarrior/common/DocumentProvider;

    invoke-direct {p2, p0}, Ltextwarrior/common/DocumentProvider;-><init>(Ltextwarrior/common/Document$TextFieldMetrics;)V

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    .line 220
    new-instance p2, Ltextwarrior/android/TouchNavigationMethod;

    invoke-direct {p2, p0}, Ltextwarrior/android/TouchNavigationMethod;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    .line 221
    new-instance p2, Landroid/widget/Scroller;

    invoke-direct {p2, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_scroller:Landroid/widget/Scroller;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    .line 225
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 129
    sget-object p2, Ltextwarrior/common/Language$Type;->TEXT:Ltextwarrior/common/Language$Type;

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->nowLang:Ltextwarrior/common/Language$Type;

    const/4 p2, 0x0

    .line 130
    iput-boolean p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_isEdited:Z

    .line 140
    iput p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 141
    iput p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretRow:I

    const/4 p3, -0x1

    .line 142
    iput p3, p0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    .line 143
    iput p3, p0, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    .line 148
    iput p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_xExtent:I

    .line 149
    sget v0, Ltextwarrior/android/FreeScrollingTextField;->DEFAULT_TAB_LENGTH_SPACES:I

    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_tabLength:I

    .line 150
    new-instance v0, Ltextwarrior/common/ColorSchemeLight;

    invoke-direct {v0}, Ltextwarrior/common/ColorSchemeLight;-><init>()V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    .line 151
    iput-boolean p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_isHighlightRow:Z

    .line 152
    iput-boolean p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_showNonPrinting:Z

    const/4 v0, 0x1

    .line 154
    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_isAutoIndent:Z

    const/4 v1, 0x4

    .line 155
    iput v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_autoIndentWidth:I

    .line 156
    iput-boolean p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_isLongPressCaps:Z

    .line 167
    iput p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_leftOffset:I

    .line 169
    iput-boolean p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_showLineNumbers:Z

    .line 171
    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_autoCompete:Z

    const/high16 v0, 0x3f800000    # 1.0f

    .line 176
    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_zoomFactor:F

    .line 186
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_defTypeface:Landroid/graphics/Typeface;

    .line 188
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_boldTypeface:Landroid/graphics/Typeface;

    .line 190
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_italicTypeface:Landroid/graphics/Typeface;

    .line 192
    new-instance v0, Ltextwarrior/common/Pair;

    invoke-direct {v0, p2, p2}, Ltextwarrior/common/Pair;-><init>(II)V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretSpan:Ltextwarrior/common/Pair;

    .line 206
    iput-boolean p2, p0, Ltextwarrior/android/FreeScrollingTextField;->isDark:Z

    .line 208
    iput p3, p0, Ltextwarrior/android/FreeScrollingTextField;->themeCode:I

    .line 1642
    new-instance p2, Ltextwarrior/android/FreeScrollingTextField$3;

    invoke-direct {p2, p0}, Ltextwarrior/android/FreeScrollingTextField$3;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretDownTask:Ljava/lang/Runnable;

    .line 1652
    new-instance p2, Ltextwarrior/android/FreeScrollingTextField$4;

    invoke-direct {p2, p0}, Ltextwarrior/android/FreeScrollingTextField$4;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretUpTask:Ljava/lang/Runnable;

    .line 1662
    new-instance p2, Ltextwarrior/android/FreeScrollingTextField$5;

    invoke-direct {p2, p0}, Ltextwarrior/android/FreeScrollingTextField$5;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretLeftTask:Ljava/lang/Runnable;

    .line 1673
    new-instance p2, Ltextwarrior/android/FreeScrollingTextField$6;

    invoke-direct {p2, p0}, Ltextwarrior/android/FreeScrollingTextField$6;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretRightTask:Ljava/lang/Runnable;

    .line 226
    new-instance p2, Ltextwarrior/common/DocumentProvider;

    invoke-direct {p2, p0}, Ltextwarrior/common/DocumentProvider;-><init>(Ltextwarrior/common/Document$TextFieldMetrics;)V

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    .line 227
    new-instance p2, Ltextwarrior/android/TouchNavigationMethod;

    invoke-direct {p2, p0}, Ltextwarrior/android/TouchNavigationMethod;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    .line 228
    new-instance p2, Landroid/widget/Scroller;

    invoke-direct {p2, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_scroller:Landroid/widget/Scroller;

    return-void
.end method

.method private doOptionHighlightRow(Landroid/graphics/Canvas;)V
    .registers 6

    .line 828
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_isHighlightRow:Z

    if-eqz v0, :cond_38

    .line 829
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretRow:I

    invoke-virtual {p0, v0}, Ltextwarrior/android/FreeScrollingTextField;->getPaintBaseline(I)I

    .line 830
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    .line 831
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    sget-object v3, Ltextwarrior/common/ColorScheme$Colorable;->LINE_HIGHLIGHT:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {v2, v3}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 833
    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_xExtent:I

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getContentWidth()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v2, 0x0

    .line 835
    iget v3, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretY:I

    invoke-direct {p0, p1, v2, v3, v1}, Ltextwarrior/android/FreeScrollingTextField;->drawTextBackground(Landroid/graphics/Canvas;III)V

    .line 836
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    const/high16 v1, -0x78000000

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 837
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    :cond_38
    return-void
.end method

.method private drawCaret(Landroid/graphics/Canvas;II)V
    .registers 7

    .line 921
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    .line 922
    iput p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretX:I

    .line 923
    iput p3, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretY:I

    .line 925
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->CARET_DISABLED:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {v1, v2}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result v1

    .line 926
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 929
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getWidth()I

    move-result v1

    const/16 v2, 0x2d0

    if-le v1, v2, :cond_21

    const/4 v1, 0x4

    goto :goto_22

    :cond_21
    const/4 v1, 0x3

    :goto_22
    add-int/lit8 p2, p2, -0x1

    .line 930
    invoke-direct {p0, p1, p2, p3, v1}, Ltextwarrior/android/FreeScrollingTextField;->drawTextBackground(Landroid/graphics/Canvas;III)V

    .line 931
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private drawChar(Landroid/graphics/Canvas;CII)I
    .registers 28

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    .line 842
    iget-object v4, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getColor()I

    move-result v4

    .line 843
    invoke-virtual {v0, v1, v2}, Ltextwarrior/android/FreeScrollingTextField;->getAdvance(CI)I

    move-result v5

    .line 845
    invoke-virtual/range {p0 .. p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v6

    if-gt v2, v6, :cond_23

    invoke-virtual/range {p0 .. p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v6

    invoke-virtual/range {p0 .. p0}, Ltextwarrior/android/FreeScrollingTextField;->getContentWidth()I

    move-result v7

    add-int/2addr v6, v7

    if-ge v2, v6, :cond_da

    :cond_23
    sparse-switch v1, :sswitch_data_dc

    .line 880
    iget-char v4, v0, Ltextwarrior/android/FreeScrollingTextField;->_emoji:C

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v4, :cond_c1

    const/4 v8, 0x2

    new-array v10, v8, [C

    aput-char v4, v10, v7

    aput-char v1, v10, v6

    const/4 v11, 0x0

    const/4 v12, 0x2

    int-to-float v13, v2

    int-to-float v14, v3

    .line 881
    iget-object v15, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    move-object/from16 v9, p1

    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    .line 882
    iput-char v7, v0, Ltextwarrior/android/FreeScrollingTextField;->_emoji:C

    goto/16 :goto_da

    .line 849
    :sswitch_42
    iput-char v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_emoji:C

    goto/16 :goto_da

    .line 852
    :sswitch_46
    iget-boolean v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_showNonPrinting:Z

    if-eqz v1, :cond_6b

    .line 853
    iget-object v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    iget-object v6, v0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    sget-object v7, Ltextwarrior/common/ColorScheme$Colorable;->NON_PRINTING_GLYPH:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {v6, v7}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    const-string v8, "\u00b7"

    const/4 v9, 0x0

    const/4 v10, 0x1

    int-to-float v11, v2

    int-to-float v12, v3

    .line 854
    iget-object v13, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    move-object/from16 v7, p1

    invoke-virtual/range {v7 .. v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    .line 855
    iget-object v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    goto/16 :goto_da

    :cond_6b
    const-string v7, " "

    const/4 v8, 0x0

    const/4 v9, 0x1

    int-to-float v10, v2

    int-to-float v11, v3

    .line 858
    iget-object v12, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    goto :goto_da

    .line 864
    :sswitch_79
    iget-boolean v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_showNonPrinting:Z

    if-eqz v1, :cond_da

    .line 865
    iget-object v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    iget-object v6, v0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    sget-object v7, Ltextwarrior/common/ColorScheme$Colorable;->NON_PRINTING_GLYPH:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {v6, v7}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    const-string v8, "\u21b5"

    const/4 v9, 0x0

    const/4 v10, 0x1

    int-to-float v11, v2

    int-to-float v12, v3

    .line 866
    iget-object v13, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    move-object/from16 v7, p1

    invoke-virtual/range {v7 .. v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    .line 867
    iget-object v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_da

    .line 872
    :sswitch_9d
    iget-boolean v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_showNonPrinting:Z

    if-eqz v1, :cond_da

    .line 873
    iget-object v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    iget-object v6, v0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    sget-object v7, Ltextwarrior/common/ColorScheme$Colorable;->NON_PRINTING_GLYPH:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {v6, v7}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    const-string v8, "\u00bb"

    const/4 v9, 0x0

    const/4 v10, 0x1

    int-to-float v11, v2

    int-to-float v12, v3

    .line 874
    iget-object v13, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    move-object/from16 v7, p1

    invoke-virtual/range {v7 .. v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    .line 875
    iget-object v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_da

    :cond_c1
    new-array v4, v6, [C

    aput-char v1, v4, v7

    const/16 v18, 0x0

    const/16 v19, 0x1

    int-to-float v1, v2

    int-to-float v2, v3

    .line 886
    iget-object v3, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    move-object/from16 v16, p1

    move-object/from16 v17, v4

    move/from16 v20, v1

    move/from16 v21, v2

    move-object/from16 v22, v3

    invoke-virtual/range {v16 .. v22}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    :cond_da
    :goto_da
    return v5

    nop

    :sswitch_data_dc
    .sparse-switch
        0x9 -> :sswitch_9d
        0xa -> :sswitch_79
        0x20 -> :sswitch_46
        0xd83c -> :sswitch_42
        0xd83d -> :sswitch_42
        0xffff -> :sswitch_79
    .end sparse-switch
.end method

.method private drawLineNum(Landroid/graphics/Canvas;Ljava/lang/String;II)I
    .registers 6

    int-to-float p3, p3

    int-to-float p4, p4

    .line 938
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brushLine:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/4 p1, 0x0

    return p1
.end method

.method private drawSelectedText(Landroid/graphics/Canvas;CII)I
    .registers 10

    .line 906
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    .line 907
    invoke-virtual {p0, p2}, Ltextwarrior/android/FreeScrollingTextField;->getAdvance(C)I

    move-result v1

    .line 909
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    sget-object v4, Ltextwarrior/common/ColorScheme$Colorable;->SELECTION_BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {v3, v4}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 910
    invoke-direct {p0, p1, p3, p4, v1}, Ltextwarrior/android/FreeScrollingTextField;->drawTextBackground(Landroid/graphics/Canvas;III)V

    .line 912
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    sget-object v4, Ltextwarrior/common/ColorScheme$Colorable;->SELECTION_FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {v3, v4}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 913
    invoke-direct {p0, p1, p2, p3, p4}, Ltextwarrior/android/FreeScrollingTextField;->drawChar(Landroid/graphics/Canvas;CII)I

    .line 915
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    return v1
.end method

.method private drawTextBackground(Landroid/graphics/Canvas;III)V
    .registers 12

    .line 897
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    int-to-float v2, p2

    .line 898
    iget v1, v0, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    add-int/2addr v1, p3

    int-to-float v3, v1

    add-int/2addr p2, p4

    int-to-float v4, p2

    iget p2, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    add-int/2addr p3, p2

    int-to-float v5, p3

    iget-object v6, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private getBeginPaintRow(Landroid/graphics/Canvas;)I
    .registers 3

    .line 577
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getClipBounds()Landroid/graphics/Rect;

    move-result-object p1

    .line 578
    iget p1, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v0

    div-int/2addr p1, v0

    return p1
.end method

.method private getEndPaintRow(Landroid/graphics/Canvas;)I
    .registers 3

    .line 587
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getClipBounds()Landroid/graphics/Rect;

    move-result-object p1

    .line 588
    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v0

    div-int/2addr p1, v0

    return p1
.end method

.method private handleLongPressCaps(C)V
    .registers 4

    .line 2158
    invoke-static {p1}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/lit8 v1, v1, -0x1

    .line 2159
    invoke-virtual {v0, v1}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v0

    if-ne p1, v0, :cond_23

    .line 2160
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->onPrintableChar(C)V

    .line 2161
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    invoke-virtual {v0, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->onPrintableChar(C)V

    goto :goto_28

    .line 2164
    :cond_23
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->onPrintableChar(C)V

    :goto_28
    return-void
.end method

.method private handleLongPressDialogDisplay(C)V
    .registers 5

    .line 2172
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 2173
    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v0

    goto :goto_16

    :cond_15
    move v0, p1

    .line 2175
    :goto_16
    sget-object v1, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_29

    .line 2177
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->stopTextComposing()V

    .line 2178
    invoke-direct {p0, v0, v2}, Ltextwarrior/android/FreeScrollingTextField;->showCharacterPicker(Ljava/lang/String;Z)V

    goto :goto_2e

    .line 2181
    :cond_29
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->onPrintableChar(C)V

    :goto_2e
    return-void
.end method

.method private handleNavigationKey(ILandroid/view/KeyEvent;)V
    .registers 5

    .line 2132
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->isSelectText()Z

    move-result v0

    if-nez v0, :cond_17

    .line 2133
    invoke-direct {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidateCaretRow()V

    .line 2134
    iget-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->setSelectText(Z)V

    goto :goto_2b

    .line 2135
    :cond_17
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result p2

    if-nez p2, :cond_2b

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->isSelectText()Z

    move-result p2

    if-eqz p2, :cond_2b

    .line 2136
    invoke-direct {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidateSelectionRows()V

    .line 2137
    iget-object p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p2, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->setSelectText(Z)V

    :cond_2b
    :goto_2b
    packed-switch p1, :pswitch_data_48

    goto :goto_46

    .line 2142
    :pswitch_2f
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretRight(Z)V

    goto :goto_46

    .line 2145
    :pswitch_35
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretLeft(Z)V

    goto :goto_46

    .line 2148
    :pswitch_3b
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretDown()V

    goto :goto_46

    .line 2151
    :pswitch_41
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretUp()V

    :goto_46
    return-void

    nop

    :pswitch_data_48
    .packed-switch 0x13
        :pswitch_41
        :pswitch_3b
        :pswitch_35
        :pswitch_2f
    .end packed-switch
.end method

.method private invalidateCaretRow()V
    .registers 3

    .line 1127
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretRow:I

    add-int/lit8 v1, v0, 0x1

    invoke-direct {p0, v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->invalidateRows(II)V

    return-void
.end method

.method private invalidateFromRow(I)V
    .registers 6

    const/4 v0, 0x0

    if-ltz p1, :cond_5

    const/4 v1, 0x1

    goto :goto_6

    :cond_5
    move v1, v0

    :goto_6
    const-string v2, "Invalid startRow"

    .line 1108
    invoke-static {v1, v2}, Ltextwarrior/common/TextWarriorException;->assertVerbose(ZLjava/lang/String;)V

    .line 1111
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    invoke-virtual {v1}, Ltextwarrior/android/TouchNavigationMethod;->getCaretBloat()Landroid/graphics/Rect;

    move-result-object v1

    .line 1115
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v2

    .line 1116
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v3

    mul-int/2addr p1, v3

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingTop()I

    move-result v3

    add-int/2addr p1, v3

    .line 1117
    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, v2, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    sub-int/2addr p1, v1

    .line 1118
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1122
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getWidth()I

    move-result v2

    add-int/2addr v1, v2

    .line 1123
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v2

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    .line 1120
    invoke-super {p0, v0, p1, v1, v2}, Landroid/view/View;->invalidate(IIII)V

    return-void
.end method

.method private invalidateRows(II)V
    .registers 7

    const/4 v0, 0x0

    if-gt p1, p2, :cond_7

    if-ltz p1, :cond_7

    const/4 v1, 0x1

    goto :goto_8

    :cond_7
    move v1, v0

    :goto_8
    const-string v2, "Invalid startRow and/or endRow"

    .line 1086
    invoke-static {v1, v2}, Ltextwarrior/common/TextWarriorException;->assertVerbose(ZLjava/lang/String;)V

    .line 1089
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    invoke-virtual {v1}, Ltextwarrior/android/TouchNavigationMethod;->getCaretBloat()Landroid/graphics/Rect;

    move-result-object v1

    .line 1093
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v2

    .line 1094
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v3

    mul-int/2addr p1, v3

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingTop()I

    move-result v3

    add-int/2addr p1, v3

    .line 1095
    iget v3, v1, Landroid/graphics/Rect;->top:I

    iget v2, v2, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    sub-int/2addr p1, v2

    .line 1096
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1100
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v2

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    .line 1101
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v3

    mul-int/2addr p2, v3

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingTop()I

    move-result v3

    add-int/2addr p2, v3

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p2, v1

    .line 1098
    invoke-super {p0, v0, p1, v2, p2}, Landroid/view/View;->invalidate(IIII)V

    return-void
.end method

.method private invalidateSelectionRows()V
    .registers 4

    .line 1131
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    invoke-virtual {v0, v1}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v0

    .line 1132
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    invoke-virtual {v1, v2}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 1134
    invoke-direct {p0, v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->invalidateRows(II)V

    return-void
.end method

.method private final isPointInView(II)Z
    .registers 4

    if-ltz p1, :cond_12

    .line 2257
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getWidth()I

    move-result v0

    if-ge p1, v0, :cond_12

    if-ltz p2, :cond_12

    .line 2258
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getHeight()I

    move-result p1

    if-ge p2, p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method

.method private synthetic lambda$initView$0(ZII)V
    .registers 5

    .line 331
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->userSelLis:Ltextwarrior/android/OnSelectionChangedListener;

    invoke-interface {v0, p1, p2, p3}, Ltextwarrior/android/OnSelectionChangedListener;->onSelectionChanged(ZII)V

    if-eqz p1, :cond_d

    .line 333
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_clipboardPanel:Ltextwarrior/android/ClipboardPanel;

    invoke-virtual {p1}, Ltextwarrior/android/ClipboardPanel;->show()V

    goto :goto_12

    .line 335
    :cond_d
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_clipboardPanel:Ltextwarrior/android/ClipboardPanel;

    invoke-virtual {p1}, Ltextwarrior/android/ClipboardPanel;->hide()V

    :goto_12
    return-void
.end method

.method private makeCharColumnVisible(I)I
    .registers 5

    .line 1195
    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->getCharExtent(I)Ltextwarrior/common/Pair;

    move-result-object p1

    .line 1197
    invoke-virtual {p1}, Ltextwarrior/common/Pair;->getFirst()I

    move-result v0

    .line 1198
    invoke-virtual {p1}, Ltextwarrior/common/Pair;->getSecond()I

    move-result p1

    .line 1200
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getContentWidth()I

    move-result v2

    add-int/2addr v1, v2

    if-le p1, v1, :cond_22

    .line 1201
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v1

    sub-int/2addr p1, v1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getContentWidth()I

    move-result v1

    sub-int/2addr p1, v1

    goto :goto_23

    :cond_22
    const/4 p1, 0x0

    .line 1204
    :goto_23
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v1

    iget v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_alphaWidth:I

    add-int/2addr v1, v2

    if-ge v0, v1, :cond_35

    .line 1205
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result p1

    sub-int/2addr v0, p1

    iget p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_alphaWidth:I

    sub-int p1, v0, p1

    :cond_35
    return p1
.end method

.method private makeCharRowVisible(I)I
    .registers 4

    .line 1173
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0, p1}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result p1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v0

    mul-int/2addr p1, v0

    .line 1174
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v0

    add-int/2addr v0, p1

    .line 1176
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v1

    if-ge p1, v1, :cond_1c

    .line 1177
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v0

    sub-int/2addr p1, v0

    goto :goto_34

    .line 1179
    :cond_1c
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result p1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getContentHeight()I

    move-result v1

    add-int/2addr p1, v1

    if-le v0, p1, :cond_33

    .line 1180
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result p1

    sub-int/2addr v0, p1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getContentHeight()I

    move-result p1

    sub-int p1, v0, p1

    goto :goto_34

    :cond_33
    const/4 p1, 0x0

    :goto_34
    return p1
.end method

.method private makeCharVisible(I)Z
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p1, :cond_e

    .line 1147
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    .line 1148
    invoke-virtual {v2}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v2

    if-ge p1, v2, :cond_e

    move v2, v0

    goto :goto_f

    :cond_e
    move v2, v1

    :goto_f
    const-string v3, "Invalid charOffset given"

    .line 1147
    invoke-static {v2, v3}, Ltextwarrior/common/TextWarriorException;->assertVerbose(ZLjava/lang/String;)V

    .line 1150
    invoke-direct {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->makeCharRowVisible(I)I

    move-result v2

    .line 1151
    invoke-direct {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->makeCharColumnVisible(I)I

    move-result v3

    if-nez v2, :cond_21

    if-nez v3, :cond_21

    return v1

    :cond_21
    if-eqz p1, :cond_26

    .line 1158
    invoke-virtual {p0, v3, v2}, Ltextwarrior/android/FreeScrollingTextField;->scrollBy(II)V

    :cond_26
    return v0
.end method

.method private reachedNextSpan(ILtextwarrior/common/Pair;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p2, :cond_4

    goto :goto_b

    .line 1876
    :cond_4
    invoke-virtual {p2}, Ltextwarrior/common/Pair;->getFirst()I

    move-result p2

    if-ne p1, p2, :cond_b

    const/4 v0, 0x1

    :cond_b
    :goto_b
    return v0
.end method

.method private realDraw(Landroid/graphics/Canvas;)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 617
    invoke-direct/range {p0 .. p1}, Ltextwarrior/android/FreeScrollingTextField;->getBeginPaintRow(Landroid/graphics/Canvas;)I

    move-result v1

    .line 618
    iget-object v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v2, v1}, Ltextwarrior/common/DocumentProvider;->getLineOffset(I)I

    move-result v8

    if-gez v8, :cond_11

    return-void

    .line 623
    :cond_11
    invoke-direct/range {p0 .. p1}, Ltextwarrior/android/FreeScrollingTextField;->getBeginPaintRow(Landroid/graphics/Canvas;)I

    move-result v9

    .line 624
    invoke-virtual/range {p0 .. p0}, Ltextwarrior/android/FreeScrollingTextField;->isWordWrap()Z

    move-result v2

    const/4 v10, 0x1

    if-eqz v2, :cond_24

    iget-object v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v2, v8}, Ltextwarrior/common/DocumentProvider;->findLineNumber(I)I

    move-result v2

    add-int/2addr v2, v10

    goto :goto_26

    :cond_24
    add-int/lit8 v2, v9, 0x1

    :goto_26
    move v11, v2

    .line 626
    iget-boolean v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_showLineNumbers:Z

    const/4 v12, 0x0

    if-eqz v2, :cond_4b

    .line 627
    iget-object v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_brushLine:Landroid/graphics/Paint;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v4}, Ltextwarrior/common/DocumentProvider;->getRowCount()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    float-to-int v2, v2

    iput v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_leftOffset:I

    goto :goto_4d

    .line 631
    :cond_4b
    iput v12, v0, Ltextwarrior/android/FreeScrollingTextField;->_leftOffset:I

    .line 638
    :goto_4d
    iget-object v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v2}, Ltextwarrior/common/DocumentProvider;->getSpans()Ljava/util/List;

    move-result-object v13

    .line 642
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v10

    const-string v3, "No spans to paint in TextWarrior.paint()"

    invoke-static {v2, v3}, Ltextwarrior/common/TextWarriorException;->assertVerbose(ZLjava/lang/String;)V

    .line 644
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6b

    .line 645
    new-instance v2, Ltextwarrior/common/Pair;

    invoke-direct {v2, v12, v12}, Ltextwarrior/common/Pair;-><init>(II)V

    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 646
    :cond_6b
    invoke-interface {v13, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ltextwarrior/common/Pair;

    move v3, v10

    .line 650
    :goto_72
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_84

    add-int/lit8 v4, v3, 0x1

    .line 651
    invoke-interface {v13, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ltextwarrior/common/Pair;

    move-object v15, v3

    move/from16 v16, v4

    goto :goto_87

    :cond_84
    move/from16 v16, v3

    const/4 v15, 0x0

    :goto_87
    if-eqz v15, :cond_94

    .line 658
    invoke-virtual {v15}, Ltextwarrior/common/Pair;->getFirst()I

    move-result v3

    if-le v3, v8, :cond_90

    goto :goto_94

    :cond_90
    move-object v2, v15

    move/from16 v3, v16

    goto :goto_72

    .line 660
    :cond_94
    :goto_94
    invoke-virtual {v2}, Ltextwarrior/common/Pair;->getSecond()I

    move-result v6

    .line 663
    invoke-virtual {v2}, Ltextwarrior/common/Pair;->getSecond()I

    move-result v3

    const/16 v5, 0x1e

    if-eq v3, v10, :cond_b2

    if-eq v3, v5, :cond_aa

    .line 671
    iget-object v3, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    iget-object v4, v0, Ltextwarrior/android/FreeScrollingTextField;->_defTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    goto :goto_b9

    .line 668
    :cond_aa
    iget-object v3, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    iget-object v4, v0, Ltextwarrior/android/FreeScrollingTextField;->_italicTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    goto :goto_b9

    .line 665
    :cond_b2
    iget-object v3, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    iget-object v4, v0, Ltextwarrior/android/FreeScrollingTextField;->_boldTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 673
    :goto_b9
    iget-object v3, v0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    invoke-virtual {v2}, Ltextwarrior/common/Pair;->getSecond()I

    move-result v2

    invoke-virtual {v3, v2}, Ltextwarrior/common/ColorScheme;->getTokenColor(I)I

    move-result v2

    .line 674
    iget-object v3, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 679
    invoke-direct/range {p0 .. p1}, Ltextwarrior/android/FreeScrollingTextField;->getEndPaintRow(Landroid/graphics/Canvas;)I

    move-result v4

    .line 681
    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->getPaintBaseline(I)I

    move-result v17

    .line 682
    invoke-direct/range {p0 .. p1}, Ltextwarrior/android/FreeScrollingTextField;->getEndPaintRow(Landroid/graphics/Canvas;)I

    move-result v1

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->getPaintBaseline(I)I

    .line 684
    invoke-interface {v13}, Ljava/util/List;->size()I

    .line 688
    iget-object v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {v1, v2}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result v1

    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 689
    iget-object v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1}, Ltextwarrior/common/DocumentProvider;->getRowCount()I

    move-result v3

    .line 690
    iget-boolean v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_showLineNumbers:Z

    if-eqz v1, :cond_13e

    .line 691
    iget-object v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_brushLine:Landroid/graphics/Paint;

    iget-object v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    sget-object v5, Ltextwarrior/common/ColorScheme$Colorable;->NON_PRINTING_GLYPH:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {v2, v5}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 692
    iget-object v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_brushLine:Landroid/graphics/Paint;

    const/high16 v2, 0x40400000    # 3.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 693
    iget-object v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_brushLine:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 694
    iget v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_leftOffset:I

    iget v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_spaceWidth:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    int-to-float v2, v1

    invoke-virtual/range {p0 .. p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v1

    int-to-float v5, v1

    iget v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_leftOffset:I

    iget v14, v0, Ltextwarrior/android/FreeScrollingTextField;->_spaceWidth:I

    div-int/lit8 v14, v14, 0x2

    sub-int/2addr v1, v14

    int-to-float v14, v1

    invoke-virtual/range {p0 .. p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Ltextwarrior/android/FreeScrollingTextField;->getHeight()I

    move-result v19

    add-int v1, v1, v19

    int-to-float v1, v1

    iget-object v12, v0, Ltextwarrior/android/FreeScrollingTextField;->_brushLine:Landroid/graphics/Paint;

    move/from16 v20, v1

    move-object/from16 v1, p1

    move/from16 v21, v3

    move v3, v5

    move v5, v4

    move v4, v14

    move v14, v5

    move/from16 v5, v20

    move/from16 v18, v9

    move v9, v6

    move-object v6, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_144

    :cond_13e
    move/from16 v21, v3

    move v14, v4

    move/from16 v18, v9

    move v9, v6

    .line 696
    :goto_144
    iget-object v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1, v8}, Ltextwarrior/common/DocumentProvider;->seekChar(I)I

    if-eq v9, v10, :cond_155

    const/16 v1, 0x1e

    if-eq v9, v1, :cond_152

    .line 707
    iget-object v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_defTypeface:Landroid/graphics/Typeface;

    goto :goto_159

    .line 704
    :cond_152
    iget-object v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_italicTypeface:Landroid/graphics/Typeface;

    goto :goto_159

    :cond_155
    const/16 v1, 0x1e

    .line 701
    iget-object v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_boldTypeface:Landroid/graphics/Typeface;

    .line 710
    :goto_159
    iget-object v3, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move v6, v9

    move/from16 v3, v17

    move/from16 v9, v18

    const/4 v4, 0x0

    :goto_164
    if-gt v9, v14, :cond_23c

    .line 727
    iget-object v5, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v5, v9}, Ltextwarrior/common/DocumentProvider;->getRowSize(I)I

    move-result v5

    move/from16 v12, v21

    if-lt v9, v12, :cond_172

    goto/16 :goto_23c

    .line 732
    :cond_172
    iget-boolean v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_showLineNumbers:Z

    if-eqz v1, :cond_182

    if-eq v11, v4, :cond_182

    .line 734
    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    .line 735
    invoke-direct {v0, v7, v1, v4, v3}, Ltextwarrior/android/FreeScrollingTextField;->drawLineNum(Landroid/graphics/Canvas;Ljava/lang/String;II)I

    move v4, v11

    goto :goto_183

    :cond_182
    const/4 v1, 0x0

    .line 737
    :goto_183
    iget v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_leftOffset:I

    move/from16 v17, v4

    move-object v10, v15

    move/from16 v4, v16

    move v15, v8

    move v8, v6

    const/4 v6, 0x0

    :goto_18d
    if-ge v6, v5, :cond_210

    .line 743
    invoke-direct {v0, v15, v10}, Ltextwarrior/android/FreeScrollingTextField;->reachedNextSpan(ILtextwarrior/common/Pair;)Z

    move-result v18

    if-eqz v18, :cond_1e1

    .line 747
    invoke-virtual {v10}, Ltextwarrior/common/Pair;->getSecond()I

    move-result v10

    if-eq v8, v10, :cond_1c1

    const/4 v8, 0x1

    if-eq v10, v8, :cond_1a8

    const/16 v8, 0x1e

    if-eq v10, v8, :cond_1a5

    .line 759
    iget-object v8, v0, Ltextwarrior/android/FreeScrollingTextField;->_defTypeface:Landroid/graphics/Typeface;

    goto :goto_1aa

    .line 756
    :cond_1a5
    iget-object v8, v0, Ltextwarrior/android/FreeScrollingTextField;->_italicTypeface:Landroid/graphics/Typeface;

    goto :goto_1aa

    .line 753
    :cond_1a8
    iget-object v8, v0, Ltextwarrior/android/FreeScrollingTextField;->_boldTypeface:Landroid/graphics/Typeface;

    :goto_1aa
    if-eq v2, v8, :cond_1b2

    .line 763
    iget-object v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-object v2, v8

    .line 767
    :cond_1b2
    iget-object v8, v0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    invoke-virtual {v8, v10}, Ltextwarrior/common/ColorScheme;->getTokenColor(I)I

    move-result v8

    move-object/from16 v18, v2

    .line 768
    iget-object v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setColor(I)V

    move-object/from16 v2, v18

    .line 771
    :cond_1c1
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v8

    if-ge v4, v8, :cond_1da

    add-int/lit8 v8, v4, 0x1

    .line 772
    invoke-interface {v13, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ltextwarrior/common/Pair;

    move-object/from16 v18, v2

    const/16 v16, 0x1

    move/from16 v22, v10

    move-object v10, v4

    move v4, v8

    move/from16 v8, v22

    goto :goto_1e5

    :cond_1da
    move-object/from16 v18, v2

    move v8, v10

    const/4 v10, 0x0

    const/16 v16, 0x1

    goto :goto_1e5

    :cond_1e1
    const/16 v16, 0x1

    move-object/from16 v18, v2

    .line 780
    :goto_1e5
    iget v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    if-ne v15, v2, :cond_1ec

    .line 781
    invoke-direct {v0, v7, v1, v3}, Ltextwarrior/android/FreeScrollingTextField;->drawCaret(Landroid/graphics/Canvas;II)V

    .line 784
    :cond_1ec
    iget-object v2, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v2, v15}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v2

    move/from16 v20, v4

    .line 786
    iget-object v4, v0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v4, v15}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->inSelectionRange(I)Z

    move-result v4

    if-eqz v4, :cond_201

    .line 787
    invoke-direct {v0, v7, v2, v1, v3}, Ltextwarrior/android/FreeScrollingTextField;->drawSelectedText(Landroid/graphics/Canvas;CII)I

    move-result v2

    goto :goto_205

    .line 789
    :cond_201
    invoke-direct {v0, v7, v2, v1, v3}, Ltextwarrior/android/FreeScrollingTextField;->drawChar(Landroid/graphics/Canvas;CII)I

    move-result v2

    :goto_205
    add-int/2addr v1, v2

    add-int/lit8 v15, v15, 0x1

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v2, v18

    move/from16 v4, v20

    goto/16 :goto_18d

    :cond_210
    const/16 v16, 0x1

    .line 804
    iget-object v5, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    add-int/lit8 v6, v15, -0x1

    invoke-virtual {v5, v6}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v5

    const/16 v6, 0xa

    if-ne v5, v6, :cond_220

    add-int/lit8 v11, v11, 0x1

    .line 807
    :cond_220
    invoke-virtual/range {p0 .. p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v5

    add-int/2addr v3, v5

    .line 808
    iget v5, v0, Ltextwarrior/android/FreeScrollingTextField;->_xExtent:I

    if-le v1, v5, :cond_22b

    .line 810
    iput v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_xExtent:I

    :cond_22b
    add-int/lit8 v9, v9, 0x1

    move v6, v8

    move/from16 v21, v12

    move v8, v15

    const/16 v1, 0x1e

    move-object v15, v10

    move/from16 v10, v16

    move/from16 v16, v4

    move/from16 v4, v17

    goto/16 :goto_164

    .line 814
    :cond_23c
    :goto_23c
    invoke-direct/range {p0 .. p1}, Ltextwarrior/android/FreeScrollingTextField;->doOptionHighlightRow(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private resetView()V
    .registers 3

    const/4 v0, 0x0

    .line 404
    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 405
    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretRow:I

    .line 406
    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_xExtent:I

    .line 407
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v1, v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->setSelectText(Z)V

    .line 408
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->stopTextComposing()V

    .line 409
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1}, Ltextwarrior/common/DocumentProvider;->clearSpans()V

    .line 410
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getContentWidth()I

    move-result v1

    if-gtz v1, :cond_24

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result v1

    if-nez v1, :cond_29

    .line 411
    :cond_24
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1}, Ltextwarrior/common/DocumentProvider;->analyzeWordWrap()V

    .line 413
    :cond_29
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_rowLis:Ltextwarrior/common/RowListener;

    invoke-interface {v1, v0}, Ltextwarrior/common/RowListener;->onRowChange(I)V

    .line 414
    invoke-virtual {p0, v0, v0}, Ltextwarrior/android/FreeScrollingTextField;->scrollTo(II)V

    return-void
.end method

.method private showCharacterPicker(Ljava/lang/String;Z)V
    .registers 11

    .line 2194
    new-instance v6, Landroid/text/SpannableStringBuilder;

    invoke-direct {v6}, Landroid/text/SpannableStringBuilder;-><init>()V

    const/4 v0, 0x0

    .line 2195
    invoke-static {v6, v0}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    .line 2197
    new-instance v7, Landroid/text/method/CharacterPickerDialog;

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v5, 0x1

    move-object v0, v7

    move-object v2, p0

    move-object v3, v6

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Landroid/text/method/CharacterPickerDialog;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/text/Editable;Ljava/lang/String;Z)V

    .line 2200
    new-instance p1, Ltextwarrior/android/FreeScrollingTextField$7;

    invoke-direct {p1, p0, v6, p2}, Ltextwarrior/android/FreeScrollingTextField$7;-><init>(Ltextwarrior/android/FreeScrollingTextField;Landroid/text/SpannableStringBuilder;Z)V

    invoke-virtual {v7, p1}, Landroid/text/method/CharacterPickerDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 2211
    invoke-virtual {v7}, Landroid/text/method/CharacterPickerDialog;->show()V

    return-void
.end method

.method private useAllDimensions(I)I
    .registers 4

    .line 529
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 530
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    if-eq v0, v1, :cond_18

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_18

    const-string p1, "MeasureSpec cannot be UNSPECIFIED. Setting dimensions to max."

    .line 534
    invoke-static {p1}, Ltextwarrior/common/TextWarriorException;->fail(Ljava/lang/String;)V

    const p1, 0x7fffffff

    :cond_18
    return p1
.end method


# virtual methods
.method autoScrollCaret(I)Z
    .registers 5

    const/4 v0, 0x1

    if-eqz p1, :cond_5a

    if-eq p1, v0, :cond_49

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2f

    const/4 v1, 0x3

    if-eq p1, v1, :cond_11

    const-string p1, "Invalid scroll direction"

    .line 1601
    invoke-static {p1}, Ltextwarrior/common/TextWarriorException;->fail(Ljava/lang/String;)V

    goto :goto_6b

    .line 1593
    :cond_11
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretRightTask:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1594
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->caretOnEOF()Z

    move-result p1

    if-nez p1, :cond_6b

    iget p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretRow:I

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/2addr v2, v0

    .line 1595
    invoke-virtual {v1, v2}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v1

    if-ne p1, v1, :cond_6b

    .line 1596
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretRightTask:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->post(Ljava/lang/Runnable;)Z

    goto :goto_6c

    .line 1585
    :cond_2f
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretLeftTask:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1586
    iget p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    if-lez p1, :cond_6b

    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretRow:I

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    sub-int/2addr p1, v0

    .line 1587
    invoke-virtual {v2, p1}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result p1

    if-ne v1, p1, :cond_6b

    .line 1588
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretLeftTask:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->post(Ljava/lang/Runnable;)Z

    goto :goto_6c

    .line 1578
    :cond_49
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretDownTask:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1579
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->caretOnLastRowOfFile()Z

    move-result p1

    if-nez p1, :cond_6b

    .line 1580
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretDownTask:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->post(Ljava/lang/Runnable;)Z

    goto :goto_6c

    .line 1571
    :cond_5a
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretUpTask:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1572
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->caretOnFirstRowOfFile()Z

    move-result p1

    if-nez p1, :cond_6b

    .line 1573
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretUpTask:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->post(Ljava/lang/Runnable;)Z

    goto :goto_6c

    :cond_6b
    :goto_6b
    const/4 v0, 0x0

    :goto_6c
    return v0
.end method

.method public cancelSpanning()V
    .registers 2

    .line 1884
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->cancelSpanning()V

    return-void
.end method

.method protected caretOnEOF()Z
    .registers 4

    .line 1773
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ne v0, v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v2, 0x0

    :goto_e
    return v2
.end method

.method protected caretOnFirstRowOfFile()Z
    .registers 2

    .line 1765
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretRow:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method protected caretOnLastRowOfFile()Z
    .registers 4

    .line 1769
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretRow:I

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1}, Ltextwarrior/common/DocumentProvider;->getRowCount()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ne v0, v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v2, 0x0

    :goto_e
    return v2
.end method

.method public changeText()V
    .registers 1

    return-void
.end method

.method public computeScroll()V
    .registers 3

    .line 1481
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 1482
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_scroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getCurrY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->scrollTo(II)V

    .line 1483
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->postInvalidate()V

    :cond_1a
    return-void
.end method

.method protected computeVerticalScrollOffset()I
    .registers 2

    .line 1470
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v0

    return v0
.end method

.method protected computeVerticalScrollRange()I
    .registers 3

    .line 1475
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->getRowCount()I

    move-result v0

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method coordToCharIndex(II)I
    .registers 12

    .line 1307
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v0

    div-int/2addr p2, v0

    .line 1308
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->getRowCount()I

    move-result v0

    const/4 v1, 0x1

    if-le p2, v0, :cond_16

    .line 1309
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result p1

    sub-int/2addr p1, v1

    return p1

    .line 1311
    :cond_16
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0, p2}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v0

    if-gez v0, :cond_20

    const/4 p1, -0x1

    return p1

    :cond_20
    if-gez p1, :cond_23

    return v0

    .line 1321
    :cond_23
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v2, p2}, Ltextwarrior/common/DocumentProvider;->getRow(I)Ljava/lang/String;

    move-result-object p2

    .line 1323
    iget v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_leftOffset:I

    .line 1328
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_32
    if-ge v5, v3, :cond_71

    .line 1330
    invoke-virtual {p2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    sparse-switch v7, :sswitch_data_7c

    if-eqz v6, :cond_66

    move v6, v4

    goto :goto_6b

    :sswitch_3f
    const/4 v6, 0x2

    new-array v8, v6, [C

    aput-char v7, v8, v4

    add-int/lit8 v7, v5, 0x1

    .line 1336
    invoke-virtual {p2, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    aput-char v7, v8, v1

    .line 1337
    iget-object v7, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v4, v6}, Landroid/graphics/Paint;->measureText([CII)F

    move-result v6

    float-to-int v6, v6

    add-int/2addr v2, v6

    move v6, v1

    goto :goto_6b

    .line 1344
    :sswitch_56
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getSpaceAdvance()I

    move-result v7

    goto :goto_64

    .line 1341
    :sswitch_5b
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getEOLAdvance()I

    move-result v7

    goto :goto_64

    .line 1347
    :sswitch_60
    invoke-virtual {p0, v2}, Ltextwarrior/android/FreeScrollingTextField;->getTabAdvance(I)I

    move-result v7

    :goto_64
    add-int/2addr v2, v7

    goto :goto_6b

    .line 1353
    :cond_66
    invoke-virtual {p0, v7}, Ltextwarrior/android/FreeScrollingTextField;->getCharAdvance(C)I

    move-result v7

    goto :goto_64

    :goto_6b
    if-lt v2, p1, :cond_6e

    goto :goto_71

    :cond_6e
    add-int/lit8 v5, v5, 0x1

    goto :goto_32

    .line 1365
    :cond_71
    :goto_71
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v5, p1, :cond_79

    add-int/2addr v0, v5

    return v0

    :cond_79
    add-int/2addr v0, v5

    sub-int/2addr v0, v1

    return v0

    :sswitch_data_7c
    .sparse-switch
        0x9 -> :sswitch_60
        0xa -> :sswitch_5b
        0x20 -> :sswitch_56
        0xd83c -> :sswitch_3f
        0xd83d -> :sswitch_3f
        0xffff -> :sswitch_5b
    .end sparse-switch
.end method

.method coordToCharIndexStrict(II)I
    .registers 13

    .line 1385
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v0

    div-int/2addr p2, v0

    .line 1386
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0, p2}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v0

    const/4 v1, -0x1

    if-ltz v0, :cond_67

    if-gez p1, :cond_11

    goto :goto_67

    .line 1393
    :cond_11
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v2, p2}, Ltextwarrior/common/DocumentProvider;->getRow(I)Ljava/lang/String;

    move-result-object p2

    .line 1400
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    move v6, v5

    :goto_1f
    if-ge v4, v2, :cond_5f

    .line 1402
    invoke-virtual {p2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    sparse-switch v7, :sswitch_data_68

    if-eqz v6, :cond_54

    move v6, v3

    goto :goto_59

    :sswitch_2c
    const/4 v6, 0x2

    new-array v8, v6, [C

    aput-char v7, v8, v3

    add-int/lit8 v7, v4, 0x1

    .line 1408
    invoke-virtual {p2, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/4 v9, 0x1

    aput-char v7, v8, v9

    .line 1409
    iget-object v7, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v3, v6}, Landroid/graphics/Paint;->measureText([CII)F

    move-result v6

    float-to-int v6, v6

    add-int/2addr v5, v6

    move v6, v9

    goto :goto_59

    .line 1416
    :sswitch_44
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getSpaceAdvance()I

    move-result v7

    goto :goto_52

    .line 1413
    :sswitch_49
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getEOLAdvance()I

    move-result v7

    goto :goto_52

    .line 1419
    :sswitch_4e
    invoke-virtual {p0, v5}, Ltextwarrior/android/FreeScrollingTextField;->getTabAdvance(I)I

    move-result v7

    :goto_52
    add-int/2addr v5, v7

    goto :goto_59

    .line 1425
    :cond_54
    invoke-virtual {p0, v7}, Ltextwarrior/android/FreeScrollingTextField;->getCharAdvance(C)I

    move-result v7

    goto :goto_52

    :goto_59
    if-lt v5, p1, :cond_5c

    goto :goto_5f

    :cond_5c
    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    .line 1436
    :cond_5f
    :goto_5f
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v4, p1, :cond_67

    add-int/2addr v0, v4

    return v0

    :cond_67
    :goto_67
    return v1

    :sswitch_data_68
    .sparse-switch
        0x9 -> :sswitch_4e
        0xa -> :sswitch_49
        0x20 -> :sswitch_44
        0xd83c -> :sswitch_2c
        0xd83d -> :sswitch_2c
        0xffff -> :sswitch_49
    .end sparse-switch
.end method

.method public copy()V
    .registers 3

    .line 1849
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    if-eq v0, v1, :cond_d

    .line 1850
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_clipboardManager:Landroid/text/ClipboardManager;

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->copy(Landroid/text/ClipboardManager;)V

    :cond_d
    const/4 v0, 0x0

    .line 1851
    invoke-virtual {p0, v0}, Ltextwarrior/android/FreeScrollingTextField;->selectText(Z)V

    return-void
.end method

.method public copy(Landroid/text/ClipboardManager;)V
    .registers 3

    .line 1865
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->copy(Landroid/text/ClipboardManager;)V

    return-void
.end method

.method public createDocumentProvider()Ltextwarrior/common/DocumentProvider;
    .registers 3

    .line 434
    new-instance v0, Ltextwarrior/common/DocumentProvider;

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-direct {v0, v1}, Ltextwarrior/common/DocumentProvider;-><init>(Ltextwarrior/common/DocumentProvider;)V

    return-object v0
.end method

.method public cut()V
    .registers 3

    .line 1844
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    if-eq v0, v1, :cond_d

    .line 1845
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_clipboardManager:Landroid/text/ClipboardManager;

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->cut(Landroid/text/ClipboardManager;)V

    :cond_d
    return-void
.end method

.method public cut(Landroid/text/ClipboardManager;)V
    .registers 3

    .line 1861
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->cut(Landroid/text/ClipboardManager;)V

    return-void
.end method

.method flingScroll(II)V
    .registers 12

    .line 1537
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scroller:Landroid/widget/Scroller;

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v2

    const/4 v5, 0x0

    .line 1538
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getMaxScrollX()I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getMaxScrollY()I

    move-result v8

    move v3, p1

    move v4, p2

    .line 1537
    invoke-virtual/range {v0 .. v8}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 1540
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->postInvalidate()V

    return-void
.end method

.method public focusCaret()V
    .registers 2

    .line 1750
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-direct {p0, v0}, Ltextwarrior/android/FreeScrollingTextField;->makeCharVisible(I)Z

    return-void
.end method

.method public focusSelectionEnd()V
    .registers 3

    .line 1840
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->focusSelection(Z)V

    return-void
.end method

.method public focusSelectionStart()V
    .registers 3

    .line 1836
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->focusSelection(Z)V

    return-void
.end method

.method public format()V
    .registers 6

    const/4 v0, 0x0

    .line 294
    invoke-virtual {p0, v0}, Ltextwarrior/android/FreeScrollingTextField;->selectText(Z)V

    .line 296
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1}, Ltextwarrior/common/DocumentProvider;->beginBatchEdit()V

    .line 297
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    invoke-virtual {v1, v0, v2, v3, v4}, Ltextwarrior/common/DocumentProvider;->deleteAt(IIJ)V

    .line 298
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    const-string v2, ""

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    invoke-virtual {v1, v2, v0, v3, v4}, Ltextwarrior/common/DocumentProvider;->insertBefore([CIJ)V

    .line 299
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->endBatchEdit()V

    .line 300
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->respan()V

    .line 301
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidate()V

    return-void
.end method

.method public getAdvance(C)I
    .registers 7

    const/4 v0, 0x0

    sparse-switch p1, :sswitch_data_32

    .line 977
    iget-char v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_emoji:C

    const/4 v2, 0x1

    if-eqz v1, :cond_26

    const/4 v3, 0x2

    new-array v4, v3, [C

    aput-char v1, v4, v0

    aput-char p1, v4, v2

    .line 980
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v0, v3}, Landroid/graphics/Paint;->measureText([CII)F

    move-result p1

    goto :goto_30

    .line 967
    :sswitch_17
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getSpaceAdvance()I

    move-result v0

    goto :goto_31

    .line 971
    :sswitch_1c
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getEOLAdvance()I

    move-result v0

    goto :goto_31

    .line 974
    :sswitch_21
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getTabAdvance()I

    move-result v0

    goto :goto_31

    :cond_26
    new-array v1, v2, [C

    aput-char p1, v1, v0

    .line 984
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2}, Landroid/graphics/Paint;->measureText([CII)F

    move-result p1

    :goto_30
    float-to-int v0, p1

    :goto_31
    :sswitch_31
    return v0

    :sswitch_data_32
    .sparse-switch
        0x9 -> :sswitch_21
        0xa -> :sswitch_1c
        0x20 -> :sswitch_17
        0xd83c -> :sswitch_31
        0xd83d -> :sswitch_31
        0xffff -> :sswitch_1c
    .end sparse-switch
.end method

.method public getAdvance(CI)I
    .registers 7

    const/4 v0, 0x0

    sparse-switch p1, :sswitch_data_32

    .line 1011
    iget-char p2, p0, Ltextwarrior/android/FreeScrollingTextField;->_emoji:C

    const/4 v1, 0x1

    if-eqz p2, :cond_26

    const/4 v2, 0x2

    new-array v3, v2, [C

    aput-char p2, v3, v0

    aput-char p1, v3, v1

    .line 1014
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v0, v2}, Landroid/graphics/Paint;->measureText([CII)F

    move-result p1

    goto :goto_30

    .line 1001
    :sswitch_17
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getSpaceAdvance()I

    move-result v0

    goto :goto_31

    .line 1005
    :sswitch_1c
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getEOLAdvance()I

    move-result v0

    goto :goto_31

    .line 1008
    :sswitch_21
    invoke-virtual {p0, p2}, Ltextwarrior/android/FreeScrollingTextField;->getTabAdvance(I)I

    move-result v0

    goto :goto_31

    :cond_26
    new-array p2, v1, [C

    aput-char p1, p2, v0

    .line 1018
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v1}, Landroid/graphics/Paint;->measureText([CII)F

    move-result p1

    :goto_30
    float-to-int v0, p1

    :goto_31
    :sswitch_31
    return v0

    :sswitch_data_32
    .sparse-switch
        0x9 -> :sswitch_21
        0xa -> :sswitch_1c
        0x20 -> :sswitch_17
        0xd83c -> :sswitch_31
        0xd83d -> :sswitch_31
        0xffff -> :sswitch_1c
    .end sparse-switch
.end method

.method public getAutoIndentWidth()I
    .registers 2

    .line 247
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_autoIndentWidth:I

    return v0
.end method

.method getBoundingBox(I)Landroid/graphics/Rect;
    .registers 6

    if-ltz p1, :cond_2d

    .line 1271
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v0

    if-lt p1, v0, :cond_b

    goto :goto_2d

    .line 1275
    :cond_b
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0, p1}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v0

    .line 1276
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v1

    mul-int/2addr v0, v1

    .line 1277
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v1

    add-int/2addr v1, v0

    .line 1279
    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->getCharExtent(I)Ltextwarrior/common/Pair;

    move-result-object p1

    .line 1280
    invoke-virtual {p1}, Ltextwarrior/common/Pair;->getFirst()I

    move-result v2

    .line 1281
    invoke-virtual {p1}, Ltextwarrior/common/Pair;->getSecond()I

    move-result p1

    .line 1283
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, v2, v0, p1, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v3

    .line 1272
    :cond_2d
    :goto_2d
    new-instance p1, Landroid/graphics/Rect;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0, v0, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p1
.end method

.method public getCaretPosition()I
    .registers 2

    .line 1693
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    return v0
.end method

.method public getCaretRow()I
    .registers 2

    .line 1689
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretRow:I

    return v0
.end method

.method public getCaretX()I
    .registers 2

    .line 257
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretX:I

    return v0
.end method

.method public getCaretY()I
    .registers 2

    .line 252
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretY:I

    return v0
.end method

.method public getCharAdvance(C)I
    .registers 5

    const/4 v0, 0x1

    new-array v1, v0, [C

    const/4 v2, 0x0

    aput-char p1, v1, v2

    .line 1029
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0}, Landroid/graphics/Paint;->measureText([CII)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method protected getCharExtent(I)Ltextwarrior/common/Pair;
    .registers 13

    .line 1218
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0, p1}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v0

    .line 1219
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1, v0}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v1

    .line 1220
    iget v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_leftOffset:I

    .line 1223
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v3, v0}, Ltextwarrior/common/DocumentProvider;->getRow(I)Ljava/lang/String;

    move-result-object v0

    .line 1226
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    move v5, v2

    move v6, v4

    move v7, v6

    :goto_1c
    add-int v8, v1, v6

    if-gt v8, p1, :cond_61

    if-ge v6, v3, :cond_61

    .line 1228
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v2

    sparse-switch v2, :sswitch_data_68

    if-eqz v7, :cond_56

    move v7, v4

    move v2, v5

    goto :goto_5b

    :sswitch_2e
    const/4 v7, 0x2

    new-array v8, v7, [C

    aput-char v2, v8, v4

    add-int/lit8 v2, v6, 0x1

    .line 1235
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/4 v9, 0x1

    aput-char v2, v8, v9

    .line 1236
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v2, v8, v4, v7}, Landroid/graphics/Paint;->measureText([CII)F

    move-result v2

    float-to-int v2, v2

    add-int/2addr v2, v5

    move v7, v9

    goto :goto_5b

    .line 1243
    :sswitch_46
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getSpaceAdvance()I

    move-result v2

    goto :goto_54

    .line 1240
    :sswitch_4b
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getEOLAdvance()I

    move-result v2

    goto :goto_54

    .line 1246
    :sswitch_50
    invoke-virtual {p0, v5}, Ltextwarrior/android/FreeScrollingTextField;->getTabAdvance(I)I

    move-result v2

    :goto_54
    add-int/2addr v2, v5

    goto :goto_5b

    .line 1252
    :cond_56
    invoke-virtual {p0, v2}, Ltextwarrior/android/FreeScrollingTextField;->getCharAdvance(C)I

    move-result v2

    goto :goto_54

    :goto_5b
    add-int/lit8 v6, v6, 0x1

    move v10, v5

    move v5, v2

    move v2, v10

    goto :goto_1c

    .line 1257
    :cond_61
    new-instance p1, Ltextwarrior/common/Pair;

    invoke-direct {p1, v2, v5}, Ltextwarrior/common/Pair;-><init>(II)V

    return-object p1

    nop

    :sswitch_data_68
    .sparse-switch
        0x9 -> :sswitch_50
        0xa -> :sswitch_4b
        0x20 -> :sswitch_46
        0xd83c -> :sswitch_2e
        0xd83d -> :sswitch_2e
        0xffff -> :sswitch_4b
    .end sparse-switch
.end method

.method public getColorScheme()Ltextwarrior/common/ColorScheme;
    .registers 2

    .line 1287
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    return-object v0
.end method

.method protected getColumn(I)I
    .registers 5

    .line 1757
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0, p1}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v0

    if-ltz v0, :cond_a

    const/4 v1, 0x1

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    const-string v2, "Invalid char offset given to getColumn"

    .line 1758
    invoke-static {v1, v2}, Ltextwarrior/common/TextWarriorException;->assertVerbose(ZLjava/lang/String;)V

    .line 1760
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1, v0}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v0

    sub-int/2addr p1, v0

    return p1
.end method

.method protected getContentHeight()I
    .registers 3

    .line 556
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method protected getContentWidth()I
    .registers 3

    .line 560
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method protected getEOLAdvance()I
    .registers 6

    .line 1044
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_showNonPrinting:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    .line 1045
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    const-string v3, "\u21b5"

    invoke-virtual {v0, v3, v2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v0

    :goto_e
    float-to-int v0, v0

    return v0

    .line 1049
    :cond_10
    sget v0, Ltextwarrior/android/FreeScrollingTextField;->EMPTY_CARET_WIDTH_SCALE:F

    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    const-string v4, " "

    invoke-virtual {v3, v4, v2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v1

    mul-float/2addr v0, v1

    goto :goto_e
.end method

.method public getLeftOffset()I
    .registers 2

    .line 278
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_leftOffset:I

    return v0
.end method

.method public getLength()I
    .registers 2

    .line 306
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v0

    return v0
.end method

.method getMaxScrollX()I
    .registers 3

    .line 1451
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->isWordWrap()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1452
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_leftOffset:I

    return v0

    .line 1454
    :cond_9
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_xExtent:I

    .line 1455
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getContentWidth()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    invoke-virtual {v1}, Ltextwarrior/android/TouchNavigationMethod;->getCaretBloat()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v1

    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_alphaWidth:I

    add-int/2addr v0, v1

    const/4 v1, 0x0

    .line 1454
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method getMaxScrollY()I
    .registers 3

    .line 1464
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    .line 1465
    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->getRowCount()I

    move-result v0

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getContentHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    invoke-virtual {v1}, Ltextwarrior/android/TouchNavigationMethod;->getCaretBloat()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, v1

    const/4 v1, 0x0

    .line 1464
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method protected getNumVisibleRows()I
    .registers 5

    .line 541
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getContentHeight()I

    move-result v0

    int-to-double v0, v0

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v2

    int-to-double v2, v2

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    return v0
.end method

.method public getPaintBaseline(I)I
    .registers 4

    .line 595
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    add-int/lit8 p1, p1, 0x1

    .line 596
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v1

    mul-int/2addr p1, v1

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    sub-int/2addr p1, v0

    return p1
.end method

.method public final getRowWidth()I
    .registers 3

    .line 945
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getContentWidth()I

    move-result v0

    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_leftOffset:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public getSelectionEnd()I
    .registers 2

    .line 1829
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    if-gez v0, :cond_6

    .line 1830
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    :cond_6
    return v0
.end method

.method public getSelectionStart()I
    .registers 2

    .line 1822
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    if-gez v0, :cond_6

    .line 1823
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    :cond_6
    return v0
.end method

.method protected getSpaceAdvance()I
    .registers 5

    .line 1034
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_showNonPrinting:Z

    if-eqz v0, :cond_10

    .line 1035
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "\u00b7"

    invoke-virtual {v0, v3, v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v0

    float-to-int v0, v0

    return v0

    .line 1039
    :cond_10
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_spaceWidth:I

    return v0
.end method

.method protected getTabAdvance()I
    .registers 6

    .line 1054
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_showNonPrinting:Z

    if-eqz v0, :cond_13

    .line 1055
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_tabLength:I

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, "\u00b7"

    invoke-virtual {v1, v4, v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v1

    float-to-int v1, v1

    :goto_11
    mul-int/2addr v0, v1

    return v0

    .line 1059
    :cond_13
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_tabLength:I

    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_spaceWidth:I

    goto :goto_11
.end method

.method protected getTabAdvance(I)I
    .registers 6

    .line 1064
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_showNonPrinting:Z

    if-eqz v0, :cond_13

    .line 1065
    iget p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_tabLength:I

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "\u00b7"

    invoke-virtual {v0, v3, v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v0

    float-to-int v0, v0

    :goto_11
    mul-int/2addr p1, v0

    return p1

    .line 1071
    :cond_13
    :try_start_13
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_leftOffset:I

    sub-int/2addr p1, v0

    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_spaceWidth:I

    div-int/2addr p1, v0

    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_tabLength:I

    rem-int/2addr p1, v1
    :try_end_1c
    .catch Ljava/lang/ArithmeticException; {:try_start_13 .. :try_end_1c} :catch_1f

    sub-int/2addr v1, p1

    mul-int/2addr v1, v0

    return v1

    .line 1076
    :catch_1f
    iget p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_tabLength:I

    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_spaceWidth:I

    goto :goto_11
.end method

.method public getTextSize()F
    .registers 2

    .line 283
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    return v0
.end method

.method public getTopOffset()I
    .registers 2

    .line 237
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_topOffset:I

    return v0
.end method

.method public getUiState()Landroid/os/Parcelable;
    .registers 2

    .line 2301
    new-instance v0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;

    invoke-direct {v0, p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    return-object v0
.end method

.method public getZoom()F
    .registers 2

    .line 1953
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_zoomFactor:F

    return v0
.end method

.method public hasLayout()Z
    .registers 2

    .line 567
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getWidth()I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public inSelectionRange(I)Z
    .registers 3

    .line 1818
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->inSelectionRange(I)Z

    move-result p1

    return p1
.end method

.method public initView()V
    .registers 4

    .line 310
    new-instance v0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-direct {v0, p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    .line 311
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/text/ClipboardManager;

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_clipboardManager:Landroid/text/ClipboardManager;

    .line 312
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 313
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 314
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    sget v2, Ltextwarrior/android/FreeScrollingTextField;->BASE_TEXT_SIZE_PIXELS:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 315
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brushLine:Landroid/graphics/Paint;

    .line 316
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 317
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brushLine:Landroid/graphics/Paint;

    sget v2, Ltextwarrior/android/FreeScrollingTextField;->BASE_TEXT_SIZE_PIXELS:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 319
    invoke-virtual {p0, v1}, Ltextwarrior/android/FreeScrollingTextField;->setLongClickable(Z)V

    .line 320
    invoke-virtual {p0, v1}, Ltextwarrior/android/FreeScrollingTextField;->setFocusableInTouchMode(Z)V

    .line 321
    invoke-virtual {p0, v1}, Ltextwarrior/android/FreeScrollingTextField;->setHapticFeedbackEnabled(Z)V

    .line 323
    new-instance v0, Ltextwarrior/android/FreeScrollingTextField$1;

    invoke-direct {v0, p0}, Ltextwarrior/android/FreeScrollingTextField$1;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_rowLis:Ltextwarrior/common/RowListener;

    .line 330
    new-instance v0, Ltextwarrior/android/FreeScrollingTextField$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Ltextwarrior/android/FreeScrollingTextField$$ExternalSyntheticLambda0;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_selModeLis:Ltextwarrior/android/OnSelectionChangedListener;

    .line 338
    new-instance v0, Ltextwarrior/android/FreeScrollingTextField$2;

    invoke-direct {v0, p0}, Ltextwarrior/android/FreeScrollingTextField$2;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_textLis:Ltextwarrior/android/TextChangeListener;

    .line 394
    invoke-direct {p0}, Ltextwarrior/android/FreeScrollingTextField;->resetView()V

    .line 395
    new-instance v0, Ltextwarrior/android/ClipboardPanel;

    invoke-direct {v0, p0}, Ltextwarrior/android/ClipboardPanel;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_clipboardPanel:Ltextwarrior/android/ClipboardPanel;

    .line 396
    new-instance v0, Ltextwarrior/android/AutoCompletePanel;

    invoke-direct {v0, p0}, Ltextwarrior/android/AutoCompletePanel;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_autoCompletePanel:Ltextwarrior/android/AutoCompletePanel;

    .line 397
    invoke-static {}, Ltextwarrior/common/LanguageCpp;->getInstance()Ltextwarrior/common/Language;

    move-result-object v1

    invoke-virtual {v0, v1}, Ltextwarrior/android/AutoCompletePanel;->setLanguage(Ltextwarrior/common/Language;)V

    .line 400
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidate()V

    return-void
.end method

.method public isAutoCompete()Z
    .registers 2

    .line 270
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_autoCompete:Z

    return v0
.end method

.method public isEdited()Z
    .registers 2

    .line 462
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_isEdited:Z

    return v0
.end method

.method public isFlingScrolling()Z
    .registers 2

    .line 1545
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public isSaveEnabled()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final isSelectText()Z
    .registers 2

    .line 1781
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->isSelectText()Z

    move-result v0

    return v0
.end method

.method public final isSelectText2()Z
    .registers 2

    .line 1785
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->isSelectText2()Z

    move-result v0

    return v0
.end method

.method public isShowLineNumbers()Z
    .registers 2

    .line 267
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_showLineNumbers:Z

    return v0
.end method

.method public isWordWrap()Z
    .registers 2

    .line 1929
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result v0

    return v0
.end method

.method public moveCaret(I)V
    .registers 3

    .line 1703
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaret(I)V

    return-void
.end method

.method public moveCaretDown()V
    .registers 2

    .line 1733
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretDown()V

    return-void
.end method

.method public moveCaretLeft()V
    .registers 3

    .line 1713
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretLeft(Z)V

    return-void
.end method

.method public moveCaretRight()V
    .registers 3

    .line 1723
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretRight(Z)V

    return-void
.end method

.method public moveCaretUp()V
    .registers 2

    .line 1743
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretUp()V

    return-void
.end method

.method public onCheckIsTextEditor()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .registers 3

    const v0, 0x20001

    .line 467
    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const v0, 0x50000006

    .line 469
    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 472
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_inputConnection:Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;

    if-nez p1, :cond_16

    .line 473
    new-instance p1, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;

    invoke-direct {p1, p0, p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;-><init>(Ltextwarrior/android/FreeScrollingTextField;Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_inputConnection:Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;

    goto :goto_19

    .line 476
    :cond_16
    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->resetComposingState()V

    .line 478
    :goto_19
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_inputConnection:Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;

    return-object p1
.end method

.method onDestroy()V
    .registers 2

    .line 2297
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->cancelSpanning()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 604
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 607
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v0

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    .line 608
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    .line 609
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v2

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    .line 610
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v3

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getHeight()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v3, v4

    .line 607
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 611
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingLeft()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingTop()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 612
    invoke-direct {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->realDraw(Landroid/graphics/Canvas;)V

    .line 613
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 614
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    invoke-virtual {v0, p1}, Ltextwarrior/android/TouchNavigationMethod;->onTextDrawComplete(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .registers 4

    .line 2263
    invoke-super {p0, p1, p2, p3}, Landroid/view/View;->onFocusChanged(ZILandroid/graphics/Rect;)V

    .line 2264
    invoke-direct {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidateCaretRow()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 6

    .line 2090
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    invoke-virtual {v0, p1, p2}, Ltextwarrior/android/TouchNavigationMethod;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    .line 2095
    :cond_a
    invoke-static {p2}, Ltextwarrior/android/KeysInterpreter;->isNavigationKey(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 2096
    invoke-direct {p0, p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->handleNavigationKey(ILandroid/view/KeyEvent;)V

    return v1

    :cond_14
    const/16 v0, 0x3f

    const v2, 0xef01

    if-eq p1, v0, :cond_59

    if-ne p1, v2, :cond_1e

    goto :goto_59

    .line 2106
    :cond_1e
    invoke-static {p2}, Ltextwarrior/android/KeysInterpreter;->keyEventToPrintableChar(Landroid/view/KeyEvent;)C

    move-result v0

    if-nez v0, :cond_29

    .line 2108
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 2111
    :cond_29
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-ne p1, v1, :cond_3b

    .line 2116
    :try_start_2f
    iget-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_isLongPressCaps:Z

    if-eqz p1, :cond_37

    .line 2117
    invoke-direct {p0, v0}, Ltextwarrior/android/FreeScrollingTextField;->handleLongPressCaps(C)V

    goto :goto_58

    .line 2119
    :cond_37
    invoke-direct {p0, v0}, Ltextwarrior/android/FreeScrollingTextField;->handleLongPressDialogDisplay(C)V

    goto :goto_58

    :cond_3b
    if-eqz p1, :cond_53

    .line 2121
    iget-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_isLongPressCaps:Z

    if-eqz p1, :cond_47

    .line 2122
    invoke-static {v0}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result p1

    if-eqz p1, :cond_53

    :cond_47
    iget-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_isLongPressCaps:Z

    if-nez p1, :cond_58

    sget-object p1, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    .line 2123
    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_58

    .line 2124
    :cond_53
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1, v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->onPrintableChar(C)V
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_58} :catch_58

    :catch_58
    :cond_58
    :goto_58
    return v1

    .line 2100
    :cond_59
    :goto_59
    sget-object p1, Ltextwarrior/android/FreeScrollingTextField;->PICKER_SETS:Landroid/util/SparseArray;

    .line 2101
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const/4 p2, 0x0

    .line 2100
    invoke-direct {p0, p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->showCharacterPicker(Ljava/lang/String;Z)V

    return v1
.end method

.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .registers 7

    .line 2058
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " action:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "keypre"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2059
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->isSelectText()Z

    move-result v0

    if-eqz v0, :cond_32

    const/16 v0, 0x13

    if-eq p1, v0, :cond_30

    const/16 v0, 0x14

    if-ne p1, v0, :cond_32

    :cond_30
    const/4 p1, 0x0

    return p1

    .line 2071
    :cond_32
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_isLongPressCaps:Z

    if-eqz v0, :cond_6d

    .line 2072
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6d

    .line 2073
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_6d

    .line 2075
    invoke-static {p2}, Ltextwarrior/android/KeysInterpreter;->keyEventToPrintableChar(Landroid/view/KeyEvent;)C

    move-result v0

    .line 2076
    invoke-static {v0}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v2

    if-eqz v2, :cond_6d

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget v3, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr v3, v1

    .line 2077
    invoke-virtual {v2, v3}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v2

    if-ne v0, v2, :cond_6d

    .line 2078
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->onPrintableChar(C)V

    .line 2079
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-static {v0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p2

    invoke-virtual {p1, p2}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->onPrintableChar(C)V

    return v1

    .line 2084
    :cond_6d
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onLayout(ZIIII)V
    .registers 8

    if-eqz p1, :cond_34

    .line 505
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 506
    invoke-virtual {p0, v0}, Ltextwarrior/android/FreeScrollingTextField;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 507
    iget v1, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    add-int/2addr v1, v0

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getHeight()I

    move-result v0

    sub-int/2addr v1, v0

    iput v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_topOffset:I

    .line 508
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_isLayout:Z

    if-nez v0, :cond_1f

    .line 509
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->respan()V

    :cond_1f
    if-lez p4, :cond_23

    const/4 v0, 0x1

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    .line 511
    :goto_24
    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_isLayout:Z

    .line 512
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidate()V

    .line 513
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_autoCompletePanel:Ltextwarrior/android/AutoCompletePanel;

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Ltextwarrior/android/AutoCompletePanel;->setWidth(I)V

    .line 515
    :cond_34
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 3

    .line 496
    invoke-direct {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->useAllDimensions(I)I

    move-result p1

    .line 497
    invoke-direct {p0, p2}, Ltextwarrior/android/FreeScrollingTextField;->useAllDimensions(I)I

    move-result p2

    .line 496
    invoke-virtual {p0, p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->setMeasuredDimension(II)V

    return-void
.end method

.method onPause()V
    .registers 2

    .line 2289
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    invoke-virtual {v0}, Ltextwarrior/android/TouchNavigationMethod;->onPause()V

    return-void
.end method

.method onResume()V
    .registers 2

    .line 2293
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    invoke-virtual {v0}, Ltextwarrior/android/TouchNavigationMethod;->onResume()V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    .line 520
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 521
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result v0

    if-eqz v0, :cond_12

    if-eq p3, p1, :cond_12

    .line 522
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->analyzeWordWrap()V

    .line 523
    :cond_12
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    if-ge p2, p4, :cond_1e

    .line 525
    iget p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-direct {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->makeCharVisible(I)Z

    :cond_1e
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 2242
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->isFocused()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    .line 2243
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    invoke-virtual {v0, p1}, Ltextwarrior/android/TouchNavigationMethod;->onTouchEvent(Landroid/view/MotionEvent;)Z

    goto :goto_28

    .line 2246
    :cond_d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    if-ne v0, v1, :cond_28

    .line 2247
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-direct {p0, v0, p1}, Ltextwarrior/android/FreeScrollingTextField;->isPointInView(II)Z

    move-result p1

    if-eqz p1, :cond_28

    .line 2250
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->requestFocus()Z

    :cond_28
    :goto_28
    return v1
.end method

.method public onTrackballEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 2219
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 2220
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    :goto_10
    const/4 v1, 0x0

    if-lez v0, :cond_1b

    .line 2222
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v2, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretRight(Z)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_10

    :cond_1b
    :goto_1b
    if-gez v0, :cond_25

    .line 2226
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v2, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretLeft(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :cond_25
    :goto_25
    if-lez p1, :cond_2f

    .line 2230
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretDown()V

    add-int/lit8 p1, p1, -0x1

    goto :goto_25

    :cond_2f
    :goto_2f
    if-gez p1, :cond_39

    .line 2234
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretUp()V

    add-int/lit8 p1, p1, 0x1

    goto :goto_2f

    :cond_39
    const/4 p1, 0x1

    return p1
.end method

.method public paste()V
    .registers 3

    .line 1855
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_clipboardManager:Landroid/text/ClipboardManager;

    invoke-virtual {v0}, Landroid/text/ClipboardManager;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 1857
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->paste(Ljava/lang/String;)V

    :cond_11
    return-void
.end method

.method public paste(Ljava/lang/String;)V
    .registers 3

    .line 1869
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->paste(Ljava/lang/String;)V

    return-void
.end method

.method public replaceText(IILjava/lang/String;)V
    .registers 5

    .line 287
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->beginBatchEdit()V

    .line 288
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0, p1, p2, p3}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->replaceText(IILjava/lang/String;)V

    .line 289
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->stopTextComposing()V

    .line 290
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->endBatchEdit()V

    return-void
.end method

.method public respan()V
    .registers 2

    .line 1880
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->determineSpans()V

    return-void
.end method

.method public restoreUiState(Landroid/os/Parcelable;)V
    .registers 5

    .line 2305
    check-cast p1, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;

    .line 2306
    iget v0, p1, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_caretPosition:I

    .line 2310
    iget-boolean v1, p1, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_selectMode:Z

    if-eqz v1, :cond_15

    .line 2311
    iget v1, p1, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_selectBegin:I

    .line 2312
    iget p1, p1, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_selectEnd:I

    .line 2314
    new-instance v2, Ltextwarrior/android/FreeScrollingTextField$8;

    invoke-direct {v2, p0, v1, p1, v0}, Ltextwarrior/android/FreeScrollingTextField$8;-><init>(Ltextwarrior/android/FreeScrollingTextField;III)V

    invoke-virtual {p0, v2}, Ltextwarrior/android/FreeScrollingTextField;->post(Ljava/lang/Runnable;)Z

    goto :goto_1d

    .line 2325
    :cond_15
    new-instance p1, Ltextwarrior/android/FreeScrollingTextField$9;

    invoke-direct {p1, p0, v0}, Ltextwarrior/android/FreeScrollingTextField$9;-><init>(Ltextwarrior/android/FreeScrollingTextField;I)V

    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->post(Ljava/lang/Runnable;)Z

    :goto_1d
    return-void
.end method

.method protected rowHeight()I
    .registers 3

    .line 545
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    .line 546
    iget v1, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    sub-int/2addr v1, v0

    return v1
.end method

.method public selectAll()V
    .registers 5

    .line 1806
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v3, v2}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->setSelectionRange(IIZZ)V

    return-void
.end method

.method public selectText(Z)V
    .registers 3

    .line 1795
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->isSelectText()Z

    move-result v0

    if-eqz v0, :cond_14

    if-nez p1, :cond_14

    .line 1796
    invoke-direct {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidateSelectionRows()V

    .line 1797
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->setSelectText(Z)V

    goto :goto_27

    .line 1799
    :cond_14
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->isSelectText()Z

    move-result v0

    if-nez v0, :cond_27

    if-eqz p1, :cond_27

    .line 1800
    invoke-direct {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidateCaretRow()V

    .line 1801
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->setSelectText(Z)V

    :cond_27
    :goto_27
    return-void
.end method

.method public setAutoCompete(Z)V
    .registers 2

    .line 274
    iput-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_autoCompete:Z

    return-void
.end method

.method public setAutoIndent(Z)V
    .registers 2

    .line 2009
    iput-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_isAutoIndent:Z

    return-void
.end method

.method public setAutoIndentWidth(I)V
    .registers 2

    .line 242
    iput p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_autoIndentWidth:I

    return-void
.end method

.method public setBoldTypeface(Landroid/graphics/Typeface;)V
    .registers 2

    .line 1910
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_boldTypeface:Landroid/graphics/Typeface;

    return-void
.end method

.method public setChirality(Z)V
    .registers 3

    .line 453
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    invoke-virtual {v0, p1}, Ltextwarrior/android/TouchNavigationMethod;->onChiralityChanged(Z)V

    return-void
.end method

.method public setColorScheme(Ltextwarrior/common/ColorScheme;)V
    .registers 3

    .line 2013
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    .line 2014
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    invoke-virtual {v0, p1}, Ltextwarrior/android/TouchNavigationMethod;->onColorSchemeChanged(Ltextwarrior/common/ColorScheme;)V

    .line 2015
    sget-object v0, Ltextwarrior/common/ColorScheme$Colorable;->BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {p1, v0}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result p1

    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->setBackgroundColor(I)V

    return-void
.end method

.method public setDocumentProvider(Ltextwarrior/common/DocumentProvider;)V
    .registers 2

    .line 422
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    .line 423
    invoke-direct {p0}, Ltextwarrior/android/FreeScrollingTextField;->resetView()V

    .line 424
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->cancelSpanning()V

    .line 425
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->determineSpans()V

    .line 426
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidate()V

    return-void
.end method

.method public setEdited(Z)V
    .registers 2

    .line 457
    iput-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_isEdited:Z

    return-void
.end method

.method public setHighlightCurrentRow(Z)V
    .registers 2

    .line 2033
    iput-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_isHighlightRow:Z

    .line 2034
    invoke-direct {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidateCaretRow()V

    return-void
.end method

.method public setItalicTypeface(Landroid/graphics/Typeface;)V
    .registers 2

    .line 1906
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_italicTypeface:Landroid/graphics/Typeface;

    return-void
.end method

.method public setLongPressCaps(Z)V
    .registers 2

    .line 2025
    iput-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_isLongPressCaps:Z

    return-void
.end method

.method public setNavigationMethod(Ltextwarrior/android/TouchNavigationMethod;)V
    .registers 2

    .line 449
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_navMethod:Ltextwarrior/android/TouchNavigationMethod;

    return-void
.end method

.method public setNonPrintingCharVisibility(Z)V
    .registers 3

    .line 2043
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_showNonPrinting:Z

    xor-int/2addr v0, p1

    if-eqz v0, :cond_24

    .line 2044
    iput-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_showNonPrinting:Z

    .line 2045
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result p1

    if-eqz p1, :cond_14

    .line 2046
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->analyzeWordWrap()V

    .line 2047
    :cond_14
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    .line 2048
    iget p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-direct {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->makeCharVisible(I)Z

    move-result p1

    if-nez p1, :cond_24

    .line 2049
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidate()V

    :cond_24
    return-void
.end method

.method public setOnSelectionChangedListener(Ltextwarrior/android/OnSelectionChangedListener;)V
    .registers 2

    .line 442
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->userSelLis:Ltextwarrior/android/OnSelectionChangedListener;

    return-void
.end method

.method public setRowListener(Ltextwarrior/common/RowListener;)V
    .registers 2

    .line 438
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_rowLis:Ltextwarrior/common/RowListener;

    return-void
.end method

.method public setSelection(II)V
    .registers 6

    .line 1810
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, p2, v1, v2}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->setSelectionRange(IIZZ)V

    return-void
.end method

.method public setSelectionRange(II)V
    .registers 5

    .line 1814
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v1, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->setSelectionRange(IIZZ)V

    return-void
.end method

.method public setShowLineNumbers(Z)V
    .registers 2

    .line 262
    iput-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_showLineNumbers:Z

    return-void
.end method

.method public setTabSpaces(I)V
    .registers 2

    if-gez p1, :cond_3

    return-void

    .line 1996
    :cond_3
    iput p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_tabLength:I

    .line 1997
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result p1

    if-eqz p1, :cond_12

    .line 1998
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->analyzeWordWrap()V

    .line 1999
    :cond_12
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    .line 2000
    iget p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-direct {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->makeCharVisible(I)Z

    move-result p1

    if-nez p1, :cond_22

    .line 2001
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidate()V

    :cond_22
    return-void
.end method

.method public setTextSize(I)V
    .registers 11

    const/16 v0, 0x8

    if-le p1, v0, :cond_6f

    const/16 v0, 0x50

    if-lt p1, v0, :cond_9

    goto :goto_6f

    .line 1965
    :cond_9
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v0

    int-to-double v0, v0

    const/16 v2, 0x61

    .line 1966
    invoke-virtual {p0, v2}, Ltextwarrior/android/FreeScrollingTextField;->getAdvance(C)I

    move-result v3

    int-to-double v3, v3

    .line 1967
    sget v5, Ltextwarrior/android/FreeScrollingTextField;->BASE_TEXT_SIZE_PIXELS:I

    div-int v5, p1, v5

    int-to-float v5, v5

    iput v5, p0, Ltextwarrior/android/FreeScrollingTextField;->_zoomFactor:F

    .line 1968
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    int-to-float p1, p1

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1969
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField;->_brushLine:Landroid/graphics/Paint;

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1970
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result p1

    if-eqz p1, :cond_34

    .line 1971
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->analyzeWordWrap()V

    .line 1972
    :cond_34
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    .line 1973
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result p1

    int-to-double v5, p1

    invoke-virtual {p0, v2}, Ltextwarrior/android/FreeScrollingTextField;->getAdvance(C)I

    move-result p1

    int-to-double v7, p1

    div-double/2addr v7, v3

    mul-double/2addr v5, v7

    .line 1974
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result p1

    int-to-double v2, p1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result p1

    int-to-double v7, p1

    div-double/2addr v7, v0

    mul-double/2addr v2, v7

    double-to-int p1, v5

    double-to-int v0, v2

    .line 1975
    invoke-virtual {p0, p1, v0}, Ltextwarrior/android/FreeScrollingTextField;->scrollTo(II)V

    .line 1976
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    const-string v0, "a"

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_alphaWidth:I

    .line 1977
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    const-string v0, " "

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_spaceWidth:I

    .line 1980
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidate()V

    :cond_6f
    :goto_6f
    return-void
.end method

.method public setTypeface(Landroid/graphics/Typeface;)V
    .registers 3

    .line 1892
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_defTypeface:Landroid/graphics/Typeface;

    const/4 v0, 0x1

    .line 1893
    invoke-static {p1, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_boldTypeface:Landroid/graphics/Typeface;

    const/4 v0, 0x2

    .line 1894
    invoke-static {p1, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_italicTypeface:Landroid/graphics/Typeface;

    .line 1895
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1896
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brushLine:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1897
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result p1

    if-eqz p1, :cond_27

    .line 1898
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->analyzeWordWrap()V

    .line 1899
    :cond_27
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    .line 1900
    iget p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-direct {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->makeCharVisible(I)Z

    move-result p1

    if-nez p1, :cond_37

    .line 1901
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidate()V

    :cond_37
    return-void
.end method

.method public setWordWrap(Z)V
    .registers 3

    .line 1914
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0, p1}, Ltextwarrior/common/DocumentProvider;->setWordWrap(Z)V

    if-eqz p1, :cond_d

    const/4 p1, 0x0

    .line 1917
    iput p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_xExtent:I

    .line 1918
    invoke-virtual {p0, p1, p1}, Ltextwarrior/android/FreeScrollingTextField;->scrollTo(II)V

    .line 1921
    :cond_d
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    .line 1923
    iget p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-direct {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->makeCharVisible(I)Z

    move-result p1

    if-nez p1, :cond_1d

    .line 1924
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidate()V

    :cond_1d
    return-void
.end method

.method public setZoom(F)V
    .registers 6

    float-to-double v0, p1

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpg-double v0, v0, v2

    if-lez v0, :cond_46

    const/high16 v0, 0x40a00000    # 5.0f

    cmpl-float v0, p1, v0

    if-gez v0, :cond_46

    .line 1936
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_zoomFactor:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_14

    goto :goto_46

    .line 1939
    :cond_14
    iput p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_zoomFactor:F

    .line 1940
    sget v0, Ltextwarrior/android/FreeScrollingTextField;->BASE_TEXT_SIZE_PIXELS:I

    int-to-float v0, v0

    mul-float/2addr p1, v0

    float-to-int p1, p1

    .line 1941
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1942
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_brushLine:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1943
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result p1

    if-eqz p1, :cond_33

    .line 1944
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->analyzeWordWrap()V

    .line 1945
    :cond_33
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    .line 1946
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_brush:Landroid/graphics/Paint;

    const-string v0, "a"

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_alphaWidth:I

    .line 1948
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->invalidate()V

    :cond_46
    :goto_46
    return-void
.end method

.method public showAutoComplateTip(Z)V
    .registers 2

    return-void
.end method

.method public showFilePathTip()V
    .registers 1

    return-void
.end method

.method showIME(Z)V
    .registers 4

    .line 2271
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    .line 2272
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    const/4 v1, 0x0

    if-eqz p1, :cond_13

    .line 2274
    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    goto :goto_1a

    .line 2277
    :cond_13
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :goto_1a
    return-void
.end method

.method public final smoothScrollBy(II)V
    .registers 7

    .line 1498
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getHeight()I

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1502
    :cond_7
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Ltextwarrior/android/FreeScrollingTextField;->mLastScroll:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xfa

    cmp-long v0, v0, v2

    if-lez v0, :cond_25

    .line 1505
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v0

    .line 1506
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v1

    .line 1510
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField;->_scroller:Landroid/widget/Scroller;

    invoke-virtual {v2, v1, v0, p1, p2}, Landroid/widget/Scroller;->startScroll(IIII)V

    .line 1511
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->postInvalidate()V

    goto :goto_35

    .line 1513
    :cond_25
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_32

    .line 1514
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 1516
    :cond_32
    invoke-virtual {p0, p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->scrollBy(II)V

    .line 1518
    :goto_35
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Ltextwarrior/android/FreeScrollingTextField;->mLastScroll:J

    return-void
.end method

.method public final smoothScrollTo(II)V
    .registers 4

    .line 1528
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v0

    sub-int/2addr p2, v0

    invoke-virtual {p0, p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->smoothScrollBy(II)V

    return-void
.end method

.method stopAutoScrollCaret()V
    .registers 2

    .line 1612
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretDownTask:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ltextwarrior/android/FreeScrollingTextField;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1613
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretUpTask:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ltextwarrior/android/FreeScrollingTextField;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1614
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretLeftTask:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ltextwarrior/android/FreeScrollingTextField;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1615
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretRightTask:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ltextwarrior/android/FreeScrollingTextField;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method stopAutoScrollCaret(I)V
    .registers 3

    if-eqz p1, :cond_23

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1d

    const/4 v0, 0x2

    if-eq p1, v0, :cond_17

    const/4 v0, 0x3

    if-eq p1, v0, :cond_11

    const-string p1, "Invalid scroll direction"

    .line 1637
    invoke-static {p1}, Ltextwarrior/common/TextWarriorException;->fail(Ljava/lang/String;)V

    goto :goto_28

    .line 1634
    :cond_11
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretRightTask:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->removeCallbacks(Ljava/lang/Runnable;)Z

    goto :goto_28

    .line 1631
    :cond_17
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretLeftTask:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->removeCallbacks(Ljava/lang/Runnable;)Z

    goto :goto_28

    .line 1628
    :cond_1d
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretDownTask:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->removeCallbacks(Ljava/lang/Runnable;)Z

    goto :goto_28

    .line 1625
    :cond_23
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField;->_scrollCaretUpTask:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->removeCallbacks(Ljava/lang/Runnable;)Z

    :goto_28
    return-void
.end method

.method public stopFlingScrolling()V
    .registers 3

    .line 1549
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField;->_scroller:Landroid/widget/Scroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    return-void
.end method

###### Class textwarrior.android.FreeScrollingTextField.AnonymousClass1 (textwarrior.android.FreeScrollingTextField$1)
.class Ltextwarrior/android/FreeScrollingTextField$1;
.super Ljava/lang/Object;
.source "FreeScrollingTextField.java"

# interfaces
.implements Ltextwarrior/common/RowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltextwarrior/android/FreeScrollingTextField;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/android/FreeScrollingTextField;


# direct methods
.method constructor <init>(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 2

    .line 323
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$1;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRowChange(I)V
    .registers 2

    return-void
.end method

###### Class textwarrior.android.FreeScrollingTextField.AnonymousClass2 (textwarrior.android.FreeScrollingTextField$2)
.class Ltextwarrior/android/FreeScrollingTextField$2;
.super Ljava/lang/Object;
.source "FreeScrollingTextField.java"

# interfaces
.implements Ltextwarrior/android/TextChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltextwarrior/android/FreeScrollingTextField;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/android/FreeScrollingTextField;


# direct methods
.method constructor <init>(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 2

    .line 338
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdd(Ljava/lang/CharSequence;II)V
    .registers 8

    .line 362
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretSpan(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/common/Pair;

    move-result-object v0

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretSpan(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/common/Pair;

    move-result-object v1

    invoke-virtual {v1}, Ltextwarrior/common/Pair;->getFirst()I

    move-result v1

    add-int/2addr v1, p3

    invoke-virtual {v0, v1}, Ltextwarrior/common/Pair;->setFirst(I)V

    .line 364
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p3

    if-nez p3, :cond_1b

    return-void

    .line 368
    :cond_1b
    iget-object p3, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p3}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_autoCompete(Ltextwarrior/android/FreeScrollingTextField;)Z

    move-result p3

    if-eqz p3, :cond_71

    move p3, p2

    :goto_24
    if-ltz p3, :cond_4c

    .line 370
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    add-int/lit8 v1, p3, -0x1

    invoke-virtual {v0, v1}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v0

    .line 371
    invoke-static {v0}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v2

    const/16 v3, 0x3c

    if-nez v2, :cond_44

    const/16 v2, 0x5f

    if-eq v0, v2, :cond_44

    const/16 v2, 0x2e

    if-eq v0, v2, :cond_44

    const/16 v2, 0x2d

    if-ne v0, v2, :cond_46

    :cond_44
    if-ne v0, v3, :cond_49

    :cond_46
    if-ne v0, v3, :cond_4c

    goto :goto_4e

    :cond_49
    add-int/lit8 p3, p3, -0x1

    goto :goto_24

    :cond_4c
    const/16 v1, -0x64

    :goto_4e
    const/4 v0, 0x0

    .line 380
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    .line 381
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->changeText()V

    sub-int/2addr p2, p3

    if-lez p2, :cond_6a

    .line 384
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_autoCompletePanel:Ltextwarrior/android/AutoCompletePanel;

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0, p3, p2}, Ltextwarrior/common/DocumentProvider;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Ltextwarrior/android/AutoCompletePanel;->update(Ljava/lang/CharSequence;I)V

    goto :goto_71

    .line 388
    :cond_6a
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_autoCompletePanel:Ltextwarrior/android/AutoCompletePanel;

    invoke-virtual {p1}, Ltextwarrior/android/AutoCompletePanel;->dismiss()V

    :cond_71
    :goto_71
    return-void
.end method

.method public onDel(Ljava/lang/CharSequence;II)V
    .registers 4

    .line 351
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretSpan(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/common/Pair;

    move-result-object p1

    invoke-virtual {p1}, Ltextwarrior/common/Pair;->getFirst()I

    move-result p1

    if-gt p3, p1, :cond_21

    .line 352
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretSpan(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/common/Pair;

    move-result-object p1

    iget-object p2, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretSpan(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/common/Pair;

    move-result-object p2

    invoke-virtual {p2}, Ltextwarrior/common/Pair;->getFirst()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p1, p2}, Ltextwarrior/common/Pair;->setFirst(I)V

    .line 354
    :cond_21
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->changeText()V

    .line 355
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_autoCompletePanel:Ltextwarrior/android/AutoCompletePanel;

    invoke-virtual {p1}, Ltextwarrior/android/AutoCompletePanel;->dismiss()V

    return-void
.end method

.method public onNewLine(Ljava/lang/String;II)V
    .registers 4

    .line 343
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretSpan(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/common/Pair;

    move-result-object p1

    iget-object p2, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretSpan(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/common/Pair;

    move-result-object p2

    invoke-virtual {p2}, Ltextwarrior/common/Pair;->getFirst()I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Ltextwarrior/common/Pair;->setFirst(I)V

    .line 344
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->changeText()V

    .line 345
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$2;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_autoCompletePanel:Ltextwarrior/android/AutoCompletePanel;

    invoke-virtual {p1}, Ltextwarrior/android/AutoCompletePanel;->dismiss()V

    return-void
.end method

###### Class textwarrior.android.FreeScrollingTextField.AnonymousClass3 (textwarrior.android.FreeScrollingTextField$3)
.class Ltextwarrior/android/FreeScrollingTextField$3;
.super Ljava/lang/Object;
.source "FreeScrollingTextField.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/android/FreeScrollingTextField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/android/FreeScrollingTextField;


# direct methods
.method constructor <init>(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 2

    .line 1642
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$3;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1645
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$3;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretDown()V

    .line 1646
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$3;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->caretOnLastRowOfFile()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 1647
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$3;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_scrollCaretDownTask(Ltextwarrior/android/FreeScrollingTextField;)Ljava/lang/Runnable;

    move-result-object v1

    sget-wide v2, Ltextwarrior/android/FreeScrollingTextField;->SCROLL_PERIOD:J

    invoke-virtual {v0, v1, v2, v3}, Ltextwarrior/android/FreeScrollingTextField;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1a
    return-void
.end method

###### Class textwarrior.android.FreeScrollingTextField.AnonymousClass4 (textwarrior.android.FreeScrollingTextField$4)
.class Ltextwarrior/android/FreeScrollingTextField$4;
.super Ljava/lang/Object;
.source "FreeScrollingTextField.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/android/FreeScrollingTextField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/android/FreeScrollingTextField;


# direct methods
.method constructor <init>(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 2

    .line 1652
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$4;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1655
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$4;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretUp()V

    .line 1656
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$4;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->caretOnFirstRowOfFile()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 1657
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$4;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_scrollCaretUpTask(Ltextwarrior/android/FreeScrollingTextField;)Ljava/lang/Runnable;

    move-result-object v1

    sget-wide v2, Ltextwarrior/android/FreeScrollingTextField;->SCROLL_PERIOD:J

    invoke-virtual {v0, v1, v2, v3}, Ltextwarrior/android/FreeScrollingTextField;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1a
    return-void
.end method

###### Class textwarrior.android.FreeScrollingTextField.AnonymousClass5 (textwarrior.android.FreeScrollingTextField$5)
.class Ltextwarrior/android/FreeScrollingTextField$5;
.super Ljava/lang/Object;
.source "FreeScrollingTextField.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/android/FreeScrollingTextField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/android/FreeScrollingTextField;


# direct methods
.method constructor <init>(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 2

    .line 1662
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$5;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1665
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$5;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretLeft(Z)V

    .line 1666
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$5;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    if-lez v0, :cond_2f

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$5;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v0

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$5;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$5;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/lit8 v2, v2, -0x1

    .line 1667
    invoke-virtual {v1, v2}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v1

    if-ne v0, v1, :cond_2f

    .line 1668
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$5;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_scrollCaretLeftTask(Ltextwarrior/android/FreeScrollingTextField;)Ljava/lang/Runnable;

    move-result-object v1

    sget-wide v2, Ltextwarrior/android/FreeScrollingTextField;->SCROLL_PERIOD:J

    invoke-virtual {v0, v1, v2, v3}, Ltextwarrior/android/FreeScrollingTextField;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2f
    return-void
.end method

###### Class textwarrior.android.FreeScrollingTextField.AnonymousClass6 (textwarrior.android.FreeScrollingTextField$6)
.class Ltextwarrior/android/FreeScrollingTextField$6;
.super Ljava/lang/Object;
.source "FreeScrollingTextField.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/android/FreeScrollingTextField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/android/FreeScrollingTextField;


# direct methods
.method constructor <init>(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 2

    .line 1673
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$6;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1676
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$6;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretRight(Z)V

    .line 1677
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$6;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->caretOnEOF()Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$6;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v0

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$6;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$6;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/lit8 v2, v2, 0x1

    .line 1678
    invoke-virtual {v1, v2}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v1

    if-ne v0, v1, :cond_31

    .line 1679
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$6;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_scrollCaretRightTask(Ltextwarrior/android/FreeScrollingTextField;)Ljava/lang/Runnable;

    move-result-object v1

    sget-wide v2, Ltextwarrior/android/FreeScrollingTextField;->SCROLL_PERIOD:J

    invoke-virtual {v0, v1, v2, v3}, Ltextwarrior/android/FreeScrollingTextField;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_31
    return-void
.end method

###### Class textwarrior.android.FreeScrollingTextField.AnonymousClass7 (textwarrior.android.FreeScrollingTextField$7)
.class Ltextwarrior/android/FreeScrollingTextField$7;
.super Ljava/lang/Object;
.source "FreeScrollingTextField.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltextwarrior/android/FreeScrollingTextField;->showCharacterPicker(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/android/FreeScrollingTextField;

.field final synthetic val$dummyString:Landroid/text/SpannableStringBuilder;

.field final synthetic val$shouldReplace:Z


# direct methods
.method constructor <init>(Ltextwarrior/android/FreeScrollingTextField;Landroid/text/SpannableStringBuilder;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2200
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$7;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField$7;->val$dummyString:Landroid/text/SpannableStringBuilder;

    iput-boolean p3, p0, Ltextwarrior/android/FreeScrollingTextField$7;->val$shouldReplace:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 4

    .line 2203
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$7;->val$dummyString:Landroid/text/SpannableStringBuilder;

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_23

    .line 2204
    iget-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField$7;->val$shouldReplace:Z

    if-eqz p1, :cond_15

    .line 2205
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$7;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->onPrintableChar(C)V

    .line 2207
    :cond_15
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$7;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$7;->val$dummyString:Landroid/text/SpannableStringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v0

    invoke-virtual {p1, v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->onPrintableChar(C)V

    :cond_23
    return-void
.end method

###### Class textwarrior.android.FreeScrollingTextField.AnonymousClass8 (textwarrior.android.FreeScrollingTextField$8)
.class Ltextwarrior/android/FreeScrollingTextField$8;
.super Ljava/lang/Object;
.source "FreeScrollingTextField.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltextwarrior/android/FreeScrollingTextField;->restoreUiState(Landroid/os/Parcelable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/android/FreeScrollingTextField;

.field final synthetic val$caretPosition:I

.field final synthetic val$selEnd:I

.field final synthetic val$selStart:I


# direct methods
.method constructor <init>(Ltextwarrior/android/FreeScrollingTextField;III)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2314
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$8;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iput p2, p0, Ltextwarrior/android/FreeScrollingTextField$8;->val$selStart:I

    iput p3, p0, Ltextwarrior/android/FreeScrollingTextField$8;->val$selEnd:I

    iput p4, p0, Ltextwarrior/android/FreeScrollingTextField$8;->val$caretPosition:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 2317
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$8;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField$8;->val$selStart:I

    iget v2, p0, Ltextwarrior/android/FreeScrollingTextField$8;->val$selEnd:I

    sub-int/2addr v2, v1

    invoke-virtual {v0, v1, v2}, Ltextwarrior/android/FreeScrollingTextField;->setSelectionRange(II)V

    .line 2318
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField$8;->val$caretPosition:I

    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField$8;->val$selEnd:I

    if-ge v0, v1, :cond_15

    .line 2319
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$8;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->focusSelectionStart()V

    :cond_15
    return-void
.end method

###### Class textwarrior.android.FreeScrollingTextField.AnonymousClass9 (textwarrior.android.FreeScrollingTextField$9)
.class Ltextwarrior/android/FreeScrollingTextField$9;
.super Ljava/lang/Object;
.source "FreeScrollingTextField.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltextwarrior/android/FreeScrollingTextField;->restoreUiState(Landroid/os/Parcelable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/android/FreeScrollingTextField;

.field final synthetic val$caretPosition:I


# direct methods
.method constructor <init>(Ltextwarrior/android/FreeScrollingTextField;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2325
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$9;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iput p2, p0, Ltextwarrior/android/FreeScrollingTextField$9;->val$caretPosition:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2328
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$9;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField$9;->val$caretPosition:I

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->moveCaret(I)V

    return-void
.end method

###### Class textwarrior.android.FreeScrollingTextField.TextFieldController (textwarrior.android.FreeScrollingTextField$TextFieldController)
.class public Ltextwarrior/android/FreeScrollingTextField$TextFieldController;
.super Ljava/lang/Object;
.source "FreeScrollingTextField.java"

# interfaces
.implements Ltextwarrior/common/Lexer$LexCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/android/FreeScrollingTextField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TextFieldController"
.end annotation


# instance fields
.field private _isInSelectionMode:Z

.field private _isInSelectionMode2:Z

.field private final _lexer:Ltextwarrior/common/Lexer;

.field final synthetic this$0:Ltextwarrior/android/FreeScrollingTextField;


# direct methods
.method public constructor <init>(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 2

    .line 2338
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 2340
    iput-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode:Z

    .line 2341
    new-instance p1, Ltextwarrior/common/Lexer;

    invoke-direct {p1, p0}, Ltextwarrior/common/Lexer;-><init>(Ltextwarrior/common/Lexer$LexCallback;)V

    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_lexer:Ltextwarrior/common/Lexer;

    return-void
.end method

.method private createAutoIndent()[C
    .registers 10

    .line 2468
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-virtual {v0, v1}, Ltextwarrior/common/DocumentProvider;->findLineNumber(I)I

    move-result v0

    .line 2469
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1, v0}, Ltextwarrior/common/DocumentProvider;->getLineOffset(I)I

    move-result v0

    .line 2471
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1, v0}, Ltextwarrior/common/DocumentProvider;->seekChar(I)I

    const/4 v1, 0x0

    move v2, v1

    .line 2473
    :cond_1d
    :goto_1d
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v3}, Ltextwarrior/common/DocumentProvider;->hasNext()Z

    move-result v3

    const/16 v4, 0x20

    const/4 v5, 0x1

    if-eqz v3, :cond_50

    .line 2474
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v3}, Ltextwarrior/common/DocumentProvider;->next()C

    move-result v3

    const/16 v6, 0x9

    if-eq v3, v4, :cond_38

    if-ne v3, v6, :cond_50

    :cond_38
    add-int v7, v0, v2

    .line 2475
    iget-object v8, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v8, v8, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    if-lt v7, v8, :cond_41

    goto :goto_50

    :cond_41
    if-ne v3, v6, :cond_4b

    .line 2481
    iget-object v6, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v6}, Ltextwarrior/android/FreeScrollingTextField;->getAutoIndentWidth()I

    move-result v6

    sub-int/2addr v6, v5

    add-int/2addr v2, v6

    :cond_4b
    if-ne v3, v4, :cond_1d

    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    .line 2487
    :cond_50
    :goto_50
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v3, v0}, Ltextwarrior/common/DocumentProvider;->seekChar(I)I

    move v3, v1

    .line 2489
    :goto_58
    iget-object v6, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v6, v6, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v6}, Ltextwarrior/common/DocumentProvider;->hasNext()Z

    move-result v6

    const/16 v7, 0xa

    if-eqz v6, :cond_71

    .line 2490
    iget-object v6, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v6, v6, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v6}, Ltextwarrior/common/DocumentProvider;->next()C

    move-result v6

    if-ne v6, v7, :cond_6f

    goto :goto_71

    :cond_6f
    move v3, v6

    goto :goto_58

    :cond_71
    :goto_71
    const/16 v6, 0x7b

    if-ne v3, v6, :cond_7c

    .line 2499
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v3}, Ltextwarrior/android/FreeScrollingTextField;->getAutoIndentWidth()I

    move-result v3

    add-int/2addr v2, v3

    :cond_7c
    if-gez v2, :cond_83

    new-array v0, v5, [C

    aput-char v7, v0, v1

    return-object v0

    :cond_83
    add-int/lit8 v3, v2, 0x1

    .line 2503
    new-array v3, v3, [C

    .line 2504
    aput-char v7, v3, v1

    .line 2506
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v5, v0}, Ltextwarrior/common/DocumentProvider;->seekChar(I)I

    :goto_90
    if-ge v1, v2, :cond_97

    add-int/lit8 v1, v1, 0x1

    .line 2508
    aput-char v4, v3, v1

    goto :goto_90

    :cond_97
    return-object v3
.end method

.method private updateAfterCaretJump()V
    .registers 4

    .line 2631
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v0

    .line 2632
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    .line 2633
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {v1, v2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$mmakeCharVisible(Ltextwarrior/android/FreeScrollingTextField;I)Z

    move-result v1

    if-nez v1, :cond_1f

    .line 2634
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    add-int/lit8 v2, v0, 0x1

    invoke-static {v1, v0, v2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateRows(Ltextwarrior/android/FreeScrollingTextField;II)V

    .line 2635
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateCaretRow(Ltextwarrior/android/FreeScrollingTextField;)V

    .line 2637
    :cond_1f
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->stopTextComposing()V

    return-void
.end method


# virtual methods
.method public cancelSpanning()V
    .registers 2

    .line 2357
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_lexer:Ltextwarrior/common/Lexer;

    invoke-virtual {v0}, Ltextwarrior/common/Lexer;->cancelTokenize()V

    return-void
.end method

.method public copy(Landroid/text/ClipboardManager;)V
    .registers 6

    .line 2834
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode:Z

    if-eqz v0, :cond_26

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    if-ge v0, v1, :cond_26

    .line 2836
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    sub-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Ltextwarrior/common/DocumentProvider;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    .line 2838
    invoke-virtual {p1, v0}, Landroid/text/ClipboardManager;->setText(Ljava/lang/CharSequence;)V

    :cond_26
    return-void
.end method

.method public cut(Landroid/text/ClipboardManager;)V
    .registers 2

    .line 2823
    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->copy(Landroid/text/ClipboardManager;)V

    .line 2824
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->selectionDelete()V

    return-void
.end method

.method deleteAroundComposingText(II)V
    .registers 4

    .line 3136
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr v0, p1

    if-gez v0, :cond_8

    const/4 v0, 0x0

    .line 3140
    :cond_8
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/2addr p1, p2

    .line 3141
    iget-object p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p2, p2, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p2}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    if-le p1, p2, :cond_1a

    move p1, p2

    :cond_1a
    sub-int/2addr p1, v0

    const-string p2, ""

    .line 3145
    invoke-virtual {p0, v0, p1, p2}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->replaceComposingText(IILjava/lang/String;)V

    return-void
.end method

.method public determineSpans()V
    .registers 4

    .line 2353
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_lexer:Ltextwarrior/common/Lexer;

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v2, v2, Ltextwarrior/android/FreeScrollingTextField;->nowLang:Ltextwarrior/common/Language$Type;

    invoke-virtual {v0, v1, v2}, Ltextwarrior/common/Lexer;->tokenize(Ltextwarrior/common/DocumentProvider;Ltextwarrior/common/Language$Type;)V

    return-void
.end method

.method public focusSelection(Z)V
    .registers 4

    .line 2769
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode:Z

    if-eqz v0, :cond_2f

    if-eqz p1, :cond_1a

    .line 2770
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    if-eq v0, v1, :cond_1a

    .line 2771
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    iput v0, p1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 2772
    invoke-direct {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateAfterCaretJump()V

    goto :goto_2f

    :cond_1a
    if-nez p1, :cond_2f

    .line 2774
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    if-eq p1, v0, :cond_2f

    .line 2775
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    iput v0, p1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 2776
    invoke-direct {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateAfterCaretJump()V

    :cond_2f
    :goto_2f
    return-void
.end method

.method getTextAfterCursor(I)Ljava/lang/String;
    .registers 5

    .line 3149
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v0

    .line 3150
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/2addr v1, p1

    add-int/lit8 v2, v0, -0x1

    if-le v1, v2, :cond_29

    .line 3152
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr v0, v2

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v1, v0}, Ltextwarrior/common/DocumentProvider;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3155
    :cond_29
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-virtual {v0, v1, p1}, Ltextwarrior/common/DocumentProvider;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method getTextBeforeCursor(I)Ljava/lang/String;
    .registers 4

    .line 3159
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr v0, p1

    if-gez v0, :cond_8

    const/4 v0, 0x0

    .line 3163
    :cond_8
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr v1, v0

    invoke-virtual {p1, v0, v1}, Ltextwarrior/common/DocumentProvider;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public inSelectionRange(I)Z
    .registers 4

    .line 2704
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    const/4 v1, 0x0

    if-gez v0, :cond_8

    return v1

    .line 2708
    :cond_8
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    if-gt v0, p1, :cond_15

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    if-ge p1, v0, :cond_15

    const/4 v1, 0x1

    :cond_15
    return v1
.end method

.method public final isSelectText()Z
    .registers 2

    .line 2669
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode:Z

    return v0
.end method

.method public final isSelectText2()Z
    .registers 2

    .line 2673
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode2:Z

    return v0
.end method

.method public lexDone(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ltextwarrior/common/Pair;",
            ">;)V"
        }
    .end annotation

    .line 2363
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    new-instance v1, Ltextwarrior/android/FreeScrollingTextField$TextFieldController$1;

    invoke-direct {v1, p0, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController$1;-><init>(Ltextwarrior/android/FreeScrollingTextField$TextFieldController;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public moveCaret(I)V
    .registers 5

    if-ltz p1, :cond_35

    .line 2615
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v0

    if-lt p1, v0, :cond_d

    goto :goto_35

    .line 2620
    :cond_d
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-virtual {p0, v0, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateSelectionRange(II)V

    .line 2621
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iput p1, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 2622
    invoke-direct {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateAfterCaretJump()V

    .line 2624
    iget-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode:Z

    if-nez p1, :cond_34

    .line 2626
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_selModeLis(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/android/OnSelectionChangedListener;

    move-result-object p1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->isSelectText()Z

    move-result v0

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-interface {p1, v0, v1, v2}, Ltextwarrior/android/OnSelectionChangedListener;->onSelectionChanged(ZII)V

    :cond_34
    return-void

    :cond_35
    :goto_35
    const-string p1, "Invalid caret position"

    .line 2616
    invoke-static {p1}, Ltextwarrior/common/TextWarriorException;->fail(Ljava/lang/String;)V

    return-void
.end method

.method public moveCaretDown()V
    .registers 9

    .line 2514
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->caretOnLastRowOfFile()Z

    move-result v0

    if-nez v0, :cond_6b

    .line 2515
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 2516
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v1

    add-int/lit8 v2, v1, 0x1

    .line 2518
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v3, v0}, Ltextwarrior/android/FreeScrollingTextField;->getColumn(I)I

    move-result v3

    .line 2519
    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v4, v1}, Ltextwarrior/common/DocumentProvider;->getRowSize(I)I

    move-result v4

    .line 2520
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v5, v2}, Ltextwarrior/common/DocumentProvider;->getRowSize(I)I

    move-result v5

    if-ge v3, v5, :cond_34

    .line 2524
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v5, v3, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/2addr v5, v4

    iput v5, v3, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    goto :goto_3f

    .line 2529
    :cond_34
    iget-object v6, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v7, v6, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr v4, v3

    add-int/2addr v4, v5

    add-int/lit8 v4, v4, -0x1

    add-int/2addr v7, v4

    iput v7, v6, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 2532
    :goto_3f
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v3}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-static {v3, v4}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fput_caretRow(Ltextwarrior/android/FreeScrollingTextField;I)V

    .line 2534
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-virtual {p0, v0, v3}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateSelectionRange(II)V

    .line 2535
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v3, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {v0, v3}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$mmakeCharVisible(Ltextwarrior/android/FreeScrollingTextField;I)Z

    move-result v0

    if-nez v0, :cond_62

    .line 2536
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    add-int/lit8 v3, v2, 0x1

    invoke-static {v0, v1, v3}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateRows(Ltextwarrior/android/FreeScrollingTextField;II)V

    .line 2538
    :cond_62
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_rowLis(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/common/RowListener;

    move-result-object v0

    invoke-interface {v0, v2}, Ltextwarrior/common/RowListener;->onRowChange(I)V

    :cond_6b
    return-void
.end method

.method public moveCaretLeft(Z)V
    .registers 5

    .line 2598
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    if-lez v0, :cond_3e

    .line 2599
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v0

    .line 2600
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 2601
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    .line 2602
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-virtual {p0, v1, v2}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateSelectionRange(II)V

    .line 2603
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {v1, v2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$mmakeCharVisible(Ltextwarrior/android/FreeScrollingTextField;I)Z

    move-result v1

    if-nez v1, :cond_39

    .line 2604
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v2

    add-int/lit8 v0, v0, 0x1

    invoke-static {v1, v2, v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateRows(Ltextwarrior/android/FreeScrollingTextField;II)V

    :cond_39
    if-nez p1, :cond_3e

    .line 2608
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->stopTextComposing()V

    :cond_3e
    return-void
.end method

.method public moveCaretRight(Z)V
    .registers 5

    .line 2577
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->caretOnEOF()Z

    move-result v0

    if-nez v0, :cond_40

    .line 2578
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v0

    .line 2579
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 2580
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    .line 2581
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-virtual {p0, v1, v2}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateSelectionRange(II)V

    .line 2582
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {v1, v2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$mmakeCharVisible(Ltextwarrior/android/FreeScrollingTextField;I)Z

    move-result v1

    if-nez v1, :cond_3b

    .line 2583
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v1, v0, v2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateRows(Ltextwarrior/android/FreeScrollingTextField;II)V

    :cond_3b
    if-nez p1, :cond_40

    .line 2587
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->stopTextComposing()V

    :cond_40
    return-void
.end method

.method public moveCaretUp()V
    .registers 7

    .line 2544
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->caretOnFirstRowOfFile()Z

    move-result v0

    if-nez v0, :cond_61

    .line 2545
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 2546
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v1

    add-int/lit8 v2, v1, -0x1

    .line 2548
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v3, v0}, Ltextwarrior/android/FreeScrollingTextField;->getColumn(I)I

    move-result v3

    .line 2549
    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v4, v2}, Ltextwarrior/common/DocumentProvider;->getRowSize(I)I

    move-result v4

    if-ge v3, v4, :cond_2c

    .line 2553
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v5, v3, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr v5, v4

    iput v5, v3, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    goto :goto_35

    .line 2558
    :cond_2c
    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v5, v4, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/lit8 v3, v3, 0x1

    sub-int/2addr v5, v3

    iput v5, v4, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 2560
    :goto_35
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v3}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-static {v3, v4}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fput_caretRow(Ltextwarrior/android/FreeScrollingTextField;I)V

    .line 2562
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-virtual {p0, v0, v3}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateSelectionRange(II)V

    .line 2563
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v3, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {v0, v3}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$mmakeCharVisible(Ltextwarrior/android/FreeScrollingTextField;I)Z

    move-result v0

    if-nez v0, :cond_58

    .line 2564
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v2, v1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateRows(Ltextwarrior/android/FreeScrollingTextField;II)V

    .line 2566
    :cond_58
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_rowLis(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/common/RowListener;

    move-result-object v0

    invoke-interface {v0, v2}, Ltextwarrior/common/RowListener;->onRowChange(I)V

    :cond_61
    return-void
.end method

.method public onPrintableChar(C)V
    .registers 11

    .line 2380
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    .line 2381
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->selectionDelete()V

    move v0, v1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    .line 2385
    :goto_b
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v2

    .line 2386
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v3, v2}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v3

    const/16 v4, 0x8

    const-string v5, ""

    if-eq p1, v4, :cond_dc

    const/16 v0, 0xa

    if-eq p1, v0, :cond_6e

    .line 2443
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    invoke-virtual {v0, p1, v4, v6, v7}, Ltextwarrior/common/DocumentProvider;->insertBefore(CIJ)V

    .line 2444
    invoke-virtual {p0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretRight(Z)V

    .line 2445
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_textLis:Ltextwarrior/android/TextChangeListener;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-interface {v0, p1, v4, v1}, Ltextwarrior/android/TextChangeListener;->onAdd(Ljava/lang/CharSequence;II)V

    .line 2447
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result p1

    if-eqz p1, :cond_17c

    .line 2448
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1, v2}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result p1

    if-eq v3, p1, :cond_67

    add-int/lit8 v2, v2, -0x1

    .line 2453
    :cond_67
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1, v2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateFromRow(Ltextwarrior/android/FreeScrollingTextField;I)V

    goto/16 :goto_17c

    .line 2422
    :cond_6e
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-boolean v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_isAutoIndent:Z

    if-eqz v0, :cond_91

    .line 2423
    invoke-direct {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->createAutoIndent()[C

    move-result-object v0

    .line 2424
    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v6, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v6, v6, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    invoke-virtual {v4, v0, v6, v7, v8}, Ltextwarrior/common/DocumentProvider;->insertBefore([CIJ)V

    .line 2425
    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    array-length v0, v0

    add-int/2addr v4, v0

    invoke-virtual {p0, v4}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaret(I)V

    goto :goto_a3

    .line 2428
    :cond_91
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    invoke-virtual {v0, p1, v4, v6, v7}, Ltextwarrior/common/DocumentProvider;->insertBefore(CIJ)V

    .line 2429
    invoke-virtual {p0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretRight(Z)V

    .line 2432
    :goto_a3
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result v0

    if-eqz v0, :cond_b9

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0, v2}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v0

    if-eq v3, v0, :cond_b9

    add-int/lit8 v2, v2, -0x1

    .line 2437
    :cond_b9
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_textLis:Ltextwarrior/android/TextChangeListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-interface {v0, p1, v3, v1}, Ltextwarrior/android/TextChangeListener;->onNewLine(Ljava/lang/String;II)V

    .line 2439
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1, v2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateFromRow(Ltextwarrior/android/FreeScrollingTextField;I)V

    goto/16 :goto_17c

    :cond_dc
    if-eqz v0, :cond_e0

    goto/16 :goto_17c

    .line 2394
    :cond_e0
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    if-lez v0, :cond_17c

    .line 2395
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr v4, v1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    invoke-virtual {v0, v4, v6, v7}, Ltextwarrior/common/DocumentProvider;->deleteAt(IJ)V

    .line 2396
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/lit8 v4, v4, -0x2

    invoke-virtual {v0, v4}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v0

    const v4, 0xd83d

    if-eq v0, v4, :cond_11c

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/lit8 v4, v4, -0x2

    invoke-virtual {v0, v4}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v0

    const v4, 0xd83c

    if-ne v0, v4, :cond_130

    .line 2397
    :cond_11c
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/lit8 v4, v4, -0x2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    invoke-virtual {v0, v4, v6, v7}, Ltextwarrior/common/DocumentProvider;->deleteAt(IJ)V

    .line 2398
    invoke-virtual {p0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretLeft(Z)V

    .line 2401
    :cond_130
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_textLis:Ltextwarrior/android/TextChangeListener;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-interface {v0, p1, v4, v1}, Ltextwarrior/android/TextChangeListener;->onDel(Ljava/lang/CharSequence;II)V

    .line 2402
    invoke-virtual {p0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaretLeft(Z)V

    .line 2404
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result p1

    if-ge p1, v2, :cond_161

    .line 2408
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v0

    invoke-static {p1, v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateFromRow(Ltextwarrior/android/FreeScrollingTextField;I)V

    goto :goto_17c

    .line 2410
    :cond_161
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result p1

    if-eqz p1, :cond_17c

    .line 2411
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1, v2}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result p1

    if-eq v3, p1, :cond_177

    add-int/lit8 v2, v2, -0x1

    .line 2416
    :cond_177
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1, v2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateFromRow(Ltextwarrior/android/FreeScrollingTextField;I)V

    .line 2458
    :cond_17c
    :goto_17c
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1, v1}, Ltextwarrior/android/FreeScrollingTextField;->setEdited(Z)V

    .line 2459
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->determineSpans()V

    return-void
.end method

.method public paste(Ljava/lang/String;)V
    .registers 9

    if-nez p1, :cond_3

    return-void

    .line 2854
    :cond_3
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->beginBatchEdit()V

    .line 2855
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->selectionDelete()V

    .line 2857
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v0

    .line 2858
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1, v0}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v1

    .line 2859
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v3

    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    invoke-virtual {v2, v3, v4, v5, v6}, Ltextwarrior/common/DocumentProvider;->insertBefore([CIJ)V

    .line 2860
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_textLis:Ltextwarrior/android/TextChangeListener;

    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-interface {v2, p1, v3, v4}, Ltextwarrior/android/TextChangeListener;->onAdd(Ljava/lang/CharSequence;II)V

    .line 2861
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v2}, Ltextwarrior/common/DocumentProvider;->endBatchEdit()V

    .line 2863
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v3, v2, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v3, p1

    iput v3, v2, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 2864
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    .line 2866
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Ltextwarrior/android/FreeScrollingTextField;->setEdited(Z)V

    .line 2867
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->determineSpans()V

    .line 2868
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->stopTextComposing()V

    .line 2870
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, p1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {p1, v2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$mmakeCharVisible(Ltextwarrior/android/FreeScrollingTextField;I)Z

    move-result p1

    if-nez p1, :cond_9f

    .line 2873
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result p1

    if-eqz p1, :cond_7f

    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    .line 2874
    invoke-virtual {p1, v0}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result p1

    if-eq v1, p1, :cond_7f

    add-int/lit8 p1, v0, -0x1

    goto :goto_80

    :cond_7f
    move p1, v0

    .line 2878
    :goto_80
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v1

    if-ne v0, v1, :cond_9a

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result v0

    if-nez v0, :cond_9a

    .line 2880
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    add-int/lit8 v1, p1, 0x1

    invoke-static {v0, p1, v1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateRows(Ltextwarrior/android/FreeScrollingTextField;II)V

    goto :goto_9f

    .line 2884
    :cond_9a
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0, p1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateFromRow(Ltextwarrior/android/FreeScrollingTextField;I)V

    :cond_9f
    :goto_9f
    return-void
.end method

.method replaceComposingText(IILjava/lang/String;)V
    .registers 13

    .line 3044
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4d

    .line 3045
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    invoke-virtual {v0, v3}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v0

    .line 3046
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v3, v0}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v3

    .line 3048
    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    sub-int/2addr v4, v5

    if-lez v4, :cond_47

    .line 3051
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v6, v5, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    iput v6, v5, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 3052
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v6, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v6, v6, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    invoke-virtual {v5, v6, v4, v7, v8}, Ltextwarrior/common/DocumentProvider;->deleteAt(IIJ)V

    .line 3054
    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v4}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v4

    if-eq v0, v4, :cond_44

    move v4, v2

    goto :goto_45

    :cond_44
    move v4, v1

    :goto_45
    move v5, v1

    goto :goto_49

    :cond_47
    move v4, v1

    move v5, v2

    .line 3060
    :goto_49
    invoke-virtual {p0, v2}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->setSelectText(Z)V

    goto :goto_63

    .line 3063
    :cond_4d
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v0

    .line 3064
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v4}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v4

    invoke-virtual {v3, v4}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v3

    move v4, v1

    move v5, v2

    :goto_63
    if-lez p2, :cond_91

    .line 3069
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v5, p1}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v5

    if-ge v5, v0, :cond_78

    .line 3072
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0, v5}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v3

    move v0, v5

    .line 3075
    :cond_78
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v5}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v5

    if-eq v0, v5, :cond_81

    move v4, v2

    .line 3079
    :cond_81
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iput p1, v5, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 3080
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    invoke-virtual {v5, p1, p2, v6, v7}, Ltextwarrior/common/DocumentProvider;->deleteAt(IIJ)V

    move v5, v1

    :cond_91
    if-eqz p3, :cond_cb

    .line 3085
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_cb

    .line 3086
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v5, p1}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result p1

    if-ge p1, v0, :cond_ac

    .line 3089
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0, p1}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v3

    move v0, p1

    .line 3092
    :cond_ac
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p3}, Ljava/lang/String;->toCharArray()[C

    move-result-object v5

    iget-object v6, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v6, v6, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    invoke-virtual {p1, v5, v6, v7, v8}, Ltextwarrior/common/DocumentProvider;->insertBefore([CIJ)V

    .line 3093
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v5, p1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v5, v6

    iput v5, p1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    move v5, v1

    .line 3097
    :cond_cb
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_textLis:Ltextwarrior/android/TextChangeListener;

    iget-object v6, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v6, v6, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, p2

    invoke-interface {p1, p3, v6, v7}, Ltextwarrior/android/TextChangeListener;->onAdd(Ljava/lang/CharSequence;II)V

    if-eqz v5, :cond_e5

    .line 3099
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1, v1}, Ltextwarrior/android/FreeScrollingTextField;->setEdited(Z)V

    .line 3100
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->determineSpans()V

    .line 3103
    :cond_e5
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result p1

    .line 3104
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    .line 3105
    iget-object p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result p2

    if-eq p1, p2, :cond_f7

    goto :goto_f8

    :cond_f7
    move v2, v4

    .line 3109
    :goto_f8
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget p2, p1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$mmakeCharVisible(Ltextwarrior/android/FreeScrollingTextField;I)Z

    move-result p1

    if-nez p1, :cond_13a

    .line 3111
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result p1

    if-eqz p1, :cond_118

    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    .line 3112
    invoke-virtual {p1, v0}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result p1

    if-eq v3, p1, :cond_118

    add-int/lit8 v0, v0, -0x1

    :cond_118
    if-eqz v2, :cond_135

    .line 3116
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result p1

    if-nez p1, :cond_135

    .line 3118
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result p2

    iget-object p3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p3}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result p3

    add-int/2addr p3, v1

    invoke-static {p1, p2, p3}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateRows(Ltextwarrior/android/FreeScrollingTextField;II)V

    goto :goto_13a

    .line 3122
    :cond_135
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1, v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateFromRow(Ltextwarrior/android/FreeScrollingTextField;I)V

    :cond_13a
    :goto_13a
    return-void
.end method

.method replaceText(IILjava/lang/String;)V
    .registers 13

    .line 2946
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4d

    .line 2947
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    invoke-virtual {v0, v3}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v0

    .line 2948
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v3, v0}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v3

    .line 2950
    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    sub-int/2addr v4, v5

    if-lez v4, :cond_47

    .line 2953
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v6, v5, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    iput v6, v5, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 2954
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v6, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v6, v6, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    invoke-virtual {v5, v6, v4, v7, v8}, Ltextwarrior/common/DocumentProvider;->deleteAt(IIJ)V

    .line 2956
    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v4}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v4

    if-eq v0, v4, :cond_44

    move v4, v2

    goto :goto_45

    :cond_44
    move v4, v1

    :goto_45
    move v5, v1

    goto :goto_49

    :cond_47
    move v4, v1

    move v5, v2

    .line 2962
    :goto_49
    invoke-virtual {p0, v2}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->setSelectText(Z)V

    goto :goto_63

    .line 2965
    :cond_4d
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v0

    .line 2966
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v4}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v4

    invoke-virtual {v3, v4}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v3

    move v4, v1

    move v5, v2

    :goto_63
    if-lez p2, :cond_91

    .line 2971
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v5, p1}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v5

    if-ge v5, v0, :cond_78

    .line 2974
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0, v5}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v3

    move v0, v5

    .line 2977
    :cond_78
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v5}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v5

    if-eq v0, v5, :cond_81

    move v4, v2

    .line 2981
    :cond_81
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iput p1, v5, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 2982
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    invoke-virtual {v5, p1, p2, v6, v7}, Ltextwarrior/common/DocumentProvider;->deleteAt(IIJ)V

    move v5, v1

    :cond_91
    if-eqz p3, :cond_cb

    .line 2987
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_cb

    .line 2988
    iget-object p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p2, p2, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p2, p1}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result p1

    if-ge p1, v0, :cond_ac

    .line 2991
    iget-object p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p2, p2, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p2, p1}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v3

    move v0, p1

    .line 2994
    :cond_ac
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p3}, Ljava/lang/String;->toCharArray()[C

    move-result-object p2

    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    invoke-virtual {p1, p2, v5, v6, v7}, Ltextwarrior/common/DocumentProvider;->insertBefore([CIJ)V

    .line 2995
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget p2, p1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    add-int/2addr p2, p3

    iput p2, p1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    move v5, v1

    :cond_cb
    if-eqz v5, :cond_d5

    .line 3000
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1, v1}, Ltextwarrior/android/FreeScrollingTextField;->setEdited(Z)V

    .line 3001
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->determineSpans()V

    .line 3004
    :cond_d5
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result p1

    .line 3005
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    .line 3006
    iget-object p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result p2

    if-eq p1, p2, :cond_e7

    goto :goto_e8

    :cond_e7
    move v2, v4

    .line 3010
    :goto_e8
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget p2, p1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$mmakeCharVisible(Ltextwarrior/android/FreeScrollingTextField;I)Z

    move-result p1

    if-nez p1, :cond_12a

    .line 3012
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result p1

    if-eqz p1, :cond_108

    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    .line 3013
    invoke-virtual {p1, v0}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result p1

    if-eq v3, p1, :cond_108

    add-int/lit8 v0, v0, -0x1

    :cond_108
    if-eqz v2, :cond_125

    .line 3017
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result p1

    if-nez p1, :cond_125

    .line 3019
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result p2

    iget-object p3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p3}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result p3

    add-int/2addr p3, v1

    invoke-static {p1, p2, p3}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateRows(Ltextwarrior/android/FreeScrollingTextField;II)V

    goto :goto_12a

    .line 3023
    :cond_125
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1, v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateFromRow(Ltextwarrior/android/FreeScrollingTextField;I)V

    :cond_12a
    :goto_12a
    return-void
.end method

.method public selectionDelete()V
    .registers 11

    .line 2897
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode:Z

    if-nez v0, :cond_5

    return-void

    .line 2901
    :cond_5
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    if-lez v0, :cond_a4

    .line 2904
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    invoke-virtual {v2, v3}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v2

    .line 2905
    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v3, v2}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v3

    .line 2906
    iget-object v4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    invoke-virtual {v4, v5}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v2, :cond_36

    move v4, v5

    goto :goto_37

    :cond_36
    move v4, v1

    .line 2907
    :goto_37
    iget-object v6, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v6, v6, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v7, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v7, v7, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    invoke-virtual {v6, v7, v0, v8, v9}, Ltextwarrior/common/DocumentProvider;->deleteAt(IIJ)V

    .line 2908
    iget-object v6, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v6, v6, Ltextwarrior/android/FreeScrollingTextField;->_textLis:Ltextwarrior/android/TextChangeListener;

    iget-object v7, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v7, v7, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    const-string v8, ""

    invoke-interface {v6, v8, v7, v0}, Ltextwarrior/android/TextChangeListener;->onDel(Ljava/lang/CharSequence;II)V

    .line 2909
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v6, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    iput v6, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 2910
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    .line 2911
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0, v5}, Ltextwarrior/android/FreeScrollingTextField;->setEdited(Z)V

    .line 2912
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->determineSpans()V

    .line 2913
    invoke-virtual {p0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->setSelectText(Z)V

    .line 2914
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->stopTextComposing()V

    .line 2916
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-static {v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$mmakeCharVisible(Ltextwarrior/android/FreeScrollingTextField;I)Z

    move-result v0

    if-nez v0, :cond_ac

    .line 2919
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result v0

    if-eqz v0, :cond_8a

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    .line 2920
    invoke-virtual {v0, v2}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result v0

    if-eq v3, v0, :cond_8a

    add-int/lit8 v2, v2, -0x1

    :cond_8a
    if-eqz v4, :cond_9e

    .line 2924
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->isWordWrap()Z

    move-result v0

    if-nez v0, :cond_9e

    .line 2926
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    add-int/lit8 v1, v2, 0x1

    invoke-static {v0, v2, v1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateRows(Ltextwarrior/android/FreeScrollingTextField;II)V

    goto :goto_ac

    .line 2930
    :cond_9e
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0, v2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateFromRow(Ltextwarrior/android/FreeScrollingTextField;I)V

    goto :goto_ac

    .line 2935
    :cond_a4
    invoke-virtual {p0, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->setSelectText(Z)V

    .line 2936
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateCaretRow(Ltextwarrior/android/FreeScrollingTextField;)V

    :cond_ac
    :goto_ac
    return-void
.end method

.method public setSelectText(Z)V
    .registers 5

    .line 2686
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode:Z

    xor-int/2addr v0, p1

    if-nez v0, :cond_6

    return-void

    :cond_6
    if-eqz p1, :cond_15

    .line 2691
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    iput v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    .line 2692
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    iput v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    goto :goto_1e

    .line 2695
    :cond_15
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    const/4 v1, -0x1

    iput v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    .line 2696
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iput v1, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    .line 2698
    :goto_1e
    iput-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode:Z

    .line 2699
    iput-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode2:Z

    .line 2700
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_selModeLis(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/android/OnSelectionChangedListener;

    move-result-object v0

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getSelectionStart()I

    move-result v1

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->getSelectionEnd()I

    move-result v2

    invoke-interface {v0, p1, v1, v2}, Ltextwarrior/android/OnSelectionChangedListener;->onSelectionChanged(ZII)V

    return-void
.end method

.method public setSelectionRange(IIZZ)V
    .registers 8

    const/4 v0, 0x1

    if-ltz p1, :cond_12

    .line 2723
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    .line 2724
    invoke-virtual {v1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v1

    sub-int/2addr v1, v0

    if-gt p2, v1, :cond_12

    if-ltz p2, :cond_12

    move v1, v0

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    const-string v2, "Invalid range to select"

    .line 2723
    invoke-static {v1, v2}, Ltextwarrior/common/TextWarriorException;->assertVerbose(ZLjava/lang/String;)V

    .line 2727
    iget-boolean v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode:Z

    if-eqz v1, :cond_22

    .line 2729
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateSelectionRows(Ltextwarrior/android/FreeScrollingTextField;)V

    goto :goto_2f

    .line 2733
    :cond_22
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateCaretRow(Ltextwarrior/android/FreeScrollingTextField;)V

    if-eqz p4, :cond_2d

    .line 2735
    invoke-virtual {p0, v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->setSelectText(Z)V

    goto :goto_2f

    .line 2737
    :cond_2d
    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode:Z

    .line 2740
    :goto_2f
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iput p1, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    .line 2741
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    add-int/2addr v0, p2

    iput v0, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    .line 2743
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget p2, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    iput p2, p1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    .line 2745
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->updateCaretRow()V

    if-eqz p4, :cond_5a

    .line 2747
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_selModeLis(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/android/OnSelectionChangedListener;

    move-result-object p1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->isSelectText()Z

    move-result p2

    iget-object p4, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget p4, p4, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    invoke-interface {p1, p2, p4, v0}, Ltextwarrior/android/OnSelectionChangedListener;->onSelectionChanged(ZII)V

    .line 2748
    :cond_5a
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget p2, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    invoke-static {p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$mmakeCharVisible(Ltextwarrior/android/FreeScrollingTextField;I)Z

    move-result p1

    if-eqz p3, :cond_6c

    .line 2753
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget p2, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    invoke-static {p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$mmakeCharVisible(Ltextwarrior/android/FreeScrollingTextField;I)Z

    move-result p1

    :cond_6c
    if-nez p1, :cond_73

    .line 2757
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$minvalidateSelectionRows(Ltextwarrior/android/FreeScrollingTextField;)V

    :cond_73
    return-void
.end method

.method public stopTextComposing()V
    .registers 3

    .line 2654
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    .line 2655
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 2659
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    .line 2661
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_inputConnection(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;

    move-result-object v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_inputConnection(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;

    move-result-object v0

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->isComposingStarted()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 2662
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_inputConnection(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;

    move-result-object v0

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->resetComposingState()V

    :cond_30
    return-void
.end method

.method updateCaretRow()V
    .registers 3

    .line 2646
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-virtual {v0, v1}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result v0

    .line 2647
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_caretRow(Ltextwarrior/android/FreeScrollingTextField;)I

    move-result v1

    if-eq v1, v0, :cond_22

    .line 2648
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v1, v0}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fput_caretRow(Ltextwarrior/android/FreeScrollingTextField;I)V

    .line 2649
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_rowLis(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/common/RowListener;

    move-result-object v1

    invoke-interface {v1, v0}, Ltextwarrior/common/RowListener;->onRowChange(I)V

    :cond_22
    return-void
.end method

.method public updateSelectionRange(II)V
    .registers 5

    .line 2788
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->_isInSelectionMode:Z

    if-nez v0, :cond_5

    return-void

    .line 2792
    :cond_5
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    if-ge p1, v0, :cond_21

    .line 2793
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    if-le p2, p1, :cond_1c

    .line 2794
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    iput v0, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    .line 2795
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iput p2, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    goto :goto_36

    .line 2798
    :cond_1c
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iput p2, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    goto :goto_36

    .line 2803
    :cond_21
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    if-ge p2, p1, :cond_32

    .line 2804
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    iput v0, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    .line 2805
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iput p2, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    goto :goto_36

    .line 2808
    :cond_32
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iput p2, p1, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    .line 2812
    :goto_36
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {p1}, Ltextwarrior/android/FreeScrollingTextField;->-$$Nest$fget_selModeLis(Ltextwarrior/android/FreeScrollingTextField;)Ltextwarrior/android/OnSelectionChangedListener;

    move-result-object p1

    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->isSelectText()Z

    move-result p2

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    invoke-interface {p1, p2, v0, v1}, Ltextwarrior/android/OnSelectionChangedListener;->onSelectionChanged(ZII)V

    return-void
.end method

###### Class textwarrior.android.FreeScrollingTextField.TextFieldController.AnonymousClass1 (textwarrior.android.FreeScrollingTextField$TextFieldController$1)
.class Ltextwarrior/android/FreeScrollingTextField$TextFieldController$1;
.super Ljava/lang/Object;
.source "FreeScrollingTextField.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->lexDone(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

.field final synthetic val$results:Ljava/util/List;


# direct methods
.method constructor <init>(Ltextwarrior/android/FreeScrollingTextField$TextFieldController;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2363
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController$1;->this$1:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    iput-object p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController$1;->val$results:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2366
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController$1;->this$1:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController$1;->val$results:Ljava/util/List;

    invoke-virtual {v0, v1}, Ltextwarrior/common/DocumentProvider;->setSpans(Ljava/util/List;)V

    .line 2367
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController$1;->this$1:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->invalidate()V

    return-void
.end method

###### Class textwarrior.android.FreeScrollingTextField.TextFieldInputConnection (textwarrior.android.FreeScrollingTextField$TextFieldInputConnection)
.class Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;
.super Landroid/view/inputmethod/BaseInputConnection;
.source "FreeScrollingTextField.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/android/FreeScrollingTextField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TextFieldInputConnection"
.end annotation


# instance fields
.field private _composingCharCount:I

.field private _isComposing:Z

.field final synthetic this$0:Ltextwarrior/android/FreeScrollingTextField;


# direct methods
.method public constructor <init>(Ltextwarrior/android/FreeScrollingTextField;Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 3

    .line 3237
    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    const/4 p1, 0x1

    .line 3238
    invoke-direct {p0, p2, p1}, Landroid/view/inputmethod/BaseInputConnection;-><init>(Landroid/view/View;Z)V

    const/4 p1, 0x0

    .line 3234
    iput-boolean p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->_isComposing:Z

    .line 3235
    iput p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->_composingCharCount:I

    return-void
.end method


# virtual methods
.method public beginBatchEdit()Z
    .registers 3

    const-string v0, "beginBatch"

    const-string v1, ""

    .line 3416
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3417
    invoke-super {p0}, Landroid/view/inputmethod/BaseInputConnection;->beginBatchEdit()Z

    move-result v0

    return v0
.end method

.method public commitText(Ljava/lang/CharSequence;I)Z
    .registers 7

    .line 3310
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->_composingCharCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "commitText:"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3311
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    .line 3312
    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getCaretPosition()I

    move-result v1

    iget v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->_composingCharCount:I

    sub-int/2addr v1, v2

    .line 3314
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 3311
    invoke-virtual {v0, v1, v2, v3}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->replaceComposingText(IILjava/lang/String;)V

    const/4 v0, 0x0

    .line 3315
    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->_composingCharCount:I

    .line 3316
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1}, Ltextwarrior/common/DocumentProvider;->endBatchEdit()V

    const/4 v1, 0x1

    if-le p2, v1, :cond_55

    .line 3319
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/2addr v2, p2

    sub-int/2addr v2, v1

    invoke-virtual {p1, v2}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaret(I)V

    goto :goto_68

    :cond_55
    if-gtz p2, :cond_68

    .line 3325
    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    iget-object v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    sub-int/2addr v3, p1

    sub-int/2addr v3, p2

    invoke-virtual {v2, v3}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaret(I)V

    .line 3327
    :cond_68
    :goto_68
    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->_isComposing:Z

    return v1
.end method

.method public deleteSurroundingText(II)Z
    .registers 5

    .line 3335
    iget v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->_composingCharCount:I

    if-eqz v0, :cond_b

    const-string v0, "lua"

    const-string v1, "Warning: Implmentation of InputConnection.deleteSurroundingText will not skip composing text"

    .line 3336
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3341
    :cond_b
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {v0, p1, p2}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->deleteAroundComposingText(II)V

    const/4 p1, 0x1

    return p1
.end method

.method public endBatchEdit()Z
    .registers 3

    const-string v0, "endBatch"

    const-string v1, ""

    .line 3423
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3425
    invoke-super {p0}, Landroid/view/inputmethod/BaseInputConnection;->endBatchEdit()Z

    move-result v0

    return v0
.end method

.method public finishComposingText()Z
    .registers 3

    const-string v0, "finishComposing"

    const-string v1, ""

    .line 3347
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3348
    invoke-virtual {p0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->resetComposingState()V

    const/4 v0, 0x1

    return v0
.end method

.method public getCursorCapsMode(I)I
    .registers 9

    and-int/lit16 v0, p1, 0x2000

    const/16 v1, 0x4000

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x2000

    if-ne v0, v4, :cond_2c

    .line 3360
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr v0, v2

    if-ltz v0, :cond_23

    .line 3361
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v2

    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v5, v0}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v0

    invoke-virtual {v2, v0}, Ltextwarrior/common/Language;->isWhitespace(C)Z

    move-result v0

    if-eqz v0, :cond_5d

    :cond_23
    and-int/2addr p1, v1

    if-ne p1, v1, :cond_2a

    const/16 p1, 0x6000

    move v1, p1

    goto :goto_5e

    :cond_2a
    move v1, v4

    goto :goto_5e

    .line 3377
    :cond_2c
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object p1

    .line 3379
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr v0, v2

    move v4, v3

    :goto_36
    if-ltz v0, :cond_5a

    .line 3388
    iget-object v5, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v5, v5, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v5, v0}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v5

    const/16 v6, 0xa

    if-ne v5, v6, :cond_45

    goto :goto_5a

    .line 3393
    :cond_45
    invoke-virtual {p1, v5}, Ltextwarrior/common/Language;->isWhitespace(C)Z

    move-result v6

    if-nez v6, :cond_55

    if-eqz v4, :cond_53

    .line 3394
    invoke-virtual {p1, v5}, Ltextwarrior/common/Language;->isSentenceTerminator(C)Z

    move-result p1

    if-nez p1, :cond_5a

    :cond_53
    move v2, v3

    goto :goto_5a

    :cond_55
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_36

    :cond_5a
    :goto_5a
    if-eqz v2, :cond_5d

    goto :goto_5e

    :cond_5d
    move v1, v3

    :goto_5e
    return v1
.end method

.method public getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;
    .registers 3

    .line 3466
    new-instance p1, Landroid/view/inputmethod/ExtractedText;

    invoke-direct {p1}, Landroid/view/inputmethod/ExtractedText;-><init>()V

    .line 3467
    iget-object p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p2}, Ltextwarrior/android/FreeScrollingTextField;->getSelectionStart()I

    move-result p2

    iput p2, p1, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    .line 3468
    iget-object p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p2}, Ltextwarrior/android/FreeScrollingTextField;->getSelectionEnd()I

    move-result p2

    iput p2, p1, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    const/4 p2, 0x1

    .line 3469
    iput p2, p1, Landroid/view/inputmethod/ExtractedText;->flags:I

    .line 3470
    iget-object p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p2, p2, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iput-object p2, p1, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    const/4 p2, 0x2

    .line 3471
    iput p2, p1, Landroid/view/inputmethod/ExtractedText;->startOffset:I

    return-object p1
.end method

.method public isComposingStarted()Z
    .registers 2

    .line 3275
    iget-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->_isComposing:Z

    return v0
.end method

.method public performContextMenuAction(I)Z
    .registers 2

    packed-switch p1, :pswitch_data_20

    packed-switch p1, :pswitch_data_2c

    goto :goto_1e

    .line 3258
    :pswitch_7
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->paste()V

    goto :goto_1e

    .line 3252
    :pswitch_d
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->copy()V

    goto :goto_1e

    .line 3255
    :pswitch_13
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->cut()V

    goto :goto_1e

    .line 3263
    :pswitch_19
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->selectAll()V

    :goto_1e
    const/4 p1, 0x0

    return p1

    :pswitch_data_20
    .packed-switch 0x102001f
        :pswitch_19
        :pswitch_13
        :pswitch_d
        :pswitch_7
    .end packed-switch

    :pswitch_data_2c
    .packed-switch 0x1020028
        :pswitch_19
        :pswitch_19
    .end packed-switch
.end method

.method public resetComposingState()V
    .registers 2

    const/4 v0, 0x0

    .line 3242
    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->_composingCharCount:I

    .line 3243
    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->_isComposing:Z

    .line 3244
    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->endBatchEdit()V

    return-void
.end method

.method public setComposingText(Ljava/lang/CharSequence;I)Z
    .registers 8

    const-string v0, "seComposing"

    const-string v1, ""

    .line 3280
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 3281
    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->_isComposing:Z

    .line 3282
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1}, Ltextwarrior/common/DocumentProvider;->isBatchEdit()Z

    move-result v1

    if-nez v1, :cond_1b

    .line 3283
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1}, Ltextwarrior/common/DocumentProvider;->beginBatchEdit()V

    .line 3286
    :cond_1b
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    .line 3287
    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->getCaretPosition()I

    move-result v2

    iget v3, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->_composingCharCount:I

    sub-int/2addr v2, v3

    .line 3289
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3286
    invoke-virtual {v1, v2, v3, v4}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->replaceComposingText(IILjava/lang/String;)V

    .line 3290
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    iput v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->_composingCharCount:I

    if-le p2, v0, :cond_45

    .line 3294
    iget-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    add-int/2addr v1, p2

    sub-int/2addr v1, v0

    invoke-virtual {p1, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaret(I)V

    goto :goto_58

    :cond_45
    if-gtz p2, :cond_58

    .line 3297
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    iget-object v2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    sub-int/2addr v2, p1

    sub-int/2addr v2, p2

    invoke-virtual {v1, v2}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaret(I)V

    :cond_58
    :goto_58
    return v0
.end method

.method public setSelection(II)Z
    .registers 6

    .line 3442
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setSelection:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "input"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    if-ne p1, p2, :cond_29

    .line 3453
    iget-object p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p2, p2, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    invoke-virtual {p2, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->moveCaret(I)V

    goto :goto_32

    .line 3457
    :cond_29
    iget-object v1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldInputConnection;->this$0:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_fieldController:Ltextwarrior/android/FreeScrollingTextField$TextFieldController;

    sub-int/2addr p2, p1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, p2, v2, v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldController;->setSelectionRange(IIZZ)V

    :goto_32
    return v0
.end method

###### Class textwarrior.android.FreeScrollingTextField.TextFieldUiState (textwarrior.android.FreeScrollingTextField$TextFieldUiState)
.class public Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;
.super Ljava/lang/Object;
.source "FreeScrollingTextField.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/android/FreeScrollingTextField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TextFieldUiState"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field final _caretPosition:I

.field final _scrollX:I

.field final _scrollY:I

.field final _selectBegin:I

.field final _selectEnd:I

.field final _selectMode:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 3214
    new-instance v0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState$1;

    invoke-direct {v0}, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState$1;-><init>()V

    sput-object v0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 3195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3196
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_caretPosition:I

    .line 3197
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_scrollX:I

    .line 3198
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_scrollY:I

    .line 3199
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_1d

    const/4 v0, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v0, 0x0

    :goto_1e
    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_selectMode:Z

    .line 3200
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_selectBegin:I

    .line 3201
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_selectEnd:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 3

    .line 3186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3187
    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->getCaretPosition()I

    move-result v0

    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_caretPosition:I

    .line 3188
    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v0

    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_scrollX:I

    .line 3189
    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v0

    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_scrollY:I

    .line 3190
    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->isSelectText()Z

    move-result v0

    iput-boolean v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_selectMode:Z

    .line 3191
    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->getSelectionStart()I

    move-result v0

    iput v0, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_selectBegin:I

    .line 3192
    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->getSelectionEnd()I

    move-result p1

    iput p1, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_selectEnd:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 3206
    iget p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_caretPosition:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 3207
    iget p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_scrollX:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 3208
    iget p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_scrollY:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 3209
    iget-boolean p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_selectMode:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 3210
    iget p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_selectBegin:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 3211
    iget p2, p0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;->_selectEnd:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

###### Class textwarrior.android.FreeScrollingTextField.TextFieldUiState.AnonymousClass1 (textwarrior.android.FreeScrollingTextField$TextFieldUiState$1)
.class Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState$1;
.super Ljava/lang/Object;
.source "FreeScrollingTextField.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 3214
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 3214
    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState$1;->createFromParcel(Landroid/os/Parcel;)Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;
    .registers 4

    .line 3217
    new-instance v0, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;-><init>(Landroid/os/Parcel;Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState-IA;)V

    return-object v0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 3214
    invoke-virtual {p0, p1}, Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState$1;->newArray(I)[Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;
    .registers 2

    .line 3222
    new-array p1, p1, [Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState;

    return-object p1
.end method

###### Class textwarrior.android.FreeScrollingTextField.TextFieldUiStateIA (textwarrior.android.FreeScrollingTextField$TextFieldUiState-IA)
.class public final synthetic Ltextwarrior/android/FreeScrollingTextField$TextFieldUiState-IA;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

###### Class textwarrior.android.FreeScrollingTextField$$ExternalSyntheticLambda0 (textwarrior.android.FreeScrollingTextField$$ExternalSyntheticLambda0)
.class public final synthetic Ltextwarrior/android/FreeScrollingTextField$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ltextwarrior/android/OnSelectionChangedListener;


# instance fields
.field public final synthetic f$0:Ltextwarrior/android/FreeScrollingTextField;


# direct methods
.method public synthetic constructor <init>(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltextwarrior/android/FreeScrollingTextField$$ExternalSyntheticLambda0;->f$0:Ltextwarrior/android/FreeScrollingTextField;

    return-void
.end method


# virtual methods
.method public final onSelectionChanged(ZII)V
    .registers 5

    iget-object v0, p0, Ltextwarrior/android/FreeScrollingTextField$$ExternalSyntheticLambda0;->f$0:Ltextwarrior/android/FreeScrollingTextField;

    invoke-static {v0, p1, p2, p3}, Ltextwarrior/android/FreeScrollingTextField;->$r8$lambda$KsfXk0pqWxfogJjXJ0jFxUH7n4w(Ltextwarrior/android/FreeScrollingTextField;ZII)V

    return-void
.end method
