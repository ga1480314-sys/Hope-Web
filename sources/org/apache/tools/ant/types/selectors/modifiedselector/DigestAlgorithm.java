package org.apache.tools.ant.types.selectors.modifiedselector;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.security.DigestInputStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.NoSuchProviderException;
import java.util.Locale;
import kotlin.UByte;
import org.apache.commons.codec.digest.MessageDigestAlgorithms;
import org.apache.tools.ant.BuildException;

/* JADX INFO: loaded from: classes2.dex */
public class DigestAlgorithm implements Algorithm {
    private static final int BUFFER_SIZE = 8192;
    private static final int BYTE_MASK = 255;
    private String algorithm = MessageDigestAlgorithms.MD5;
    private String provider = null;
    private MessageDigest messageDigest = null;
    private int readBufferSize = 8192;

    public void setAlgorithm(String str) {
        this.algorithm = str != null ? str.toUpperCase(Locale.ENGLISH) : null;
    }

    public void setProvider(String str) {
        this.provider = str;
    }

    public void initMessageDigest() {
        if (this.messageDigest != null) {
            return;
        }
        String str = this.provider;
        if (str != null && !str.isEmpty() && !"null".equals(this.provider)) {
            try {
                this.messageDigest = MessageDigest.getInstance(this.algorithm, this.provider);
            } catch (NoSuchAlgorithmException | NoSuchProviderException e) {
                throw new BuildException(e);
            }
        } else {
            try {
                this.messageDigest = MessageDigest.getInstance(this.algorithm);
            } catch (NoSuchAlgorithmException e2) {
                throw new BuildException(e2);
            }
        }
    }

    @Override // org.apache.tools.ant.types.selectors.modifiedselector.Algorithm
    public boolean isValid() {
        return "SHA".equals(this.algorithm) || MessageDigestAlgorithms.MD5.equals(this.algorithm);
    }

    @Override // org.apache.tools.ant.types.selectors.modifiedselector.Algorithm
    public String getValue(File file) {
        if (!file.canRead()) {
            return null;
        }
        initMessageDigest();
        byte[] bArr = new byte[this.readBufferSize];
        this.messageDigest.reset();
        try {
            DigestInputStream digestInputStream = new DigestInputStream(Files.newInputStream(file.toPath(), new OpenOption[0]), this.messageDigest);
            do {
                try {
                } catch (Throwable th) {
                    try {
                        digestInputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } while (digestInputStream.read(bArr, 0, this.readBufferSize) != -1);
            StringBuilder sb = new StringBuilder();
            for (byte b : this.messageDigest.digest()) {
                sb.append(String.format("%02x", Integer.valueOf(b & UByte.MAX_VALUE)));
            }
            String string = sb.toString();
            digestInputStream.close();
            return string;
        } catch (IOException unused) {
            return null;
        }
    }

    public String toString() {
        return String.format("<DigestAlgorithm:algorithm=%s;provider=%s>", this.algorithm, this.provider);
    }
}
