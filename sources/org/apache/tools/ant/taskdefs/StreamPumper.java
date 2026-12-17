package org.apache.tools.ant.taskdefs;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import org.apache.tools.ant.util.FileUtils;

/* JADX INFO: loaded from: classes2.dex */
public class StreamPumper implements Runnable {
    private static final long POLL_INTERVAL = 100;
    private static final int SMALL_BUFFER_SIZE = 128;
    private volatile boolean askedToStop;
    private boolean autoflush;
    private int bufferSize;
    private final boolean closeWhenExhausted;
    private Exception exception;
    private volatile boolean finished;
    private final InputStream is;
    private final OutputStream os;
    private PostStopHandle postStopHandle;
    private boolean started;
    private final boolean useAvailable;

    public StreamPumper(InputStream inputStream, OutputStream outputStream, boolean z) {
        this(inputStream, outputStream, z, false);
    }

    public StreamPumper(InputStream inputStream, OutputStream outputStream, boolean z, boolean z2) {
        this.autoflush = false;
        this.exception = null;
        this.bufferSize = 128;
        this.started = false;
        this.is = inputStream;
        this.os = outputStream;
        this.closeWhenExhausted = z;
        this.useAvailable = z2;
    }

    public StreamPumper(InputStream inputStream, OutputStream outputStream) {
        this(inputStream, outputStream, false);
    }

    void setAutoflush(boolean z) {
        this.autoflush = z;
    }

    @Override // java.lang.Runnable
    public void run() {
        int i;
        synchronized (this) {
            this.started = true;
        }
        this.finished = false;
        byte[] bArr = new byte[this.bufferSize];
        while (!this.askedToStop && !Thread.interrupted()) {
            try {
                try {
                    waitForInput(this.is);
                    if (this.askedToStop || Thread.interrupted() || (i = this.is.read(bArr)) < 0) {
                        break;
                        break;
                        break;
                    } else if (i > 0) {
                        this.os.write(bArr, 0, i);
                        if (this.autoflush) {
                            this.os.flush();
                        }
                    }
                } catch (InterruptedException unused) {
                    if (this.closeWhenExhausted) {
                        FileUtils.close(this.os);
                    }
                    this.finished = true;
                    this.askedToStop = false;
                    synchronized (this) {
                        notifyAll();
                        return;
                    }
                } catch (Exception e) {
                    synchronized (this) {
                        this.exception = e;
                        if (this.closeWhenExhausted) {
                            FileUtils.close(this.os);
                        }
                        this.finished = true;
                        this.askedToStop = false;
                        synchronized (this) {
                            notifyAll();
                            return;
                        }
                    }
                }
            } catch (Throwable th) {
                if (this.closeWhenExhausted) {
                    FileUtils.close(this.os);
                }
                this.finished = true;
                this.askedToStop = false;
                synchronized (this) {
                    notifyAll();
                    throw th;
                }
            }
        }
        doPostStop();
        if (this.closeWhenExhausted) {
            FileUtils.close(this.os);
        }
        this.finished = true;
        this.askedToStop = false;
        synchronized (this) {
            notifyAll();
        }
    }

    public boolean isFinished() {
        return this.finished;
    }

    public synchronized void waitFor() throws InterruptedException {
        while (!isFinished()) {
            wait();
        }
    }

    public synchronized void setBufferSize(int i) {
        if (this.started) {
            throw new IllegalStateException("Cannot set buffer size on a running StreamPumper");
        }
        this.bufferSize = i;
    }

    public synchronized int getBufferSize() {
        return this.bufferSize;
    }

    public synchronized Exception getException() {
        return this.exception;
    }

    synchronized PostStopHandle stop() {
        this.askedToStop = true;
        this.postStopHandle = new PostStopHandle();
        notifyAll();
        return this.postStopHandle;
    }

    private void waitForInput(InputStream inputStream) throws InterruptedException, IOException {
        if (this.useAvailable) {
            while (!this.askedToStop && inputStream.available() == 0) {
                if (Thread.interrupted()) {
                    throw new InterruptedException();
                }
                synchronized (this) {
                    wait(POLL_INTERVAL);
                }
            }
        }
    }

    private void doPostStop() throws IOException {
        int i;
        try {
            int i2 = this.bufferSize;
            byte[] bArr = new byte[i2];
            if (this.askedToStop) {
                while (true) {
                    int iAvailable = this.is.available();
                    if (iAvailable <= 0 || (i = this.is.read(bArr, 0, Math.min(iAvailable, i2))) <= 0) {
                        break;
                        break;
                    }
                    this.os.write(bArr, 0, i);
                }
            }
            this.os.flush();
        } finally {
            PostStopHandle postStopHandle = this.postStopHandle;
            if (postStopHandle != null) {
                postStopHandle.latch.countDown();
                this.postStopHandle.inPostStopTasks = false;
            }
        }
    }

    final class PostStopHandle {
        private boolean inPostStopTasks = true;
        private final CountDownLatch latch = new CountDownLatch(1);

        PostStopHandle() {
        }

        boolean isInPostStopTasks() {
            return this.inPostStopTasks;
        }

        boolean awaitPostStopCompletion(long j, TimeUnit timeUnit) throws InterruptedException {
            return this.latch.await(j, timeUnit);
        }
    }
}
