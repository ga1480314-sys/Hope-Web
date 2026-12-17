package kellinwood.zipio;

import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.TreeSet;
import java.util.jar.Manifest;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kellinwood.logging.LoggerInterface;
import kellinwood.logging.LoggerManager;

/* JADX INFO: loaded from: classes2.dex */
public class ZipInput {
    static LoggerInterface log;
    CentralEnd centralEnd;
    long fileLength;
    RandomAccessFile in;
    public String inputFilename;
    Manifest manifest;
    int scanIterations = 0;
    Map<String, ZioEntry> zioEntries = new LinkedHashMap();

    public ZipInput(String str) throws IOException {
        this.in = null;
        this.inputFilename = str;
        RandomAccessFile randomAccessFile = new RandomAccessFile(new File(this.inputFilename), "r");
        this.in = randomAccessFile;
        this.fileLength = randomAccessFile.length();
    }

    private static LoggerInterface getLogger() {
        if (log == null) {
            log = LoggerManager.getLogger(ZipInput.class.getName());
        }
        return log;
    }

    public String getFilename() {
        return this.inputFilename;
    }

    public long getFileLength() {
        return this.fileLength;
    }

    public static ZipInput read(String str) throws IOException {
        ZipInput zipInput = new ZipInput(str);
        zipInput.doRead();
        return zipInput;
    }

    public ZioEntry getEntry(String str) {
        return this.zioEntries.get(str);
    }

    public Map<String, ZioEntry> getEntries() {
        return this.zioEntries;
    }

    public Collection<String> list(String str) {
        if (!str.endsWith("/")) {
            throw new IllegalArgumentException("Invalid path -- does not end with '/'");
        }
        if (str.startsWith("/")) {
            str = str.substring(1);
        }
        Pattern patternCompile = Pattern.compile(String.format("^%s([^/]+/?).*", str));
        TreeSet treeSet = new TreeSet();
        Iterator<String> it = this.zioEntries.keySet().iterator();
        while (it.hasNext()) {
            Matcher matcher = patternCompile.matcher(it.next());
            if (matcher.matches()) {
                treeSet.add(matcher.group(1));
            }
        }
        return treeSet;
    }

    public Manifest getManifest() throws IOException {
        ZioEntry zioEntry;
        if (this.manifest == null && (zioEntry = this.zioEntries.get("META-INF/MANIFEST.MF")) != null) {
            this.manifest = new Manifest(zioEntry.getInputStream());
        }
        return this.manifest;
    }

    public long scanForEOCDR(int i) throws IOException {
        long j = i;
        long j2 = this.fileLength;
        if (j > j2 || i > 65536) {
            throw new IllegalStateException("End of central directory not found in " + this.inputFilename);
        }
        int iMin = (int) Math.min(j2, j);
        byte[] bArr = new byte[iMin];
        long j3 = iMin;
        this.in.seek(this.fileLength - j3);
        this.in.readFully(bArr);
        for (int i2 = iMin - 22; i2 >= 0; i2--) {
            this.scanIterations++;
            if (bArr[i2] == 80 && bArr[i2 + 1] == 75 && bArr[i2 + 2] == 5 && bArr[i2 + 3] == 6) {
                return (this.fileLength - j3) + ((long) i2);
            }
        }
        return scanForEOCDR(i * 2);
    }

    private void doRead() {
        try {
            this.in.seek(scanForEOCDR(256));
            this.centralEnd = CentralEnd.read(this);
            boolean zIsDebugEnabled = getLogger().isDebugEnabled();
            if (zIsDebugEnabled) {
                getLogger().debug(String.format("EOCD found in %d iterations", Integer.valueOf(this.scanIterations)));
                getLogger().debug(String.format("Directory entries=%d, size=%d, offset=%d/0x%08x", Short.valueOf(this.centralEnd.totalCentralEntries), Integer.valueOf(this.centralEnd.centralDirectorySize), Integer.valueOf(this.centralEnd.centralStartOffset), Integer.valueOf(this.centralEnd.centralStartOffset)));
                ZipListingHelper.listHeader(getLogger());
            }
            this.in.seek(this.centralEnd.centralStartOffset);
            for (int i = 0; i < this.centralEnd.totalCentralEntries; i++) {
                ZioEntry zioEntry = ZioEntry.read(this);
                this.zioEntries.put(zioEntry.getName(), zioEntry);
                if (zIsDebugEnabled) {
                    ZipListingHelper.listEntry(getLogger(), zioEntry);
                }
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public void close() {
        RandomAccessFile randomAccessFile = this.in;
        if (randomAccessFile != null) {
            try {
                randomAccessFile.close();
            } catch (Throwable unused) {
            }
        }
    }

    public long getFilePointer() throws IOException {
        return this.in.getFilePointer();
    }

    public void seek(long j) throws IOException {
        this.in.seek(j);
    }

    public byte readByte() throws IOException {
        return this.in.readByte();
    }

    public int readInt() throws IOException {
        int unsignedByte = 0;
        for (int i = 0; i < 4; i++) {
            unsignedByte |= this.in.readUnsignedByte() << (i * 8);
        }
        return unsignedByte;
    }

    public short readShort() throws IOException {
        short unsignedByte = 0;
        for (int i = 0; i < 2; i++) {
            unsignedByte = (short) (unsignedByte | (this.in.readUnsignedByte() << (i * 8)));
        }
        return unsignedByte;
    }

    public String readString(int i) throws IOException {
        byte[] bArr = new byte[i];
        for (int i2 = 0; i2 < i; i2++) {
            bArr[i2] = this.in.readByte();
        }
        return new String(bArr);
    }

    public byte[] readBytes(int i) throws IOException {
        byte[] bArr = new byte[i];
        for (int i2 = 0; i2 < i; i2++) {
            bArr[i2] = this.in.readByte();
        }
        return bArr;
    }

    public int read(byte[] bArr, int i, int i2) throws IOException {
        return this.in.read(bArr, i, i2);
    }
}
