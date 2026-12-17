package org.apache.tools.ant.util;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public class Watchdog implements Runnable {
    public static final String ERROR_INVALID_TIMEOUT = "timeout less than 1.";
    private List<TimeoutObserver> observers = Collections.synchronizedList(new ArrayList(1));
    private volatile boolean stopped = false;
    private long timeout;

    public Watchdog(long j) {
        this.timeout = -1L;
        if (j < 1) {
            throw new IllegalArgumentException(ERROR_INVALID_TIMEOUT);
        }
        this.timeout = j;
    }

    public void addTimeoutObserver(TimeoutObserver timeoutObserver) {
        this.observers.add(timeoutObserver);
    }

    public void removeTimeoutObserver(TimeoutObserver timeoutObserver) {
        this.observers.remove(timeoutObserver);
    }

    protected final void fireTimeoutOccured() {
        this.observers.forEach(new Consumer() { // from class: org.apache.tools.ant.util.Watchdog$$ExternalSyntheticLambda0
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.m2156lambda$fireTimeoutOccured$0$orgapachetoolsantutilWatchdog((TimeoutObserver) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$fireTimeoutOccured$0$org-apache-tools-ant-util-Watchdog, reason: not valid java name */
    /* synthetic */ void m2156lambda$fireTimeoutOccured$0$orgapachetoolsantutilWatchdog(TimeoutObserver timeoutObserver) {
        timeoutObserver.timeoutOccured(this);
    }

    public synchronized void start() {
        this.stopped = false;
        Thread thread = new Thread(this, "WATCHDOG");
        thread.setDaemon(true);
        thread.start();
    }

    public synchronized void stop() {
        this.stopped = true;
        notifyAll();
    }

    @Override // java.lang.Runnable
    public synchronized void run() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        long j = this.timeout + jCurrentTimeMillis;
        while (!this.stopped && j > jCurrentTimeMillis) {
            try {
                wait(j - jCurrentTimeMillis);
                jCurrentTimeMillis = System.currentTimeMillis();
            } catch (InterruptedException unused) {
            }
        }
        if (!this.stopped) {
            fireTimeoutOccured();
        }
    }
}
