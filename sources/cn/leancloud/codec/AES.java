package cn.leancloud.codec;

import cn.leancloud.LCLogger;
import cn.leancloud.utils.LogUtil;
import com.umeng.analytics.pro.cw;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.security.spec.InvalidKeySpecException;
import javax.crypto.BadPaddingException;
import javax.crypto.Cipher;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.SecretKey;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.PBEKeySpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: loaded from: classes.dex */
public class AES {
    private static final String CIPHERMODEPADDING = "AES/CBC/PKCS7Padding";
    private static final int HASH_ITERATIONS = 10000;
    private static final String KEY_GENERATION_ALG = "PBKDF2WithHmacSHA1";
    private static final int KEY_LENGTH = 256;
    private static final LCLogger Log = LogUtil.getLogger(AES.class);
    private IvParameterSpec IV;
    private SecretKeyFactory keyfactory;
    private SecretKey sk;
    private SecretKeySpec skforAES;
    private char[] humanPassphrase = "QxciDjdHjuAIf8VCsqhmGK3OZV7pBQTZ".toCharArray();
    private byte[] salt = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, cw.k, cw.l, cw.m};
    private PBEKeySpec myKeyspec = new PBEKeySpec(this.humanPassphrase, this.salt, HASH_ITERATIONS, 256);

    public AES() {
        this.keyfactory = null;
        this.sk = null;
        this.skforAES = null;
        try {
            SecretKeyFactory secretKeyFactory = SecretKeyFactory.getInstance(KEY_GENERATION_ALG);
            this.keyfactory = secretKeyFactory;
            this.sk = secretKeyFactory.generateSecret(this.myKeyspec);
        } catch (NoSuchAlgorithmException unused) {
            Log.e("no key factory support for PBEWITHSHAANDTWOFISH-CBC");
        } catch (InvalidKeySpecException unused2) {
            Log.e("invalid key spec for PBEWITHSHAANDTWOFISH-CBC");
        }
        this.skforAES = new SecretKeySpec(this.sk.getEncoded(), "AES");
        byte[] bArr = new byte[16];
        new SecureRandom().nextBytes(bArr);
        this.IV = new IvParameterSpec(bArr);
    }

    public String encrypt(byte[] bArr) {
        return Base64Encoder.encode(encrypt(CIPHERMODEPADDING, this.skforAES, this.IV, bArr));
    }

    public String decrypt(String str) {
        return new String(decrypt(CIPHERMODEPADDING, this.skforAES, this.IV, Base64Decoder.decodeToBytes(str)));
    }

    private byte[] addPadding(byte[] bArr) {
        int length = 16 - (bArr.length % 16);
        int i = length != 0 ? length : 16;
        byte[] bArr2 = new byte[bArr.length + i];
        for (int i2 = 0; i2 < bArr.length; i2++) {
            bArr2[i2] = bArr[i2];
        }
        for (int length2 = bArr.length; length2 < bArr.length + i; length2++) {
            bArr2[length2] = (byte) i;
        }
        return bArr2;
    }

    private byte[] dropPadding(byte[] bArr) {
        int length = bArr.length - bArr[bArr.length - 1];
        byte[] bArr2 = new byte[length];
        for (int i = 0; i < length; i++) {
            bArr2[i] = bArr[i];
            bArr[i] = 0;
        }
        return bArr2;
    }

    private byte[] encrypt(String str, SecretKey secretKey, IvParameterSpec ivParameterSpec, byte[] bArr) {
        try {
            Cipher cipher = Cipher.getInstance(str);
            cipher.init(1, secretKey, ivParameterSpec);
            return cipher.doFinal(bArr);
        } catch (InvalidAlgorithmParameterException unused) {
            Log.e("invalid algorithm parameter exception");
            return null;
        } catch (InvalidKeyException unused2) {
            Log.e("invalid key exception");
            return null;
        } catch (NoSuchAlgorithmException unused3) {
            Log.e("no cipher getinstance support for " + str);
            return null;
        } catch (BadPaddingException unused4) {
            Log.e("bad padding exception");
            return null;
        } catch (IllegalBlockSizeException unused5) {
            Log.e("illegal block size exception");
            return null;
        } catch (NoSuchPaddingException unused6) {
            Log.e("no cipher getinstance support for padding " + str);
            return null;
        }
    }

    private byte[] decrypt(String str, SecretKey secretKey, IvParameterSpec ivParameterSpec, byte[] bArr) {
        try {
            Cipher cipher = Cipher.getInstance(str);
            cipher.init(2, secretKey, ivParameterSpec);
            return cipher.doFinal(bArr);
        } catch (InvalidAlgorithmParameterException unused) {
            Log.e("invalid algorithm parameter exception");
            return null;
        } catch (InvalidKeyException unused2) {
            Log.e("invalid key exception");
            return null;
        } catch (NoSuchAlgorithmException unused3) {
            Log.e("no cipher getinstance support for " + str);
            return null;
        } catch (BadPaddingException unused4) {
            Log.e("bad padding exception");
            return null;
        } catch (IllegalBlockSizeException unused5) {
            Log.e("illegal block size exception");
            return null;
        } catch (NoSuchPaddingException unused6) {
            Log.e("no cipher getinstance support for padding " + str);
            return null;
        }
    }
}
