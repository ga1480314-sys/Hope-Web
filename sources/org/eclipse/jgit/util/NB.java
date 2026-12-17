package org.eclipse.jgit.util;

import kotlin.UByte;

/* JADX INFO: loaded from: classes3.dex */
public final class NB {
    public static int compareUInt32(int i, int i2) {
        int i3 = (i >>> 1) - (i2 >>> 1);
        return i3 != 0 ? i3 : (i & 1) - (i2 & 1);
    }

    public static int compareUInt64(long j, long j2) {
        long j3 = (j >>> 1) - (j2 >>> 1);
        if (j3 > 0) {
            return 1;
        }
        if (j3 < 0) {
            return -1;
        }
        long j4 = (j & 1) - (j2 & 1);
        if (j4 > 0) {
            return 1;
        }
        return j4 < 0 ? -1 : 0;
    }

    public static int decodeUInt16(byte[] bArr, int i) {
        return (bArr[i + 1] & UByte.MAX_VALUE) | ((bArr[i] & UByte.MAX_VALUE) << 8);
    }

    public static int decodeUInt24(byte[] bArr, int i) {
        return (bArr[i + 2] & UByte.MAX_VALUE) | ((((bArr[i] & UByte.MAX_VALUE) << 8) | (bArr[i + 1] & UByte.MAX_VALUE)) << 8);
    }

    public static int decodeInt32(byte[] bArr, int i) {
        return (bArr[i + 3] & UByte.MAX_VALUE) | (((((bArr[i] << 8) | (bArr[i + 1] & UByte.MAX_VALUE)) << 8) | (bArr[i + 2] & UByte.MAX_VALUE)) << 8);
    }

    public static long decodeInt64(byte[] bArr, int i) {
        return ((long) (bArr[i + 7] & UByte.MAX_VALUE)) | ((((((((((((((long) (bArr[i] << 8)) | ((long) (bArr[i + 1] & UByte.MAX_VALUE))) << 8) | ((long) (bArr[i + 2] & UByte.MAX_VALUE))) << 8) | ((long) (bArr[i + 3] & UByte.MAX_VALUE))) << 8) | ((long) (bArr[i + 4] & UByte.MAX_VALUE))) << 8) | ((long) (bArr[i + 5] & UByte.MAX_VALUE))) << 8) | ((long) (bArr[i + 6] & UByte.MAX_VALUE))) << 8);
    }

    public static long decodeUInt32(byte[] bArr, int i) {
        return (((long) (bArr[i] & UByte.MAX_VALUE)) << 24) | ((long) (((((bArr[i + 1] & UByte.MAX_VALUE) << 8) | (bArr[i + 2] & UByte.MAX_VALUE)) << 8) | (bArr[i + 3] & UByte.MAX_VALUE)));
    }

    public static long decodeUInt64(byte[] bArr, int i) {
        return decodeUInt32(bArr, i + 4) | (decodeUInt32(bArr, i) << 32);
    }

    public static void encodeInt16(byte[] bArr, int i, int i2) {
        bArr[i + 1] = (byte) i2;
        bArr[i] = (byte) (i2 >>> 8);
    }

    public static void encodeInt24(byte[] bArr, int i, int i2) {
        bArr[i + 2] = (byte) i2;
        int i3 = i2 >>> 8;
        bArr[i + 1] = (byte) i3;
        bArr[i] = (byte) (i3 >>> 8);
    }

    public static void encodeInt32(byte[] bArr, int i, int i2) {
        bArr[i + 3] = (byte) i2;
        int i3 = i2 >>> 8;
        bArr[i + 2] = (byte) i3;
        int i4 = i3 >>> 8;
        bArr[i + 1] = (byte) i4;
        bArr[i] = (byte) (i4 >>> 8);
    }

    public static void encodeInt64(byte[] bArr, int i, long j) {
        bArr[i + 7] = (byte) j;
        long j2 = j >>> 8;
        bArr[i + 6] = (byte) j2;
        long j3 = j2 >>> 8;
        bArr[i + 5] = (byte) j3;
        long j4 = j3 >>> 8;
        bArr[i + 4] = (byte) j4;
        long j5 = j4 >>> 8;
        bArr[i + 3] = (byte) j5;
        long j6 = j5 >>> 8;
        bArr[i + 2] = (byte) j6;
        long j7 = j6 >>> 8;
        bArr[i + 1] = (byte) j7;
        bArr[i] = (byte) (j7 >>> 8);
    }

    private NB() {
    }
}
