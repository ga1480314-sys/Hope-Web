package org.apache.tools.ant.taskdefs;

import java.util.ArrayList;
import java.util.List;
import java.util.Vector;
import java.util.function.Function;
import java.util.function.IntFunction;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.ExitStatusException;
import org.apache.tools.ant.Location;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.TaskContainer;
import org.apache.tools.ant.property.LocalProperties;

/* JADX INFO: loaded from: classes2.dex */
public class Parallel extends Task implements TaskContainer {
    private static final int NUMBER_TRIES = 100;
    private TaskList daemonTasks;
    private StringBuffer exceptionMessage;
    private boolean failOnAny;
    private Throwable firstException;
    private Integer firstExitStatus;
    private Location firstLocation;
    private volatile boolean stillRunning;
    private boolean timedOut;
    private long timeout;
    private Vector<Task> nestedTasks = new Vector<>();
    private final Object semaphore = new Object();
    private int numThreads = 0;
    private int numThreadsPerProcessor = 0;
    private int numExceptions = 0;

    public void setPollInterval(int i) {
    }

    public static class TaskList implements TaskContainer {
        private List<Task> tasks = new ArrayList();

        @Override // org.apache.tools.ant.TaskContainer
        public void addTask(Task task) {
            this.tasks.add(task);
        }
    }

    public void addDaemons(TaskList taskList) {
        if (this.daemonTasks != null) {
            throw new BuildException("Only one daemon group is supported");
        }
        this.daemonTasks = taskList;
    }

    public void setFailOnAny(boolean z) {
        this.failOnAny = z;
    }

    @Override // org.apache.tools.ant.TaskContainer
    public void addTask(Task task) {
        this.nestedTasks.addElement(task);
    }

    public void setThreadsPerProcessor(int i) {
        this.numThreadsPerProcessor = i;
    }

    public void setThreadCount(int i) {
        this.numThreads = i;
    }

    public void setTimeout(long j) {
        this.timeout = j;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        updateThreadCounts();
        if (this.numThreads == 0) {
            this.numThreads = this.nestedTasks.size();
        }
        spinThreads();
    }

    private void updateThreadCounts() {
        if (this.numThreadsPerProcessor != 0) {
            this.numThreads = Runtime.getRuntime().availableProcessors() * this.numThreadsPerProcessor;
        }
    }

    private void processExceptions(TaskRunnable[] taskRunnableArr) {
        if (taskRunnableArr == null) {
            return;
        }
        for (TaskRunnable taskRunnable : taskRunnableArr) {
            Throwable exception = taskRunnable.getException();
            if (exception != null) {
                this.numExceptions++;
                if (this.firstException == null) {
                    this.firstException = exception;
                }
                if ((exception instanceof BuildException) && this.firstLocation == Location.UNKNOWN_LOCATION) {
                    this.firstLocation = ((BuildException) exception).getLocation();
                }
                if ((exception instanceof ExitStatusException) && this.firstExitStatus == null) {
                    ExitStatusException exitStatusException = (ExitStatusException) exception;
                    this.firstExitStatus = Integer.valueOf(exitStatusException.getStatus());
                    this.firstLocation = exitStatusException.getLocation();
                }
                this.exceptionMessage.append(System.lineSeparator());
                this.exceptionMessage.append(exception.getMessage());
            }
        }
    }

    private void spinThreads() throws BuildException {
        boolean z;
        int i;
        this.stillRunning = true;
        this.timedOut = false;
        TaskRunnable[] taskRunnableArr = (TaskRunnable[]) this.nestedTasks.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.Parallel$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return this.f$0.m2075lambda$spinThreads$0$orgapachetoolsanttaskdefsParallel((Task) obj);
            }
        }).toArray(new IntFunction() { // from class: org.apache.tools.ant.taskdefs.Parallel$$ExternalSyntheticLambda1
            @Override // java.util.function.IntFunction
            public final Object apply(int i2) {
                return Parallel.lambda$spinThreads$1(i2);
            }
        });
        int size = this.nestedTasks.size();
        int i2 = this.numThreads;
        if (size < i2) {
            i2 = size;
        }
        TaskRunnable[] taskRunnableArr2 = new TaskRunnable[i2];
        ThreadGroup threadGroup = new ThreadGroup("parallel");
        TaskList taskList = this.daemonTasks;
        TaskRunnable[] taskRunnableArr3 = (taskList == null || taskList.tasks.isEmpty()) ? null : new TaskRunnable[this.daemonTasks.tasks.size()];
        synchronized (this.semaphore) {
        }
        synchronized (this.semaphore) {
            if (taskRunnableArr3 != null) {
                for (int i3 = 0; i3 < taskRunnableArr3.length; i3++) {
                    try {
                        taskRunnableArr3[i3] = new TaskRunnable((Task) this.daemonTasks.tasks.get(i3));
                        Thread thread = new Thread(threadGroup, taskRunnableArr3[i3]);
                        thread.setDaemon(true);
                        thread.start();
                    } catch (Throwable th) {
                        throw th;
                    }
                }
            }
            int i4 = 0;
            int i5 = 0;
            while (i4 < i2) {
                taskRunnableArr2[i4] = taskRunnableArr[i5];
                new Thread(threadGroup, taskRunnableArr2[i4]).start();
                i4++;
                i5++;
            }
            if (this.timeout != 0) {
                new Thread() { // from class: org.apache.tools.ant.taskdefs.Parallel.1
                    @Override // java.lang.Thread, java.lang.Runnable
                    public synchronized void run() {
                        try {
                            long jCurrentTimeMillis = System.currentTimeMillis() + Parallel.this.timeout;
                            for (long jCurrentTimeMillis2 = System.currentTimeMillis(); jCurrentTimeMillis2 < jCurrentTimeMillis; jCurrentTimeMillis2 = System.currentTimeMillis()) {
                                wait(jCurrentTimeMillis - jCurrentTimeMillis2);
                            }
                            synchronized (Parallel.this.semaphore) {
                                Parallel.this.stillRunning = false;
                                Parallel.this.timedOut = true;
                                Parallel.this.semaphore.notifyAll();
                            }
                        } catch (InterruptedException unused) {
                        }
                    }
                }.start();
            }
            while (i5 < size) {
                try {
                    if (!this.stillRunning) {
                        break;
                    }
                    while (true) {
                        if (i < i2) {
                            TaskRunnable taskRunnable = taskRunnableArr2[i];
                            i = (taskRunnable == null || taskRunnable.isFinished()) ? 0 : i + 1;
                            taskRunnableArr2[i] = taskRunnableArr[i5];
                            new Thread(threadGroup, taskRunnableArr2[i]).start();
                            i5++;
                            break;
                        }
                        this.semaphore.wait();
                        break;
                    }
                } catch (InterruptedException unused) {
                    z = true;
                }
            }
            while (this.stillRunning) {
                int i6 = 0;
                while (true) {
                    if (i6 < i2) {
                        TaskRunnable taskRunnable2 = taskRunnableArr2[i6];
                        if (taskRunnable2 != null && !taskRunnable2.isFinished()) {
                            this.semaphore.wait();
                            break;
                        }
                        i6++;
                    } else {
                        this.stillRunning = false;
                        break;
                    }
                }
            }
            z = false;
            if (!this.timedOut && !this.failOnAny) {
                killAll(taskRunnableArr2);
            }
        }
        if (z) {
            throw new BuildException("Parallel execution interrupted.");
        }
        if (this.timedOut) {
            throw new BuildException("Parallel execution timed out");
        }
        this.exceptionMessage = new StringBuffer();
        this.numExceptions = 0;
        this.firstException = null;
        this.firstExitStatus = null;
        this.firstLocation = Location.UNKNOWN_LOCATION;
        processExceptions(taskRunnableArr3);
        processExceptions(taskRunnableArr);
        int i7 = this.numExceptions;
        if (i7 == 1) {
            Throwable th2 = this.firstException;
            if (th2 instanceof BuildException) {
                throw ((BuildException) th2);
            }
            throw new BuildException(this.firstException);
        }
        if (i7 > 1) {
            if (this.firstExitStatus == null) {
                throw new BuildException(this.exceptionMessage.toString(), this.firstLocation);
            }
            throw new ExitStatusException(this.exceptionMessage.toString(), this.firstExitStatus.intValue(), this.firstLocation);
        }
    }

    /* JADX INFO: renamed from: lambda$spinThreads$0$org-apache-tools-ant-taskdefs-Parallel, reason: not valid java name */
    /* synthetic */ TaskRunnable m2075lambda$spinThreads$0$orgapachetoolsanttaskdefsParallel(Task task) {
        return new TaskRunnable(task);
    }

    static /* synthetic */ TaskRunnable[] lambda$spinThreads$1(int i) {
        return new TaskRunnable[i];
    }

    private void killAll(TaskRunnable[] taskRunnableArr) {
        int i = 0;
        do {
            boolean z = false;
            for (TaskRunnable taskRunnable : taskRunnableArr) {
                if (taskRunnable != null && !taskRunnable.isFinished()) {
                    taskRunnable.interrupt();
                    Thread.yield();
                    z = true;
                }
            }
            if (z) {
                i++;
                Thread.yield();
            }
            if (!z) {
                return;
            }
        } while (i < 100);
    }

    /* JADX INFO: Access modifiers changed from: private */
    class TaskRunnable implements Runnable {
        private Throwable exception;
        private boolean finished;
        private Task task;
        private volatile Thread thread;

        TaskRunnable(Task task) {
            this.task = task;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                LocalProperties.get(Parallel.this.getProject()).copy();
                this.thread = Thread.currentThread();
                this.task.perform();
                synchronized (Parallel.this.semaphore) {
                    this.finished = true;
                    Parallel.this.semaphore.notifyAll();
                }
            } catch (Throwable th) {
                try {
                    this.exception = th;
                    if (Parallel.this.failOnAny) {
                        Parallel.this.stillRunning = false;
                    }
                } finally {
                    synchronized (Parallel.this.semaphore) {
                        this.finished = true;
                        Parallel.this.semaphore.notifyAll();
                    }
                }
            }
        }

        public Throwable getException() {
            return this.exception;
        }

        boolean isFinished() {
            return this.finished;
        }

        void interrupt() {
            this.thread.interrupt();
        }
    }
}
