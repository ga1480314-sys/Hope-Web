package org.apache.tools.ant.taskdefs;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.Reader;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.Enumeration;
import java.util.NoSuchElementException;
import java.util.Vector;
import org.apache.commons.lang3.CharUtils;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.filters.ChainableReader;
import org.apache.tools.ant.filters.FixCrLfFilter;
import org.apache.tools.ant.taskdefs.condition.Os;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.types.FilterChain;
import org.apache.tools.ant.types.FilterSetCollection;
import org.apache.tools.ant.util.FileUtils;

/* JADX INFO: loaded from: classes2.dex */
public class FixCRLF extends MatchingTask implements ChainableReader {
    public static final String ERROR_FILE_AND_SRCDIR = "<fixcrlf> error: srcdir and file are mutually exclusive";
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private static final String FIXCRLF_ERROR = "<fixcrlf> error: ";
    private File file;
    private File srcDir;
    private boolean preserveLastModified = false;
    private File destDir = null;
    private FixCrLfFilter filter = new FixCrLfFilter();
    private Vector<FilterChain> fcv = null;
    private String encoding = null;
    private String outputEncoding = null;

    @Override // org.apache.tools.ant.filters.ChainableReader
    public final Reader chain(Reader reader) {
        return this.filter.chain(reader);
    }

    public void setSrcdir(File file) {
        this.srcDir = file;
    }

    public void setDestdir(File file) {
        this.destDir = file;
    }

    public void setJavafiles(boolean z) {
        this.filter.setJavafiles(z);
    }

    public void setFile(File file) {
        this.file = file;
    }

    public void setEol(CrLf crLf) {
        this.filter.setEol(FixCrLfFilter.CrLf.newInstance(crLf.getValue()));
    }

    @Deprecated
    public void setCr(AddAsisRemove addAsisRemove) {
        log("DEPRECATED: The cr attribute has been deprecated,", 1);
        log("Please use the eol attribute instead", 1);
        String value = addAsisRemove.getValue();
        CrLf crLf = new CrLf();
        if ("remove".equals(value)) {
            crLf.setValue("lf");
        } else if ("asis".equals(value)) {
            crLf.setValue("asis");
        } else {
            crLf.setValue("crlf");
        }
        setEol(crLf);
    }

    public void setTab(AddAsisRemove addAsisRemove) {
        this.filter.setTab(FixCrLfFilter.AddAsisRemove.newInstance(addAsisRemove.getValue()));
    }

    public void setTablength(int i) throws BuildException {
        try {
            this.filter.setTablength(i);
        } catch (IOException e) {
            throw new BuildException(e.getMessage(), e);
        }
    }

    public void setEof(AddAsisRemove addAsisRemove) {
        this.filter.setEof(FixCrLfFilter.AddAsisRemove.newInstance(addAsisRemove.getValue()));
    }

    public void setEncoding(String str) {
        this.encoding = str;
    }

    public void setOutputEncoding(String str) {
        this.outputEncoding = str;
    }

    public void setFixlast(boolean z) {
        this.filter.setFixlast(z);
    }

    public void setPreserveLastModified(boolean z) {
        this.preserveLastModified = z;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws Throwable {
        validate();
        String str = this.encoding;
        if (str == null) {
            str = "default";
        }
        StringBuilder sbAppend = new StringBuilder("options: eol=").append(this.filter.getEol().getValue()).append(" tab=").append(this.filter.getTab().getValue()).append(" eof=").append(this.filter.getEof().getValue()).append(" tablength=").append(this.filter.getTablength()).append(" encoding=").append(str).append(" outputencoding=");
        String str2 = this.outputEncoding;
        if (str2 != null) {
            str = str2;
        }
        log(sbAppend.append(str).toString(), 3);
        for (String str3 : super.getDirectoryScanner(this.srcDir).getIncludedFiles()) {
            processFile(str3);
        }
    }

    private void validate() throws BuildException {
        if (this.file != null) {
            if (this.srcDir != null) {
                throw new BuildException(ERROR_FILE_AND_SRCDIR);
            }
            this.fileset.setFile(this.file);
            this.srcDir = this.file.getParentFile();
        }
        File file = this.srcDir;
        if (file == null) {
            throw new BuildException("<fixcrlf> error: srcdir attribute must be set!");
        }
        if (!file.exists()) {
            throw new BuildException("<fixcrlf> error: srcdir does not exist: '%s'", this.srcDir);
        }
        if (!this.srcDir.isDirectory()) {
            throw new BuildException("<fixcrlf> error: srcdir is not a directory: '%s'", this.srcDir);
        }
        File file2 = this.destDir;
        if (file2 != null) {
            if (!file2.exists()) {
                throw new BuildException("<fixcrlf> error: destdir does not exist: '%s'", this.destDir);
            }
            if (!this.destDir.isDirectory()) {
                throw new BuildException("<fixcrlf> error: destdir is not a directory: '%s'", this.destDir);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v2, types: [org.apache.tools.ant.util.FileUtils] */
    /* JADX WARN: Type inference failed for: r3v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v3, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    private void processFile(String str) throws Throwable {
        File file;
        FileUtils fileUtils;
        boolean z;
        ?? r3 = "destFile ";
        File file2 = new File(this.srcDir, str);
        long jLastModified = file2.lastModified();
        File file3 = this.destDir;
        if (file3 == null) {
            file3 = this.srcDir;
        }
        File file4 = file3;
        if (this.fcv == null) {
            FilterChain filterChain = new FilterChain();
            filterChain.add(this.filter);
            Vector<FilterChain> vector = new Vector<>(1);
            this.fcv = vector;
            vector.add(filterChain);
        }
        FileUtils fileUtils2 = FILE_UTILS;
        File fileCreateTempFile = fileUtils2.createTempFile(getProject(), "fixcrlf", "", null, true, true);
        try {
            try {
                Vector<FilterChain> vector2 = this.fcv;
                String str2 = this.encoding;
                String str3 = this.outputEncoding;
                try {
                    fileUtils2.copyFile(file2, fileCreateTempFile, (FilterSetCollection) null, vector2, true, false, str2, str3 == null ? str2 : str3, getProject());
                    File file5 = new File(file4, str);
                    if (file5.exists()) {
                        log("destFile " + file5 + " exists", 4);
                        file = fileCreateTempFile;
                        fileUtils = fileUtils2;
                        try {
                            z = !fileUtils.contentEquals(file5, file);
                            log(file5 + (z ? " is being written" : " is not written, as the contents are identical"), 4);
                        } catch (IOException e) {
                            e = e;
                            throw new BuildException("error running fixcrlf on file " + file2, e);
                        }
                    } else {
                        file = fileCreateTempFile;
                        fileUtils = fileUtils2;
                        z = true;
                    }
                    if (z) {
                        fileUtils.rename(file, file5, true);
                        if (this.preserveLastModified) {
                            log("preserved lastModified for " + file5, 4);
                            fileUtils.setFileLastModified(file5, jLastModified);
                        }
                    }
                    if (file == null || !file.exists()) {
                        return;
                    }
                    fileUtils.tryHardToDelete(file);
                } catch (IOException e2) {
                    e = e2;
                } catch (Throwable th) {
                    th = th;
                    r3 = fileCreateTempFile;
                    if (r3 != 0 && r3.exists()) {
                        FILE_UTILS.tryHardToDelete(r3);
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (IOException e3) {
            e = e3;
        } catch (Throwable th3) {
            th = th3;
            r3 = fileCreateTempFile;
        }
    }

    @Deprecated
    protected class OneLiner implements Enumeration<Object> {
        private static final char CTRLZ = 26;
        private static final int INBUFLEN = 8192;
        private static final int LINEBUFLEN = 200;
        private static final int LOOKING = 1;
        private static final int NOTJAVA = 0;
        private static final int UNDEF = -1;
        private BufferedReader reader;
        private File srcFile;
        private int state;
        private StringBuffer eolStr = new StringBuffer(200);
        private StringBuffer eofStr = new StringBuffer();
        private StringBuffer line = new StringBuffer();
        private boolean reachedEof = false;

        public OneLiner(File file) throws BuildException {
            this.state = FixCRLF.this.filter.getJavafiles() ? 1 : 0;
            this.srcFile = file;
            try {
                this.reader = new BufferedReader(FixCRLF.this.encoding == null ? new FileReader(file) : new InputStreamReader(Files.newInputStream(file.toPath(), new OpenOption[0]), FixCRLF.this.encoding), 8192);
                nextLine();
            } catch (IOException e) {
                throw new BuildException(file + ": " + e.getMessage(), e, FixCRLF.this.getLocation());
            }
        }

        /* JADX WARN: Code duplicated, block: B:32:0x0085 A[Catch: IOException -> 0x00c3, TryCatch #0 {IOException -> 0x00c3, blocks: (B:3:0x000e, B:8:0x001f, B:11:0x002f, B:13:0x0037, B:15:0x003a, B:32:0x0085, B:33:0x008b, B:35:0x008e, B:38:0x0099, B:40:0x00a2, B:42:0x00b5, B:43:0x00bd, B:19:0x0042, B:23:0x0059, B:24:0x005f, B:26:0x0068, B:27:0x0071, B:28:0x0077, B:29:0x007d), top: B:48:0x000e }] */
        /* JADX WARN: Code duplicated, block: B:35:0x008e A[Catch: IOException -> 0x00c3, TryCatch #0 {IOException -> 0x00c3, blocks: (B:3:0x000e, B:8:0x001f, B:11:0x002f, B:13:0x0037, B:15:0x003a, B:32:0x0085, B:33:0x008b, B:35:0x008e, B:38:0x0099, B:40:0x00a2, B:42:0x00b5, B:43:0x00bd, B:19:0x0042, B:23:0x0059, B:24:0x005f, B:26:0x0068, B:27:0x0071, B:28:0x0077, B:29:0x007d), top: B:48:0x000e }] */
        /* JADX WARN: Code duplicated, block: B:40:0x00a2 A[Catch: IOException -> 0x00c3, TryCatch #0 {IOException -> 0x00c3, blocks: (B:3:0x000e, B:8:0x001f, B:11:0x002f, B:13:0x0037, B:15:0x003a, B:32:0x0085, B:33:0x008b, B:35:0x008e, B:38:0x0099, B:40:0x00a2, B:42:0x00b5, B:43:0x00bd, B:19:0x0042, B:23:0x0059, B:24:0x005f, B:26:0x0068, B:27:0x0071, B:28:0x0077, B:29:0x007d), top: B:48:0x000e }] */
        /* JADX WARN: Code duplicated, block: B:42:0x00b5 A[Catch: IOException -> 0x00c3, TryCatch #0 {IOException -> 0x00c3, blocks: (B:3:0x000e, B:8:0x001f, B:11:0x002f, B:13:0x0037, B:15:0x003a, B:32:0x0085, B:33:0x008b, B:35:0x008e, B:38:0x0099, B:40:0x00a2, B:42:0x00b5, B:43:0x00bd, B:19:0x0042, B:23:0x0059, B:24:0x005f, B:26:0x0068, B:27:0x0071, B:28:0x0077, B:29:0x007d), top: B:48:0x000e }] */
        /* JADX WARN: Code duplicated, block: B:43:0x00bd A[Catch: IOException -> 0x00c3, TRY_LEAVE, TryCatch #0 {IOException -> 0x00c3, blocks: (B:3:0x000e, B:8:0x001f, B:11:0x002f, B:13:0x0037, B:15:0x003a, B:32:0x0085, B:33:0x008b, B:35:0x008e, B:38:0x0099, B:40:0x00a2, B:42:0x00b5, B:43:0x00bd, B:19:0x0042, B:23:0x0059, B:24:0x005f, B:26:0x0068, B:27:0x0071, B:28:0x0077, B:29:0x007d), top: B:48:0x000e }] */
        /* JADX WARN: Code duplicated, block: B:52:0x0099 A[EDGE_INSN: B:52:0x0099->B:38:0x0099 BREAK  A[LOOP:1: B:33:0x008b->B:37:0x0098], SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:54:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:55:? A[RETURN, SYNTHETIC] */
        protected void nextLine() throws BuildException {
            char c;
            int length;
            int i;
            this.eolStr = new StringBuffer();
            this.line = new StringBuffer();
            try {
                int i2 = this.reader.read();
                while (i2 != -1 && i2 != 13 && i2 != 10) {
                    this.line.append((char) i2);
                    i2 = this.reader.read();
                }
                if (i2 == -1 && this.line.length() == 0) {
                    this.reachedEof = true;
                    return;
                }
                char c2 = (char) i2;
                if (c2 != '\n') {
                    if (c2 != '\r') {
                        c = 0;
                    } else {
                        this.eolStr.append(CharUtils.CR);
                        c = 2;
                        this.reader.mark(2);
                        int i3 = this.reader.read();
                        if (i3 != -1) {
                            if (i3 != 10) {
                                if (i3 == 13 && ((char) this.reader.read()) == '\n') {
                                    this.eolStr.append(Manifest.EOL);
                                    c = 3;
                                } else {
                                    this.reader.reset();
                                }
                            } else {
                                this.eolStr.append('\n');
                            }
                        }
                    }
                    if (c == 0) {
                        length = this.line.length();
                        do {
                            length--;
                            if (length >= 0) {
                                break;
                            }
                        } while (this.line.charAt(length) == 26);
                        if (length < this.line.length() - 1) {
                            i = length + 1;
                            this.eofStr.append(this.line.toString().substring(i));
                            if (length < 0) {
                                this.line.setLength(0);
                                this.reachedEof = true;
                            } else {
                                this.line.setLength(i);
                            }
                        }
                    }
                }
                this.eolStr.append('\n');
                c = 1;
                if (c == 0) {
                    length = this.line.length();
                    do {
                        length--;
                        if (length >= 0) {
                            break;
                            break;
                        }
                    } while (this.line.charAt(length) == 26);
                    if (length < this.line.length() - 1) {
                        i = length + 1;
                        this.eofStr.append(this.line.toString().substring(i));
                        if (length < 0) {
                            this.line.setLength(0);
                            this.reachedEof = true;
                        } else {
                            this.line.setLength(i);
                        }
                    }
                }
            } catch (IOException e) {
                throw new BuildException(this.srcFile + ": " + e.getMessage(), e, FixCRLF.this.getLocation());
            }
        }

        public String getEofStr() {
            return this.eofStr.substring(0);
        }

        public int getState() {
            return this.state;
        }

        public void setState(int i) {
            this.state = i;
        }

        @Override // java.util.Enumeration
        public boolean hasMoreElements() {
            return !this.reachedEof;
        }

        @Override // java.util.Enumeration
        public Object nextElement() throws NoSuchElementException {
            if (!hasMoreElements()) {
                throw new NoSuchElementException("OneLiner");
            }
            BufferLine bufferLine = new BufferLine(this.line.toString(), this.eolStr.substring(0));
            nextLine();
            return bufferLine;
        }

        public void close() throws IOException {
            BufferedReader bufferedReader = this.reader;
            if (bufferedReader != null) {
                bufferedReader.close();
            }
        }

        class BufferLine {
            private String eolStr;
            private String line;
            private int lookahead = -1;
            private int next = 0;
            private int column = 0;

            public BufferLine(String str, String str2) throws BuildException {
                this.line = str;
                this.eolStr = str2;
            }

            public int getNext() {
                return this.next;
            }

            public void setNext(int i) {
                this.next = i;
            }

            public int getLookahead() {
                return this.lookahead;
            }

            public void setLookahead(int i) {
                this.lookahead = i;
            }

            public char getChar(int i) {
                return this.line.charAt(i);
            }

            public char getNextChar() {
                return getChar(this.next);
            }

            public char getNextCharInc() {
                int i = this.next;
                this.next = i + 1;
                return getChar(i);
            }

            public int getColumn() {
                return this.column;
            }

            public void setColumn(int i) {
                this.column = i;
            }

            public int incColumn() {
                int i = this.column;
                this.column = i + 1;
                return i;
            }

            public int length() {
                return this.line.length();
            }

            public int getEolLength() {
                return this.eolStr.length();
            }

            public String getLineString() {
                return this.line;
            }

            public String getEol() {
                return this.eolStr;
            }

            public String substring(int i) {
                return this.line.substring(i);
            }

            public String substring(int i, int i2) {
                return this.line.substring(i, i2);
            }

            public void setState(int i) {
                OneLiner.this.setState(i);
            }

            public int getState() {
                return OneLiner.this.getState();
            }
        }
    }

    public static class AddAsisRemove extends EnumeratedAttribute {
        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"add", "asis", "remove"};
        }
    }

    public static class CrLf extends EnumeratedAttribute {
        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"asis", "cr", "lf", "crlf", Os.FAMILY_MAC, Os.FAMILY_UNIX, Os.FAMILY_DOS};
        }
    }
}
