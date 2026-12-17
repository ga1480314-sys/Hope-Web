package org.apache.tools.ant.taskdefs;

import java.io.File;
import java.io.OutputStream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.util.DOMElementWriter;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.XMLFragment;
import org.w3c.dom.Element;
import org.w3c.dom.Node;

/* JADX INFO: loaded from: classes2.dex */
public class EchoXML extends XMLFragment {
    private static final String ERROR_NO_XML = "No nested XML specified";
    private boolean append;
    private File file;
    private NamespacePolicy namespacePolicy = NamespacePolicy.DEFAULT;

    public void setFile(File file) {
        this.file = file;
    }

    public void setNamespacePolicy(NamespacePolicy namespacePolicy) {
        this.namespacePolicy = namespacePolicy;
    }

    public void setAppend(boolean z) {
        this.append = z;
    }

    public void execute() {
        Node firstChild = getFragment().getFirstChild();
        if (firstChild == null) {
            throw new BuildException(ERROR_NO_XML);
        }
        DOMElementWriter dOMElementWriter = new DOMElementWriter(!this.append, this.namespacePolicy.getPolicy());
        try {
            File file = this.file;
            OutputStream logOutputStream = file == null ? new LogOutputStream(this, 2) : FileUtils.newOutputStream(file.toPath(), this.append);
            try {
                dOMElementWriter.write((Element) firstChild, logOutputStream);
                if (logOutputStream != null) {
                    logOutputStream.close();
                }
            } catch (Throwable th) {
                if (logOutputStream != null) {
                    try {
                        logOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (BuildException e) {
            throw e;
        } catch (Exception e2) {
            throw new BuildException(e2);
        }
    }

    public static class NamespacePolicy extends EnumeratedAttribute {
        private static final String ALL = "all";
        public static final NamespacePolicy DEFAULT = new NamespacePolicy("ignore");
        private static final String ELEMENTS = "elementsOnly";
        private static final String IGNORE = "ignore";

        public NamespacePolicy() {
        }

        public NamespacePolicy(String str) {
            setValue(str);
        }

        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"ignore", ELEMENTS, ALL};
        }

        public DOMElementWriter.XmlNamespacePolicy getPolicy() {
            String value = getValue();
            if ("ignore".equalsIgnoreCase(value)) {
                return DOMElementWriter.XmlNamespacePolicy.IGNORE;
            }
            if (ELEMENTS.equalsIgnoreCase(value)) {
                return DOMElementWriter.XmlNamespacePolicy.ONLY_QUALIFY_ELEMENTS;
            }
            if (ALL.equalsIgnoreCase(value)) {
                return DOMElementWriter.XmlNamespacePolicy.QUALIFY_ALL;
            }
            throw new BuildException("Invalid namespace policy: " + value);
        }
    }
}
