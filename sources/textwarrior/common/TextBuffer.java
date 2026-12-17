package textwarrior.common;

import java.util.List;
import java.util.Vector;

/* JADX INFO: loaded from: classes3.dex */
public class TextBuffer implements CharSequence {
    protected static final int MIN_GAP_SIZE = 50;
    private int _allocMultiplier;
    private TextBufferCache _cache;
    protected char[] _contents;
    protected int _gapEndIndex;
    protected int _gapStartIndex;
    protected int _lineCount;
    protected List<Pair> _spans;
    private UndoStack _undoStack;

    public static int memoryNeeded(int i) {
        long j = i + 50 + 1;
        if (j < 2147483647L) {
            return (int) j;
        }
        return -1;
    }

    @Override // java.lang.CharSequence
    public int length() {
        return getTextLength();
    }

    public TextBuffer() {
        char[] cArr = new char[51];
        this._contents = cArr;
        cArr[50] = 65535;
        this._allocMultiplier = 1;
        this._gapStartIndex = 0;
        this._gapEndIndex = 50;
        this._lineCount = 1;
        this._cache = new TextBufferCache();
        this._undoStack = new UndoStack(this);
    }

    public synchronized void setBuffer(char[] cArr, int i, int i2) {
        this._contents = cArr;
        initGap(i);
        this._lineCount = i2;
        this._allocMultiplier = 1;
    }

    public synchronized void setBuffer(char[] cArr) {
        int length = cArr.length;
        int i = 1;
        for (char c : cArr) {
            if (c == '\n') {
                i++;
            }
        }
        setBuffer(cArr, length, i);
    }

    public synchronized String getLine(int i) {
        int lineOffset = getLineOffset(i);
        if (lineOffset < 0) {
            return new String();
        }
        return subSequence(lineOffset, getLineSize(i)).toString();
    }

    public synchronized int getLineOffset(int i) {
        if (i < 0) {
            return -1;
        }
        Pair nearestLine = this._cache.getNearestLine(i);
        int first = nearestLine.getFirst();
        int second = nearestLine.getSecond();
        if (i > first) {
            second = findCharOffset(i, first, second);
        } else if (i < first) {
            second = findCharOffsetBackward(i, first, second);
        }
        if (second >= 0) {
            this._cache.updateEntry(i, second);
        }
        return second;
    }

    private int findCharOffset(int i, int i2, int i3) {
        int iLogicalToRealIndex = logicalToRealIndex(i3);
        TextWarriorException.assertVerbose(isValid(i3), "findCharOffsetBackward: Invalid startingOffset given");
        while (i2 < i) {
            char[] cArr = this._contents;
            if (iLogicalToRealIndex >= cArr.length) {
                break;
            }
            if (cArr[iLogicalToRealIndex] == '\n') {
                i2++;
            }
            iLogicalToRealIndex++;
            if (iLogicalToRealIndex == this._gapStartIndex) {
                iLogicalToRealIndex = this._gapEndIndex;
            }
        }
        if (i2 != i) {
            return -1;
        }
        return realToLogicalIndex(iLogicalToRealIndex);
    }

    private int findCharOffsetBackward(int i, int i2, int i3) {
        if (i == 0) {
            return 0;
        }
        TextWarriorException.assertVerbose(isValid(i3), "findCharOffsetBackward: Invalid startOffset given");
        int iLogicalToRealIndex = logicalToRealIndex(i3);
        while (i2 > i - 1 && iLogicalToRealIndex >= 0) {
            if (iLogicalToRealIndex == this._gapEndIndex) {
                iLogicalToRealIndex = this._gapStartIndex;
            }
            iLogicalToRealIndex--;
            if (this._contents[iLogicalToRealIndex] == '\n') {
                i2--;
            }
        }
        if (iLogicalToRealIndex >= 0) {
            return realToLogicalIndex(iLogicalToRealIndex) + 1;
        }
        TextWarriorException.assertVerbose(false, "findCharOffsetBackward: Invalid cache entry or line arguments");
        return -1;
    }

    public synchronized int findLineNumber(int i) {
        int i2;
        int iRealToLogicalIndex;
        if (!isValid(i)) {
            return -1;
        }
        Pair nearestCharOffset = this._cache.getNearestCharOffset(i);
        int first = nearestCharOffset.getFirst();
        int iLogicalToRealIndex = logicalToRealIndex(nearestCharOffset.getSecond());
        int iLogicalToRealIndex2 = logicalToRealIndex(i);
        if (iLogicalToRealIndex2 > iLogicalToRealIndex) {
            i2 = -1;
            iRealToLogicalIndex = -1;
            while (iLogicalToRealIndex < iLogicalToRealIndex2) {
                char[] cArr = this._contents;
                if (iLogicalToRealIndex >= cArr.length) {
                    break;
                }
                if (cArr[iLogicalToRealIndex] == '\n') {
                    first++;
                    iRealToLogicalIndex = realToLogicalIndex(iLogicalToRealIndex) + 1;
                    i2 = first;
                }
                iLogicalToRealIndex++;
                if (iLogicalToRealIndex == this._gapStartIndex) {
                    iLogicalToRealIndex = this._gapEndIndex;
                }
            }
        } else {
            i2 = -1;
            iRealToLogicalIndex = -1;
            if (iLogicalToRealIndex2 < iLogicalToRealIndex) {
                while (iLogicalToRealIndex > iLogicalToRealIndex2 && iLogicalToRealIndex > 0) {
                    if (iLogicalToRealIndex == this._gapEndIndex) {
                        iLogicalToRealIndex = this._gapStartIndex;
                    }
                    iLogicalToRealIndex--;
                    if (this._contents[iLogicalToRealIndex] == '\n') {
                        iRealToLogicalIndex = realToLogicalIndex(iLogicalToRealIndex) + 1;
                        i2 = first;
                        first--;
                    }
                }
            }
        }
        if (iLogicalToRealIndex != iLogicalToRealIndex2) {
            return -1;
        }
        if (i2 != -1) {
            this._cache.updateEntry(i2, iRealToLogicalIndex);
        }
        return first;
    }

    public synchronized int getLineSize(int i) {
        int i2;
        int lineOffset = getLineOffset(i);
        i2 = 0;
        if (lineOffset != -1) {
            int iLogicalToRealIndex = logicalToRealIndex(lineOffset);
            while (true) {
                char c = this._contents[iLogicalToRealIndex];
                if (c == '\n' || c == 65535) {
                    break;
                }
                i2++;
                iLogicalToRealIndex++;
                if (iLogicalToRealIndex == this._gapStartIndex) {
                    iLogicalToRealIndex = this._gapEndIndex;
                }
            }
            i2++;
        }
        return i2;
    }

    @Override // java.lang.CharSequence
    public synchronized char charAt(int i) {
        return this._contents[logicalToRealIndex(i)];
    }

    @Override // java.lang.CharSequence
    public synchronized CharSequence subSequence(int i, int i2) {
        if (isValid(i) && i2 > 0) {
            if (i + i2 > getTextLength()) {
                i2 = getTextLength() - i;
            }
            int iLogicalToRealIndex = logicalToRealIndex(i);
            char[] cArr = new char[i2];
            for (int i3 = 0; i3 < i2; i3++) {
                cArr[i3] = this._contents[iLogicalToRealIndex];
                iLogicalToRealIndex++;
                if (iLogicalToRealIndex == this._gapStartIndex) {
                    iLogicalToRealIndex = this._gapEndIndex;
                }
            }
            return new String(cArr);
        }
        return new String();
    }

    char[] gapSubSequence(int i) {
        char[] cArr = new char[i];
        for (int i2 = 0; i2 < i; i2++) {
            cArr[i2] = this._contents[this._gapStartIndex + i2];
        }
        return cArr;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x001b A[Catch: all -> 0x0052, TryCatch #0 {, blocks: (B:4:0x0003, B:5:0x0009, B:7:0x0011, B:9:0x0017, B:10:0x001b, B:11:0x001e, B:13:0x0025, B:15:0x002f, B:17:0x0032, B:19:0x0038, B:20:0x003e, B:21:0x004b), top: B:27:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:13:0x0025 A[Catch: all -> 0x0052, TryCatch #0 {, blocks: (B:4:0x0003, B:5:0x0009, B:7:0x0011, B:9:0x0017, B:10:0x001b, B:11:0x001e, B:13:0x0025, B:15:0x002f, B:17:0x0032, B:19:0x0038, B:20:0x003e, B:21:0x004b), top: B:27:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:17:0x0032 A[Catch: all -> 0x0052, TryCatch #0 {, blocks: (B:4:0x0003, B:5:0x0009, B:7:0x0011, B:9:0x0017, B:10:0x001b, B:11:0x001e, B:13:0x0025, B:15:0x002f, B:17:0x0032, B:19:0x0038, B:20:0x003e, B:21:0x004b), top: B:27:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:19:0x0038 A[Catch: all -> 0x0052, TryCatch #0 {, blocks: (B:4:0x0003, B:5:0x0009, B:7:0x0011, B:9:0x0017, B:10:0x001b, B:11:0x001e, B:13:0x0025, B:15:0x002f, B:17:0x0032, B:19:0x0038, B:20:0x003e, B:21:0x004b), top: B:27:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:31:0x003e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0011 A[Catch: all -> 0x0052, TryCatch #0 {, blocks: (B:4:0x0003, B:5:0x0009, B:7:0x0011, B:9:0x0017, B:10:0x001b, B:11:0x001e, B:13:0x0025, B:15:0x002f, B:17:0x0032, B:19:0x0038, B:20:0x003e, B:21:0x004b), top: B:27:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:9:0x0017 A[Catch: all -> 0x0052, TryCatch #0 {, blocks: (B:4:0x0003, B:5:0x0009, B:7:0x0011, B:9:0x0017, B:10:0x001b, B:11:0x001e, B:13:0x0025, B:15:0x002f, B:17:0x0032, B:19:0x0038, B:20:0x003e, B:21:0x004b), top: B:27:0x0003 }] */
    public synchronized void insert(char[] cArr, int i, long j, boolean z) {
        int iLogicalToRealIndex;
        int i2;
        if (z) {
            this._undoStack.captureInsert(i, cArr.length, j);
            iLogicalToRealIndex = logicalToRealIndex(i);
            if (iLogicalToRealIndex != this._gapEndIndex) {
                if (isBeforeGap(iLogicalToRealIndex)) {
                    shiftGapLeft(iLogicalToRealIndex);
                } else {
                    shiftGapRight(iLogicalToRealIndex);
                }
            }
            if (cArr.length >= gapSize()) {
                growBufferBy(cArr.length - gapSize());
            }
            for (char c : cArr) {
                if (c == '\n') {
                    this._lineCount++;
                }
                char[] cArr2 = this._contents;
                int i3 = this._gapStartIndex;
                cArr2[i3] = c;
                this._gapStartIndex = i3 + 1;
            }
            this._cache.invalidateCache(i);
        } else {
            iLogicalToRealIndex = logicalToRealIndex(i);
            if (iLogicalToRealIndex != this._gapEndIndex) {
                if (isBeforeGap(iLogicalToRealIndex)) {
                    shiftGapLeft(iLogicalToRealIndex);
                } else {
                    shiftGapRight(iLogicalToRealIndex);
                }
            }
            if (cArr.length >= gapSize()) {
                growBufferBy(cArr.length - gapSize());
            }
            while (i2 < cArr.length) {
                if (c == '\n') {
                    this._lineCount++;
                }
                char[] cArr3 = this._contents;
                int i4 = this._gapStartIndex;
                cArr3[i4] = c;
                this._gapStartIndex = i4 + 1;
            }
            this._cache.invalidateCache(i);
        }
        throw th;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0018 A[Catch: all -> 0x0041, TryCatch #0 {, blocks: (B:4:0x0003, B:5:0x0008, B:7:0x000e, B:9:0x0014, B:10:0x0018, B:13:0x0023, B:15:0x0031, B:16:0x0037, B:17:0x003a), top: B:23:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:13:0x0023 A[Catch: all -> 0x0041, TryCatch #0 {, blocks: (B:4:0x0003, B:5:0x0008, B:7:0x000e, B:9:0x0014, B:10:0x0018, B:13:0x0023, B:15:0x0031, B:16:0x0037, B:17:0x003a), top: B:23:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:15:0x0031 A[Catch: all -> 0x0041, TryCatch #0 {, blocks: (B:4:0x0003, B:5:0x0008, B:7:0x000e, B:9:0x0014, B:10:0x0018, B:13:0x0023, B:15:0x0031, B:16:0x0037, B:17:0x003a), top: B:23:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:27:0x0037 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x000e A[Catch: all -> 0x0041, TryCatch #0 {, blocks: (B:4:0x0003, B:5:0x0008, B:7:0x000e, B:9:0x0014, B:10:0x0018, B:13:0x0023, B:15:0x0031, B:16:0x0037, B:17:0x003a), top: B:23:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:9:0x0014 A[Catch: all -> 0x0041, TryCatch #0 {, blocks: (B:4:0x0003, B:5:0x0008, B:7:0x000e, B:9:0x0014, B:10:0x0018, B:13:0x0023, B:15:0x0031, B:16:0x0037, B:17:0x003a), top: B:23:0x0003 }] */
    public synchronized void delete(int i, int i2, long j, boolean z) {
        int i3;
        int i4;
        int i5;
        if (z) {
            this._undoStack.captureDelete(i, i2, j);
            i3 = i + i2;
            if (i3 != this._gapStartIndex) {
                if (isBeforeGap(i3)) {
                    shiftGapLeft(i3);
                } else {
                    shiftGapRight(i3 + gapSize());
                }
            }
            for (i4 = 0; i4 < i2; i4++) {
                i5 = this._gapStartIndex - 1;
                this._gapStartIndex = i5;
                if (this._contents[i5] == '\n') {
                    this._lineCount--;
                }
            }
            this._cache.invalidateCache(i);
        } else {
            i3 = i + i2;
            if (i3 != this._gapStartIndex) {
                if (isBeforeGap(i3)) {
                    shiftGapLeft(i3);
                } else {
                    shiftGapRight(i3 + gapSize());
                }
            }
            while (i4 < i2) {
                i5 = this._gapStartIndex - 1;
                this._gapStartIndex = i5;
                if (this._contents[i5] == '\n') {
                    this._lineCount--;
                }
            }
            this._cache.invalidateCache(i);
        }
        throw th;
    }

    synchronized void shiftGapStart(int i) {
        try {
            if (i >= 0) {
                this._lineCount += countNewlines(this._gapStartIndex, i);
            } else {
                this._lineCount -= countNewlines(this._gapStartIndex + i, -i);
            }
            int i2 = this._gapStartIndex + i;
            this._gapStartIndex = i2;
            this._cache.invalidateCache(realToLogicalIndex(i2 - 1) + 1);
        } catch (Throwable th) {
            throw th;
        }
    }

    private int countNewlines(int i, int i2) {
        int i3 = 0;
        for (int i4 = i; i4 < i + i2; i4++) {
            if (this._contents[i4] == '\n') {
                i3++;
            }
        }
        return i3;
    }

    protected final void shiftGapLeft(int i) {
        while (true) {
            int i2 = this._gapStartIndex;
            if (i2 <= i) {
                return;
            }
            int i3 = this._gapEndIndex - 1;
            this._gapEndIndex = i3;
            int i4 = i2 - 1;
            this._gapStartIndex = i4;
            char[] cArr = this._contents;
            cArr[i3] = cArr[i4];
        }
    }

    protected final void shiftGapRight(int i) {
        while (true) {
            int i2 = this._gapEndIndex;
            if (i2 >= i) {
                return;
            }
            char[] cArr = this._contents;
            int i3 = this._gapStartIndex;
            cArr[i3] = cArr[i2];
            this._gapStartIndex = i3 + 1;
            this._gapEndIndex = i2 + 1;
        }
    }

    protected void initGap(int i) {
        char[] cArr = this._contents;
        int length = cArr.length - 1;
        int i2 = length - 1;
        cArr[length] = 65535;
        for (int i3 = i - 1; i3 >= 0; i3--) {
            char[] cArr2 = this._contents;
            cArr2[i2] = cArr2[i3];
            i2--;
        }
        this._gapStartIndex = 0;
        this._gapEndIndex = i2 + 1;
    }

    protected void growBufferBy(int i) {
        int i2 = i + (this._allocMultiplier * 50);
        char[] cArr = new char[this._contents.length + i2];
        for (int i3 = 0; i3 < this._gapStartIndex; i3++) {
            cArr[i3] = this._contents[i3];
        }
        int i4 = this._gapEndIndex;
        while (true) {
            char[] cArr2 = this._contents;
            if (i4 < cArr2.length) {
                cArr[i4 + i2] = cArr2[i4];
                i4++;
            } else {
                this._gapEndIndex += i2;
                this._contents = cArr;
                this._allocMultiplier <<= 1;
                return;
            }
        }
    }

    public final synchronized int getTextLength() {
        return this._contents.length - gapSize();
    }

    public synchronized int getLineCount() {
        return this._lineCount;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x000e  */
    public final synchronized boolean isValid(int i) {
        boolean z;
        if (i < 0) {
            z = false;
        } else if (i < getTextLength()) {
            z = true;
        } else {
            z = false;
        }
        return z;
    }

    protected final int gapSize() {
        return this._gapEndIndex - this._gapStartIndex;
    }

    protected final int logicalToRealIndex(int i) {
        return isBeforeGap(i) ? i : i + gapSize();
    }

    protected final int realToLogicalIndex(int i) {
        return isBeforeGap(i) ? i : i - gapSize();
    }

    protected final boolean isBeforeGap(int i) {
        return i < this._gapStartIndex;
    }

    public void clearSpans() {
        Vector vector = new Vector();
        this._spans = vector;
        vector.add(new Pair(0, 0));
    }

    public List<Pair> getSpans() {
        return this._spans;
    }

    public void setSpans(List<Pair> list) {
        this._spans = list;
    }

    public boolean isBatchEdit() {
        return this._undoStack.isBatchEdit();
    }

    public void beginBatchEdit() {
        this._undoStack.beginBatchEdit();
    }

    public void endBatchEdit() {
        this._undoStack.endBatchEdit();
    }

    public boolean canUndo() {
        return this._undoStack.canUndo();
    }

    public boolean canRedo() {
        return this._undoStack.canRedo();
    }

    public int undo() {
        return this._undoStack.undo();
    }

    public int redo() {
        return this._undoStack.redo();
    }

    @Override // java.lang.CharSequence
    public String toString() {
        int textLength = getTextLength();
        StringBuffer stringBuffer = new StringBuffer();
        for (int i = 0; i < textLength; i++) {
            char cCharAt = charAt(i);
            if (cCharAt == 65535) {
                break;
            }
            stringBuffer.append(cCharAt);
        }
        return new String(stringBuffer);
    }
}
