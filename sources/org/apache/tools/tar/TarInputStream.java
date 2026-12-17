package org.apache.tools.tar;

import java.io.ByteArrayOutputStream;
import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;
import java.util.function.BiConsumer;
import kotlin.UByte;
import org.apache.tools.zip.ZipEncoding;
import org.apache.tools.zip.ZipEncodingHelper;

/* JADX INFO: loaded from: classes2.dex */
public class TarInputStream extends FilterInputStream {
    private static final int BUFFER_SIZE = 8192;
    private static final int BYTE_MASK = 255;
    private static final int LARGE_BUFFER_SIZE = 32768;
    private static final int SMALL_BUFFER_SIZE = 256;
    private final byte[] SKIP_BUF;
    private final byte[] SMALL_BUF;
    protected TarBuffer buffer;
    protected TarEntry currEntry;
    protected boolean debug;
    private final ZipEncoding encoding;
    protected long entryOffset;
    protected long entrySize;
    protected boolean hasHitEOF;
    protected byte[] oneBuf;
    protected byte[] readBuf;

    @Override // java.io.FilterInputStream, java.io.InputStream
    public void mark(int i) {
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public boolean markSupported() {
        return false;
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public void reset() {
    }

    public TarInputStream(InputStream inputStream) {
        this(inputStream, TarBuffer.DEFAULT_BLKSIZE, 512);
    }

    public TarInputStream(InputStream inputStream, String str) {
        this(inputStream, TarBuffer.DEFAULT_BLKSIZE, 512, str);
    }

    public TarInputStream(InputStream inputStream, int i) {
        this(inputStream, i, 512);
    }

    public TarInputStream(InputStream inputStream, int i, String str) {
        this(inputStream, i, 512, str);
    }

    public TarInputStream(InputStream inputStream, int i, int i2) {
        this(inputStream, i, i2, null);
    }

    public TarInputStream(InputStream inputStream, int i, int i2, String str) {
        super(inputStream);
        this.SKIP_BUF = new byte[8192];
        this.SMALL_BUF = new byte[256];
        this.buffer = new TarBuffer(inputStream, i, i2);
        this.readBuf = null;
        this.oneBuf = new byte[1];
        this.debug = false;
        this.hasHitEOF = false;
        this.encoding = ZipEncodingHelper.getZipEncoding(str);
    }

    public void setDebug(boolean z) {
        this.debug = z;
        this.buffer.setDebug(z);
    }

    @Override // java.io.FilterInputStream, java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.buffer.close();
    }

    public int getRecordSize() {
        return this.buffer.getRecordSize();
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public int available() throws IOException {
        if (isDirectory()) {
            return 0;
        }
        long j = this.entrySize;
        long j2 = this.entryOffset;
        if (j - j2 > 2147483647L) {
            return Integer.MAX_VALUE;
        }
        return (int) (j - j2);
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public long skip(long j) throws IOException {
        if (j <= 0 || isDirectory()) {
            return 0L;
        }
        long j2 = j;
        while (j2 > 0) {
            byte[] bArr = this.SKIP_BUF;
            int i = read(bArr, 0, (int) (j2 > ((long) bArr.length) ? bArr.length : j2));
            if (i == -1) {
                break;
            }
            j2 -= (long) i;
        }
        return j - j2;
    }

    public TarEntry getNextEntry() throws IOException {
        if (this.hasHitEOF) {
            return null;
        }
        if (this.currEntry != null) {
            long j = this.entrySize - this.entryOffset;
            if (this.debug) {
                System.err.println("TarInputStream: SKIP currENTRY '" + this.currEntry.getName() + "' SZ " + this.entrySize + " OFF " + this.entryOffset + "  skipping " + j + " bytes");
            }
            while (j > 0) {
                long jSkip = skip(j);
                if (jSkip <= 0) {
                    throw new IOException("failed to skip current tar entry");
                }
                j -= jSkip;
            }
            this.readBuf = null;
        }
        byte[] record = getRecord();
        if (this.hasHitEOF) {
            this.currEntry = null;
            return null;
        }
        try {
            this.currEntry = new TarEntry(record, this.encoding);
            if (this.debug) {
                System.err.println("TarInputStream: SET CURRENTRY '" + this.currEntry.getName() + "' size = " + this.currEntry.getSize());
            }
            this.entryOffset = 0L;
            this.entrySize = this.currEntry.getSize();
            if (this.currEntry.isGNULongLinkEntry()) {
                byte[] longNameData = getLongNameData();
                if (longNameData == null) {
                    return null;
                }
                this.currEntry.setLinkName(this.encoding.decode(longNameData));
            }
            if (this.currEntry.isGNULongNameEntry()) {
                byte[] longNameData2 = getLongNameData();
                if (longNameData2 == null) {
                    return null;
                }
                this.currEntry.setName(this.encoding.decode(longNameData2));
            }
            if (this.currEntry.isPaxHeader()) {
                paxHeaders();
            }
            if (this.currEntry.isGNUSparse()) {
                readGNUSparse();
            }
            this.entrySize = this.currEntry.getSize();
            return this.currEntry;
        } catch (IllegalArgumentException e) {
            throw new IOException("Error detected parsing the header", e);
        }
    }

    protected byte[] getLongNameData() throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        while (true) {
            int i = read(this.SMALL_BUF);
            if (i < 0) {
                break;
            }
            byteArrayOutputStream.write(this.SMALL_BUF, 0, i);
        }
        getNextEntry();
        if (this.currEntry == null) {
            return null;
        }
        byte[] byteArray = byteArrayOutputStream.toByteArray();
        int length = byteArray.length;
        while (length > 0 && byteArray[length - 1] == 0) {
            length--;
        }
        if (length == byteArray.length) {
            return byteArray;
        }
        byte[] bArr = new byte[length];
        System.arraycopy(byteArray, 0, bArr, 0, length);
        return bArr;
    }

    private byte[] getRecord() throws IOException {
        if (this.hasHitEOF) {
            return null;
        }
        byte[] record = this.buffer.readRecord();
        if (record == null) {
            if (this.debug) {
                System.err.println("READ NULL RECORD");
            }
            this.hasHitEOF = true;
        } else if (this.buffer.isEOFRecord(record)) {
            if (this.debug) {
                System.err.println("READ EOF RECORD");
            }
            this.hasHitEOF = true;
        }
        if (this.hasHitEOF) {
            return null;
        }
        return record;
    }

    private void paxHeaders() throws IOException {
        Map<String, String> paxHeaders = parsePaxHeaders(this);
        getNextEntry();
        applyPaxHeadersToCurrentEntry(paxHeaders);
    }

    Map<String, String> parsePaxHeaders(InputStream inputStream) throws IOException {
        int i;
        int i2;
        HashMap map = new HashMap();
        do {
            int i3 = 0;
            int i4 = 0;
            while (true) {
                i = inputStream.read();
                if (i == -1) {
                    break;
                }
                i3++;
                if (i == 32) {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    while (true) {
                        i2 = inputStream.read();
                        if (i2 == -1) {
                            break;
                        }
                        i3++;
                        if (i2 == 61) {
                            String string = byteArrayOutputStream.toString("UTF-8");
                            int i5 = i4 - i3;
                            ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
                            int i6 = 0;
                            while (i6 < i5) {
                                i2 = inputStream.read();
                                if (i2 == -1) {
                                    break;
                                }
                                byteArrayOutputStream2.write((byte) i2);
                                i6++;
                            }
                            byteArrayOutputStream2.close();
                            if (i6 != i5) {
                                throw new IOException("Failed to read Paxheader. Expected " + i5 + " bytes, read " + i6);
                            }
                            map.put(string, new String(byteArrayOutputStream2.toByteArray(), 0, i5 - 1, StandardCharsets.UTF_8));
                            break;
                        }
                        byteArrayOutputStream.write((byte) i2);
                    }
                    i = i2;
                    break;
                }
                i4 = (i4 * 10) + (i - 48);
            }
        } while (i != -1);
        return map;
    }

    private void applyPaxHeadersToCurrentEntry(Map<String, String> map) {
        map.forEach(new BiConsumer() { // from class: org.apache.tools.tar.TarInputStream$$ExternalSyntheticLambda0
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                this.f$0.m2159lambda$applyPaxHeadersToCurrentEntry$0$orgapachetoolstarTarInputStream((String) obj, (String) obj2);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$applyPaxHeadersToCurrentEntry$0$org-apache-tools-tar-TarInputStream, reason: not valid java name */
    /* synthetic */ void m2159lambda$applyPaxHeadersToCurrentEntry$0$orgapachetoolstarTarInputStream(String str, String str2) {
        str.hashCode();
        switch (str) {
            case "SCHILY.devmajor":
                this.currEntry.setDevMajor(Integer.parseInt(str2));
                break;
            case "SCHILY.devminor":
                this.currEntry.setDevMinor(Integer.parseInt(str2));
                break;
            case "gid":
                this.currEntry.setGroupId(Long.parseLong(str2));
                break;
            case "uid":
                this.currEntry.setUserId(Long.parseLong(str2));
                break;
            case "path":
                this.currEntry.setName(str2);
                break;
            case "size":
                this.currEntry.setSize(Long.parseLong(str2));
                break;
            case "gname":
                this.currEntry.setGroupName(str2);
                break;
            case "mtime":
                this.currEntry.setModTime((long) (Double.parseDouble(str2) * 1000.0d));
                break;
            case "uname":
                this.currEntry.setUserName(str2);
                break;
            case "linkpath":
                this.currEntry.setLinkName(str2);
                break;
        }
    }

    private void readGNUSparse() throws IOException {
        byte[] record;
        if (this.currEntry.isExtended()) {
            do {
                record = getRecord();
                if (this.hasHitEOF) {
                    this.currEntry = null;
                    return;
                }
            } while (new TarArchiveSparseEntry(record).isExtended());
        }
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public int read() throws IOException {
        if (read(this.oneBuf, 0, 1) == -1) {
            return -1;
        }
        return this.oneBuf[0] & UByte.MAX_VALUE;
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public int read(byte[] bArr, int i, int i2) throws IOException {
        int i3;
        if (this.entryOffset >= this.entrySize || isDirectory()) {
            return -1;
        }
        long j = this.entryOffset;
        long j2 = ((long) i2) + j;
        long j3 = this.entrySize;
        if (j2 > j3) {
            i2 = (int) (j3 - j);
        }
        byte[] bArr2 = this.readBuf;
        if (bArr2 != null) {
            int length = i2 > bArr2.length ? bArr2.length : i2;
            System.arraycopy(bArr2, 0, bArr, i, length);
            byte[] bArr3 = this.readBuf;
            if (length >= bArr3.length) {
                this.readBuf = null;
            } else {
                int length2 = bArr3.length - length;
                byte[] bArr4 = new byte[length2];
                System.arraycopy(bArr3, length, bArr4, 0, length2);
                this.readBuf = bArr4;
            }
            i3 = length + 0;
            i2 -= length;
            i += length;
        } else {
            i3 = 0;
        }
        while (i2 > 0) {
            byte[] record = this.buffer.readRecord();
            if (record == null) {
                throw new IOException("unexpected EOF with " + i2 + " bytes unread");
            }
            int length3 = record.length;
            if (length3 > i2) {
                System.arraycopy(record, 0, bArr, i, i2);
                int i4 = length3 - i2;
                byte[] bArr5 = new byte[i4];
                this.readBuf = bArr5;
                System.arraycopy(record, i2, bArr5, 0, i4);
                length3 = i2;
            } else {
                System.arraycopy(record, 0, bArr, i, length3);
            }
            i3 += length3;
            i2 -= length3;
            i += length3;
        }
        this.entryOffset += (long) i3;
        return i3;
    }

    public void copyEntryContents(OutputStream outputStream) throws IOException {
        byte[] bArr = new byte[32768];
        while (true) {
            int i = read(bArr, 0, 32768);
            if (i == -1) {
                return;
            } else {
                outputStream.write(bArr, 0, i);
            }
        }
    }

    public boolean canReadEntryData(TarEntry tarEntry) {
        return !tarEntry.isGNUSparse();
    }

    private boolean isDirectory() {
        TarEntry tarEntry = this.currEntry;
        return tarEntry != null && tarEntry.isDirectory();
    }
}
