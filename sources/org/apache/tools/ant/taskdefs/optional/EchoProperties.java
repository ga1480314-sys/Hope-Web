package org.apache.tools.ant.taskdefs.optional;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Enumeration;
import java.util.Hashtable;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;
import java.util.Set;
import java.util.TreeSet;
import java.util.Vector;
import java.util.function.BiConsumer;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import org.apache.commons.text.lookup.StringLookupFactory;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.taskdefs.LogOutputStream;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.types.PropertySet;
import org.apache.tools.ant.util.DOMElementWriter;
import org.w3c.dom.Document;
import org.w3c.dom.Element;

/* JADX INFO: loaded from: classes2.dex */
public class EchoProperties extends Task {
    private static final String ATTR_NAME = "name";
    private static final String ATTR_VALUE = "value";
    private static final String PROPERTIES = "properties";
    private static final String PROPERTY = "property";
    private String prefix;
    private String regex;
    private File inFile = null;
    private File destfile = null;
    private boolean failonerror = true;
    private List<PropertySet> propertySets = new Vector();
    private String format = "text";

    public void setSrcfile(File file) {
        this.inFile = file;
    }

    public void setDestfile(File file) {
        this.destfile = file;
    }

    public void setFailOnError(boolean z) {
        this.failonerror = z;
    }

    public void setPrefix(String str) {
        if (str == null || str.isEmpty()) {
            return;
        }
        this.prefix = str;
        PropertySet propertySet = new PropertySet();
        propertySet.setProject(getProject());
        propertySet.appendPrefix(str);
        addPropertyset(propertySet);
    }

    public void setRegex(String str) {
        if (str == null || str.isEmpty()) {
            return;
        }
        this.regex = str;
        PropertySet propertySet = new PropertySet();
        propertySet.setProject(getProject());
        propertySet.appendRegex(str);
        addPropertyset(propertySet);
    }

    public void addPropertyset(PropertySet propertySet) {
        this.propertySets.add(propertySet);
    }

    public void setFormat(FormatAttribute formatAttribute) {
        this.format = formatAttribute.getValue();
    }

    public static class FormatAttribute extends EnumeratedAttribute {
        private String[] formats = {StringLookupFactory.KEY_XML, "text"};

        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return this.formats;
        }
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        if (this.prefix != null && this.regex != null) {
            throw new BuildException("Please specify either prefix or regex, but not both", getLocation());
        }
        final Hashtable<Object, Object> hashtable = new Hashtable<>();
        if (this.inFile == null && this.propertySets.isEmpty()) {
            hashtable.putAll(getProject().getProperties());
        } else {
            File file = this.inFile;
            if (file != null) {
                if (file.isDirectory()) {
                    if (this.failonerror) {
                        throw new BuildException("srcfile is a directory!", getLocation());
                    }
                    log("srcfile is a directory!", 0);
                    return;
                }
                if (this.inFile.exists() && !this.inFile.canRead()) {
                    if (this.failonerror) {
                        throw new BuildException("Can not read from the specified srcfile!", getLocation());
                    }
                    log("Can not read from the specified srcfile!", 0);
                    return;
                }
                try {
                    InputStream inputStreamNewInputStream = Files.newInputStream(this.inFile.toPath(), new OpenOption[0]);
                    try {
                        Properties properties = new Properties();
                        properties.load(inputStreamNewInputStream);
                        hashtable.putAll(properties);
                        if (inputStreamNewInputStream != null) {
                            inputStreamNewInputStream.close();
                        }
                    } catch (Throwable th) {
                        if (inputStreamNewInputStream != null) {
                            try {
                                inputStreamNewInputStream.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                        }
                        throw th;
                    }
                } catch (FileNotFoundException e) {
                    String str = "Could not find file " + this.inFile.getAbsolutePath();
                    if (this.failonerror) {
                        throw new BuildException(str, e, getLocation());
                    }
                    log(str, 1);
                    return;
                } catch (IOException e2) {
                    String str2 = "Could not read file " + this.inFile.getAbsolutePath();
                    if (this.failonerror) {
                        throw new BuildException(str2, e2, getLocation());
                    }
                    log(str2, 1);
                    return;
                }
            }
        }
        Stream<R> map = this.propertySets.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.EchoProperties$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((PropertySet) obj).getProperties();
            }
        });
        Objects.requireNonNull(hashtable);
        map.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.EchoProperties$$ExternalSyntheticLambda1
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                hashtable.putAll((Properties) obj);
            }
        });
        try {
            OutputStream outputStreamCreateOutputStream = createOutputStream();
            if (outputStreamCreateOutputStream != null) {
                try {
                    saveProperties(hashtable, outputStreamCreateOutputStream);
                } catch (Throwable th3) {
                    if (outputStreamCreateOutputStream != null) {
                        try {
                            outputStreamCreateOutputStream.close();
                        } catch (Throwable th4) {
                            th3.addSuppressed(th4);
                        }
                    }
                    throw th3;
                }
            }
            if (outputStreamCreateOutputStream != null) {
                outputStreamCreateOutputStream.close();
            }
        } catch (IOException e3) {
            if (this.failonerror) {
                throw new BuildException(e3, getLocation());
            }
            log(e3.getMessage(), 2);
        }
    }

    protected void saveProperties(Hashtable<Object, Object> hashtable, OutputStream outputStream) throws IOException, BuildException {
        final AnonymousClass1 anonymousClass1 = new AnonymousClass1(new ArrayList(hashtable.keySet()));
        hashtable.forEach(new BiConsumer() { // from class: org.apache.tools.ant.taskdefs.optional.EchoProperties$$ExternalSyntheticLambda2
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                anonymousClass1.put(String.valueOf(obj), String.valueOf(obj2));
            }
        });
        if ("text".equals(this.format)) {
            jdkSaveProperties(anonymousClass1, outputStream, "Ant properties");
        } else if (StringLookupFactory.KEY_XML.equals(this.format)) {
            xmlSaveProperties(anonymousClass1, outputStream);
        }
    }

    /* JADX INFO: renamed from: org.apache.tools.ant.taskdefs.optional.EchoProperties$1, reason: invalid class name */
    class AnonymousClass1 extends Properties {
        private static final long serialVersionUID = 5090936442309201654L;
        final /* synthetic */ List val$keyList;

        AnonymousClass1(List list) {
            this.val$keyList = list;
        }

        @Override // java.util.Hashtable, java.util.Dictionary
        public Enumeration<Object> keys() {
            return (Enumeration) this.val$keyList.stream().sorted(Comparator.comparing(new EchoProperties$1$$ExternalSyntheticLambda1())).collect(Collectors.collectingAndThen(Collectors.toList(), new Function() { // from class: org.apache.tools.ant.taskdefs.optional.EchoProperties$1$$ExternalSyntheticLambda2
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return Collections.enumeration((List) obj);
                }
            }));
        }

        @Override // java.util.Hashtable, java.util.Map
        public Set<Map.Entry<Object, Object>> entrySet() {
            TreeSet treeSet = new TreeSet(Comparator.comparing(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.EchoProperties$1$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((Map.Entry) obj).getKey();
                }
            }.andThen(new EchoProperties$1$$ExternalSyntheticLambda1())));
            treeSet.addAll(super.entrySet());
            return treeSet;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Tuple implements Comparable<Tuple> {
        private String key;
        private String value;

        /* synthetic */ Tuple(String str, String str2, AnonymousClass1 anonymousClass1) {
            this(str, str2);
        }

        private Tuple(String str, String str2) {
            this.key = str;
            this.value = str2;
        }

        @Override // java.lang.Comparable
        public int compareTo(Tuple tuple) {
            return Comparator.naturalOrder().compare(this.key, tuple.key);
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (obj == null || obj.getClass() != getClass()) {
                return false;
            }
            Tuple tuple = (Tuple) obj;
            return Objects.equals(this.key, tuple.key) && Objects.equals(this.value, tuple.value);
        }

        public int hashCode() {
            return Objects.hash(this.key);
        }
    }

    private List<Tuple> sortProperties(final Properties properties) {
        return (List) properties.stringPropertyNames().stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.EchoProperties$$ExternalSyntheticLambda3
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return EchoProperties.lambda$sortProperties$1(properties, (String) obj);
            }
        }).sorted().collect(Collectors.toList());
    }

    static /* synthetic */ Tuple lambda$sortProperties$1(Properties properties, String str) {
        return new Tuple(str, properties.getProperty(str), null);
    }

    protected void xmlSaveProperties(Properties properties, OutputStream outputStream) throws IOException {
        Document documentNewDocument = getDocumentBuilder().newDocument();
        Element elementCreateElement = documentNewDocument.createElement("properties");
        for (Tuple tuple : sortProperties(properties)) {
            Element elementCreateElement2 = documentNewDocument.createElement("property");
            elementCreateElement2.setAttribute("name", tuple.key);
            elementCreateElement2.setAttribute("value", tuple.value);
            elementCreateElement.appendChild(elementCreateElement2);
        }
        try {
            OutputStreamWriter outputStreamWriter = new OutputStreamWriter(outputStream, StandardCharsets.UTF_8);
            try {
                outputStreamWriter.write("<?xml version=\"1.0\" encoding=\"UTF-8\"?>");
                new DOMElementWriter().write(elementCreateElement, outputStreamWriter, 0, "\t");
                outputStreamWriter.flush();
                outputStreamWriter.close();
            } catch (Throwable th) {
                try {
                    outputStreamWriter.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (IOException e) {
            throw new BuildException("Unable to write XML file", e);
        }
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x000f */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    protected void jdkSaveProperties(java.util.Properties r3, java.io.OutputStream r4, java.lang.String r5) throws java.io.IOException {
        /*
            r2 = this;
            java.lang.String r0 = "Failed to close output stream"
            r3.store(r4, r5)     // Catch: java.lang.Throwable -> Lf java.io.IOException -> L11
            if (r4 == 0) goto Le
            r4.close()     // Catch: java.io.IOException -> Lb
            goto Le
        Lb:
            r2.log(r0)
        Le:
            return
        Lf:
            r3 = move-exception
            goto L1c
        L11:
            r3 = move-exception
            org.apache.tools.ant.BuildException r5 = new org.apache.tools.ant.BuildException     // Catch: java.lang.Throwable -> Lf
            org.apache.tools.ant.Location r1 = r2.getLocation()     // Catch: java.lang.Throwable -> Lf
            r5.<init>(r3, r1)     // Catch: java.lang.Throwable -> Lf
            throw r5     // Catch: java.lang.Throwable -> Lf
        L1c:
            if (r4 == 0) goto L25
            r4.close()     // Catch: java.io.IOException -> L22
            goto L25
        L22:
            r2.log(r0)
        L25:
            throw r3
        */
        throw new UnsupportedOperationException("Method not decompiled: org.apache.tools.ant.taskdefs.optional.EchoProperties.jdkSaveProperties(java.util.Properties, java.io.OutputStream, java.lang.String):void");
    }

    private OutputStream createOutputStream() throws IOException {
        File file = this.destfile;
        if (file == null) {
            return new LogOutputStream(this);
        }
        if (file.exists() && this.destfile.isDirectory()) {
            if (this.failonerror) {
                throw new BuildException("destfile is a directory!", getLocation());
            }
            log("destfile is a directory!", 0);
            return null;
        }
        if (this.destfile.exists() && !this.destfile.canWrite()) {
            if (this.failonerror) {
                throw new BuildException("Can not write to the specified destfile!", getLocation());
            }
            log("Can not write to the specified destfile!", 0);
            return null;
        }
        return Files.newOutputStream(this.destfile.toPath(), new OpenOption[0]);
    }

    private static DocumentBuilder getDocumentBuilder() {
        try {
            return DocumentBuilderFactory.newInstance().newDocumentBuilder();
        } catch (Exception e) {
            throw new ExceptionInInitializerError(e);
        }
    }
}
