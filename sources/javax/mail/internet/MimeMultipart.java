package javax.mail.internet;

import com.sun.mail.util.ASCIIUtility;
import com.sun.mail.util.LineInputStream;
import com.sun.mail.util.LineOutputStream;
import com.sun.mail.util.PropUtil;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import javax.activation.DataSource;
import javax.mail.BodyPart;
import javax.mail.MessageAware;
import javax.mail.MessagingException;
import javax.mail.Multipart;
import javax.mail.MultipartDataSource;
import kotlin.UByte;
import kotlin.jvm.internal.ByteCompanionObject;

/* JADX INFO: loaded from: classes2.dex */
public class MimeMultipart extends Multipart {
    protected boolean allowEmpty;
    protected boolean complete;
    protected DataSource ds;
    protected boolean ignoreExistingBoundaryParameter;
    protected boolean ignoreMissingBoundaryParameter;
    protected boolean ignoreMissingEndBoundary;
    protected boolean parsed;
    protected String preamble;

    public MimeMultipart() {
        this("mixed");
    }

    public MimeMultipart(String str) {
        this.ds = null;
        this.parsed = true;
        this.complete = true;
        this.preamble = null;
        this.ignoreMissingEndBoundary = true;
        this.ignoreMissingBoundaryParameter = true;
        this.ignoreExistingBoundaryParameter = false;
        this.allowEmpty = false;
        String uniqueBoundaryValue = UniqueValue.getUniqueBoundaryValue();
        ContentType contentType = new ContentType("multipart", str, null);
        contentType.setParameter("boundary", uniqueBoundaryValue);
        this.contentType = contentType.toString();
        initializeProperties();
    }

    public MimeMultipart(BodyPart... bodyPartArr) throws MessagingException {
        this();
        for (BodyPart bodyPart : bodyPartArr) {
            super.addBodyPart(bodyPart);
        }
    }

    public MimeMultipart(String str, BodyPart... bodyPartArr) throws MessagingException {
        this(str);
        for (BodyPart bodyPart : bodyPartArr) {
            super.addBodyPart(bodyPart);
        }
    }

    public MimeMultipart(DataSource dataSource) throws MessagingException {
        this.ds = null;
        this.parsed = true;
        this.complete = true;
        this.preamble = null;
        this.ignoreMissingEndBoundary = true;
        this.ignoreMissingBoundaryParameter = true;
        this.ignoreExistingBoundaryParameter = false;
        this.allowEmpty = false;
        if (dataSource instanceof MessageAware) {
            setParent(((MessageAware) dataSource).getMessageContext().getPart());
        }
        if (dataSource instanceof MultipartDataSource) {
            setMultipartDataSource((MultipartDataSource) dataSource);
            return;
        }
        this.parsed = false;
        this.ds = dataSource;
        this.contentType = dataSource.getContentType();
    }

    protected void initializeProperties() {
        this.ignoreMissingEndBoundary = PropUtil.getBooleanSystemProperty("mail.mime.multipart.ignoremissingendboundary", true);
        this.ignoreMissingBoundaryParameter = PropUtil.getBooleanSystemProperty("mail.mime.multipart.ignoremissingboundaryparameter", true);
        this.ignoreExistingBoundaryParameter = PropUtil.getBooleanSystemProperty("mail.mime.multipart.ignoreexistingboundaryparameter", false);
        this.allowEmpty = PropUtil.getBooleanSystemProperty("mail.mime.multipart.allowempty", false);
    }

    public synchronized void setSubType(String str) throws MessagingException {
        ContentType contentType = new ContentType(this.contentType);
        contentType.setSubType(str);
        this.contentType = contentType.toString();
    }

    @Override // javax.mail.Multipart
    public synchronized int getCount() throws MessagingException {
        parse();
        return super.getCount();
    }

    @Override // javax.mail.Multipart
    public synchronized BodyPart getBodyPart(int i) throws MessagingException {
        parse();
        return super.getBodyPart(i);
    }

    public synchronized BodyPart getBodyPart(String str) throws MessagingException {
        parse();
        int count = getCount();
        int i = 0;
        while (true) {
            if (i >= count) {
                return null;
            }
            MimeBodyPart mimeBodyPart = (MimeBodyPart) getBodyPart(i);
            String contentID = mimeBodyPart.getContentID();
            if (contentID != null && contentID.equals(str)) {
                return mimeBodyPart;
            }
            i++;
        }
    }

    @Override // javax.mail.Multipart
    public boolean removeBodyPart(BodyPart bodyPart) throws MessagingException {
        parse();
        return super.removeBodyPart(bodyPart);
    }

    @Override // javax.mail.Multipart
    public void removeBodyPart(int i) throws MessagingException {
        parse();
        super.removeBodyPart(i);
    }

    @Override // javax.mail.Multipart
    public synchronized void addBodyPart(BodyPart bodyPart) throws MessagingException {
        parse();
        super.addBodyPart(bodyPart);
    }

    @Override // javax.mail.Multipart
    public synchronized void addBodyPart(BodyPart bodyPart, int i) throws MessagingException {
        parse();
        super.addBodyPart(bodyPart, i);
    }

    public synchronized boolean isComplete() throws MessagingException {
        parse();
        return this.complete;
    }

    public synchronized String getPreamble() throws MessagingException {
        parse();
        return this.preamble;
    }

    public synchronized void setPreamble(String str) throws MessagingException {
        this.preamble = str;
    }

    protected synchronized void updateHeaders() throws MessagingException {
        parse();
        for (int i = 0; i < this.parts.size(); i++) {
            ((MimeBodyPart) this.parts.elementAt(i)).updateHeaders();
        }
    }

    @Override // javax.mail.Multipart
    public synchronized void writeTo(OutputStream outputStream) throws MessagingException, IOException {
        parse();
        String str = "--" + new ContentType(this.contentType).getParameter("boundary");
        LineOutputStream lineOutputStream = new LineOutputStream(outputStream);
        String str2 = this.preamble;
        if (str2 != null) {
            byte[] bytes = ASCIIUtility.getBytes(str2);
            lineOutputStream.write(bytes);
            if (bytes.length > 0 && bytes[bytes.length - 1] != 13 && bytes[bytes.length - 1] != 10) {
                lineOutputStream.writeln();
            }
        }
        if (this.parts.size() == 0) {
            if (this.allowEmpty) {
                lineOutputStream.writeln(str);
                lineOutputStream.writeln();
            } else {
                throw new MessagingException("Empty multipart: " + this.contentType);
            }
        } else {
            for (int i = 0; i < this.parts.size(); i++) {
                lineOutputStream.writeln(str);
                ((MimeBodyPart) this.parts.elementAt(i)).writeTo(outputStream);
                lineOutputStream.writeln();
            }
        }
        lineOutputStream.writeln(str + "--");
    }

    /* JADX WARN: Code duplicated, block: B:241:0x00d9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:247:0x006b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:70:0x00db A[Catch: all -> 0x034a, IOException -> 0x034c, TryCatch #6 {IOException -> 0x034c, blocks: (B:35:0x0065, B:36:0x006b, B:38:0x0078, B:40:0x007f, B:44:0x0088, B:45:0x008b, B:47:0x0093, B:50:0x009a, B:52:0x00a5, B:54:0x00ab, B:67:0x00d3, B:70:0x00db, B:71:0x00e5, B:57:0x00b5, B:59:0x00bb, B:61:0x00c3, B:63:0x00ca, B:73:0x00f4, B:75:0x00fc, B:80:0x0105, B:81:0x010c, B:82:0x010d, B:84:0x0119, B:85:0x0122, B:87:0x0127, B:89:0x012b, B:91:0x0133, B:94:0x0143, B:93:0x013e, B:95:0x0148, B:98:0x0155, B:99:0x0159, B:101:0x015f, B:105:0x0168, B:107:0x016c, B:108:0x0170, B:109:0x0177, B:112:0x0181, B:115:0x0189, B:117:0x0197, B:118:0x019e, B:120:0x01ae, B:123:0x01b4, B:124:0x01b8, B:175:0x0267, B:185:0x0292, B:176:0x0270, B:178:0x0273, B:180:0x027c, B:183:0x0282, B:184:0x0288, B:125:0x01c7, B:126:0x01ce, B:129:0x01d3, B:137:0x01f1, B:143:0x01fe, B:190:0x02d1, B:195:0x02e8, B:196:0x02ee, B:198:0x02fa, B:199:0x0308, B:203:0x0315, B:205:0x031b, B:153:0x0219, B:155:0x0228, B:157:0x0230, B:159:0x0236, B:170:0x0252, B:172:0x025c, B:188:0x02b0, B:132:0x01de, B:116:0x0191, B:207:0x033a, B:208:0x0341, B:111:0x017b), top: B:239:0x0065, outer: #5 }] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v1 */
    /* JADX WARN: Type inference failed for: r10v14 */
    /* JADX WARN: Type inference failed for: r10v2, types: [int] */
    /* JADX WARN: Type inference failed for: r11v13 */
    /* JADX WARN: Type inference failed for: r11v15 */
    protected synchronized void parse() throws MessagingException {
        String line;
        boolean z;
        InternetHeaders internetHeadersCreateInternetHeaders;
        ByteArrayOutputStream byteArrayOutputStream;
        int i;
        int fully;
        LineInputStream lineInputStream;
        int i2;
        long j;
        int i3;
        ByteArrayOutputStream byteArrayOutputStream2;
        MimeBodyPart mimeBodyPartCreateMimeBodyPart;
        boolean z2;
        int i4;
        byte[] bArr;
        InternetHeaders internetHeaders;
        ByteArrayOutputStream byteArrayOutputStream3;
        boolean z3;
        int i5;
        ByteArrayOutputStream byteArrayOutputStream4;
        byte[] bArr2;
        byte b;
        String line2;
        String parameter;
        if (this.parsed) {
            return;
        }
        initializeProperties();
        try {
            InputStream inputStream = this.ds.getInputStream();
            if (!(inputStream instanceof ByteArrayInputStream) && !(inputStream instanceof BufferedInputStream) && !(inputStream instanceof SharedInputStream)) {
                inputStream = new BufferedInputStream(inputStream);
            }
            SharedInputStream sharedInputStream = inputStream instanceof SharedInputStream ? (SharedInputStream) inputStream : null;
            String str = (this.ignoreExistingBoundaryParameter || (parameter = new ContentType(this.contentType).getParameter("boundary")) == null) ? null : "--" + parameter;
            if (str == null && !this.ignoreMissingBoundaryParameter && !this.ignoreExistingBoundaryParameter) {
                throw new ParseException("Missing boundary parameter");
            }
            try {
                try {
                    LineInputStream lineInputStream2 = new LineInputStream(inputStream);
                    StringBuilder sb = null;
                    while (true) {
                        line = lineInputStream2.readLine();
                        z = false;
                        if (line == null) {
                            break;
                        }
                        int length = line.length() - 1;
                        while (length >= 0) {
                            char cCharAt = line.charAt(length);
                            if (cCharAt != ' ' && cCharAt != '\t') {
                                break;
                            } else {
                                length--;
                            }
                        }
                        line = line.substring(0, length + 1);
                        if (str != null) {
                            if (line.equals(str)) {
                                break;
                            }
                            if (line.length() == str.length() + 2 && line.startsWith(str) && line.endsWith("--")) {
                                line = null;
                                break;
                            }
                            if (line.length() <= 0) {
                                if (sb == null) {
                                    sb = new StringBuilder(line.length() + 2);
                                }
                                sb.append(line).append(System.lineSeparator());
                            }
                        } else {
                            if (line.length() > 2 && line.startsWith("--") && (line.length() <= 4 || !allDashes(line))) {
                                str = line;
                                break;
                            }
                            if (line.length() <= 0) {
                                if (sb == null) {
                                    sb = new StringBuilder(line.length() + 2);
                                }
                                sb.append(line).append(System.lineSeparator());
                            }
                        }
                    }
                    if (sb != null) {
                        this.preamble = sb.toString();
                    }
                    if (line == null) {
                        if (!this.allowEmpty) {
                            throw new ParseException("Missing start boundary");
                        }
                        try {
                            inputStream.close();
                        } catch (IOException unused) {
                        }
                        return;
                    }
                    byte[] bytes = ASCIIUtility.getBytes(str);
                    int length2 = bytes.length;
                    int[] iArr = new int[256];
                    int i6 = 0;
                    while (i6 < length2) {
                        int i7 = bytes[i6] & UByte.MAX_VALUE;
                        i6++;
                        iArr[i7] = i6;
                    }
                    int[] iArr2 = new int[length2];
                    for (int i8 = length2; i8 > 0; i8--) {
                        int i9 = length2 - 1;
                        while (true) {
                            if (i9 < i8) {
                                while (i9 > 0) {
                                    i9--;
                                    iArr2[i9] = i8;
                                }
                                break;
                            } else {
                                if (bytes[i9] != bytes[i9 - i8]) {
                                    break;
                                }
                                iArr2[i9 - 1] = i8;
                                i9--;
                            }
                        }
                    }
                    int i10 = length2 - 1;
                    iArr2[i10] = 1;
                    long position = 0;
                    boolean z4 = false;
                    long position2 = 0;
                    while (true) {
                        if (z4) {
                            break;
                        }
                        if (sharedInputStream != null) {
                            position = sharedInputStream.getPosition();
                            do {
                                line2 = lineInputStream2.readLine();
                                if (line2 == null) {
                                    break;
                                }
                            } while (line2.length() > 0);
                            if (line2 == null) {
                                if (!this.ignoreMissingEndBoundary) {
                                    throw new ParseException("missing multipart end boundary");
                                }
                                this.complete = z;
                                break;
                            }
                            internetHeadersCreateInternetHeaders = null;
                        } else {
                            internetHeadersCreateInternetHeaders = createInternetHeaders(inputStream);
                        }
                        if (!inputStream.markSupported()) {
                            throw new MessagingException("Stream doesn't support mark");
                        }
                        if (sharedInputStream == null) {
                            byteArrayOutputStream = new ByteArrayOutputStream();
                        } else {
                            position2 = sharedInputStream.getPosition();
                            byteArrayOutputStream = null;
                        }
                        byte[] bArr3 = new byte[length2];
                        byte[] bArr4 = new byte[length2];
                        ?? r10 = z;
                        boolean z5 = true;
                        while (true) {
                            inputStream.mark(length2 + 4 + 1000);
                            i = i10;
                            fully = readFully(inputStream, bArr3, 0, length2);
                            if (fully < length2) {
                                if (!this.ignoreMissingEndBoundary) {
                                    throw new ParseException("missing multipart end boundary");
                                }
                                if (sharedInputStream != null) {
                                    position2 = sharedInputStream.getPosition();
                                }
                                this.complete = false;
                                lineInputStream = lineInputStream2;
                                i2 = length2;
                                bArr3 = bArr3;
                                j = position2;
                                z4 = true;
                                i3 = 0;
                                break;
                            }
                            int i11 = i;
                            while (true) {
                                if (i11 < 0) {
                                    lineInputStream = lineInputStream2;
                                    z2 = z4;
                                    break;
                                }
                                lineInputStream = lineInputStream2;
                                z2 = z4;
                                if (bArr3[i11] != bytes[i11]) {
                                    break;
                                }
                                i11--;
                                lineInputStream2 = lineInputStream;
                                z4 = z2;
                            }
                            if (i11 < 0) {
                                if (z5 || !((b = bArr4[r10 - 1]) == 13 || b == 10)) {
                                    i3 = 0;
                                } else {
                                    i3 = (b == 10 && r10 >= 2 && bArr4[r10 + (-2)] == 13) ? 2 : 1;
                                }
                                if (z5 || i3 > 0) {
                                    if (sharedInputStream != null) {
                                        position2 = (sharedInputStream.getPosition() - ((long) length2)) - ((long) i3);
                                    }
                                    int i12 = inputStream.read();
                                    if (i12 != 45 || inputStream.read() != 45) {
                                        while (true) {
                                            if (i12 != 32 && i12 != 9) {
                                                break;
                                            }
                                            internetHeadersCreateInternetHeaders = internetHeadersCreateInternetHeaders;
                                            bArr3 = bArr3;
                                            i12 = inputStream.read();
                                            length2 = length2;
                                            byteArrayOutputStream = byteArrayOutputStream;
                                        }
                                        if (i12 != 10) {
                                            if (i12 == 13) {
                                                inputStream.mark(1);
                                                if (inputStream.read() != 10) {
                                                    inputStream.reset();
                                                }
                                            } else {
                                                i4 = length2;
                                                internetHeaders = internetHeadersCreateInternetHeaders;
                                                byteArrayOutputStream4 = byteArrayOutputStream;
                                                bArr2 = bArr3;
                                            }
                                        }
                                        i2 = length2;
                                        j = position2;
                                        z4 = z2;
                                        break;
                                    }
                                    this.complete = true;
                                    i2 = length2;
                                    j = position2;
                                    z4 = true;
                                    break;
                                }
                                i4 = length2;
                                bArr2 = bArr3;
                                internetHeaders = internetHeadersCreateInternetHeaders;
                                byteArrayOutputStream4 = byteArrayOutputStream;
                                byteArrayOutputStream3 = byteArrayOutputStream4;
                                bArr = bArr2;
                                i11 = 0;
                            } else {
                                i4 = length2;
                                bArr = bArr3;
                                internetHeaders = internetHeadersCreateInternetHeaders;
                                byteArrayOutputStream3 = byteArrayOutputStream;
                            }
                            int iMax = Math.max((i11 + 1) - iArr[bArr[i11] & ByteCompanionObject.MAX_VALUE], iArr2[i11]);
                            if (iMax < 2) {
                                if (sharedInputStream == null && r10 > 1) {
                                    byteArrayOutputStream3.write(bArr4, 0, r10 - 1);
                                }
                                inputStream.reset();
                                ?? r11 = r10;
                                skipFully(inputStream, 1L);
                                if (r11 >= 1) {
                                    bArr4[0] = bArr4[(r11 == true ? 1 : 0) - 1];
                                    bArr4[1] = bArr[0];
                                    z3 = false;
                                    i5 = 2;
                                } else {
                                    bArr4[0] = bArr[0];
                                    z3 = false;
                                    i5 = 1;
                                }
                            } else {
                                ?? r12 = r10;
                                if (r12 <= 0 || sharedInputStream != null) {
                                    z3 = false;
                                } else {
                                    z3 = false;
                                    byteArrayOutputStream3.write(bArr4, 0, r12 == true ? 1 : 0);
                                }
                                inputStream.reset();
                                skipFully(inputStream, iMax);
                                i5 = iMax;
                                byte[] bArr5 = bArr4;
                                bArr4 = bArr;
                                bArr = bArr5;
                            }
                            byteArrayOutputStream = byteArrayOutputStream3;
                            internetHeadersCreateInternetHeaders = internetHeaders;
                            z5 = z3;
                            i10 = i;
                            lineInputStream2 = lineInputStream;
                            length2 = i4;
                            bArr3 = bArr;
                            z4 = z2;
                            r10 = i5;
                        }
                        if (sharedInputStream != null) {
                            mimeBodyPartCreateMimeBodyPart = createMimeBodyPartIs(sharedInputStream.newStream(position, j));
                        } else {
                            int i13 = r10 - i3;
                            if (i13 > 0) {
                                byteArrayOutputStream2 = byteArrayOutputStream;
                                byteArrayOutputStream2.write(bArr4, 0, i13);
                            } else {
                                byteArrayOutputStream2 = byteArrayOutputStream;
                            }
                            if (!this.complete && fully > 0) {
                                byteArrayOutputStream2.write(bArr3, 0, fully);
                            }
                            mimeBodyPartCreateMimeBodyPart = createMimeBodyPart(internetHeadersCreateInternetHeaders, byteArrayOutputStream2.toByteArray());
                        }
                        super.addBodyPart(mimeBodyPartCreateMimeBodyPart);
                        position2 = j;
                        i10 = i;
                        lineInputStream2 = lineInputStream;
                        length2 = i2;
                        z = false;
                    }
                    try {
                        inputStream.close();
                    } catch (IOException unused2) {
                    }
                    this.parsed = true;
                } catch (IOException e) {
                    throw new MessagingException("IO Error", e);
                }
            } catch (Throwable th) {
                try {
                    inputStream.close();
                } catch (IOException unused3) {
                }
                throw th;
            }
        } catch (Exception e2) {
            throw new MessagingException("No inputstream from datasource", e2);
        }
    }

    private static boolean allDashes(String str) {
        for (int i = 0; i < str.length(); i++) {
            if (str.charAt(i) != '-') {
                return false;
            }
        }
        return true;
    }

    private static int readFully(InputStream inputStream, byte[] bArr, int i, int i2) throws IOException {
        int i3 = 0;
        if (i2 == 0) {
            return 0;
        }
        while (i2 > 0) {
            int i4 = inputStream.read(bArr, i, i2);
            if (i4 <= 0) {
                break;
            }
            i += i4;
            i3 += i4;
            i2 -= i4;
        }
        if (i3 > 0) {
            return i3;
        }
        return -1;
    }

    private void skipFully(InputStream inputStream, long j) throws IOException {
        while (j > 0) {
            long jSkip = inputStream.skip(j);
            if (jSkip <= 0) {
                throw new EOFException("can't skip");
            }
            j -= jSkip;
        }
    }

    protected InternetHeaders createInternetHeaders(InputStream inputStream) throws MessagingException {
        return new InternetHeaders(inputStream);
    }

    protected MimeBodyPart createMimeBodyPart(InternetHeaders internetHeaders, byte[] bArr) throws MessagingException {
        return new MimeBodyPart(internetHeaders, bArr);
    }

    protected MimeBodyPart createMimeBodyPart(InputStream inputStream) throws MessagingException {
        return new MimeBodyPart(inputStream);
    }

    private MimeBodyPart createMimeBodyPartIs(InputStream inputStream) throws MessagingException {
        try {
            return createMimeBodyPart(inputStream);
        } finally {
            try {
                inputStream.close();
            } catch (IOException unused) {
            }
        }
    }
}
