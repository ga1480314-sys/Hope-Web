package org.eclipse.jgit.internal.storage.pack;

import kotlin.UByte;
import org.eclipse.jgit.internal.JGitText;
import org.eclipse.jgit.util.QuotedString;
import org.eclipse.jgit.util.RawParseUtils;

/* JADX INFO: loaded from: classes3.dex */
public class BinaryDelta {
    public static long getBaseSize(byte[] bArr) {
        int i = 0;
        long j = 0;
        int i2 = 0;
        while (true) {
            int i3 = i + 1;
            int i4 = bArr[i] & UByte.MAX_VALUE;
            j |= ((long) (i4 & 127)) << i2;
            i2 += 7;
            if ((i4 & 128) == 0) {
                return j;
            }
            i = i3;
        }
    }

    public static long getResultSize(byte[] bArr) {
        int i;
        int i2 = 0;
        int i3 = 0;
        while (true) {
            i = i3 + 1;
            if ((bArr[i3] & UByte.MAX_VALUE & 128) == 0) {
                break;
            }
            i3 = i;
        }
        long j = 0;
        while (true) {
            int i4 = i + 1;
            int i5 = bArr[i] & UByte.MAX_VALUE;
            j |= ((long) (i5 & 127)) << i2;
            i2 += 7;
            if ((i5 & 128) == 0) {
                return j;
            }
            i = i4;
        }
    }

    public static final byte[] apply(byte[] bArr, byte[] bArr2) {
        return apply(bArr, bArr2, null);
    }

    public static final byte[] apply(byte[] bArr, byte[] bArr2, byte[] bArr3) {
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        int i7 = 0;
        int i8 = 0;
        int i9 = 0;
        while (true) {
            i = i7 + 1;
            int i10 = bArr2[i7] & UByte.MAX_VALUE;
            i8 |= (i10 & 127) << i9;
            i9 += 7;
            if ((i10 & 128) == 0) {
                break;
            }
            i7 = i;
        }
        if (bArr.length != i8) {
            throw new IllegalArgumentException(JGitText.get().baseLengthIncorrect);
        }
        int i11 = 0;
        int i12 = 0;
        while (true) {
            i2 = i + 1;
            int i13 = bArr2[i] & 255;
            i11 |= (i13 & 127) << i12;
            i12 += 7;
            if ((i13 & 128) == 0) {
                break;
            }
            i = i2;
        }
        if (bArr3 == null) {
            bArr3 = new byte[i11];
        } else if (bArr3.length != i11) {
            throw new IllegalArgumentException(JGitText.get().resultLengthIncorrect);
        }
        int i14 = 0;
        while (i2 < bArr2.length) {
            int i15 = i2 + 1;
            int i16 = bArr2[i2] & UByte.MAX_VALUE;
            if ((i16 & 128) != 0) {
                if ((i16 & 1) != 0) {
                    i3 = i15 + 1;
                    i4 = bArr2[i15] & UByte.MAX_VALUE;
                } else {
                    i3 = i15;
                    i4 = 0;
                }
                if ((i16 & 2) != 0) {
                    i4 |= (bArr2[i3] & UByte.MAX_VALUE) << 8;
                    i3++;
                }
                if ((i16 & 4) != 0) {
                    i4 |= (bArr2[i3] & UByte.MAX_VALUE) << 16;
                    i3++;
                }
                if ((i16 & 8) != 0) {
                    i4 |= (bArr2[i3] & UByte.MAX_VALUE) << 24;
                    i3++;
                }
                if ((i16 & 16) != 0) {
                    i5 = i3 + 1;
                    i6 = bArr2[i3] & UByte.MAX_VALUE;
                } else {
                    i5 = i3;
                    i6 = 0;
                }
                if ((i16 & 32) != 0) {
                    i6 |= (bArr2[i5] & UByte.MAX_VALUE) << 8;
                    i5++;
                }
                if ((i16 & 64) != 0) {
                    i2 = i5 + 1;
                    i6 |= (bArr2[i5] & UByte.MAX_VALUE) << 16;
                } else {
                    i2 = i5;
                }
                if (i6 == 0) {
                    i6 = 65536;
                }
                System.arraycopy(bArr, i4, bArr3, i14, i6);
                i14 += i6;
            } else if (i16 != 0) {
                System.arraycopy(bArr2, i15, bArr3, i14, i16);
                i14 += i16;
                i2 = i15 + i16;
            } else {
                throw new IllegalArgumentException(JGitText.get().unsupportedCommand0);
            }
        }
        return bArr3;
    }

    public static String format(byte[] bArr) {
        return format(bArr, true);
    }

    public static String format(byte[] bArr, boolean z) {
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        StringBuilder sb = new StringBuilder();
        long j = 0;
        int i7 = 0;
        int i8 = 0;
        long j2 = 0;
        while (true) {
            i = i7 + 1;
            int i9 = bArr[i7] & UByte.MAX_VALUE;
            j2 |= ((long) (i9 & 127)) << i8;
            i8 += 7;
            if ((i9 & 128) == 0) {
                break;
            }
            i7 = i;
        }
        int i10 = 0;
        while (true) {
            i2 = i + 1;
            int i11 = bArr[i] & UByte.MAX_VALUE;
            j |= ((long) (i11 & 127)) << i10;
            i10 += 7;
            if ((i11 & 128) == 0) {
                break;
            }
            i = i2;
        }
        if (z) {
            sb.append("DELTA( BASE=");
            sb.append(j2);
            sb.append(" RESULT=");
            sb.append(j);
            sb.append(" )\n");
        }
        while (i2 < bArr.length) {
            int i12 = i2 + 1;
            int i13 = bArr[i2] & UByte.MAX_VALUE;
            if ((i13 & 128) != 0) {
                if ((i13 & 1) != 0) {
                    i3 = i12 + 1;
                    i4 = bArr[i12] & UByte.MAX_VALUE;
                } else {
                    i3 = i12;
                    i4 = 0;
                }
                if ((i13 & 2) != 0) {
                    i4 |= (bArr[i3] & UByte.MAX_VALUE) << 8;
                    i3++;
                }
                if ((i13 & 4) != 0) {
                    i4 |= (bArr[i3] & UByte.MAX_VALUE) << 16;
                    i3++;
                }
                if ((i13 & 8) != 0) {
                    i4 |= (bArr[i3] & UByte.MAX_VALUE) << 24;
                    i3++;
                }
                if ((i13 & 16) != 0) {
                    i5 = i3 + 1;
                    i6 = bArr[i3] & UByte.MAX_VALUE;
                } else {
                    i5 = i3;
                    i6 = 0;
                }
                if ((i13 & 32) != 0) {
                    i6 |= (bArr[i5] & UByte.MAX_VALUE) << 8;
                    i5++;
                }
                if ((i13 & 64) != 0) {
                    i6 |= (bArr[i5] & UByte.MAX_VALUE) << 16;
                    i2 = i5 + 1;
                } else {
                    i2 = i5;
                }
                if (i6 == 0) {
                    i6 = 65536;
                }
                sb.append("  COPY  (");
                sb.append(i4);
                sb.append(", ");
                sb.append(i6);
                sb.append(")\n");
            } else if (i13 != 0) {
                sb.append("  INSERT(");
                i2 = i12 + i13;
                sb.append(QuotedString.GIT_PATH.quote(RawParseUtils.decode(bArr, i12, i2)));
                sb.append(")\n");
            } else {
                throw new IllegalArgumentException(JGitText.get().unsupportedCommand0);
            }
        }
        return sb.toString();
    }
}
