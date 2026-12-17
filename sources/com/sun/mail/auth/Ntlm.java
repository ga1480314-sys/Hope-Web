package com.sun.mail.auth;

import com.sun.mail.util.BASE64DecoderStream;
import com.sun.mail.util.BASE64EncoderStream;
import com.sun.mail.util.MailLogger;
import com.umeng.analytics.pro.cw;
import java.io.UnsupportedEncodingException;
import java.security.GeneralSecurityException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.util.Locale;
import java.util.Random;
import java.util.logging.Level;
import javax.crypto.Cipher;
import javax.crypto.Mac;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.SecretKey;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.DESKeySpec;
import javax.crypto.spec.SecretKeySpec;
import kotlin.UByte;
import org.apache.tools.tar.TarConstants;

/* JADX INFO: loaded from: classes.dex */
public class Ntlm {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final byte HIRESPONSERVERSION = 1;
    private static final int NTLMSSP_NEGOTIATE_128 = 536870912;
    private static final int NTLMSSP_NEGOTIATE_56 = Integer.MIN_VALUE;
    private static final int NTLMSSP_NEGOTIATE_ALWAYS_SIGN = 32768;
    private static final int NTLMSSP_NEGOTIATE_DATAGRAM = 64;
    private static final int NTLMSSP_NEGOTIATE_EXTENDED_SESSIONSECURITY = 524288;
    private static final int NTLMSSP_NEGOTIATE_IDENTIFY = 1048576;
    private static final int NTLMSSP_NEGOTIATE_KEY_EXCH = 1073741824;
    private static final int NTLMSSP_NEGOTIATE_LM_KEY = 128;
    private static final int NTLMSSP_NEGOTIATE_NTLM = 512;
    private static final int NTLMSSP_NEGOTIATE_OEM = 2;
    private static final int NTLMSSP_NEGOTIATE_OEM_DOMAIN_SUPPLIED = 4096;
    private static final int NTLMSSP_NEGOTIATE_OEM_WORKSTATION_SUPPLIED = 8192;
    private static final int NTLMSSP_NEGOTIATE_SEAL = 32;
    private static final int NTLMSSP_NEGOTIATE_SIGN = 16;
    private static final int NTLMSSP_NEGOTIATE_TARGET_INFO = 8388608;
    private static final int NTLMSSP_NEGOTIATE_UNICODE = 1;
    private static final int NTLMSSP_NEGOTIATE_VERSION = 33554432;
    private static final int NTLMSSP_REQUEST_NON_NT_SESSION_KEY = 4194304;
    private static final int NTLMSSP_REQUEST_TARGET = 4;
    private static final int NTLMSSP_TARGET_TYPE_DOMAIN = 65536;
    private static final int NTLMSSP_TARGET_TYPE_SERVER = 131072;
    private static final byte RESPONSERVERSION = 1;
    private Cipher cipher;
    private SecretKeyFactory fac;
    private Mac hmac;
    private String hostname;
    private MailLogger logger;
    private MD4 md4;
    private String ntdomain;
    private String password;
    private byte[] type1;
    private byte[] type3;
    private String username;
    private static final byte[] Z6 = {0, 0, 0, 0, 0, 0};
    private static final byte[] Z4 = {0, 0, 0, 0};
    private static char[] hex = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'};

    private void init0() {
        byte[] bArr = new byte[256];
        this.type1 = bArr;
        this.type3 = new byte[512];
        System.arraycopy(new byte[]{78, 84, TarConstants.LF_GNUTYPE_LONGNAME, 77, TarConstants.LF_GNUTYPE_SPARSE, TarConstants.LF_GNUTYPE_SPARSE, 80, 0, 1}, 0, bArr, 0, 9);
        System.arraycopy(new byte[]{78, 84, TarConstants.LF_GNUTYPE_LONGNAME, 77, TarConstants.LF_GNUTYPE_SPARSE, TarConstants.LF_GNUTYPE_SPARSE, 80, 0, 3}, 0, this.type3, 0, 9);
        try {
            this.fac = SecretKeyFactory.getInstance("DES");
            this.cipher = Cipher.getInstance("DES/ECB/NoPadding");
            this.md4 = new MD4();
        } catch (NoSuchAlgorithmException | NoSuchPaddingException unused) {
        }
    }

    public Ntlm(String str, String str2, String str3, String str4, MailLogger mailLogger) {
        int iIndexOf = str2.indexOf(46);
        str2 = iIndexOf != -1 ? str2.substring(0, iIndexOf) : str2;
        int iIndexOf2 = str3.indexOf(92);
        if (iIndexOf2 != -1) {
            str = str3.substring(0, iIndexOf2).toUpperCase(Locale.ENGLISH);
            str3 = str3.substring(iIndexOf2 + 1);
        } else if (str == null) {
            str = "";
        }
        this.ntdomain = str;
        this.hostname = str2;
        this.username = str3;
        this.password = str4;
        this.logger = mailLogger.getLogger(getClass(), "DEBUG NTLM");
        init0();
    }

    private void copybytes(byte[] bArr, int i, String str, String str2) {
        try {
            byte[] bytes = str.getBytes(str2);
            System.arraycopy(bytes, 0, bArr, i, bytes.length);
        } catch (UnsupportedEncodingException unused) {
        }
    }

    public String generateType1Msg(int i) {
        return generateType1Msg(i, false);
    }

    public String generateType1Msg(int i, boolean z) {
        int length = this.ntdomain.length();
        int i2 = i | 41475;
        if (length != 0) {
            i2 |= 4096;
        }
        if (z) {
            i2 |= 524288;
        }
        writeInt(this.type1, 12, i2);
        byte[] bArr = this.type1;
        bArr[28] = 32;
        writeShort(bArr, 16, length);
        writeShort(this.type1, 18, length);
        int length2 = this.hostname.length();
        writeShort(this.type1, 24, length2);
        writeShort(this.type1, 26, length2);
        copybytes(this.type1, 32, this.hostname, "iso-8859-1");
        int i3 = length2 + 32;
        copybytes(this.type1, i3, this.ntdomain, "iso-8859-1");
        writeInt(this.type1, 20, i3);
        int i4 = i3 + length;
        byte[] bArr2 = new byte[i4];
        System.arraycopy(this.type1, 0, bArr2, 0, i4);
        if (this.logger.isLoggable(Level.FINE)) {
            this.logger.fine("type 1 message: " + toHex(bArr2));
        }
        try {
            return new String(BASE64EncoderStream.encode(bArr2), "iso-8859-1");
        } catch (UnsupportedEncodingException unused) {
            return null;
        }
    }

    /*  JADX ERROR: Type inference failed
        jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached with updateSeq = 1221. Try increasing type updates limit count.
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:79)
        */
    private byte[] makeDesKey(byte[] r12, int r13) {
        /*
            r11 = this;
            int r0 = r12.length
            int[] r1 = new int[r0]
            r2 = 0
            r3 = r2
        L5:
            if (r3 >= r0) goto L12
            r4 = r12[r3]
            if (r4 >= 0) goto Ld
            int r4 = r4 + 256
        Ld:
            r1[r3] = r4
            int r3 = r3 + 1
            goto L5
        L12:
            r12 = 8
            byte[] r12 = new byte[r12]
            int r0 = r13 + 0
            r0 = r1[r0]
            byte r3 = (byte) r0
            r12[r2] = r3
            r2 = 7
            int r0 = r0 << r2
            r0 = r0 & 255(0xff, float:3.57E-43)
            int r3 = r13 + 1
            r3 = r1[r3]
            int r4 = r3 >> 1
            r0 = r0 | r4
            byte r0 = (byte) r0
            r4 = 1
            r12[r4] = r0
            r0 = 6
            int r3 = r3 << r0
            r3 = r3 & 255(0xff, float:3.57E-43)
            int r5 = r13 + 2
            r5 = r1[r5]
            int r6 = r5 >> 2
            r3 = r3 | r6
            byte r3 = (byte) r3
            r6 = 2
            r12[r6] = r3
            r3 = 5
            int r5 = r5 << r3
            r5 = r5 & 255(0xff, float:3.57E-43)
            int r7 = r13 + 3
            r7 = r1[r7]
            int r8 = r7 >> 3
            r5 = r5 | r8
            byte r5 = (byte) r5
            r8 = 3
            r12[r8] = r5
            r5 = 4
            int r7 = r7 << r5
            r7 = r7 & 255(0xff, float:3.57E-43)
            int r9 = r13 + 4
            r9 = r1[r9]
            int r10 = r9 >> 4
            r7 = r7 | r10
            byte r7 = (byte) r7
            r12[r5] = r7
            int r5 = r9 << 3
            r5 = r5 & 255(0xff, float:3.57E-43)
            int r7 = r13 + 5
            r7 = r1[r7]
            int r8 = r7 >> 5
            r5 = r5 | r8
            byte r5 = (byte) r5
            r12[r3] = r5
            int r3 = r7 << 2
            r3 = r3 & 255(0xff, float:3.57E-43)
            int r13 = r13 + r0
            r13 = r1[r13]
            int r1 = r13 >> 6
            r1 = r1 | r3
            byte r1 = (byte) r1
            r12[r0] = r1
            int r13 = r13 << r4
            r13 = r13 & 255(0xff, float:3.57E-43)
            byte r13 = (byte) r13
            r12[r2] = r13
            return r12
        */
        throw new UnsupportedOperationException("Method not decompiled: com.sun.mail.auth.Ntlm.makeDesKey(byte[], int):byte[]");
    }

    private byte[] hmacMD5(byte[] bArr, byte[] bArr2) {
        try {
            if (this.hmac == null) {
                this.hmac = Mac.getInstance("HmacMD5");
            }
            int length = 16;
            try {
                byte[] bArr3 = new byte[16];
                if (bArr.length <= 16) {
                    length = bArr.length;
                }
                System.arraycopy(bArr, 0, bArr3, 0, length);
                this.hmac.init(new SecretKeySpec(bArr3, "HmacMD5"));
                return this.hmac.doFinal(bArr2);
            } catch (RuntimeException | InvalidKeyException unused) {
                return null;
            }
        } catch (NoSuchAlgorithmException unused2) {
            throw new AssertionError();
        }
    }

    private byte[] calcLMHash() throws GeneralSecurityException {
        byte[] bytes;
        byte[] bArr = {TarConstants.LF_GNUTYPE_LONGLINK, 71, TarConstants.LF_GNUTYPE_SPARSE, 33, 64, 35, 36, 37};
        try {
            bytes = this.password.toUpperCase(Locale.ENGLISH).getBytes("iso-8859-1");
        } catch (UnsupportedEncodingException unused) {
            bytes = null;
        }
        byte[] bArr2 = new byte[14];
        int length = this.password.length();
        System.arraycopy(bytes, 0, bArr2, 0, length <= 14 ? length : 14);
        DESKeySpec dESKeySpec = new DESKeySpec(makeDesKey(bArr2, 0));
        DESKeySpec dESKeySpec2 = new DESKeySpec(makeDesKey(bArr2, 7));
        SecretKey secretKeyGenerateSecret = this.fac.generateSecret(dESKeySpec);
        SecretKey secretKeyGenerateSecret2 = this.fac.generateSecret(dESKeySpec2);
        this.cipher.init(1, secretKeyGenerateSecret);
        byte[] bArrDoFinal = this.cipher.doFinal(bArr, 0, 8);
        this.cipher.init(1, secretKeyGenerateSecret2);
        byte[] bArrDoFinal2 = this.cipher.doFinal(bArr, 0, 8);
        byte[] bArr3 = new byte[21];
        System.arraycopy(bArrDoFinal, 0, bArr3, 0, 8);
        System.arraycopy(bArrDoFinal2, 0, bArr3, 8, 8);
        return bArr3;
    }

    private byte[] calcNTHash() throws GeneralSecurityException {
        byte[] bytes;
        try {
            bytes = this.password.getBytes("UnicodeLittleUnmarked");
        } catch (UnsupportedEncodingException unused) {
            bytes = null;
        }
        byte[] bArr = new byte[21];
        System.arraycopy(this.md4.digest(bytes), 0, bArr, 0, 16);
        return bArr;
    }

    private byte[] calcResponse(byte[] bArr, byte[] bArr2) throws GeneralSecurityException {
        DESKeySpec dESKeySpec = new DESKeySpec(makeDesKey(bArr, 0));
        DESKeySpec dESKeySpec2 = new DESKeySpec(makeDesKey(bArr, 7));
        DESKeySpec dESKeySpec3 = new DESKeySpec(makeDesKey(bArr, 14));
        SecretKey secretKeyGenerateSecret = this.fac.generateSecret(dESKeySpec);
        SecretKey secretKeyGenerateSecret2 = this.fac.generateSecret(dESKeySpec2);
        SecretKey secretKeyGenerateSecret3 = this.fac.generateSecret(dESKeySpec3);
        this.cipher.init(1, secretKeyGenerateSecret);
        byte[] bArrDoFinal = this.cipher.doFinal(bArr2, 0, 8);
        this.cipher.init(1, secretKeyGenerateSecret2);
        byte[] bArrDoFinal2 = this.cipher.doFinal(bArr2, 0, 8);
        this.cipher.init(1, secretKeyGenerateSecret3);
        byte[] bArrDoFinal3 = this.cipher.doFinal(bArr2, 0, 8);
        byte[] bArr3 = new byte[24];
        System.arraycopy(bArrDoFinal, 0, bArr3, 0, 8);
        System.arraycopy(bArrDoFinal2, 0, bArr3, 8, 8);
        System.arraycopy(bArrDoFinal3, 0, bArr3, 16, 8);
        return bArr3;
    }

    private byte[] calcV2Response(byte[] bArr, byte[] bArr2, byte[] bArr3) throws GeneralSecurityException {
        byte[] bytes;
        try {
            bytes = (this.username.toUpperCase(Locale.ENGLISH) + this.ntdomain).getBytes("UnicodeLittleUnmarked");
        } catch (UnsupportedEncodingException unused) {
            bytes = null;
        }
        byte[] bArrHmacMD5 = hmacMD5(bArr, bytes);
        byte[] bArr4 = new byte[bArr2.length + 8];
        System.arraycopy(bArr3, 0, bArr4, 0, 8);
        System.arraycopy(bArr2, 0, bArr4, 8, bArr2.length);
        byte[] bArr5 = new byte[bArr2.length + 16];
        System.arraycopy(hmacMD5(bArrHmacMD5, bArr4), 0, bArr5, 0, 16);
        System.arraycopy(bArr2, 0, bArr5, 16, bArr2.length);
        return bArr5;
    }

    public String generateType3Msg(String str) {
        byte[] bArrDecode;
        byte[] bArrCalcResponse;
        byte[] bArrCalcResponse2;
        int i;
        try {
            try {
                bArrDecode = BASE64DecoderStream.decode(str.getBytes("us-ascii"));
            } catch (GeneralSecurityException e) {
                this.logger.log(Level.FINE, "GeneralSecurityException", (Throwable) e);
                return "";
            }
        } catch (UnsupportedEncodingException unused) {
            bArrDecode = null;
        }
        if (this.logger.isLoggable(Level.FINE)) {
            this.logger.fine("type 2 message: " + toHex(bArrDecode));
        }
        byte[] bArr = new byte[8];
        int i2 = 0;
        System.arraycopy(bArrDecode, 24, bArr, 0, 8);
        int length = this.username.length() * 2;
        writeShort(this.type3, 36, length);
        writeShort(this.type3, 38, length);
        int length2 = this.ntdomain.length() * 2;
        writeShort(this.type3, 28, length2);
        writeShort(this.type3, 30, length2);
        int length3 = this.hostname.length() * 2;
        writeShort(this.type3, 44, length3);
        writeShort(this.type3, 46, length3);
        copybytes(this.type3, 64, this.ntdomain, "UnicodeLittleUnmarked");
        writeInt(this.type3, 32, 64);
        int i3 = length2 + 64;
        copybytes(this.type3, i3, this.username, "UnicodeLittleUnmarked");
        writeInt(this.type3, 40, i3);
        int i4 = i3 + length;
        copybytes(this.type3, i4, this.hostname, "UnicodeLittleUnmarked");
        writeInt(this.type3, 48, i4);
        int i5 = i4 + length3;
        int i6 = readInt(bArrDecode, 20);
        if ((524288 & i6) != 0) {
            this.logger.fine("Using NTLMv2");
            byte[] bArr2 = new byte[8];
            new Random().nextBytes(bArr2);
            byte[] bArrCalcNTHash = calcNTHash();
            bArrCalcResponse = calcV2Response(bArrCalcNTHash, bArr2, bArr);
            byte[] bArr3 = new byte[0];
            if ((i6 & 8388608) != 0) {
                int i7 = readShort(bArrDecode, 40);
                byte[] bArr4 = new byte[i7];
                System.arraycopy(bArrDecode, readInt(bArrDecode, 44), bArr4, 0, i7);
                bArr3 = bArr4;
            }
            byte[] bArr5 = new byte[bArr3.length + 32];
            bArr5[0] = 1;
            bArr5[1] = 1;
            System.arraycopy(Z6, 0, bArr5, 2, 6);
            long jCurrentTimeMillis = (System.currentTimeMillis() + 11644473600000L) * 10000;
            int i8 = 0;
            while (i8 < 8) {
                bArr5[i8 + 8] = (byte) (jCurrentTimeMillis & 255);
                jCurrentTimeMillis >>= 8;
                i8++;
                i2 = 0;
            }
            int i9 = i2;
            System.arraycopy(bArr2, i9, bArr5, 16, 8);
            byte[] bArr6 = Z4;
            System.arraycopy(bArr6, i9, bArr5, 24, 4);
            System.arraycopy(bArr3, i9, bArr5, 28, bArr3.length);
            System.arraycopy(bArr6, i9, bArr5, bArr3.length + 28, 4);
            bArrCalcResponse2 = calcV2Response(bArrCalcNTHash, bArr5, bArr);
            i = 557569;
        } else {
            bArrCalcResponse = calcResponse(calcLMHash(), bArr);
            bArrCalcResponse2 = calcResponse(calcNTHash(), bArr);
            i = 33281;
        }
        byte[] bArr7 = bArrCalcResponse;
        System.arraycopy(bArr7, 0, this.type3, i5, bArr7.length);
        writeShort(this.type3, 12, bArr7.length);
        writeShort(this.type3, 14, bArr7.length);
        writeInt(this.type3, 16, i5);
        int i10 = i5 + 24;
        System.arraycopy(bArrCalcResponse2, 0, this.type3, i10, bArrCalcResponse2.length);
        writeShort(this.type3, 20, bArrCalcResponse2.length);
        writeShort(this.type3, 22, bArrCalcResponse2.length);
        writeInt(this.type3, 24, i10);
        int length4 = i10 + bArrCalcResponse2.length;
        writeShort(this.type3, 56, length4);
        byte[] bArr8 = new byte[length4];
        System.arraycopy(this.type3, 0, bArr8, 0, length4);
        writeInt(this.type3, 60, i);
        if (this.logger.isLoggable(Level.FINE)) {
            this.logger.fine("type 3 message: " + toHex(bArr8));
        }
        try {
            return new String(BASE64EncoderStream.encode(bArr8), "iso-8859-1");
        } catch (UnsupportedEncodingException unused2) {
            return null;
        }
    }

    private static int readShort(byte[] bArr, int i) {
        return ((bArr[i + 1] & UByte.MAX_VALUE) << 8) | (bArr[i] & UByte.MAX_VALUE);
    }

    private void writeShort(byte[] bArr, int i, int i2) {
        bArr[i] = (byte) (i2 & 255);
        bArr[i + 1] = (byte) ((i2 >> 8) & 255);
    }

    private static int readInt(byte[] bArr, int i) {
        return ((bArr[i + 3] & UByte.MAX_VALUE) << 24) | (bArr[i] & UByte.MAX_VALUE) | ((bArr[i + 1] & UByte.MAX_VALUE) << 8) | ((bArr[i + 2] & UByte.MAX_VALUE) << 16);
    }

    private void writeInt(byte[] bArr, int i, int i2) {
        bArr[i] = (byte) (i2 & 255);
        bArr[i + 1] = (byte) ((i2 >> 8) & 255);
        bArr[i + 2] = (byte) ((i2 >> 16) & 255);
        bArr[i + 3] = (byte) ((i2 >> 24) & 255);
    }

    private static String toHex(byte[] bArr) {
        StringBuilder sb = new StringBuilder(bArr.length * 3);
        for (int i = 0; i < bArr.length; i++) {
            sb.append(hex[(bArr[i] >> 4) & 15]).append(hex[bArr[i] & cw.m]).append(' ');
        }
        return sb.toString();
    }
}
