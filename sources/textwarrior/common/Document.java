package textwarrior.common;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public class Document extends TextBuffer {
    private boolean _isWordWrap = false;
    private TextFieldMetrics _metrics;
    private ArrayList<Integer> _rowTable;

    public interface TextFieldMetrics {
        int getAdvance(char c);

        int getRowWidth();
    }

    public Document(TextFieldMetrics textFieldMetrics) {
        this._metrics = textFieldMetrics;
        resetRowTable();
    }

    public void setText(CharSequence charSequence) {
        int length = charSequence.length();
        char[] cArr = new char[TextBuffer.memoryNeeded(length)];
        int i = 1;
        for (int i2 = 0; i2 < length; i2++) {
            cArr[i2] = charSequence.charAt(i2);
            if (charSequence.charAt(i2) == '\n') {
                i++;
            }
        }
        setBuffer(cArr, length, i);
    }

    private void resetRowTable() {
        ArrayList<Integer> arrayList = new ArrayList<>();
        arrayList.add(0);
        this._rowTable = arrayList;
    }

    public void setMetrics(TextFieldMetrics textFieldMetrics) {
        this._metrics = textFieldMetrics;
    }

    public void setWordWrap(boolean z) {
        if (z && !this._isWordWrap) {
            this._isWordWrap = true;
            analyzeWordWrap();
        } else {
            if (z || !this._isWordWrap) {
                return;
            }
            this._isWordWrap = false;
            analyzeWordWrap();
        }
    }

    public boolean isWordWrap() {
        return this._isWordWrap;
    }

    @Override // textwarrior.common.TextBuffer
    public synchronized void delete(int i, int i2, long j, boolean z) {
        super.delete(i, i2, j, z);
        updateWordWrapAfterEdit(findRowNumber(i), findNextLineFrom(i), -i2);
    }

    @Override // textwarrior.common.TextBuffer
    public synchronized void insert(char[] cArr, int i, long j, boolean z) {
        super.insert(cArr, i, j, z);
        updateWordWrapAfterEdit(findRowNumber(i), findNextLineFrom(i + cArr.length), cArr.length);
    }

    @Override // textwarrior.common.TextBuffer
    synchronized void shiftGapStart(int i) {
        int i2;
        super.shiftGapStart(i);
        if (i != 0) {
            if (i > 0) {
                i2 = this._gapStartIndex - i;
            } else {
                i2 = this._gapStartIndex;
            }
            updateWordWrapAfterEdit(findRowNumber(i2), findNextLineFrom(this._gapStartIndex), i);
        }
    }

    private int findNextLineFrom(int i) {
        int iLogicalToRealIndex = logicalToRealIndex(i);
        while (iLogicalToRealIndex < this._contents.length) {
            if (iLogicalToRealIndex == this._gapStartIndex) {
                iLogicalToRealIndex = this._gapEndIndex;
            }
            if (this._contents[iLogicalToRealIndex] == '\n' || this._contents[iLogicalToRealIndex] == 65535) {
                break;
            }
            iLogicalToRealIndex++;
        }
        return realToLogicalIndex(iLogicalToRealIndex) + 1;
    }

    private void updateWordWrapAfterEdit(int i, int i2, int i3) {
        if (i > 0) {
            i--;
        }
        int iIntValue = this._rowTable.get(i).intValue();
        int i4 = i + 1;
        removeRowMetadata(i4, i2 - i3);
        adjustOffsetOfRowsFrom(i4, i3);
        analyzeWordWrap(i4, iIntValue, i2);
    }

    private void removeRowMetadata(int i, int i2) {
        while (i < this._rowTable.size() && this._rowTable.get(i).intValue() <= i2) {
            this._rowTable.remove(i);
        }
    }

    private void adjustOffsetOfRowsFrom(int i, int i2) {
        while (i < this._rowTable.size()) {
            ArrayList<Integer> arrayList = this._rowTable;
            arrayList.set(i, Integer.valueOf(arrayList.get(i).intValue() + i2));
            i++;
        }
    }

    public void analyzeWordWrap() {
        resetRowTable();
        if (this._isWordWrap && !hasMinimumWidthForWordWrap()) {
            if (this._metrics.getRowWidth() > 0) {
                TextWarriorException.fail("Text field has non-zero width but still too small for word wrap");
                return;
            }
            return;
        }
        analyzeWordWrap(1, 0, getTextLength());
    }

    private boolean hasMinimumWidthForWordWrap() {
        return this._metrics.getRowWidth() >= this._metrics.getAdvance('M') * 2;
    }

    private void analyzeWordWrap(int i, int i2, int i3) {
        if (!this._isWordWrap) {
            int iLogicalToRealIndex = logicalToRealIndex(i2);
            int iLogicalToRealIndex2 = logicalToRealIndex(i3);
            ArrayList arrayList = new ArrayList();
            while (iLogicalToRealIndex < iLogicalToRealIndex2) {
                if (iLogicalToRealIndex == this._gapStartIndex) {
                    iLogicalToRealIndex = this._gapEndIndex;
                }
                if (this._contents[iLogicalToRealIndex] == '\n') {
                    arrayList.add(Integer.valueOf(realToLogicalIndex(iLogicalToRealIndex) + 1));
                }
                iLogicalToRealIndex++;
            }
            this._rowTable.addAll(i, arrayList);
            return;
        }
        if (!hasMinimumWidthForWordWrap()) {
            TextWarriorException.fail("Not enough space to do word wrap");
            return;
        }
        ArrayList arrayList2 = new ArrayList();
        int iLogicalToRealIndex3 = logicalToRealIndex(i2);
        int iLogicalToRealIndex4 = logicalToRealIndex(i3);
        int rowWidth = this._metrics.getRowWidth();
        int iRealToLogicalIndex = i2;
        int i4 = rowWidth;
        int advance = 0;
        while (iLogicalToRealIndex3 < iLogicalToRealIndex4) {
            if (iLogicalToRealIndex3 == this._gapStartIndex) {
                iLogicalToRealIndex3 = this._gapEndIndex;
            }
            char c = this._contents[iLogicalToRealIndex3];
            advance += this._metrics.getAdvance(c);
            if (c == ' ' || c == '\t' || c == '\n' || c == 65535) {
                if (advance <= i4) {
                    i4 -= advance;
                } else if (advance > rowWidth) {
                    int iLogicalToRealIndex5 = logicalToRealIndex(iRealToLogicalIndex);
                    if (iRealToLogicalIndex != i2 && (arrayList2.isEmpty() || iRealToLogicalIndex != ((Integer) arrayList2.get(arrayList2.size() - 1)).intValue())) {
                        arrayList2.add(Integer.valueOf(iRealToLogicalIndex));
                    }
                    i4 = rowWidth;
                    while (iLogicalToRealIndex5 <= iLogicalToRealIndex3) {
                        if (iLogicalToRealIndex5 == this._gapStartIndex) {
                            iLogicalToRealIndex5 = this._gapEndIndex;
                        }
                        int advance2 = this._metrics.getAdvance(this._contents[iLogicalToRealIndex5]);
                        if (advance2 > i4) {
                            arrayList2.add(Integer.valueOf(realToLogicalIndex(iLogicalToRealIndex5)));
                            i4 = rowWidth - advance2;
                        } else {
                            i4 -= advance2;
                        }
                        iLogicalToRealIndex5++;
                    }
                } else {
                    arrayList2.add(Integer.valueOf(iRealToLogicalIndex));
                    i4 = rowWidth - advance;
                }
                iRealToLogicalIndex = realToLogicalIndex(iLogicalToRealIndex3) + 1;
                advance = 0;
            }
            if (c == '\n') {
                arrayList2.add(Integer.valueOf(iRealToLogicalIndex));
                i4 = rowWidth;
            }
            iLogicalToRealIndex3++;
        }
        this._rowTable.addAll(i, arrayList2);
    }

    public String getRow(int i) {
        int rowSize = getRowSize(i);
        if (rowSize == 0) {
            return new String();
        }
        return subSequence(this._rowTable.get(i).intValue(), rowSize).toString();
    }

    public int getRowSize(int i) {
        int textLength;
        int iIntValue;
        if (isInvalidRow(i)) {
            return 0;
        }
        if (i != this._rowTable.size() - 1) {
            textLength = this._rowTable.get(i + 1).intValue();
            iIntValue = this._rowTable.get(i).intValue();
        } else {
            textLength = getTextLength();
            iIntValue = this._rowTable.get(i).intValue();
        }
        return textLength - iIntValue;
    }

    public int getRowCount() {
        return this._rowTable.size();
    }

    public int getRowOffset(int i) {
        if (isInvalidRow(i)) {
            return -1;
        }
        return this._rowTable.get(i).intValue();
    }

    public int findRowNumber(int i) {
        if (!isValid(i)) {
            return -1;
        }
        int size = this._rowTable.size() - 1;
        int i2 = 0;
        while (size >= i2) {
            int i3 = (i2 + size) / 2;
            int i4 = i3 + 1;
            int iIntValue = i4 < this._rowTable.size() ? this._rowTable.get(i4).intValue() : getTextLength();
            if (i >= this._rowTable.get(i3).intValue() && i < iIntValue) {
                return i3;
            }
            if (i >= iIntValue) {
                i2 = i4;
            } else {
                size = i3 - 1;
            }
        }
        return -1;
    }

    protected boolean isInvalidRow(int i) {
        return i < 0 || i >= this._rowTable.size();
    }
}
