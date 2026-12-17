package org.apache.tools.ant.taskdefs;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Reader;
import java.io.Writer;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Properties;
import java.util.function.Consumer;
import java.util.function.Predicate;
import java.util.function.ToIntFunction;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DirectoryScanner;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.resources.FileResource;
import org.apache.tools.ant.types.resources.Union;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.StreamUtils;

/* JADX INFO: loaded from: classes2.dex */
public class Replace extends MatchingTask {
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private int fileCount;
    private int replaceCount;
    private Union resources;
    private File sourceFile = null;
    private NestedString token = null;
    private NestedString value = new NestedString();
    private Resource propertyResource = null;
    private Resource replaceFilterResource = null;
    private Properties properties = null;
    private List<Replacefilter> replacefilters = new ArrayList();
    private File dir = null;
    private boolean summary = false;
    private String encoding = null;
    private boolean preserveLastModified = false;
    private boolean failOnNoReplacements = false;

    static /* synthetic */ int access$304(Replace replace) {
        int i = replace.replaceCount + 1;
        replace.replaceCount = i;
        return i;
    }

    public class NestedString {
        private boolean expandProperties = false;
        private StringBuffer buf = new StringBuffer();

        public NestedString() {
        }

        public void setExpandProperties(boolean z) {
            this.expandProperties = z;
        }

        public void addText(String str) {
            this.buf.append(str);
        }

        public String getText() {
            String string = this.buf.toString();
            return this.expandProperties ? Replace.this.getProject().replaceProperties(string) : string;
        }
    }

    public class Replacefilter {
        private StringBuffer inputBuffer;
        private StringBuffer outputBuffer = new StringBuffer();
        private String property;
        private String replaceValue;
        private NestedString token;
        private NestedString value;

        public Replacefilter() {
        }

        public void validate() throws BuildException {
            NestedString nestedString = this.token;
            if (nestedString == null) {
                throw new BuildException("token is a mandatory for replacefilter.");
            }
            if (nestedString.getText().isEmpty()) {
                throw new BuildException("The token must not be an empty string.");
            }
            if (this.value != null && this.property != null) {
                throw new BuildException("Either value or property can be specified, but a replacefilter element cannot have both.");
            }
            if (this.property != null) {
                if (Replace.this.propertyResource != null) {
                    if (Replace.this.properties == null || Replace.this.properties.getProperty(this.property) == null) {
                        throw new BuildException("property \"%s\" was not found in %s", this.property, Replace.this.propertyResource.getName());
                    }
                } else {
                    throw new BuildException("The replacefilter's property attribute can only be used with the replacetask's propertyFile/Resource attribute.");
                }
            }
            this.replaceValue = getReplaceValue();
        }

        public String getReplaceValue() {
            if (this.property != null) {
                return Replace.this.properties.getProperty(this.property);
            }
            NestedString nestedString = this.value;
            if (nestedString != null) {
                return nestedString.getText();
            }
            return Replace.this.value != null ? Replace.this.value.getText() : "";
        }

        public void setToken(String str) {
            createReplaceToken().addText(str);
        }

        public String getToken() {
            return this.token.getText();
        }

        public void setValue(String str) {
            createReplaceValue().addText(str);
        }

        public String getValue() {
            return this.value.getText();
        }

        public void setProperty(String str) {
            this.property = str;
        }

        public String getProperty() {
            return this.property;
        }

        public NestedString createReplaceToken() {
            if (this.token == null) {
                this.token = Replace.this.new NestedString();
            }
            return this.token;
        }

        public NestedString createReplaceValue() {
            if (this.value == null) {
                this.value = Replace.this.new NestedString();
            }
            return this.value;
        }

        StringBuffer getOutputBuffer() {
            return this.outputBuffer;
        }

        void setInputBuffer(StringBuffer stringBuffer) {
            this.inputBuffer = stringBuffer;
        }

        boolean process() {
            String token = getToken();
            if (this.inputBuffer.length() <= token.length()) {
                return false;
            }
            int iMax = Math.max(this.inputBuffer.length() - token.length(), replace());
            this.outputBuffer.append(this.inputBuffer.substring(0, iMax));
            this.inputBuffer.delete(0, iMax);
            return true;
        }

        void flush() {
            replace();
            this.outputBuffer.append(this.inputBuffer);
            StringBuffer stringBuffer = this.inputBuffer;
            stringBuffer.delete(0, stringBuffer.length());
        }

        private int replace() {
            String token = getToken();
            int iIndexOf = this.inputBuffer.indexOf(token);
            int length = token.length();
            int length2 = this.replaceValue.length();
            int i = -1;
            while (iIndexOf >= 0) {
                this.inputBuffer.replace(iIndexOf, iIndexOf + length, this.replaceValue);
                i = iIndexOf + length2;
                iIndexOf = this.inputBuffer.indexOf(token, i);
                Replace.access$304(Replace.this);
            }
            return i;
        }
    }

    private class FileInput implements AutoCloseable {
        private static final int BUFF_SIZE = 4096;
        private final InputStream is;
        private Reader reader;
        private StringBuffer outputBuffer = new StringBuffer();
        private char[] buffer = new char[4096];

        FileInput(File file) throws IOException {
            InputStreamReader inputStreamReader;
            InputStream inputStreamNewInputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
            this.is = inputStreamNewInputStream;
            try {
                if (Replace.this.encoding != null) {
                    inputStreamReader = new InputStreamReader(inputStreamNewInputStream, Replace.this.encoding);
                } else {
                    inputStreamReader = new InputStreamReader(inputStreamNewInputStream);
                }
                this.reader = new BufferedReader(inputStreamReader);
            } catch (Throwable th) {
                if (this.reader == null) {
                    this.is.close();
                }
                throw th;
            }
        }

        StringBuffer getOutputBuffer() {
            return this.outputBuffer;
        }

        boolean readChunk() throws IOException {
            int i = this.reader.read(this.buffer);
            if (i < 0) {
                return false;
            }
            this.outputBuffer.append(new String(this.buffer, 0, i));
            return true;
        }

        @Override // java.lang.AutoCloseable
        public void close() throws IOException {
            this.is.close();
        }
    }

    private class FileOutput implements AutoCloseable {
        private StringBuffer inputBuffer;
        private final OutputStream os;
        private Writer writer;

        FileOutput(File file) throws IOException {
            OutputStreamWriter outputStreamWriter;
            OutputStream outputStreamNewOutputStream = Files.newOutputStream(file.toPath(), new OpenOption[0]);
            this.os = outputStreamNewOutputStream;
            try {
                if (Replace.this.encoding != null) {
                    outputStreamWriter = new OutputStreamWriter(outputStreamNewOutputStream, Replace.this.encoding);
                } else {
                    outputStreamWriter = new OutputStreamWriter(outputStreamNewOutputStream);
                }
                this.writer = new BufferedWriter(outputStreamWriter);
            } catch (Throwable th) {
                if (this.writer == null) {
                    this.os.close();
                }
                throw th;
            }
        }

        void setInputBuffer(StringBuffer stringBuffer) {
            this.inputBuffer = stringBuffer;
        }

        boolean process() throws IOException {
            this.writer.write(this.inputBuffer.toString());
            StringBuffer stringBuffer = this.inputBuffer;
            stringBuffer.delete(0, stringBuffer.length());
            return false;
        }

        void flush() throws IOException {
            process();
            this.writer.flush();
        }

        @Override // java.lang.AutoCloseable
        public void close() throws IOException {
            this.os.close();
        }
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        ArrayList arrayList = new ArrayList(this.replacefilters);
        Properties properties = this.properties;
        Properties properties2 = properties == null ? null : (Properties) properties.clone();
        if (this.token != null) {
            StringBuilder sb = new StringBuilder(this.value.getText());
            stringReplace(sb, Manifest.EOL, "\n");
            stringReplace(sb, "\n", System.lineSeparator());
            StringBuilder sb2 = new StringBuilder(this.token.getText());
            stringReplace(sb2, Manifest.EOL, "\n");
            stringReplace(sb2, "\n", System.lineSeparator());
            Replacefilter replacefilterCreatePrimaryfilter = createPrimaryfilter();
            replacefilterCreatePrimaryfilter.setToken(sb2.toString());
            replacefilterCreatePrimaryfilter.setValue(sb.toString());
        }
        try {
            Resource resource = this.replaceFilterResource;
            if (resource != null) {
                final Properties properties3 = getProperties(resource);
                StreamUtils.iteratorAsStream(getOrderedIterator(properties3)).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda5
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        this.f$0.m2082lambda$execute$0$orgapachetoolsanttaskdefsReplace(properties3, (String) obj);
                    }
                });
            }
            validateAttributes();
            Resource resource2 = this.propertyResource;
            if (resource2 != null) {
                this.properties = getProperties(resource2);
            }
            validateReplacefilters();
            this.fileCount = 0;
            this.replaceCount = 0;
            File file = this.sourceFile;
            if (file != null) {
                processFile(file);
            }
            File file2 = this.dir;
            if (file2 != null) {
                for (String str : super.getDirectoryScanner(file2).getIncludedFiles()) {
                    processFile(new File(this.dir, str));
                }
            }
            Union union = this.resources;
            if (union != null) {
                Iterator<Resource> it = union.iterator();
                while (it.hasNext()) {
                    processFile(((FileProvider) it.next().as(FileProvider.class)).getFile());
                }
            }
            if (this.summary) {
                log("Replaced " + this.replaceCount + " occurrences in " + this.fileCount + " files.", 2);
            }
            if (this.failOnNoReplacements && this.replaceCount == 0) {
                throw new BuildException("didn't replace anything");
            }
            this.replacefilters = arrayList;
            this.properties = properties2;
        } catch (Throwable th) {
            this.replacefilters = arrayList;
            this.properties = properties2;
            throw th;
        }
    }

    /* JADX INFO: renamed from: lambda$execute$0$org-apache-tools-ant-taskdefs-Replace, reason: not valid java name */
    /* synthetic */ void m2082lambda$execute$0$orgapachetoolsanttaskdefsReplace(Properties properties, String str) {
        Replacefilter replacefilterCreateReplacefilter = createReplacefilter();
        replacefilterCreateReplacefilter.setToken(str);
        replacefilterCreateReplacefilter.setValue(properties.getProperty(str));
    }

    public void validateAttributes() throws BuildException {
        if (this.sourceFile == null && this.dir == null && this.resources == null) {
            throw new BuildException("Either the file or the dir attribute or nested resources must be specified", getLocation());
        }
        Resource resource = this.propertyResource;
        if (resource != null && !resource.isExists()) {
            throw new BuildException("Property file " + this.propertyResource.getName() + DirectoryScanner.DOES_NOT_EXIST_POSTFIX, getLocation());
        }
        if (this.token == null && this.replacefilters.isEmpty()) {
            throw new BuildException("Either token or a nested replacefilter must be specified", getLocation());
        }
        NestedString nestedString = this.token;
        if (nestedString != null && nestedString.getText().isEmpty()) {
            throw new BuildException("The token attribute must not be an empty string.", getLocation());
        }
    }

    public void validateReplacefilters() throws BuildException {
        this.replacefilters.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda4
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ((Replace.Replacefilter) obj).validate();
            }
        });
    }

    public Properties getProperties(File file) throws BuildException {
        return getProperties(new FileResource(getProject(), file));
    }

    public Properties getProperties(Resource resource) throws BuildException {
        Properties properties = new Properties();
        try {
            InputStream inputStream = resource.getInputStream();
            try {
                properties.load(inputStream);
                if (inputStream != null) {
                    inputStream.close();
                }
                return properties;
            } catch (Throwable th) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (IOException unused) {
            throw new BuildException("Property resource (%s) cannot be loaded.", resource.getName());
        }
    }

    private void processFile(File file) throws BuildException {
        if (!file.exists()) {
            throw new BuildException("Replace: source file " + file.getPath() + " doesn't exist", getLocation());
        }
        int i = this.replaceCount;
        logFilterChain(file.getPath());
        try {
            File fileCreateTempFile = FILE_UTILS.createTempFile(getProject(), "rep", ".tmp", file.getParentFile(), false, true);
            try {
                FileInput fileInput = new FileInput(file);
                try {
                    FileOutput fileOutput = new FileOutput(fileCreateTempFile);
                    try {
                        fileOutput.setInputBuffer(buildFilterChain(fileInput.getOutputBuffer()));
                        while (fileInput.readChunk()) {
                            if (processFilterChain()) {
                                fileOutput.process();
                            }
                        }
                        flushFilterChain();
                        fileOutput.flush();
                        fileOutput.close();
                        fileInput.close();
                        if (this.replaceCount != i) {
                            this.fileCount++;
                            long jLastModified = file.lastModified();
                            FileUtils fileUtils = FILE_UTILS;
                            fileUtils.rename(fileCreateTempFile, file, true);
                            if (this.preserveLastModified) {
                                fileUtils.setFileLastModified(file, jLastModified);
                            }
                        }
                        if (!fileCreateTempFile.isFile() || fileCreateTempFile.delete()) {
                            return;
                        }
                        fileCreateTempFile.deleteOnExit();
                    } catch (Throwable th) {
                        try {
                            fileOutput.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                } catch (Throwable th3) {
                    try {
                        fileInput.close();
                    } catch (Throwable th4) {
                        th3.addSuppressed(th4);
                    }
                    throw th3;
                }
            } catch (Throwable th5) {
                if (fileCreateTempFile.isFile() && !fileCreateTempFile.delete()) {
                    fileCreateTempFile.deleteOnExit();
                }
                throw th5;
            }
        } catch (IOException e) {
            throw new BuildException("IOException in " + file + " - " + e.getClass().getName() + ":" + e.getMessage(), e, getLocation());
        }
    }

    private void flushFilterChain() {
        this.replacefilters.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda0
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ((Replace.Replacefilter) obj).flush();
            }
        });
    }

    private boolean processFilterChain() {
        return this.replacefilters.stream().allMatch(new Predicate() { // from class: org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((Replace.Replacefilter) obj).process();
            }
        });
    }

    private StringBuffer buildFilterChain(StringBuffer stringBuffer) {
        for (Replacefilter replacefilter : this.replacefilters) {
            replacefilter.setInputBuffer(stringBuffer);
            stringBuffer = replacefilter.getOutputBuffer();
        }
        return stringBuffer;
    }

    private void logFilterChain(final String str) {
        this.replacefilters.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda3
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.m2083lambda$logFilterChain$1$orgapachetoolsanttaskdefsReplace(str, (Replace.Replacefilter) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$logFilterChain$1$org-apache-tools-ant-taskdefs-Replace, reason: not valid java name */
    /* synthetic */ void m2083lambda$logFilterChain$1$orgapachetoolsanttaskdefsReplace(String str, Replacefilter replacefilter) {
        log("Replacing in " + str + ": " + replacefilter.getToken() + " --> " + replacefilter.getReplaceValue(), 3);
    }

    public void setFile(File file) {
        this.sourceFile = file;
    }

    public void setSummary(boolean z) {
        this.summary = z;
    }

    public void setReplaceFilterFile(File file) {
        setReplaceFilterResource(new FileResource(getProject(), file));
    }

    public void setReplaceFilterResource(Resource resource) {
        this.replaceFilterResource = resource;
    }

    public void setDir(File file) {
        this.dir = file;
    }

    public void setToken(String str) {
        createReplaceToken().addText(str);
    }

    public void setValue(String str) {
        createReplaceValue().addText(str);
    }

    public void setEncoding(String str) {
        this.encoding = str;
    }

    public NestedString createReplaceToken() {
        if (this.token == null) {
            this.token = new NestedString();
        }
        return this.token;
    }

    public NestedString createReplaceValue() {
        return this.value;
    }

    public void setPropertyFile(File file) {
        setPropertyResource(new FileResource(file));
    }

    public void setPropertyResource(Resource resource) {
        this.propertyResource = resource;
    }

    public Replacefilter createReplacefilter() {
        Replacefilter replacefilter = new Replacefilter();
        this.replacefilters.add(replacefilter);
        return replacefilter;
    }

    public void addConfigured(ResourceCollection resourceCollection) {
        if (!resourceCollection.isFilesystemOnly()) {
            throw new BuildException("only filesystem resources are supported");
        }
        if (this.resources == null) {
            this.resources = new Union();
        }
        this.resources.add(resourceCollection);
    }

    public void setPreserveLastModified(boolean z) {
        this.preserveLastModified = z;
    }

    public void setFailOnNoReplacements(boolean z) {
        this.failOnNoReplacements = z;
    }

    private Replacefilter createPrimaryfilter() {
        Replacefilter replacefilter = new Replacefilter();
        this.replacefilters.add(0, replacefilter);
        return replacefilter;
    }

    private void stringReplace(StringBuilder sb, String str, String str2) {
        int iIndexOf = sb.indexOf(str);
        int length = str.length();
        int length2 = str2.length();
        while (iIndexOf >= 0) {
            sb.replace(iIndexOf, iIndexOf + length, str2);
            iIndexOf = sb.indexOf(str, iIndexOf + length2);
        }
    }

    private Iterator<String> getOrderedIterator(Properties properties) {
        ArrayList arrayList = new ArrayList(properties.stringPropertyNames());
        arrayList.sort(Comparator.comparingInt(new ToIntFunction() { // from class: org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda1
            @Override // java.util.function.ToIntFunction
            public final int applyAsInt(Object obj) {
                return ((String) obj).length();
            }
        }).reversed());
        return arrayList.iterator();
    }
}
