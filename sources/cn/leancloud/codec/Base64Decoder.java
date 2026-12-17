package cn.leancloud.codec;

import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.FileInputStream;
import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import org.bouncycastle.pqc.math.linearalgebra.Matrix;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes.dex */
public class Base64Decoder extends FilterInputStream {
    private static final char[] chars = {'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', Matrix.MATRIX_TYPE_RANDOM_LT, 'M', 'N', 'O', 'P', 'Q', Matrix.MATRIX_TYPE_RANDOM_REGULAR, 'S', 'T', Matrix.MATRIX_TYPE_RANDOM_UT, 'V', 'W', 'X', 'Y', Matrix.MATRIX_TYPE_ZERO, 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '+', FastIgnoreRule.PATH_SEPARATOR};
    private static final int[] ints = new int[128];
    private int carryOver;
    private int charCount;

    static {
        for (int i = 0; i < 64; i++) {
            ints[chars[i]] = i;
        }
    }

    public Base64Decoder(InputStream inputStream) {
        super(inputStream);
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public int read() throws IOException {
        int i;
        do {
            i = this.in.read();
            if (i == -1) {
                return -1;
            }
        } while (Character.isWhitespace((char) i));
        int i2 = this.charCount + 1;
        this.charCount = i2;
        if (i == 61) {
            return -1;
        }
        int i3 = ints[i];
        int i4 = (i2 - 1) % 4;
        if (i4 == 0) {
            this.carryOver = i3 & 63;
            return read();
        }
        if (i4 == 1) {
            int i5 = ((this.carryOver << 2) + (i3 >> 4)) & 255;
            this.carryOver = i3 & 15;
            return i5;
        }
        if (i4 == 2) {
            int i6 = ((this.carryOver << 4) + (i3 >> 2)) & 255;
            this.carryOver = i3 & 3;
            return i6;
        }
        if (i4 == 3) {
            return ((this.carryOver << 6) + i3) & 255;
        }
        return -1;
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public int read(byte[] bArr, int i, int i2) throws IOException {
        if (bArr.length < (i2 + i) - 1) {
            throw new IOException("The input buffer is too small: " + i2 + " bytes requested starting at offset " + i + " while the buffer  is only " + bArr.length + " bytes long.");
        }
        int i3 = 0;
        while (i3 < i2) {
            int i4 = read();
            if (i4 == -1 && i3 == 0) {
                return -1;
            }
            if (i4 == -1) {
                break;
            }
            bArr[i + i3] = (byte) i4;
            i3++;
        }
        return i3;
    }

    public static String decode(String str) {
        return new String(decodeToBytes(str));
    }

    public static byte[] decodeToBytes(String str) {
        try {
            byte[] bytes = str.getBytes("UTF-8");
            Base64Decoder base64Decoder = new Base64Decoder(new ByteArrayInputStream(bytes));
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream((int) (((double) bytes.length) * 0.67d));
            byte[] bArr = new byte[4096];
            while (true) {
                int i = base64Decoder.read(bArr);
                if (i != -1) {
                    byteArrayOutputStream.write(bArr, 0, i);
                } else {
                    byteArrayOutputStream.close();
                    return byteArrayOutputStream.toByteArray();
                }
            }
        } catch (UnsupportedEncodingException | IOException unused) {
            return null;
        }
    }

    public static void main(String[] strArr) throws Exception {
        if (strArr.length != 1) {
            System.err.println("Usage: java Base64Decoder fileToDecode");
            return;
        }
        Base64Decoder base64Decoder = null;
        try {
            Base64Decoder base64Decoder2 = new Base64Decoder(new BufferedInputStream(new FileInputStream(strArr[0])));
            try {
                byte[] bArr = new byte[4096];
                while (true) {
                    int i = base64Decoder2.read(bArr);
                    if (i != -1) {
                        System.out.write(bArr, 0, i);
                    } else {
                        base64Decoder2.close();
                        return;
                    }
                }
            } catch (Throwable th) {
                th = th;
                base64Decoder = base64Decoder2;
                if (base64Decoder != null) {
                    base64Decoder.close();
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }
}
