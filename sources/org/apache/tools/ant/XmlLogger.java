package org.apache.tools.ant;

import java.io.IOException;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.PrintStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.Paths;
import java.util.HashSet;
import java.util.Hashtable;
import java.util.Map;
import java.util.Stack;
import java.util.function.Function;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import org.apache.tools.ant.util.DOMElementWriter;
import org.apache.tools.ant.util.StringUtils;
import org.w3c.dom.CDATASection;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;

/* JADX INFO: loaded from: classes2.dex */
public class XmlLogger implements BuildLogger {
    private static final String BUILD_TAG = "build";
    private static final String ERROR_ATTR = "error";
    private static final String LOCATION_ATTR = "location";
    private static final String MESSAGE_TAG = "message";
    private static final String NAME_ATTR = "name";
    private static final String PRIORITY_ATTR = "priority";
    private static final String STACKTRACE_TAG = "stacktrace";
    private static final String TARGET_TAG = "target";
    private static final String TASK_TAG = "task";
    private static final String TIME_ATTR = "time";
    private static DocumentBuilder builder = getDocumentBuilder();
    private PrintStream outStream;
    private int msgOutputLevel = 4;
    private Document doc = builder.newDocument();
    private Map<Task, TimedElement> tasks = new Hashtable();
    private Map<Target, TimedElement> targets = new Hashtable();
    private Map<Thread, Stack<TimedElement>> threadStacks = new Hashtable();
    private TimedElement buildElement = null;

    @Override // org.apache.tools.ant.BuildLogger
    public void setEmacsMode(boolean z) {
    }

    @Override // org.apache.tools.ant.BuildLogger
    public void setErrorPrintStream(PrintStream printStream) {
    }

    private static DocumentBuilder getDocumentBuilder() {
        try {
            return DocumentBuilderFactory.newInstance().newDocumentBuilder();
        } catch (Exception e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    private static class TimedElement {
        private Element element;
        private long startTime;

        private TimedElement() {
        }

        public String toString() {
            return this.element.getTagName() + ":" + this.element.getAttribute("name");
        }
    }

    @Override // org.apache.tools.ant.BuildListener
    public void buildStarted(BuildEvent buildEvent) {
        TimedElement timedElement = new TimedElement();
        this.buildElement = timedElement;
        timedElement.startTime = System.currentTimeMillis();
        this.buildElement.element = this.doc.createElement(BUILD_TAG);
    }

    @Override // org.apache.tools.ant.BuildListener
    public void buildFinished(BuildEvent buildEvent) {
        this.buildElement.element.setAttribute(TIME_ATTR, DefaultLogger.formatTime(System.currentTimeMillis() - this.buildElement.startTime));
        if (buildEvent.getException() != null) {
            this.buildElement.element.setAttribute("error", buildEvent.getException().toString());
            CDATASection cDATASectionCreateCDATASection = this.doc.createCDATASection(StringUtils.getStackTrace(buildEvent.getException()));
            Element elementCreateElement = this.doc.createElement(STACKTRACE_TAG);
            elementCreateElement.appendChild(cDATASectionCreateCDATASection);
            synchronizedAppend(this.buildElement.element, elementCreateElement);
        }
        String property = getProperty(buildEvent, "XmlLogger.file", "log.xml");
        String property2 = getProperty(buildEvent, "ant.XmlLogger.stylesheet.uri", "log.xsl");
        try {
            OutputStream outputStreamNewOutputStream = this.outStream;
            if (outputStreamNewOutputStream == null) {
                outputStreamNewOutputStream = Files.newOutputStream(Paths.get(property, new String[0]), new OpenOption[0]);
            }
            try {
                OutputStreamWriter outputStreamWriter = new OutputStreamWriter(outputStreamNewOutputStream, StandardCharsets.UTF_8);
                try {
                    outputStreamWriter.write("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
                    if (!property2.isEmpty()) {
                        outputStreamWriter.write("<?xml-stylesheet type=\"text/xsl\" href=\"" + property2 + "\"?>\n\n");
                    }
                    new DOMElementWriter().write(this.buildElement.element, outputStreamWriter, 0, "\t");
                    outputStreamWriter.flush();
                    outputStreamWriter.close();
                    if (outputStreamNewOutputStream != null) {
                        outputStreamNewOutputStream.close();
                    }
                    this.buildElement = null;
                } catch (Throwable th) {
                    try {
                        outputStreamWriter.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                if (outputStreamNewOutputStream != null) {
                    try {
                        outputStreamNewOutputStream.close();
                    } catch (Throwable th4) {
                        th3.addSuppressed(th4);
                    }
                }
                throw th3;
            }
        } catch (IOException e) {
            throw new BuildException("Unable to write log file", e);
        }
    }

    private String getProperty(BuildEvent buildEvent, String str, String str2) {
        return (buildEvent == null || buildEvent.getProject() == null || buildEvent.getProject().getProperty(str) == null) ? str2 : buildEvent.getProject().getProperty(str);
    }

    private Stack<TimedElement> getStack() {
        return this.threadStacks.computeIfAbsent(Thread.currentThread(), new Function() { // from class: org.apache.tools.ant.XmlLogger$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return XmlLogger.lambda$getStack$0((Thread) obj);
            }
        });
    }

    static /* synthetic */ Stack lambda$getStack$0(Thread thread) {
        return new Stack();
    }

    @Override // org.apache.tools.ant.BuildListener
    public void targetStarted(BuildEvent buildEvent) {
        Target target = buildEvent.getTarget();
        TimedElement timedElement = new TimedElement();
        timedElement.startTime = System.currentTimeMillis();
        timedElement.element = this.doc.createElement(TARGET_TAG);
        timedElement.element.setAttribute("name", target.getName());
        this.targets.put(target, timedElement);
        getStack().push(timedElement);
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0062  */
    @Override // org.apache.tools.ant.BuildListener
    public void targetFinished(BuildEvent buildEvent) {
        TimedElement timedElementPeek;
        Target target = buildEvent.getTarget();
        TimedElement timedElement = this.targets.get(target);
        if (timedElement != null) {
            timedElement.element.setAttribute(TIME_ATTR, DefaultLogger.formatTime(System.currentTimeMillis() - timedElement.startTime));
            Stack<TimedElement> stack = getStack();
            if (stack.empty()) {
                timedElementPeek = null;
            } else {
                TimedElement timedElementPop = stack.pop();
                if (timedElementPop != timedElement) {
                    throw new RuntimeException("Mismatch - popped element = " + timedElementPop + " finished target element = " + timedElement);
                }
                if (stack.empty()) {
                    timedElementPeek = null;
                } else {
                    timedElementPeek = stack.peek();
                }
            }
            if (timedElementPeek == null) {
                synchronizedAppend(this.buildElement.element, timedElement.element);
            } else {
                synchronizedAppend(timedElementPeek.element, timedElement.element);
            }
        }
        this.targets.remove(target);
    }

    @Override // org.apache.tools.ant.BuildListener
    public void taskStarted(BuildEvent buildEvent) {
        TimedElement timedElement = new TimedElement();
        timedElement.startTime = System.currentTimeMillis();
        timedElement.element = this.doc.createElement(TASK_TAG);
        Task task = buildEvent.getTask();
        String taskName = buildEvent.getTask().getTaskName();
        if (taskName == null) {
            taskName = "";
        }
        timedElement.element.setAttribute("name", taskName);
        timedElement.element.setAttribute(LOCATION_ATTR, buildEvent.getTask().getLocation().toString());
        this.tasks.put(task, timedElement);
        getStack().push(timedElement);
    }

    @Override // org.apache.tools.ant.BuildListener
    public void taskFinished(BuildEvent buildEvent) {
        TimedElement timedElementPop;
        Task task = buildEvent.getTask();
        TimedElement timedElement = this.tasks.get(task);
        if (timedElement != null) {
            timedElement.element.setAttribute(TIME_ATTR, DefaultLogger.formatTime(System.currentTimeMillis() - timedElement.startTime));
            Target owningTarget = task.getOwningTarget();
            TimedElement timedElement2 = owningTarget != null ? this.targets.get(owningTarget) : null;
            if (timedElement2 == null) {
                synchronizedAppend(this.buildElement.element, timedElement.element);
            } else {
                synchronizedAppend(timedElement2.element, timedElement.element);
            }
            Stack<TimedElement> stack = getStack();
            if (!stack.empty() && (timedElementPop = stack.pop()) != timedElement) {
                throw new RuntimeException("Mismatch - popped element = " + timedElementPop + " finished task element = " + timedElement);
            }
            this.tasks.remove(task);
            return;
        }
        throw new RuntimeException("Unknown task " + task + " not in " + this.tasks);
    }

    private TimedElement getTaskElement(Task task) {
        TimedElement timedElement = this.tasks.get(task);
        if (timedElement != null) {
            return timedElement;
        }
        for (Task task2 : new HashSet(this.tasks.keySet())) {
            if ((task2 instanceof UnknownElement) && ((UnknownElement) task2).getTask() == task) {
                return this.tasks.get(task2);
            }
        }
        return null;
    }

    @Override // org.apache.tools.ant.BuildListener
    public void messageLogged(BuildEvent buildEvent) {
        String str;
        int priority = buildEvent.getPriority();
        if (priority > this.msgOutputLevel) {
            return;
        }
        Element elementCreateElement = this.doc.createElement("message");
        if (priority == 0) {
            str = "error";
        } else if (priority != 1) {
            str = priority != 2 ? "debug" : "info";
        } else {
            str = "warn";
        }
        elementCreateElement.setAttribute(PRIORITY_ATTR, str);
        Throwable exception = buildEvent.getException();
        if (4 <= this.msgOutputLevel && exception != null) {
            CDATASection cDATASectionCreateCDATASection = this.doc.createCDATASection(StringUtils.getStackTrace(exception));
            Element elementCreateElement2 = this.doc.createElement(STACKTRACE_TAG);
            elementCreateElement2.appendChild(cDATASectionCreateCDATASection);
            synchronizedAppend(this.buildElement.element, elementCreateElement2);
        }
        elementCreateElement.appendChild(this.doc.createCDATASection(buildEvent.getMessage()));
        Task task = buildEvent.getTask();
        Target target = buildEvent.getTarget();
        TimedElement taskElement = task != null ? getTaskElement(task) : null;
        if (taskElement == null && target != null) {
            taskElement = this.targets.get(target);
        }
        if (taskElement != null) {
            synchronizedAppend(taskElement.element, elementCreateElement);
        } else {
            synchronizedAppend(this.buildElement.element, elementCreateElement);
        }
    }

    @Override // org.apache.tools.ant.BuildLogger
    public void setMessageOutputLevel(int i) {
        this.msgOutputLevel = i;
    }

    @Override // org.apache.tools.ant.BuildLogger
    public int getMessageOutputLevel() {
        return this.msgOutputLevel;
    }

    @Override // org.apache.tools.ant.BuildLogger
    public void setOutputPrintStream(PrintStream printStream) {
        this.outStream = new PrintStream((OutputStream) printStream, true);
    }

    private void synchronizedAppend(Node node, Node node2) {
        synchronized (node) {
            node.appendChild(node2);
        }
    }
}
