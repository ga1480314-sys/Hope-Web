package org.apache.tools.ant.util;

import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;

/* JADX INFO: loaded from: classes2.dex */
public class WorkerAnt extends Thread {
    public static final String ERROR_NO_TASK = "No task defined";
    private volatile BuildException buildException;
    private volatile Throwable exception;
    private volatile boolean finished;
    private Object notify;
    private Task task;

    public WorkerAnt(Task task, Object obj) {
        this.finished = false;
        this.task = task;
        this.notify = obj == null ? this : obj;
    }

    public WorkerAnt(Task task) {
        this(task, null);
    }

    public synchronized BuildException getBuildException() {
        return this.buildException;
    }

    public synchronized Throwable getException() {
        return this.exception;
    }

    public Task getTask() {
        return this.task;
    }

    public synchronized boolean isFinished() {
        return this.finished;
    }

    public void waitUntilFinished(long j) throws InterruptedException {
        long jCurrentTimeMillis = System.currentTimeMillis() + j;
        synchronized (this.notify) {
            for (long jCurrentTimeMillis2 = System.currentTimeMillis(); !this.finished && jCurrentTimeMillis2 < jCurrentTimeMillis; jCurrentTimeMillis2 = System.currentTimeMillis()) {
                this.notify.wait(jCurrentTimeMillis - jCurrentTimeMillis2);
            }
        }
    }

    public void rethrowAnyBuildException() {
        BuildException buildException = getBuildException();
        if (buildException != null) {
            throw buildException;
        }
    }

    private synchronized void caught(Throwable th) {
        BuildException buildException;
        this.exception = th;
        if (th instanceof BuildException) {
            buildException = (BuildException) th;
        } else {
            buildException = new BuildException(th);
        }
        this.buildException = buildException;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() {
        try {
            Task task = this.task;
            if (task != null) {
                task.execute();
            }
            synchronized (this.notify) {
                this.finished = true;
                this.notify.notifyAll();
            }
        } catch (Throwable th) {
            try {
                caught(th);
            } finally {
                synchronized (this.notify) {
                    this.finished = true;
                    this.notify.notifyAll();
                }
            }
        }
    }
}
