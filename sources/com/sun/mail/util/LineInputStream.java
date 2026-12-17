package com.sun.mail.util;

import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PushbackInputStream;
import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.CharsetDecoder;
import java.nio.charset.CodingErrorAction;
import java.nio.charset.StandardCharsets;

/* JADX INFO: loaded from: classes.dex */
public class LineInputStream extends FilterInputStream {
    private boolean allowutf8;
    private CharsetDecoder decoder;
    private byte[] lineBuffer;
    private static boolean defaultutf8 = PropUtil.getBooleanSystemProperty("mail.mime.allowutf8", false);
    private static int MAX_INCR = 1048576;

    public LineInputStream(InputStream inputStream) {
        this(inputStream, false);
    }

    public LineInputStream(InputStream inputStream, boolean z) {
        super(inputStream);
        this.lineBuffer = null;
        this.allowutf8 = z;
        if (z || !defaultutf8) {
            return;
        }
        CharsetDecoder charsetDecoderNewDecoder = StandardCharsets.UTF_8.newDecoder();
        this.decoder = charsetDecoderNewDecoder;
        charsetDecoderNewDecoder.onMalformedInput(CodingErrorAction.REPORT);
        this.decoder.onUnmappableCharacter(CodingErrorAction.REPORT);
    }

    public String readLine() throws IOException {
        int i;
        byte[] bArr = this.lineBuffer;
        if (bArr == null) {
            bArr = new byte[128];
            this.lineBuffer = bArr;
        }
        int length = bArr.length;
        int i2 = 0;
        while (true) {
            i = this.in.read();
            if (i == -1 || i == 10) {
                break;
            }
            boolean z = true;
            if (i == 13) {
                if (this.in.markSupported()) {
                    this.in.mark(2);
                }
                int i3 = this.in.read();
                if (i3 == 13) {
                    i3 = this.in.read();
                } else {
                    z = false;
                }
                if (i3 == 10) {
                    break;
                }
                if (this.in.markSupported()) {
                    this.in.reset();
                    break;
                }
                if (!(this.in instanceof PushbackInputStream)) {
                    this.in = new PushbackInputStream(this.in, 2);
                }
                if (i3 != -1) {
                    ((PushbackInputStream) this.in).unread(i3);
                }
                if (!z) {
                    break;
                }
                ((PushbackInputStream) this.in).unread(13);
                break;
            }
            length--;
            if (length < 0) {
                int length2 = bArr.length;
                int i4 = MAX_INCR;
                if (length2 < i4) {
                    bArr = new byte[bArr.length * 2];
                } else {
                    bArr = new byte[bArr.length + i4];
                }
                length = (bArr.length - i2) - 1;
                System.arraycopy(this.lineBuffer, 0, bArr, 0, i2);
                this.lineBuffer = bArr;
            }
            bArr[i2] = (byte) i;
            i2++;
        }
        if (i == -1 && i2 == 0) {
            return null;
        }
        if (this.allowutf8) {
            return new String(bArr, 0, i2, StandardCharsets.UTF_8);
        }
        if (defaultutf8) {
            try {
                return this.decoder.decode(ByteBuffer.wrap(bArr, 0, i2)).toString();
            } catch (CharacterCodingException unused) {
            }
        }
        return new String(bArr, 0, 0, i2);
    }
}
