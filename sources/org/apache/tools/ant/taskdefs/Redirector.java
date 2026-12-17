package org.apache.tools.ant.taskdefs;

import com.umeng.analytics.pro.bh;
import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.PipedOutputStream;
import java.io.PrintStream;
import java.io.Reader;
import java.io.StringReader;
import java.util.Arrays;
import java.util.Vector;
import java.util.stream.Collectors;
import kotlin.text.Typography;
import org.apache.commons.lang3.SystemProperties;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.ProjectComponent;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.filters.util.ChainReaderHelper;
import org.apache.tools.ant.types.FilterChain;
import org.apache.tools.ant.util.ConcatFileInputStream;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.KeepAliveOutputStream;
import org.apache.tools.ant.util.LazyFileOutputStream;
import org.apache.tools.ant.util.LeadPipeInputStream;
import org.apache.tools.ant.util.LineOrientedOutputStreamRedirector;
import org.apache.tools.ant.util.NullOutputStream;
import org.apache.tools.ant.util.OutputStreamFunneler;
import org.apache.tools.ant.util.ReaderInputStream;
import org.apache.tools.ant.util.TeeOutputStream;

/* JADX INFO: loaded from: classes2.dex */
public class Redirector {
    private static final String DEFAULT_ENCODING = System.getProperty(SystemProperties.FILE_ENCODING);
    private static final int STREAMPUMPER_WAIT_INTERVAL = 1000;
    private boolean alwaysLogErr;
    private boolean alwaysLogOut;
    private boolean appendErr;
    private boolean appendOut;
    private boolean appendProperties;
    private PropertyOutputStream baos;
    private boolean createEmptyFilesErr;
    private boolean createEmptyFilesOut;
    private boolean discardErr;
    private boolean discardOut;
    private final Object errMutex;
    private File[] error;
    private PropertyOutputStream errorBaos;
    private String errorEncoding;
    private Vector<FilterChain> errorFilterChains;
    private PrintStream errorPrintStream;
    private String errorProperty;
    private OutputStream errorStream;
    private final Object inMutex;
    private File[] input;
    private String inputEncoding;
    private Vector<FilterChain> inputFilterChains;
    private InputStream inputStream;
    private String inputString;
    private boolean logError;
    private boolean logInputString;
    private final ProjectComponent managingTask;
    private File[] out;
    private final Object outMutex;
    private PrintStream outPrintStream;
    private String outputEncoding;
    private Vector<FilterChain> outputFilterChains;
    private boolean outputIsBinary;
    private String outputProperty;
    private OutputStream outputStream;
    private final ThreadGroup threadGroup;

    private class PropertyOutputStream extends ByteArrayOutputStream {
        private boolean closed = false;
        private final String property;

        PropertyOutputStream(String str) {
            this.property = str;
        }

        @Override // java.io.ByteArrayOutputStream, java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            synchronized (Redirector.this.outMutex) {
                if (!this.closed && (!Redirector.this.appendOut || !Redirector.this.appendProperties)) {
                    Redirector.this.setPropertyFromBAOS(this, this.property);
                    this.closed = true;
                }
            }
        }
    }

    public Redirector(Task task) {
        this((ProjectComponent) task);
    }

    public Redirector(ProjectComponent projectComponent) {
        this.logError = false;
        this.baos = null;
        this.errorBaos = null;
        this.appendOut = false;
        this.appendErr = false;
        this.alwaysLogOut = false;
        this.alwaysLogErr = false;
        this.createEmptyFilesOut = true;
        this.createEmptyFilesErr = true;
        this.outputStream = null;
        this.errorStream = null;
        this.inputStream = null;
        this.outPrintStream = null;
        this.errorPrintStream = null;
        String str = DEFAULT_ENCODING;
        this.outputEncoding = str;
        this.errorEncoding = str;
        this.inputEncoding = str;
        this.appendProperties = true;
        this.threadGroup = new ThreadGroup("redirector");
        this.logInputString = true;
        this.inMutex = new Object();
        this.outMutex = new Object();
        this.errMutex = new Object();
        this.outputIsBinary = false;
        this.discardOut = false;
        this.discardErr = false;
        this.managingTask = projectComponent;
    }

    public void setInput(File file) {
        setInput(file == null ? null : new File[]{file});
    }

    public void setInput(File[] fileArr) {
        synchronized (this.inMutex) {
            try {
                if (fileArr == null) {
                    this.input = null;
                } else {
                    this.input = (File[]) fileArr.clone();
                }
            } catch (Throwable th) {
                throw th;
            }
        }
    }

    public void setInputString(String str) {
        synchronized (this.inMutex) {
            this.inputString = str;
        }
    }

    public void setLogInputString(boolean z) {
        this.logInputString = z;
    }

    void setInputStream(InputStream inputStream) {
        synchronized (this.inMutex) {
            this.inputStream = inputStream;
        }
    }

    public void setOutput(File file) {
        setOutput(file == null ? null : new File[]{file});
    }

    public void setOutput(File[] fileArr) {
        synchronized (this.outMutex) {
            try {
                if (fileArr == null) {
                    this.out = null;
                } else {
                    this.out = (File[]) fileArr.clone();
                }
            } catch (Throwable th) {
                throw th;
            }
        }
    }

    public void setOutputEncoding(String str) {
        if (str == null) {
            throw new IllegalArgumentException("outputEncoding must not be null");
        }
        synchronized (this.outMutex) {
            this.outputEncoding = str;
        }
    }

    public void setErrorEncoding(String str) {
        if (str == null) {
            throw new IllegalArgumentException("errorEncoding must not be null");
        }
        synchronized (this.errMutex) {
            this.errorEncoding = str;
        }
    }

    public void setInputEncoding(String str) {
        if (str == null) {
            throw new IllegalArgumentException("inputEncoding must not be null");
        }
        synchronized (this.inMutex) {
            this.inputEncoding = str;
        }
    }

    public void setLogError(boolean z) {
        synchronized (this.errMutex) {
            this.logError = z;
        }
    }

    public void setAppendProperties(boolean z) {
        synchronized (this.outMutex) {
            this.appendProperties = z;
        }
    }

    public void setError(File file) {
        setError(file == null ? null : new File[]{file});
    }

    public void setError(File[] fileArr) {
        synchronized (this.errMutex) {
            try {
                if (fileArr == null) {
                    this.error = null;
                } else {
                    this.error = (File[]) fileArr.clone();
                }
            } catch (Throwable th) {
                throw th;
            }
        }
    }

    public void setOutputProperty(String str) {
        if (str == null || !str.equals(this.outputProperty)) {
            synchronized (this.outMutex) {
                this.outputProperty = str;
                this.baos = null;
            }
        }
    }

    public void setAppend(boolean z) {
        synchronized (this.outMutex) {
            this.appendOut = z;
        }
        synchronized (this.errMutex) {
            this.appendErr = z;
        }
    }

    public void setDiscardOutput(boolean z) {
        synchronized (this.outMutex) {
            this.discardOut = z;
        }
    }

    public void setDiscardError(boolean z) {
        synchronized (this.errMutex) {
            this.discardErr = z;
        }
    }

    public void setAlwaysLog(boolean z) {
        synchronized (this.outMutex) {
            this.alwaysLogOut = z;
        }
        synchronized (this.errMutex) {
            this.alwaysLogErr = z;
        }
    }

    public void setCreateEmptyFiles(boolean z) {
        synchronized (this.outMutex) {
            this.createEmptyFilesOut = z;
        }
        synchronized (this.outMutex) {
            this.createEmptyFilesErr = z;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x000d A[Catch: all -> 0x0014, TryCatch #0 {, blocks: (B:5:0x0005, B:8:0x0012, B:7:0x000d), top: B:13:0x0005 }] */
    public void setErrorProperty(String str) {
        synchronized (this.errMutex) {
            if (str != null) {
                if (!str.equals(this.errorProperty)) {
                    this.errorProperty = str;
                    this.errorBaos = null;
                }
            } else {
                this.errorProperty = str;
                this.errorBaos = null;
            }
            throw th;
        }
    }

    public void setInputFilterChains(Vector<FilterChain> vector) {
        synchronized (this.inMutex) {
            this.inputFilterChains = vector;
        }
    }

    public void setOutputFilterChains(Vector<FilterChain> vector) {
        synchronized (this.outMutex) {
            this.outputFilterChains = vector;
        }
    }

    public void setErrorFilterChains(Vector<FilterChain> vector) {
        synchronized (this.errMutex) {
            this.errorFilterChains = vector;
        }
    }

    public void setBinaryOutput(boolean z) {
        this.outputIsBinary = z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setPropertyFromBAOS(ByteArrayOutputStream byteArrayOutputStream, String str) {
        this.managingTask.getProject().setNewProperty(str, (String) new BufferedReader(new StringReader(Execute.toString(byteArrayOutputStream))).lines().collect(Collectors.joining(System.lineSeparator())));
    }

    public void createStreams() {
        Vector<FilterChain> vector;
        synchronized (this.outMutex) {
            outStreams();
            if (this.alwaysLogOut || this.outputStream == null) {
                OutputStream logOutputStream = new LogOutputStream(this.managingTask, 2);
                if (this.outputStream != null) {
                    logOutputStream = new TeeOutputStream(logOutputStream, this.outputStream);
                }
                this.outputStream = logOutputStream;
            }
            Vector<FilterChain> vector2 = this.outputFilterChains;
            if ((vector2 != null && vector2.size() > 0) || !this.outputEncoding.equalsIgnoreCase(this.inputEncoding)) {
                try {
                    LeadPipeInputStream leadPipeInputStream = new LeadPipeInputStream();
                    leadPipeInputStream.setManagingComponent(this.managingTask);
                    Reader inputStreamReader = new InputStreamReader(leadPipeInputStream, this.inputEncoding);
                    Vector<FilterChain> vector3 = this.outputFilterChains;
                    if (vector3 != null && vector3.size() > 0) {
                        ChainReaderHelper chainReaderHelper = new ChainReaderHelper();
                        chainReaderHelper.setProject(this.managingTask.getProject());
                        chainReaderHelper.setPrimaryReader(inputStreamReader);
                        chainReaderHelper.setFilterChains(this.outputFilterChains);
                        inputStreamReader = chainReaderHelper.getAssembledReader();
                    }
                    Thread thread = new Thread(this.threadGroup, new StreamPumper(new ReaderInputStream(inputStreamReader, this.outputEncoding), this.outputStream, true), "output pumper");
                    thread.setPriority(10);
                    this.outputStream = new PipedOutputStream(leadPipeInputStream);
                    thread.start();
                } catch (IOException e) {
                    throw new BuildException("error setting up output stream", e);
                }
            }
        }
        synchronized (this.errMutex) {
            errorStreams();
            if (this.alwaysLogErr || this.errorStream == null) {
                OutputStream logOutputStream2 = new LogOutputStream(this.managingTask, 1);
                if (this.errorStream != null) {
                    logOutputStream2 = new TeeOutputStream(logOutputStream2, this.errorStream);
                }
                this.errorStream = logOutputStream2;
            }
            Vector<FilterChain> vector4 = this.errorFilterChains;
            if ((vector4 != null && vector4.size() > 0) || !this.errorEncoding.equalsIgnoreCase(this.inputEncoding)) {
                try {
                    LeadPipeInputStream leadPipeInputStream2 = new LeadPipeInputStream();
                    leadPipeInputStream2.setManagingComponent(this.managingTask);
                    Reader inputStreamReader2 = new InputStreamReader(leadPipeInputStream2, this.inputEncoding);
                    Vector<FilterChain> vector5 = this.errorFilterChains;
                    if (vector5 != null && vector5.size() > 0) {
                        ChainReaderHelper chainReaderHelper2 = new ChainReaderHelper();
                        chainReaderHelper2.setProject(this.managingTask.getProject());
                        chainReaderHelper2.setPrimaryReader(inputStreamReader2);
                        chainReaderHelper2.setFilterChains(this.errorFilterChains);
                        inputStreamReader2 = chainReaderHelper2.getAssembledReader();
                    }
                    Thread thread2 = new Thread(this.threadGroup, new StreamPumper(new ReaderInputStream(inputStreamReader2, this.errorEncoding), this.errorStream, true), "error pumper");
                    thread2.setPriority(10);
                    this.errorStream = new PipedOutputStream(leadPipeInputStream2);
                    thread2.start();
                } catch (IOException e2) {
                    throw new BuildException("error setting up error stream", e2);
                }
            }
        }
        synchronized (this.inMutex) {
            File[] fileArr = this.input;
            if (fileArr != null && fileArr.length > 0) {
                this.managingTask.log("Redirecting input from file".concat(this.input.length == 1 ? "" : bh.aE), 3);
                try {
                    ConcatFileInputStream concatFileInputStream = new ConcatFileInputStream(this.input);
                    this.inputStream = concatFileInputStream;
                    concatFileInputStream.setManagingComponent(this.managingTask);
                } catch (IOException e3) {
                    throw new BuildException(e3);
                }
            } else if (this.inputString != null) {
                StringBuilder sb = new StringBuilder("Using input ");
                if (this.logInputString) {
                    sb.append(Typography.quote).append(this.inputString).append(Typography.quote);
                } else {
                    sb.append("string");
                }
                this.managingTask.log(sb.toString(), 3);
                this.inputStream = new ByteArrayInputStream(this.inputString.getBytes());
            }
            if (this.inputStream != null && (vector = this.inputFilterChains) != null && vector.size() > 0) {
                ChainReaderHelper chainReaderHelper3 = new ChainReaderHelper();
                chainReaderHelper3.setProject(this.managingTask.getProject());
                try {
                    chainReaderHelper3.setPrimaryReader(new InputStreamReader(this.inputStream, this.inputEncoding));
                    chainReaderHelper3.setFilterChains(this.inputFilterChains);
                    this.inputStream = new ReaderInputStream(chainReaderHelper3.getAssembledReader(), this.inputEncoding);
                } catch (IOException e4) {
                    throw new BuildException("error setting up input stream", e4);
                }
            }
        }
    }

    private void outStreams() {
        File[] fileArr = this.out;
        boolean z = fileArr != null && fileArr.length > 0;
        if (this.discardOut) {
            if (z || this.outputProperty != null) {
                throw new BuildException("Cant discard output when output or outputProperty are set");
            }
            this.managingTask.log("Discarding output", 3);
            this.outputStream = NullOutputStream.INSTANCE;
            return;
        }
        if (z) {
            this.outputStream = foldFiles(this.out, "Output " + (this.appendOut ? "appended" : "redirected") + " to ", 3, this.appendOut, this.createEmptyFilesOut);
        }
        if (this.outputProperty != null) {
            if (this.baos == null) {
                this.baos = new PropertyOutputStream(this.outputProperty);
                this.managingTask.log("Output redirected to property: " + this.outputProperty, 3);
            }
            OutputStream keepAliveOutputStream = new KeepAliveOutputStream(this.baos);
            if (this.outputStream != null) {
                keepAliveOutputStream = new TeeOutputStream(this.outputStream, keepAliveOutputStream);
            }
            this.outputStream = keepAliveOutputStream;
            return;
        }
        this.baos = null;
    }

    private void errorStreams() {
        File[] fileArr = this.error;
        boolean z = fileArr != null && fileArr.length > 0;
        if (this.discardErr) {
            if (z || this.errorProperty != null || this.logError) {
                throw new BuildException("Cant discard error output when error, errorProperty or logError are set");
            }
            this.managingTask.log("Discarding error output", 3);
            this.errorStream = NullOutputStream.INSTANCE;
            return;
        }
        if (z) {
            this.errorStream = foldFiles(this.error, "Error " + (this.appendErr ? "appended" : "redirected") + " to ", 3, this.appendErr, this.createEmptyFilesErr);
        } else if (!this.logError && this.outputStream != null && this.errorProperty == null) {
            OutputStreamFunneler outputStreamFunneler = new OutputStreamFunneler(this.outputStream, 0L);
            try {
                this.outputStream = outputStreamFunneler.getFunnelInstance();
                this.errorStream = outputStreamFunneler.getFunnelInstance();
                if (!this.outputIsBinary) {
                    this.outputStream = new LineOrientedOutputStreamRedirector(this.outputStream);
                    this.errorStream = new LineOrientedOutputStreamRedirector(this.errorStream);
                }
            } catch (IOException e) {
                throw new BuildException("error splitting output/error streams", e);
            }
        }
        if (this.errorProperty != null) {
            if (this.errorBaos == null) {
                this.errorBaos = new PropertyOutputStream(this.errorProperty);
                this.managingTask.log("Error redirected to property: " + this.errorProperty, 3);
            }
            OutputStream keepAliveOutputStream = new KeepAliveOutputStream(this.errorBaos);
            File[] fileArr2 = this.error;
            if (fileArr2 != null && fileArr2.length != 0) {
                keepAliveOutputStream = new TeeOutputStream(this.errorStream, keepAliveOutputStream);
            }
            this.errorStream = keepAliveOutputStream;
            return;
        }
        this.errorBaos = null;
    }

    public ExecuteStreamHandler createHandler() throws BuildException {
        createStreams();
        return new PumpStreamHandler(getOutputStream(), getErrorStream(), getInputStream(), this.input == null && this.inputString == null);
    }

    protected void handleOutput(String str) {
        synchronized (this.outMutex) {
            if (this.outPrintStream == null) {
                this.outPrintStream = new PrintStream(this.outputStream);
            }
            this.outPrintStream.print(str);
        }
    }

    protected int handleInput(byte[] bArr, int i, int i2) throws IOException {
        synchronized (this.inMutex) {
            InputStream inputStream = this.inputStream;
            if (inputStream == null) {
                return this.managingTask.getProject().defaultInput(bArr, i, i2);
            }
            return inputStream.read(bArr, i, i2);
        }
    }

    protected void handleFlush(String str) {
        synchronized (this.outMutex) {
            if (this.outPrintStream == null) {
                this.outPrintStream = new PrintStream(this.outputStream);
            }
            this.outPrintStream.print(str);
            this.outPrintStream.flush();
        }
    }

    protected void handleErrorOutput(String str) {
        synchronized (this.errMutex) {
            if (this.errorPrintStream == null) {
                this.errorPrintStream = new PrintStream(this.errorStream);
            }
            this.errorPrintStream.print(str);
        }
    }

    protected void handleErrorFlush(String str) {
        synchronized (this.errMutex) {
            if (this.errorPrintStream == null) {
                this.errorPrintStream = new PrintStream(this.errorStream);
            }
            this.errorPrintStream.print(str);
            this.errorPrintStream.flush();
        }
    }

    public OutputStream getOutputStream() {
        OutputStream outputStream;
        synchronized (this.outMutex) {
            outputStream = this.outputStream;
        }
        return outputStream;
    }

    public OutputStream getErrorStream() {
        OutputStream outputStream;
        synchronized (this.errMutex) {
            outputStream = this.errorStream;
        }
        return outputStream;
    }

    public InputStream getInputStream() {
        InputStream inputStream;
        synchronized (this.inMutex) {
            inputStream = this.inputStream;
        }
        return inputStream;
    }

    public void complete() throws IOException {
        System.out.flush();
        System.err.flush();
        synchronized (this.inMutex) {
            InputStream inputStream = this.inputStream;
            if (inputStream != null) {
                inputStream.close();
            }
        }
        synchronized (this.outMutex) {
            this.outputStream.flush();
            this.outputStream.close();
        }
        synchronized (this.errMutex) {
            this.errorStream.flush();
            this.errorStream.close();
        }
        synchronized (this) {
            while (this.threadGroup.activeCount() > 0) {
                try {
                    this.managingTask.log("waiting for " + this.threadGroup.activeCount() + " Threads:", 4);
                    int iActiveCount = this.threadGroup.activeCount();
                    Thread[] threadArr = new Thread[iActiveCount];
                    this.threadGroup.enumerate(threadArr);
                    for (int i = 0; i < iActiveCount; i++) {
                        Thread thread = threadArr[i];
                        if (thread == null) {
                            break;
                        }
                        try {
                            this.managingTask.log(thread.toString(), 4);
                        } catch (NullPointerException unused) {
                        }
                    }
                    wait(1000L);
                } catch (InterruptedException unused2) {
                    int iActiveCount2 = this.threadGroup.activeCount();
                    Thread[] threadArr2 = new Thread[iActiveCount2];
                    this.threadGroup.enumerate(threadArr2);
                    for (int i2 = 0; i2 < iActiveCount2; i2++) {
                        Thread thread2 = threadArr2[i2];
                        if (thread2 == null) {
                            break;
                        }
                        thread2.interrupt();
                    }
                }
            }
        }
        setProperties();
        synchronized (this.inMutex) {
            this.inputStream = null;
        }
        synchronized (this.outMutex) {
            this.outputStream = null;
            this.outPrintStream = null;
        }
        synchronized (this.errMutex) {
            this.errorStream = null;
            this.errorPrintStream = null;
        }
    }

    public void setProperties() {
        synchronized (this.outMutex) {
            FileUtils.close((OutputStream) this.baos);
        }
        synchronized (this.errMutex) {
            FileUtils.close((OutputStream) this.errorBaos);
        }
    }

    private OutputStream foldFiles(File[] fileArr, String str, int i, boolean z, boolean z2) {
        LazyFileOutputStream lazyFileOutputStream = new LazyFileOutputStream(fileArr[0], z, z2);
        this.managingTask.log(str + fileArr[0], i);
        char[] cArr = new char[str.length()];
        Arrays.fill(cArr, ' ');
        String str2 = new String(cArr);
        for (int i2 = 1; i2 < fileArr.length; i2++) {
            this.outputStream = new TeeOutputStream(this.outputStream, new LazyFileOutputStream(fileArr[i2], z, z2));
            this.managingTask.log(str2 + fileArr[i2], i);
        }
        return lazyFileOutputStream;
    }
}
