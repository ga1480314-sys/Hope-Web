package javax.mail.internet;

import com.sun.mail.util.PropUtil;
import java.io.UnsupportedEncodingException;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Locale;
import java.util.StringTokenizer;
import javax.mail.Address;
import javax.mail.Session;
import kotlin.text.Typography;
import org.apache.tools.ant.taskdefs.Manifest;

/* JADX INFO: loaded from: classes2.dex */
public class InternetAddress extends Address implements Cloneable {
    private static final long serialVersionUID = -7507595530758302903L;
    private static final String specialsNoDot = "()<>,;:\\\"[]@";
    private static final String specialsNoDotNoAt = "()<>,;:\\\"[]";
    protected String address;
    protected String encodedPersonal;
    protected String personal;
    private static final boolean ignoreBogusGroupName = PropUtil.getBooleanSystemProperty("mail.mime.address.ignorebogusgroupname", true);
    private static final boolean useCanonicalHostName = PropUtil.getBooleanSystemProperty("mail.mime.address.usecanonicalhostname", true);
    private static final boolean allowUtf8 = PropUtil.getBooleanSystemProperty("mail.mime.allowutf8", false);
    private static final String rfc822phrase = HeaderTokenizer.RFC822.replace(' ', (char) 0).replace('\t', (char) 0);

    @Override // javax.mail.Address
    public String getType() {
        return "rfc822";
    }

    public InternetAddress() {
    }

    public InternetAddress(String str) throws AddressException {
        InternetAddress[] internetAddressArr = parse(str, true);
        if (internetAddressArr.length != 1) {
            throw new AddressException("Illegal address", str);
        }
        InternetAddress internetAddress = internetAddressArr[0];
        this.address = internetAddress.address;
        this.personal = internetAddress.personal;
        this.encodedPersonal = internetAddress.encodedPersonal;
    }

    public InternetAddress(String str, boolean z) throws AddressException {
        this(str);
        if (z) {
            if (isGroup()) {
                getGroup(true);
            } else {
                checkAddress(this.address, true, true);
            }
        }
    }

    public InternetAddress(String str, String str2) throws UnsupportedEncodingException {
        this(str, str2, null);
    }

    public InternetAddress(String str, String str2, String str3) throws UnsupportedEncodingException {
        this.address = str;
        setPersonal(str2, str3);
    }

    public Object clone() {
        try {
            return (InternetAddress) super.clone();
        } catch (CloneNotSupportedException unused) {
            return null;
        }
    }

    public void setAddress(String str) {
        this.address = str;
    }

    public void setPersonal(String str, String str2) throws UnsupportedEncodingException {
        this.personal = str;
        if (str != null) {
            this.encodedPersonal = MimeUtility.encodeWord(str, str2, null);
        } else {
            this.encodedPersonal = null;
        }
    }

    public void setPersonal(String str) throws UnsupportedEncodingException {
        this.personal = str;
        if (str != null) {
            this.encodedPersonal = MimeUtility.encodeWord(str);
        } else {
            this.encodedPersonal = null;
        }
    }

    public String getAddress() {
        return this.address;
    }

    public String getPersonal() {
        String str = this.personal;
        if (str != null) {
            return str;
        }
        String str2 = this.encodedPersonal;
        if (str2 == null) {
            return null;
        }
        try {
            String strDecodeText = MimeUtility.decodeText(str2);
            this.personal = strDecodeText;
            return strDecodeText;
        } catch (Exception unused) {
            return this.encodedPersonal;
        }
    }

    @Override // javax.mail.Address
    public String toString() {
        String str;
        String str2 = this.address;
        if (str2 == null) {
            str2 = "";
        }
        if (this.encodedPersonal == null && (str = this.personal) != null) {
            try {
                this.encodedPersonal = MimeUtility.encodeWord(str);
            } catch (UnsupportedEncodingException unused) {
            }
        }
        if (this.encodedPersonal != null) {
            return quotePhrase(this.encodedPersonal) + " <" + str2 + ">";
        }
        return (isGroup() || isSimple()) ? str2 : "<" + str2 + ">";
    }

    public String toUnicodeString() {
        String personal = getPersonal();
        if (personal != null) {
            return quotePhrase(personal) + " <" + this.address + ">";
        }
        if (isGroup() || isSimple()) {
            return this.address;
        }
        return "<" + this.address + ">";
    }

    private static String quotePhrase(String str) {
        int length = str.length();
        boolean z = false;
        for (int i = 0; i < length; i++) {
            char cCharAt = str.charAt(i);
            if (cCharAt == '\"' || cCharAt == '\\') {
                StringBuilder sb = new StringBuilder(length + 3);
                sb.append(Typography.quote);
                for (int i2 = 0; i2 < length; i2++) {
                    char cCharAt2 = str.charAt(i2);
                    if (cCharAt2 == '\"' || cCharAt2 == '\\') {
                        sb.append('\\');
                    }
                    sb.append(cCharAt2);
                }
                sb.append(Typography.quote);
                return sb.toString();
            }
            if ((cCharAt < ' ' && cCharAt != '\r' && cCharAt != '\n' && cCharAt != '\t') || ((cCharAt >= 127 && !allowUtf8) || rfc822phrase.indexOf(cCharAt) >= 0)) {
                z = true;
            }
        }
        if (!z) {
            return str;
        }
        StringBuilder sb2 = new StringBuilder(length + 2);
        sb2.append(Typography.quote).append(str).append(Typography.quote);
        return sb2.toString();
    }

    private static String unquote(String str) {
        if (!str.startsWith("\"") || !str.endsWith("\"") || str.length() <= 1) {
            return str;
        }
        String strSubstring = str.substring(1, str.length() - 1);
        if (strSubstring.indexOf(92) < 0) {
            return strSubstring;
        }
        StringBuilder sb = new StringBuilder(strSubstring.length());
        int i = 0;
        while (i < strSubstring.length()) {
            char cCharAt = strSubstring.charAt(i);
            if (cCharAt == '\\' && i < strSubstring.length() - 1) {
                i++;
                cCharAt = strSubstring.charAt(i);
            }
            sb.append(cCharAt);
            i++;
        }
        return sb.toString();
    }

    @Override // javax.mail.Address
    public boolean equals(Object obj) {
        if (!(obj instanceof InternetAddress)) {
            return false;
        }
        String address = ((InternetAddress) obj).getAddress();
        String str = this.address;
        if (address == str) {
            return true;
        }
        return str != null && str.equalsIgnoreCase(address);
    }

    public int hashCode() {
        String str = this.address;
        if (str == null) {
            return 0;
        }
        return str.toLowerCase(Locale.ENGLISH).hashCode();
    }

    public static String toString(Address[] addressArr) {
        return toString(addressArr, 0);
    }

    public static String toUnicodeString(Address[] addressArr) {
        return toUnicodeString(addressArr, 0);
    }

    public static String toString(Address[] addressArr, int i) {
        if (addressArr == null || addressArr.length == 0) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        for (int i2 = 0; i2 < addressArr.length; i2++) {
            if (i2 != 0) {
                sb.append(", ");
                i += 2;
            }
            String strFold = MimeUtility.fold(0, addressArr[i2].toString());
            if (lengthOfFirstSegment(strFold) + i > 76) {
                int length = sb.length();
                if (length > 0) {
                    int i3 = length - 1;
                    if (sb.charAt(i3) == ' ') {
                        sb.setLength(i3);
                    }
                }
                sb.append("\r\n\t");
                i = 8;
            }
            sb.append(strFold);
            i = lengthOfLastSegment(strFold, i);
        }
        return sb.toString();
    }

    public static String toUnicodeString(Address[] addressArr, int i) {
        if (addressArr == null || addressArr.length == 0) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        boolean z = false;
        for (int i2 = 0; i2 < addressArr.length; i2++) {
            if (i2 != 0) {
                sb.append(", ");
                i += 2;
            }
            String unicodeString = ((InternetAddress) addressArr[i2]).toUnicodeString();
            if (MimeUtility.checkAscii(unicodeString) != 1) {
                unicodeString = new String(unicodeString.getBytes(StandardCharsets.UTF_8), StandardCharsets.ISO_8859_1);
                z = true;
            }
            String strFold = MimeUtility.fold(0, unicodeString);
            if (lengthOfFirstSegment(strFold) + i > 76) {
                int length = sb.length();
                if (length > 0) {
                    int i3 = length - 1;
                    if (sb.charAt(i3) == ' ') {
                        sb.setLength(i3);
                    }
                }
                sb.append("\r\n\t");
                i = 8;
            }
            sb.append(strFold);
            i = lengthOfLastSegment(strFold, i);
        }
        String string = sb.toString();
        return z ? new String(string.getBytes(StandardCharsets.ISO_8859_1), StandardCharsets.UTF_8) : string;
    }

    private static int lengthOfFirstSegment(String str) {
        int iIndexOf = str.indexOf(Manifest.EOL);
        return iIndexOf != -1 ? iIndexOf : str.length();
    }

    private static int lengthOfLastSegment(String str, int i) {
        int iLastIndexOf = str.lastIndexOf(Manifest.EOL);
        if (iLastIndexOf != -1) {
            return (str.length() - iLastIndexOf) - 2;
        }
        return str.length() + i;
    }

    public static InternetAddress getLocalAddress(Session session) {
        try {
            return _getLocalAddress(session);
        } catch (SecurityException | UnknownHostException | AddressException unused) {
            return null;
        }
    }

    static InternetAddress _getLocalAddress(Session session) throws AddressException, SecurityException, UnknownHostException {
        String property;
        String property2;
        String localHostName;
        if (session == null) {
            property2 = System.getProperty("user.name");
            localHostName = getLocalHostName();
            property = null;
        } else {
            property = session.getProperty("mail.from");
            if (property == null) {
                String property3 = session.getProperty("mail.user");
                if (property3 == null || property3.length() == 0) {
                    property3 = session.getProperty("user.name");
                }
                String property4 = (property3 == null || property3.length() == 0) ? System.getProperty("user.name") : property3;
                String property5 = session.getProperty("mail.host");
                if (property5 == null || property5.length() == 0) {
                    property5 = getLocalHostName();
                }
                String str = property4;
                localHostName = property5;
                property2 = str;
            } else {
                property2 = null;
                localHostName = null;
            }
        }
        if (property == null && property2 != null && property2.length() != 0 && localHostName != null && localHostName.length() != 0) {
            property = MimeUtility.quote(property2.trim(), "()<>,;:\\\"[]@\t ") + "@" + localHostName;
        }
        if (property == null) {
            return null;
        }
        return new InternetAddress(property);
    }

    private static String getLocalHostName() throws UnknownHostException {
        InetAddress localHost = InetAddress.getLocalHost();
        if (localHost == null) {
            return null;
        }
        String canonicalHostName = useCanonicalHostName ? localHost.getCanonicalHostName() : null;
        if (canonicalHostName == null) {
            canonicalHostName = localHost.getHostName();
        }
        if (canonicalHostName == null) {
            canonicalHostName = localHost.getHostAddress();
        }
        return (canonicalHostName == null || canonicalHostName.length() <= 0 || !isInetAddressLiteral(canonicalHostName)) ? canonicalHostName : "[" + canonicalHostName + ']';
    }

    private static boolean isInetAddressLiteral(String str) {
        boolean z = false;
        boolean z2 = false;
        for (int i = 0; i < str.length(); i++) {
            char cCharAt = str.charAt(i);
            if ((cCharAt < '0' || cCharAt > '9') && cCharAt != '.') {
                if ((cCharAt >= 'a' && cCharAt <= 'z') || (cCharAt >= 'A' && cCharAt <= 'Z')) {
                    z = true;
                } else {
                    if (cCharAt != ':') {
                        return false;
                    }
                    z2 = true;
                }
            }
        }
        return !z || z2;
    }

    public static InternetAddress[] parse(String str) throws AddressException {
        return parse(str, true);
    }

    public static InternetAddress[] parse(String str, boolean z) throws AddressException {
        return parse(str, z, false);
    }

    public static InternetAddress[] parseHeader(String str, boolean z) throws AddressException {
        return parse(MimeUtility.unfold(str), z, true);
    }

    /* JADX WARN: Code duplicated, block: B:141:0x01a3  */
    /* JADX WARN: Code duplicated, block: B:143:0x01ab  */
    /* JADX WARN: Code duplicated, block: B:156:0x01de  */
    /* JADX WARN: Code duplicated, block: B:208:0x0261 A[PHI: r2 r8 r9 r13
      0x0261: PHI (r2v38 int) = (r2v34 int), (r2v42 int) binds: [B:203:0x0253, B:189:0x0231] A[DONT_GENERATE, DONT_INLINE]
      0x0261: PHI (r8v18 int) = (r8v16 int), (r8v1 int) binds: [B:203:0x0253, B:189:0x0231] A[DONT_GENERATE, DONT_INLINE]
      0x0261: PHI (r9v12 int) = (r9v1 int), (r9v13 int) binds: [B:203:0x0253, B:189:0x0231] A[DONT_GENERATE, DONT_INLINE]
      0x0261: PHI (r13v7 int) = (r13v1 int), (r13v8 int) binds: [B:203:0x0253, B:189:0x0231] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:212:0x0269  */
    /* JADX WARN: Code duplicated, block: B:217:0x0277  */
    /* JADX WARN: Code duplicated, block: B:220:0x027e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:221:0x0280  */
    /* JADX WARN: Code duplicated, block: B:222:0x0284 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:223:0x0286  */
    /* JADX WARN: Code duplicated, block: B:229:0x02a9  */
    /* JADX WARN: Code duplicated, block: B:248:0x02f2  */
    /* JADX WARN: Code duplicated, block: B:250:0x02f5  */
    /* JADX WARN: Code duplicated, block: B:253:0x0302  */
    /* JADX WARN: Code duplicated, block: B:288:0x0364  */
    /* JADX WARN: Code duplicated, block: B:47:0x0096  */
    private static InternetAddress[] parse(String str, boolean z, boolean z2) throws AddressException {
        String strUnquote;
        int i;
        String strTrim;
        String strUnquote2;
        InternetAddress internetAddress;
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        int length = str.length();
        boolean z3 = z2 && !z;
        ArrayList arrayList = new ArrayList();
        int i8 = 0;
        int i9 = -1;
        int i10 = -1;
        boolean z4 = false;
        boolean z5 = false;
        boolean z6 = false;
        int i11 = -1;
        int i12 = -1;
        while (i8 < length) {
            char cCharAt = str.charAt(i8);
            if (cCharAt == '\t' || cCharAt == '\n' || cCharAt == '\r' || cCharAt == ' ') {
                i = 1;
            } else {
                if (cCharAt == '\"') {
                    if (i9 == -1) {
                        i9 = i8;
                    }
                    i8++;
                    int i13 = i8;
                    while (i13 < length) {
                        char cCharAt2 = str.charAt(i13);
                        if (cCharAt2 == '\"') {
                            break;
                        }
                        if (cCharAt2 == '\\') {
                            i13++;
                        }
                        i13++;
                    }
                    if (i13 < length) {
                        i8 = i13;
                    } else if (!z3) {
                        throw new AddressException("Missing '\"'", str, i13);
                    }
                } else if (cCharAt == ',') {
                    if (i9 == -1) {
                        i9 = -1;
                        i10 = i9;
                        i = 1;
                        z5 = false;
                        z6 = false;
                    } else if (z4) {
                        i = 1;
                        z5 = false;
                    } else {
                        if (i10 == -1) {
                            i10 = i8;
                        }
                        strTrim = str.substring(i9, i10).trim();
                        if (z6 || i11 < 0) {
                            strUnquote2 = null;
                        } else {
                            strUnquote2 = unquote(str.substring(i11, i12).trim());
                            if (strUnquote2.trim().length() == 0) {
                                strUnquote2 = null;
                            }
                        }
                        if (z2 && !z && strUnquote2 != null && strUnquote2.indexOf(64) >= 0 && strTrim.indexOf(64) < 0 && strTrim.indexOf(33) < 0) {
                            String str2 = strUnquote2;
                            strUnquote2 = strTrim;
                            strTrim = str2;
                        }
                        if (!z6 || z || z2) {
                            if (!z3) {
                                checkAddress(strTrim, z5, false);
                            }
                            internetAddress = new InternetAddress();
                            internetAddress.setAddress(strTrim);
                            if (strUnquote2 != null) {
                                internetAddress.encodedPersonal = strUnquote2;
                            }
                            arrayList.add(internetAddress);
                        } else {
                            StringTokenizer stringTokenizer = new StringTokenizer(strTrim);
                            while (stringTokenizer.hasMoreTokens()) {
                                String strNextToken = stringTokenizer.nextToken();
                                checkAddress(strNextToken, false, false);
                                InternetAddress internetAddress2 = new InternetAddress();
                                internetAddress2.setAddress(strNextToken);
                                arrayList.add(internetAddress2);
                            }
                        }
                        i = 1;
                        i9 = -1;
                        i10 = -1;
                        z5 = false;
                        z6 = false;
                        i11 = -1;
                        i12 = -1;
                    }
                } else if (cCharAt == '>') {
                    if (!z3) {
                        throw new AddressException("Missing '<'", str, i8);
                    }
                    if (i9 == -1) {
                        i9 = i8;
                    }
                    i = 1;
                } else if (cCharAt != '[') {
                    char c = '(';
                    if (cCharAt == '(') {
                        if (i9 >= 0 && i10 == -1) {
                            i10 = i8;
                        }
                        i8++;
                        int i14 = i8;
                        int i15 = 1;
                        while (i14 < length && i15 > 0) {
                            char cCharAt3 = str.charAt(i14);
                            if (cCharAt3 == c) {
                                i15++;
                            } else if (cCharAt3 == ')') {
                                i15--;
                            } else if (cCharAt3 == '\\') {
                                i14++;
                            }
                            i14++;
                            c = '(';
                        }
                        if (i15 <= 0) {
                            i2 = i14 - 1;
                            if (i11 == -1) {
                                i11 = i8;
                            }
                            if (i12 == -1) {
                                i8 = i2;
                                i12 = i8;
                            } else {
                                i8 = i2;
                            }
                        } else if (!z3) {
                            throw new AddressException("Missing ')'", str, i14);
                        }
                    } else if (cCharAt != ')') {
                        switch (cCharAt) {
                            case ':':
                                if (z4 && !z3) {
                                    throw new AddressException("Nested group", str, i8);
                                }
                                if (i9 == -1) {
                                    i9 = i8;
                                }
                                if (z2 && !z) {
                                    int i16 = i8 + 1;
                                    if (i16 < length) {
                                        char cCharAt4 = str.charAt(i16);
                                        if (")>[]:@\\,.".indexOf(cCharAt4) < 0) {
                                            String strSubstring = str.substring(i9, i8);
                                            if (!ignoreBogusGroupName && (strSubstring.equalsIgnoreCase("mailto") || strSubstring.equalsIgnoreCase(Manifest.ATTRIBUTE_FROM) || strSubstring.equalsIgnoreCase("To") || strSubstring.equalsIgnoreCase("Cc") || strSubstring.equalsIgnoreCase("Subject") || strSubstring.equalsIgnoreCase("Re"))) {
                                                i9 = -1;
                                            } else {
                                                z4 = true;
                                            }
                                        } else if (cCharAt4 == '@') {
                                            for (int i17 = i8 + 2; i17 < length && (cCharAt4 = str.charAt(i17)) != ';' && ")>[]:@\\,.".indexOf(cCharAt4) < 0; i17++) {
                                            }
                                            if (cCharAt4 != ';') {
                                                String strSubstring2 = str.substring(i9, i8);
                                                if (!ignoreBogusGroupName) {
                                                    z4 = true;
                                                } else {
                                                    z4 = true;
                                                }
                                            }
                                        }
                                    } else {
                                        String strSubstring3 = str.substring(i9, i8);
                                        if (!ignoreBogusGroupName) {
                                            z4 = true;
                                        } else {
                                            z4 = true;
                                        }
                                    }
                                } else {
                                    i = 1;
                                    z4 = true;
                                }
                                z6 = true;
                                break;
                                break;
                            case ';':
                                if (i9 == -1) {
                                    i = 1;
                                    i9 = -1;
                                    i10 = -1;
                                    z5 = false;
                                    z6 = false;
                                } else if (!z4) {
                                    if (!z3) {
                                        throw new AddressException("Illegal semicolon, not in group", str, i8);
                                    }
                                    if (i9 == -1) {
                                        i9 = -1;
                                        i10 = i9;
                                        i = 1;
                                        z5 = false;
                                        z6 = false;
                                    } else if (z4) {
                                        i = 1;
                                        z5 = false;
                                    } else {
                                        if (i10 == -1) {
                                            i10 = i8;
                                        }
                                        strTrim = str.substring(i9, i10).trim();
                                        if (z6) {
                                            strUnquote2 = null;
                                        } else {
                                            strUnquote2 = null;
                                        }
                                        if (z2) {
                                            String str3 = strUnquote2;
                                            strUnquote2 = strTrim;
                                            strTrim = str3;
                                        }
                                        if (!z6) {
                                            if (!z3) {
                                                checkAddress(strTrim, z5, false);
                                            }
                                            internetAddress = new InternetAddress();
                                            internetAddress.setAddress(strTrim);
                                            if (strUnquote2 != null) {
                                                internetAddress.encodedPersonal = strUnquote2;
                                            }
                                            arrayList.add(internetAddress);
                                        } else {
                                            if (!z3) {
                                                checkAddress(strTrim, z5, false);
                                            }
                                            internetAddress = new InternetAddress();
                                            internetAddress.setAddress(strTrim);
                                            if (strUnquote2 != null) {
                                                internetAddress.encodedPersonal = strUnquote2;
                                            }
                                            arrayList.add(internetAddress);
                                        }
                                        i = 1;
                                        i9 = -1;
                                        i10 = -1;
                                        z5 = false;
                                        z6 = false;
                                        i11 = -1;
                                        i12 = -1;
                                    }
                                } else if (!z2 || z || (i3 = i8 + 1) >= length || str.charAt(i3) != '@') {
                                    InternetAddress internetAddress3 = new InternetAddress();
                                    internetAddress3.setAddress(str.substring(i9, i8 + 1).trim());
                                    arrayList.add(internetAddress3);
                                    i = 1;
                                    i9 = -1;
                                    i10 = -1;
                                    z4 = false;
                                    z5 = false;
                                    z6 = false;
                                    i11 = -1;
                                    i12 = -1;
                                } else {
                                    i = 1;
                                    z4 = false;
                                }
                                break;
                            case '<':
                                if (!z5) {
                                    z6 = true;
                                } else {
                                    if (!z3) {
                                        throw new AddressException("Extra route-addr", str, i8);
                                    }
                                    if (i9 == -1) {
                                        i9 = -1;
                                        i10 = i9;
                                        i = 1;
                                        z5 = false;
                                        z6 = false;
                                        break;
                                    } else if (z4) {
                                        z6 = true;
                                    } else {
                                        if (i10 == -1) {
                                            i10 = i8;
                                        }
                                        String strTrim2 = str.substring(i9, i10).trim();
                                        InternetAddress internetAddress4 = new InternetAddress();
                                        internetAddress4.setAddress(strTrim2);
                                        if (i11 >= 0) {
                                            internetAddress4.encodedPersonal = unquote(str.substring(i11, i12).trim());
                                        }
                                        arrayList.add(internetAddress4);
                                        i9 = -1;
                                        i10 = -1;
                                        z5 = false;
                                        z6 = false;
                                        i11 = -1;
                                        i12 = -1;
                                    }
                                }
                                int i18 = i8 + 1;
                                int i19 = i18;
                                boolean z7 = false;
                                while (true) {
                                    i4 = i18;
                                    if (i19 >= length) {
                                        i5 = i10;
                                        break;
                                    }
                                    char cCharAt5 = str.charAt(i19);
                                    i5 = i10;
                                    if (cCharAt5 == '\"') {
                                        z7 = !z7;
                                    } else if (cCharAt5 == '>') {
                                        if (!z7) {
                                            break;
                                        }
                                    } else if (cCharAt5 == '\\') {
                                        i19++;
                                    }
                                    i19++;
                                    i18 = i4;
                                    i10 = i5;
                                }
                                if (!z7) {
                                    i10 = i19;
                                } else {
                                    if (!z3) {
                                        throw new AddressException("Missing '\"'", str, i19);
                                    }
                                    int i20 = i4;
                                    while (i20 < length) {
                                        char cCharAt6 = str.charAt(i20);
                                        if (cCharAt6 == '\\') {
                                            i20++;
                                            i7 = 1;
                                        } else {
                                            if (cCharAt6 == '>') {
                                                break;
                                            }
                                            i7 = 1;
                                        }
                                        i20 += i7;
                                    }
                                    i10 = i20;
                                }
                                if (i10 >= length) {
                                    if (!z3) {
                                        throw new AddressException("Missing '>'", str, i10);
                                    }
                                    if (i9 == -1) {
                                        i9 = i8;
                                    }
                                    i8 = i4;
                                    i10 = i5;
                                    i = 1;
                                } else {
                                    if (z4) {
                                        i6 = i9;
                                    } else {
                                        if (i9 < 0) {
                                            i9 = i11;
                                            i8 = i12;
                                        }
                                        i12 = i8;
                                        i11 = i9;
                                        i6 = i4;
                                    }
                                    i9 = i6;
                                    i8 = i10;
                                    i = 1;
                                    z5 = true;
                                }
                                break;
                            default:
                                if (i9 == -1) {
                                    i9 = i8;
                                }
                                i = 1;
                                break;
                        }
                    } else {
                        if (!z3) {
                            throw new AddressException("Missing '('", str, i8);
                        }
                        if (i9 == -1) {
                            i9 = i8;
                        }
                        i = 1;
                    }
                } else {
                    if (i9 == -1) {
                        i9 = i8;
                    }
                    i8++;
                    i2 = i8;
                    while (i2 < length) {
                        char cCharAt7 = str.charAt(i2);
                        if (cCharAt7 == '\\') {
                            i2++;
                        } else if (cCharAt7 == ']') {
                            break;
                        }
                        i2++;
                    }
                    if (i2 < length) {
                        i8 = i2;
                    } else if (!z3) {
                        throw new AddressException("Missing ']'", str, i2);
                    }
                }
                i = 1;
                z6 = true;
            }
            i8 += i;
        }
        if (i9 >= 0) {
            if (i10 != -1) {
                length = i10;
            }
            String strTrim3 = str.substring(i9, length).trim();
            if (!z6 || i11 < 0) {
                strUnquote = null;
            } else {
                strUnquote = unquote(str.substring(i11, i12).trim());
                if (strUnquote.trim().length() == 0) {
                    strUnquote = null;
                }
            }
            if (z2 && !z && strUnquote != null && strUnquote.indexOf(64) >= 0 && strTrim3.indexOf(64) < 0 && strTrim3.indexOf(33) < 0) {
                strTrim3 = strUnquote;
                strUnquote = strTrim3;
            }
            if (z6 || z || z2) {
                if (!z3) {
                    checkAddress(strTrim3, z5, false);
                }
                InternetAddress internetAddress5 = new InternetAddress();
                internetAddress5.setAddress(strTrim3);
                if (strUnquote != null) {
                    internetAddress5.encodedPersonal = strUnquote;
                }
                arrayList.add(internetAddress5);
            } else {
                StringTokenizer stringTokenizer2 = new StringTokenizer(strTrim3);
                while (stringTokenizer2.hasMoreTokens()) {
                    String strNextToken2 = stringTokenizer2.nextToken();
                    checkAddress(strNextToken2, false, false);
                    InternetAddress internetAddress6 = new InternetAddress();
                    internetAddress6.setAddress(strNextToken2);
                    arrayList.add(internetAddress6);
                }
            }
        }
        InternetAddress[] internetAddressArr = new InternetAddress[arrayList.size()];
        arrayList.toArray(internetAddressArr);
        return internetAddressArr;
    }

    public void validate() throws AddressException {
        if (isGroup()) {
            getGroup(true);
        } else {
            checkAddress(getAddress(), true, true);
        }
    }

    private static void checkAddress(String str, boolean z, boolean z2) throws AddressException {
        int i;
        int i2;
        int i3;
        if (str == null) {
            throw new AddressException("Address is null");
        }
        int length = str.length();
        if (length == 0) {
            throw new AddressException("Empty address", str);
        }
        if (z && str.charAt(0) == '@') {
            i = 0;
            while (true) {
                int iIndexOfAny = indexOfAny(str, ",:", i);
                if (iIndexOfAny < 0) {
                    break;
                }
                if (str.charAt(i) != '@') {
                    throw new AddressException("Illegal route-addr", str);
                }
                if (str.charAt(iIndexOfAny) == ':') {
                    i = iIndexOfAny + 1;
                    break;
                }
                i = iIndexOfAny + 1;
            }
        } else {
            i = 0;
        }
        char c = 65535;
        boolean z3 = false;
        int i4 = i;
        char c2 = 65535;
        while (i4 < length) {
            char cCharAt = str.charAt(i4);
            if (cCharAt != '\\' && c != '\\') {
                if (cCharAt != '\"') {
                    if (cCharAt == '\r') {
                        int i5 = i4 + 1;
                        if (i5 < length && str.charAt(i5) != '\n') {
                            throw new AddressException("Quoted local address contains CR without LF", str);
                        }
                    } else if (cCharAt == '\n' && (i2 = i4 + 1) < length && str.charAt(i2) != ' ' && str.charAt(i2) != '\t') {
                        throw new AddressException("Quoted local address contains newline without whitespace", str);
                    }
                    if (z3) {
                        continue;
                    } else {
                        if (cCharAt == '.') {
                            if (i4 == i) {
                                throw new AddressException("Local address starts with dot", str);
                            }
                            if (c == '.') {
                                throw new AddressException("Local address contains dot-dot", str);
                            }
                        }
                        if (cCharAt == '@') {
                            if (i4 == 0) {
                                throw new AddressException("Missing local name", str);
                            }
                            if (c == '.') {
                                throw new AddressException("Local address ends with dot", str);
                            }
                            c2 = c;
                            c = cCharAt;
                            break;
                        }
                        if (cCharAt <= ' ' || cCharAt == 127) {
                            throw new AddressException("Local address contains control or whitespace", str);
                        }
                        if (specialsNoDot.indexOf(cCharAt) >= 0) {
                            throw new AddressException("Local address contains illegal character", str);
                        }
                    }
                } else if (z3) {
                    if (z2 && (i3 = i4 + 1) < length && str.charAt(i3) != '@') {
                        throw new AddressException("Quote not at end of local address", str);
                    }
                    z3 = false;
                } else {
                    if (z2 && i4 != 0) {
                        throw new AddressException("Quote not at start of local address", str);
                    }
                    z3 = true;
                }
            }
            i4++;
            c2 = c;
            c = cCharAt;
        }
        if (z3) {
            throw new AddressException("Unterminated quote", str);
        }
        if (c != '@') {
            if (z2) {
                throw new AddressException("Missing final '@domain'", str);
            }
            return;
        }
        int i6 = i4 + 1;
        if (i6 >= length) {
            throw new AddressException("Missing domain", str);
        }
        if (str.charAt(i6) == '.') {
            throw new AddressException("Domain starts with dot", str);
        }
        boolean z4 = false;
        int i7 = i6;
        while (i7 < length) {
            char cCharAt2 = str.charAt(i7);
            if (cCharAt2 == '[') {
                if (i7 != i6) {
                    throw new AddressException("Domain literal not at start of domain", str);
                }
                z4 = true;
            } else if (cCharAt2 == ']') {
                if (i7 != length - 1) {
                    throw new AddressException("Domain literal end not at end of domain", str);
                }
                z4 = false;
            } else {
                if (cCharAt2 <= ' ' || cCharAt2 == 127) {
                    throw new AddressException("Domain contains control or whitespace", str);
                }
                if (z4) {
                    continue;
                } else {
                    if (!Character.isLetterOrDigit(cCharAt2) && cCharAt2 != '-' && cCharAt2 != '.') {
                        throw new AddressException("Domain contains illegal character", str);
                    }
                    if (cCharAt2 == '.' && c2 == '.') {
                        throw new AddressException("Domain contains dot-dot", str);
                    }
                }
            }
            i7++;
            c2 = cCharAt2;
        }
        if (c2 == '.') {
            throw new AddressException("Domain ends with dot", str);
        }
    }

    private boolean isSimple() {
        String str = this.address;
        return str == null || indexOfAny(str, specialsNoDotNoAt) < 0;
    }

    public boolean isGroup() {
        String str = this.address;
        return str != null && str.endsWith(";") && this.address.indexOf(58) > 0;
    }

    public InternetAddress[] getGroup(boolean z) throws AddressException {
        int iIndexOf;
        String address = getAddress();
        if (address != null && address.endsWith(";") && (iIndexOf = address.indexOf(58)) >= 0) {
            return parseHeader(address.substring(iIndexOf + 1, address.length() - 1), z);
        }
        return null;
    }

    private static int indexOfAny(String str, String str2) {
        return indexOfAny(str, str2, 0);
    }

    private static int indexOfAny(String str, String str2, int i) {
        try {
            int length = str.length();
            while (i < length) {
                if (str2.indexOf(str.charAt(i)) >= 0) {
                    return i;
                }
                i++;
            }
        } catch (StringIndexOutOfBoundsException unused) {
        }
        return -1;
    }
}
