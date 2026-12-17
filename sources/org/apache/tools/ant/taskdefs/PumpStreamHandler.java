package org.apache.tools.ant.taskdefs;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.concurrent.TimeUnit;
import org.apache.tools.ant.util.FileUtils;

/* JADX INFO: loaded from: classes2.dex */
public class PumpStreamHandler implements ExecuteStreamHandler {
    private static final long JOIN_TIMEOUT = 200;
    private OutputStream err;
    private Thread errorThread;
    private InputStream input;
    private Thread inputThread;
    private final boolean nonBlockingRead;
    private OutputStream out;
    private Thread outputThread;

    public PumpStreamHandler(OutputStream outputStream, OutputStream outputStream2, InputStream inputStream, boolean z) {
        if (outputStream == null) {
            throw new NullPointerException("out must not be null");
        }
        if (outputStream2 == null) {
            throw new NullPointerException("err must not be null");
        }
        this.out = outputStream;
        this.err = outputStream2;
        this.input = inputStream;
        this.nonBlockingRead = z;
    }

    public PumpStreamHandler(OutputStream outputStream, OutputStream outputStream2, InputStream inputStream) {
        this(outputStream, outputStream2, inputStream, false);
    }

    public PumpStreamHandler(OutputStream outputStream, OutputStream outputStream2) {
        this(outputStream, outputStream2, null);
    }

    public PumpStreamHandler(OutputStream outputStream) {
        this(outputStream, outputStream);
    }

    public PumpStreamHandler() {
        this(System.out, System.err);
    }

    @Override // org.apache.tools.ant.taskdefs.ExecuteStreamHandler
    public void setProcessOutputStream(InputStream inputStream) {
        createProcessOutputPump(inputStream, this.out);
    }

    @Override // org.apache.tools.ant.taskdefs.ExecuteStreamHandler
    public void setProcessErrorStream(InputStream inputStream) {
        createProcessErrorPump(inputStream, this.err);
    }

    @Override // org.apache.tools.ant.taskdefs.ExecuteStreamHandler
    public void setProcessInputStream(OutputStream outputStream) {
        InputStream inputStream = this.input;
        if (inputStream != null) {
            this.inputThread = createPump(inputStream, outputStream, true, this.nonBlockingRead);
        } else {
            FileUtils.close(outputStream);
        }
    }

    @Override // org.apache.tools.ant.taskdefs.ExecuteStreamHandler
    public void start() {
        start(this.outputThread);
        start(this.errorThread);
        start(this.inputThread);
    }

    @Override // org.apache.tools.ant.taskdefs.ExecuteStreamHandler
    public void stop() {
        finish(this.inputThread);
        try {
            this.err.flush();
        } catch (IOException unused) {
        }
        try {
            this.out.flush();
        } catch (IOException unused2) {
        }
        finish(this.outputThread);
        finish(this.errorThread);
    }

    private void start(Thread thread) {
        if (thread != null) {
            thread.start();
        }
    }

    protected final void finish(Thread thread) {
        if (thread == null) {
            return;
        }
        try {
            StreamPumper.PostStopHandle postStopHandleStop = null;
            StreamPumper pumper = thread instanceof ThreadWithPumper ? ((ThreadWithPumper) thread).getPumper() : null;
            if ((pumper != null && pumper.isFinished()) || !thread.isAlive()) {
                return;
            }
            if (pumper != null && !pumper.isFinished()) {
                postStopHandleStop = pumper.stop();
            }
            if (postStopHandleStop != null && postStopHandleStop.isInPostStopTasks()) {
                postStopHandleStop.awaitPostStopCompletion(2L, TimeUnit.SECONDS);
            }
            while (true) {
                if ((pumper != null && pumper.isFinished()) || !thread.isAlive()) {
                    return;
                }
                thread.interrupt();
                thread.join(JOIN_TIMEOUT);
            }
        } catch (InterruptedException unused) {
        }
    }

    protected OutputStream getErr() {
        return this.err;
    }

    protected OutputStream getOut() {
        return this.out;
    }

    protected void createProcessOutputPump(InputStream inputStream, OutputStream outputStream) {
        this.outputThread = createPump(inputStream, outputStream);
    }

    protected void createProcessErrorPump(InputStream inputStream, OutputStream outputStream) {
        this.errorThread = createPump(inputStream, outputStream);
    }

    protected Thread createPump(InputStream inputStream, OutputStream outputStream) {
        return createPump(inputStream, outputStream, false);
    }

    protected Thread createPump(InputStream inputStream, OutputStream outputStream, boolean z) {
        return createPump(inputStream, outputStream, z, true);
    }

    protected Thread createPump(InputStream inputStream, OutputStream outputStream, boolean z, boolean z2) {
        StreamPumper streamPumper = new StreamPumper(inputStream, outputStream, z, z2);
        streamPumper.setAutoflush(true);
        ThreadWithPumper threadWithPumper = new ThreadWithPumper(streamPumper);
        threadWithPumper.setDaemon(true);
        return threadWithPumper;
    }

    protected static class ThreadWithPumper extends Thread {
        private final StreamPumper pumper;

        public ThreadWithPumper(StreamPumper streamPumper) {
            super(streamPumper);
            this.pumper = streamPumper;
        }

        protected StreamPumper getPumper() {
            return this.pumper;
        }
    }
}
