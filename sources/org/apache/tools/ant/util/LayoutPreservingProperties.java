package org.apache.tools.ant.util;

import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.PrintStream;
import java.io.PushbackReader;
import java.io.Serializable;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Properties;
import org.apache.commons.lang3.CharUtils;
import org.apache.tools.ant.taskdefs.Manifest;

/* JADX INFO: loaded from: classes2.dex */
public class LayoutPreservingProperties extends Properties {
    private static final long serialVersionUID = 1;
    private String eol;
    private Map<String, Integer> keyedPairLines;
    private List<LogicalLine> logicalLines;
    private boolean removeComments;

    public LayoutPreservingProperties() {
        this.eol = System.lineSeparator();
        this.logicalLines = new ArrayList();
        this.keyedPairLines = new HashMap();
    }

    public LayoutPreservingProperties(Properties properties) {
        super(properties);
        this.eol = System.lineSeparator();
        this.logicalLines = new ArrayList();
        this.keyedPairLines = new HashMap();
    }

    public boolean isRemoveComments() {
        return this.removeComments;
    }

    public void setRemoveComments(boolean z) {
        this.removeComments = z;
    }

    @Override // java.util.Properties
    public void load(InputStream inputStream) throws IOException {
        super.load(new ByteArrayInputStream(readLines(inputStream).getBytes(StandardCharsets.ISO_8859_1)));
    }

    @Override // java.util.Hashtable, java.util.Dictionary, java.util.Map
    public Object put(Object obj, Object obj2) throws NullPointerException {
        Object objPut = super.put(obj, obj2);
        innerSetProperty(obj.toString(), obj2.toString());
        return objPut;
    }

    @Override // java.util.Properties
    public Object setProperty(String str, String str2) throws NullPointerException {
        Object property = super.setProperty(str, str2);
        innerSetProperty(str, str2);
        return property;
    }

    private void innerSetProperty(String str, String str2) {
        String strEscapeValue = escapeValue(str2);
        if (this.keyedPairLines.containsKey(str)) {
            ((Pair) this.logicalLines.get(this.keyedPairLines.get(str).intValue())).setValue(strEscapeValue);
            return;
        }
        String strEscapeName = escapeName(str);
        Pair pair = new Pair(strEscapeName, strEscapeValue);
        pair.setNew(true);
        this.keyedPairLines.put(strEscapeName, Integer.valueOf(this.logicalLines.size()));
        this.logicalLines.add(pair);
    }

    @Override // java.util.Hashtable, java.util.Map
    public void clear() {
        super.clear();
        this.keyedPairLines.clear();
        this.logicalLines.clear();
    }

    @Override // java.util.Hashtable, java.util.Dictionary, java.util.Map
    public Object remove(Object obj) {
        Object objRemove = super.remove(obj);
        Integer numRemove = this.keyedPairLines.remove(obj);
        if (numRemove != null) {
            if (this.removeComments) {
                removeCommentsEndingAt(numRemove.intValue());
            }
            this.logicalLines.set(numRemove.intValue(), null);
        }
        return objRemove;
    }

    @Override // java.util.Hashtable
    public Object clone() {
        LayoutPreservingProperties layoutPreservingProperties = (LayoutPreservingProperties) super.clone();
        layoutPreservingProperties.keyedPairLines = new HashMap(this.keyedPairLines);
        ArrayList arrayList = new ArrayList(this.logicalLines);
        layoutPreservingProperties.logicalLines = arrayList;
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            LogicalLine logicalLine = layoutPreservingProperties.logicalLines.get(i);
            if (logicalLine instanceof Pair) {
                layoutPreservingProperties.logicalLines.set(i, (Pair) ((Pair) logicalLine).clone());
            }
        }
        return layoutPreservingProperties;
    }

    public void listLines(PrintStream printStream) {
        printStream.println("-- logical lines --");
        for (LogicalLine logicalLine : this.logicalLines) {
            if (logicalLine instanceof Blank) {
                printStream.println("blank:   \"" + logicalLine + "\"");
            } else if (logicalLine instanceof Comment) {
                printStream.println("comment: \"" + logicalLine + "\"");
            } else if (logicalLine instanceof Pair) {
                printStream.println("pair:    \"" + logicalLine + "\"");
            }
        }
    }

    public void saveAs(File file) throws IOException {
        OutputStream outputStreamNewOutputStream = Files.newOutputStream(file.toPath(), new OpenOption[0]);
        store(outputStreamNewOutputStream, (String) null);
        outputStreamNewOutputStream.close();
    }

    /* JADX WARN: Code duplicated, block: B:11:0x004d  */
    @Override // java.util.Properties
    public void store(OutputStream outputStream, String str) throws IOException {
        int i;
        OutputStreamWriter outputStreamWriter = new OutputStreamWriter(outputStream, StandardCharsets.ISO_8859_1);
        int size = this.logicalLines.size();
        boolean z = false;
        if (str != null) {
            outputStreamWriter.write("#" + str + this.eol);
            if (size > 0 && (this.logicalLines.get(0) instanceof Comment) && str.equals(this.logicalLines.get(0).toString().substring(1))) {
                i = 1;
            } else {
                i = 0;
            }
        } else {
            i = 0;
        }
        if (size > i && (this.logicalLines.get(i) instanceof Comment)) {
            try {
                DateUtils.parseDateFromHeader(this.logicalLines.get(i).toString().substring(1));
                i++;
            } catch (ParseException unused) {
            }
        }
        outputStreamWriter.write("#" + DateUtils.getDateForHeader() + this.eol);
        for (LogicalLine logicalLine : this.logicalLines.subList(i, size)) {
            if (logicalLine instanceof Pair) {
                if (((Pair) logicalLine).isNew() && !z) {
                    outputStreamWriter.write(this.eol);
                    z = true;
                }
                outputStreamWriter.write(logicalLine.toString() + this.eol);
            } else if (logicalLine != null) {
                outputStreamWriter.write(logicalLine.toString() + this.eol);
            }
        }
        outputStreamWriter.close();
    }

    private String readLines(InputStream inputStream) throws IOException {
        LogicalLine blank;
        PushbackReader pushbackReader = new PushbackReader(new InputStreamReader(inputStream, StandardCharsets.ISO_8859_1), 1);
        if (!this.logicalLines.isEmpty()) {
            this.logicalLines.add(new Blank());
        }
        String firstLine = readFirstLine(pushbackReader);
        BufferedReader bufferedReader = new BufferedReader(pushbackReader);
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder();
        boolean zRequiresContinuation = false;
        boolean zMatches = false;
        while (firstLine != null) {
            sb.append(firstLine).append(this.eol);
            if (zRequiresContinuation) {
                firstLine = "\n" + firstLine;
            } else {
                zMatches = firstLine.matches("^[ \t\f]*[#!].*");
            }
            if (!zMatches) {
                zRequiresContinuation = requiresContinuation(firstLine);
            }
            sb2.append(firstLine);
            if (!zRequiresContinuation) {
                if (zMatches) {
                    blank = new Comment(sb2.toString());
                } else if (sb2.toString().trim().isEmpty()) {
                    blank = new Blank();
                } else {
                    Pair pair = new Pair(sb2.toString());
                    String strUnescape = unescape(pair.getName());
                    if (this.keyedPairLines.containsKey(strUnescape)) {
                        remove(strUnescape);
                    }
                    this.keyedPairLines.put(strUnescape, Integer.valueOf(this.logicalLines.size()));
                    blank = pair;
                }
                this.logicalLines.add(blank);
                sb2.setLength(0);
            }
            firstLine = bufferedReader.readLine();
        }
        return sb.toString();
    }

    private String readFirstLine(PushbackReader pushbackReader) throws IOException {
        StringBuilder sb = new StringBuilder(80);
        int i = pushbackReader.read();
        this.eol = System.lineSeparator();
        boolean z = false;
        while (i >= 0) {
            if (z && i != 10) {
                pushbackReader.unread(i);
                break;
            }
            if (i == 13) {
                this.eol = org.apache.commons.lang3.StringUtils.CR;
                z = true;
            } else {
                if (i == 10) {
                    this.eol = z ? Manifest.EOL : "\n";
                    break;
                }
                sb.append((char) i);
            }
            i = pushbackReader.read();
        }
        return sb.toString();
    }

    private boolean requiresContinuation(String str) {
        char[] charArray = str.toCharArray();
        int length = charArray.length - 1;
        while (length > 0 && charArray[length] == '\\') {
            length--;
        }
        return ((charArray.length - length) - 1) % 2 == 1;
    }

    private String unescape(String str) {
        int length = str.length() + 1;
        char[] cArr = new char[length];
        int i = 0;
        str.getChars(0, str.length(), cArr, 0);
        cArr[str.length()] = '\n';
        StringBuilder sb = new StringBuilder(str.length());
        while (i < length) {
            char c = cArr[i];
            if (c == '\n') {
                break;
            }
            if (c == '\\') {
                i++;
                char c2 = cArr[i];
                if (c2 == 'n') {
                    sb.append('\n');
                } else if (c2 == 'r') {
                    sb.append(CharUtils.CR);
                } else if (c2 == 'f') {
                    sb.append('\f');
                } else if (c2 == 't') {
                    sb.append('\t');
                } else if (c2 == 'u') {
                    char cUnescapeUnicode = unescapeUnicode(cArr, i + 1);
                    i += 4;
                    sb.append(cUnescapeUnicode);
                } else {
                    sb.append(c2);
                }
            } else {
                sb.append(c);
            }
            i++;
        }
        return sb.toString();
    }

    private char unescapeUnicode(char[] cArr, int i) {
        return (char) Integer.parseInt(new String(cArr, i, 4), 16);
    }

    private String escapeValue(String str) {
        return escape(str, false);
    }

    private String escapeName(String str) {
        return escape(str, true);
    }

    private String escape(String str, boolean z) {
        if (str == null) {
            return null;
        }
        int length = str.length();
        char[] cArr = new char[length];
        str.getChars(0, str.length(), cArr, 0);
        StringBuilder sb = new StringBuilder(str.length());
        boolean z2 = true;
        for (int i = 0; i < length; i++) {
            char c = cArr[i];
            if (c != ' ') {
                z2 = false;
            } else if (z || z2) {
                sb.append("\\");
            }
            int iIndexOf = "\t\f\r\n\\:=#!".indexOf(c);
            if (iIndexOf != -1) {
                sb.append("\\").append((CharSequence) "tfrn\\:=#!", iIndexOf, iIndexOf + 1);
            } else if (c < ' ' || c > '~') {
                sb.append(escapeUnicode(c));
            } else {
                sb.append(c);
            }
        }
        return sb.toString();
    }

    private String escapeUnicode(char c) {
        return "\\" + ((Object) UnicodeUtil.EscapeUnicode(c));
    }

    private void removeCommentsEndingAt(int i) {
        int i2 = i - 1;
        int i3 = i2;
        while (i3 > 0 && (this.logicalLines.get(i3) instanceof Blank)) {
            i3--;
        }
        if (!(this.logicalLines.get(i3) instanceof Comment)) {
            return;
        }
        while (i3 >= 0 && (this.logicalLines.get(i3) instanceof Comment)) {
            i3--;
        }
        while (true) {
            i3++;
            if (i3 > i2) {
                return;
            } else {
                this.logicalLines.set(i3, null);
            }
        }
    }

    private static abstract class LogicalLine implements Serializable {
        private static final long serialVersionUID = 1;
        private String text;

        public LogicalLine(String str) {
            this.text = str;
        }

        public void setText(String str) {
            this.text = str;
        }

        public String toString() {
            return this.text;
        }
    }

    private static class Blank extends LogicalLine {
        private static final long serialVersionUID = 1;

        public Blank() {
            super("");
        }
    }

    private class Comment extends LogicalLine {
        private static final long serialVersionUID = 1;

        public Comment(String str) {
            super(str);
        }
    }

    private static class Pair extends LogicalLine implements Cloneable {
        private static final long serialVersionUID = 1;
        private boolean added;
        private String name;
        private String value;

        public Pair(String str) {
            super(str);
            parsePair(str);
        }

        public Pair(String str, String str2) {
            this(str + "=" + str2);
        }

        public String getName() {
            return this.name;
        }

        public String getValue() {
            return this.value;
        }

        public void setValue(String str) {
            this.value = str;
            setText(this.name + "=" + str);
        }

        public boolean isNew() {
            return this.added;
        }

        public void setNew(boolean z) {
            this.added = z;
        }

        public Object clone() {
            try {
                return super.clone();
            } catch (CloneNotSupportedException e) {
                e.printStackTrace();
                return null;
            }
        }

        private void parsePair(String str) {
            int iFindFirstSeparator = findFirstSeparator(str);
            if (iFindFirstSeparator == -1) {
                this.name = str;
                setValue(null);
            } else {
                this.name = str.substring(0, iFindFirstSeparator);
                setValue(str.substring(iFindFirstSeparator + 1));
            }
            this.name = stripStart(this.name, " \t\f");
        }

        private String stripStart(String str, String str2) {
            if (str == null) {
                return null;
            }
            int i = 0;
            while (i < str.length() && str2.indexOf(str.charAt(i)) != -1) {
                i++;
            }
            return i == str.length() ? "" : str.substring(i);
        }

        private int findFirstSeparator(String str) {
            return indexOfAny(str.replaceAll("\\\\\\\\", "__").replaceAll("\\\\=", "__").replaceAll("\\\\:", "__").replaceAll("\\\\ ", "__").replaceAll("\\\\t", "__"), " :=\t");
        }

        private int indexOfAny(String str, String str2) {
            if (str == null || str2 == null) {
                return -1;
            }
            int length = str.length() + 1;
            for (int i = 0; i < str2.length(); i++) {
                int iIndexOf = str.indexOf(str2.charAt(i));
                if (iIndexOf != -1 && iIndexOf < length) {
                    length = iIndexOf;
                }
            }
            if (length == str.length() + 1) {
                return -1;
            }
            return length;
        }
    }
}
