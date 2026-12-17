package org.apache.tools.ant.taskdefs.optional;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Hashtable;
import java.util.List;
import java.util.Map;
import java.util.Vector;
import java.util.function.BiConsumer;
import java.util.function.Consumer;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.parsers.SAXParserFactory;
import javax.xml.transform.ErrorListener;
import javax.xml.transform.Source;
import javax.xml.transform.SourceLocator;
import javax.xml.transform.Templates;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerConfigurationException;
import javax.xml.transform.TransformerException;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.URIResolver;
import javax.xml.transform.sax.SAXSource;
import javax.xml.transform.stream.StreamResult;
import javax.xml.transform.stream.StreamSource;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.taskdefs.XSLTLiaison4;
import org.apache.tools.ant.taskdefs.XSLTLogger;
import org.apache.tools.ant.taskdefs.XSLTLoggerAware;
import org.apache.tools.ant.taskdefs.XSLTProcess;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.XMLCatalog;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.resources.FileResource;
import org.apache.tools.ant.types.resources.URLProvider;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.JAXPUtils;
import org.apache.tools.ant.util.JavaEnvUtils;
import org.apache.tools.ant.util.StreamUtils;
import org.xml.sax.EntityResolver;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;
import org.xml.sax.XMLReader;

/* JADX INFO: loaded from: classes2.dex */
public class TraXLiaison implements XSLTLiaison4, ErrorListener, XSLTLoggerAware {
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private EntityResolver entityResolver;
    private XSLTLogger logger;
    private Project project;
    private Resource stylesheet;
    private Templates templates;
    private long templatesModTime;
    private Transformer transformer;
    private URIResolver uriResolver;
    private String factoryName = null;
    private TransformerFactory tfactory = null;
    private final Vector<String[]> outputProperties = new Vector<>();
    private final Hashtable<String, Object> params = new Hashtable<>();
    private final List<Object[]> attributes = new ArrayList();
    private final Map<String, Boolean> features = new HashMap();
    private boolean suppressWarnings = false;
    private XSLTProcess.TraceConfiguration traceConfiguration = null;

    @Override // org.apache.tools.ant.taskdefs.XSLTLiaison
    public void setStylesheet(File file) throws Exception {
        FileResource fileResource = new FileResource();
        fileResource.setProject(this.project);
        fileResource.setFile(file);
        setStylesheet(fileResource);
    }

    @Override // org.apache.tools.ant.taskdefs.XSLTLiaison3
    public void setStylesheet(Resource resource) throws Exception {
        Resource resource2 = this.stylesheet;
        if (resource2 != null) {
            this.transformer = null;
            if (!resource2.equals(resource) || resource.getLastModified() != this.templatesModTime) {
                this.templates = null;
            }
        }
        this.stylesheet = resource;
    }

    @Override // org.apache.tools.ant.taskdefs.XSLTLiaison
    public void transform(File file, File file2) throws Exception {
        if (this.transformer == null) {
            createTransformer();
        }
        BufferedInputStream bufferedInputStream = new BufferedInputStream(Files.newInputStream(file.toPath(), new OpenOption[0]));
        try {
            BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(Files.newOutputStream(file2.toPath(), new OpenOption[0]));
            try {
                StreamResult streamResult = new StreamResult(bufferedOutputStream);
                streamResult.setSystemId(JAXPUtils.getSystemId(file2));
                setTransformationParameters();
                this.transformer.transform(getSource(bufferedInputStream, file), streamResult);
                bufferedOutputStream.close();
                bufferedInputStream.close();
            } catch (Throwable th) {
                try {
                    bufferedOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable th3) {
            try {
                bufferedInputStream.close();
            } catch (Throwable th4) {
                th3.addSuppressed(th4);
            }
            throw th3;
        }
    }

    private Source getSource(InputStream inputStream, File file) throws ParserConfigurationException, SAXException {
        Source streamSource;
        if (this.entityResolver != null) {
            if (getFactory().getFeature("http://javax.xml.transform.sax.SAXSource/feature")) {
                SAXParserFactory sAXParserFactoryNewInstance = SAXParserFactory.newInstance();
                sAXParserFactoryNewInstance.setNamespaceAware(true);
                XMLReader xMLReader = sAXParserFactoryNewInstance.newSAXParser().getXMLReader();
                xMLReader.setEntityResolver(this.entityResolver);
                streamSource = new SAXSource(xMLReader, new InputSource(inputStream));
            } else {
                throw new IllegalStateException("xcatalog specified, but parser doesn't support SAX");
            }
        } else {
            streamSource = new StreamSource(inputStream);
        }
        streamSource.setSystemId(JAXPUtils.getSystemId(file));
        return streamSource;
    }

    private Source getSource(InputStream inputStream, Resource resource) throws ParserConfigurationException, SAXException {
        Source streamSource;
        if (this.entityResolver != null) {
            if (getFactory().getFeature("http://javax.xml.transform.sax.SAXSource/feature")) {
                SAXParserFactory sAXParserFactoryNewInstance = SAXParserFactory.newInstance();
                sAXParserFactoryNewInstance.setNamespaceAware(true);
                XMLReader xMLReader = sAXParserFactoryNewInstance.newSAXParser().getXMLReader();
                xMLReader.setEntityResolver(this.entityResolver);
                streamSource = new SAXSource(xMLReader, new InputSource(inputStream));
            } else {
                throw new IllegalStateException("xcatalog specified, but parser doesn't support SAX");
            }
        } else {
            streamSource = new StreamSource(inputStream);
        }
        streamSource.setSystemId(resourceToURI(resource));
        return streamSource;
    }

    private String resourceToURI(Resource resource) {
        FileProvider fileProvider = (FileProvider) resource.as(FileProvider.class);
        if (fileProvider != null) {
            return FILE_UTILS.toURI(fileProvider.getFile().getAbsolutePath());
        }
        URLProvider uRLProvider = (URLProvider) resource.as(URLProvider.class);
        if (uRLProvider != null) {
            return String.valueOf(uRLProvider.getURL());
        }
        return resource.getName();
    }

    private void readTemplates() throws ParserConfigurationException, TransformerConfigurationException, SAXException, IOException {
        BufferedInputStream bufferedInputStream = new BufferedInputStream(this.stylesheet.getInputStream());
        try {
            this.templatesModTime = this.stylesheet.getLastModified();
            this.templates = getFactory().newTemplates(getSource(bufferedInputStream, this.stylesheet));
            bufferedInputStream.close();
        } catch (Throwable th) {
            try {
                bufferedInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private void createTransformer() throws TransformerException, ParserConfigurationException, SAXException, IOException {
        if (this.templates == null) {
            readTemplates();
        }
        Transformer transformerNewTransformer = this.templates.newTransformer();
        this.transformer = transformerNewTransformer;
        transformerNewTransformer.setErrorListener(this);
        URIResolver uRIResolver = this.uriResolver;
        if (uRIResolver != null) {
            this.transformer.setURIResolver(uRIResolver);
        }
        for (String[] strArr : this.outputProperties) {
            this.transformer.setOutputProperty(strArr[0], strArr[1]);
        }
        if (this.traceConfiguration != null) {
            if ("org.apache.xalan.transformer.TransformerImpl".equals(this.transformer.getClass().getName())) {
                try {
                    ((XSLTTraceSupport) Class.forName("org.apache.tools.ant.taskdefs.optional.Xalan2TraceSupport", true, Thread.currentThread().getContextClassLoader()).getDeclaredConstructor(new Class[0]).newInstance(new Object[0])).configureTrace(this.transformer, this.traceConfiguration);
                    return;
                } catch (Exception e) {
                    String str = "Failed to enable tracing because of " + e;
                    Project project = this.project;
                    if (project != null) {
                        project.log(str, 1);
                        return;
                    } else {
                        System.err.println(str);
                        return;
                    }
                }
            }
            String str2 = "Not enabling trace support for transformer implementation" + this.transformer.getClass().getName();
            Project project2 = this.project;
            if (project2 != null) {
                project2.log(str2, 1);
            } else {
                System.err.println(str2);
            }
        }
    }

    private void setTransformationParameters() {
        this.params.forEach(new BiConsumer() { // from class: org.apache.tools.ant.taskdefs.optional.TraXLiaison$$ExternalSyntheticLambda3
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                this.f$0.m2104lambda$setTransformationParameters$0$orgapachetoolsanttaskdefsoptionalTraXLiaison((String) obj, obj2);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$setTransformationParameters$0$org-apache-tools-ant-taskdefs-optional-TraXLiaison, reason: not valid java name */
    /* synthetic */ void m2104lambda$setTransformationParameters$0$orgapachetoolsanttaskdefsoptionalTraXLiaison(String str, Object obj) {
        this.transformer.setParameter(str, obj);
    }

    private TransformerFactory getFactory() throws BuildException {
        Class<?> cls;
        TransformerFactory transformerFactory = this.tfactory;
        if (transformerFactory != null) {
            return transformerFactory;
        }
        String str = this.factoryName;
        if (str == null) {
            this.tfactory = TransformerFactory.newInstance();
        } else {
            try {
                try {
                    cls = Class.forName(str, true, Thread.currentThread().getContextClassLoader());
                } catch (ClassNotFoundException unused) {
                    String str2 = "Failed to load " + this.factoryName + " via the configured classpath, will try Ant's classpath instead.";
                    XSLTLogger xSLTLogger = this.logger;
                    if (xSLTLogger != null) {
                        xSLTLogger.log(str2);
                    } else {
                        Project project = this.project;
                        if (project != null) {
                            project.log(str2, 1);
                        } else {
                            System.err.println(str2);
                        }
                    }
                    cls = null;
                }
                if (cls == null) {
                    cls = Class.forName(this.factoryName);
                }
                this.tfactory = (TransformerFactory) cls.getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
            } catch (Exception e) {
                throw new BuildException(e);
            }
        }
        applyReflectionHackForExtensionMethods();
        this.tfactory.setErrorListener(this);
        for (Object[] objArr : this.attributes) {
            this.tfactory.setAttribute((String) objArr[0], objArr[1]);
        }
        for (Map.Entry<String, Boolean> entry : this.features.entrySet()) {
            try {
                this.tfactory.setFeature(entry.getKey(), entry.getValue().booleanValue());
            } catch (TransformerConfigurationException e2) {
                throw new BuildException(e2);
            }
        }
        URIResolver uRIResolver = this.uriResolver;
        if (uRIResolver != null) {
            this.tfactory.setURIResolver(uRIResolver);
        }
        return this.tfactory;
    }

    public void setFactory(String str) {
        this.factoryName = str;
    }

    public void setAttribute(String str, Object obj) {
        this.attributes.add(new Object[]{str, obj});
    }

    public void setFeature(String str, boolean z) {
        this.features.put(str, Boolean.valueOf(z));
    }

    public void setOutputProperty(String str, String str2) {
        this.outputProperties.addElement(new String[]{str, str2});
    }

    public void setEntityResolver(EntityResolver entityResolver) {
        this.entityResolver = entityResolver;
    }

    public void setURIResolver(URIResolver uRIResolver) {
        this.uriResolver = uRIResolver;
    }

    @Override // org.apache.tools.ant.taskdefs.XSLTLiaison
    public void addParam(String str, String str2) {
        this.params.put(str, str2);
    }

    @Override // org.apache.tools.ant.taskdefs.XSLTLiaison4
    public void addParam(String str, Object obj) {
        this.params.put(str, obj);
    }

    @Override // org.apache.tools.ant.taskdefs.XSLTLoggerAware
    public void setLogger(XSLTLogger xSLTLogger) {
        this.logger = xSLTLogger;
    }

    @Override // javax.xml.transform.ErrorListener
    public void error(TransformerException transformerException) {
        logError(transformerException, "Error");
    }

    @Override // javax.xml.transform.ErrorListener
    public void fatalError(TransformerException transformerException) {
        logError(transformerException, "Fatal Error");
        throw new BuildException("Fatal error during transformation using " + this.stylesheet + ": " + transformerException.getMessageAndLocation(), transformerException);
    }

    @Override // javax.xml.transform.ErrorListener
    public void warning(TransformerException transformerException) {
        if (this.suppressWarnings) {
            return;
        }
        logError(transformerException, "Warning");
    }

    private void logError(TransformerException transformerException, String str) {
        if (this.logger == null) {
            return;
        }
        StringBuilder sb = new StringBuilder();
        SourceLocator locator = transformerException.getLocator();
        if (locator != null) {
            String systemId = locator.getSystemId();
            if (systemId != null) {
                if (systemId.startsWith("file:")) {
                    systemId = FileUtils.getFileUtils().fromURI(systemId);
                }
                sb.append(systemId);
            } else {
                sb.append("Unknown file");
            }
            int lineNumber = locator.getLineNumber();
            if (lineNumber != -1) {
                sb.append(":");
                sb.append(lineNumber);
                int columnNumber = locator.getColumnNumber();
                if (columnNumber != -1) {
                    sb.append(":");
                    sb.append(columnNumber);
                }
            }
        }
        sb.append(": ");
        sb.append(str);
        sb.append("! ");
        sb.append(transformerException.getMessage());
        if (transformerException.getCause() != null) {
            sb.append(" Cause: ");
            sb.append(transformerException.getCause());
        }
        this.logger.log(sb.toString());
    }

    @Deprecated
    protected String getSystemId(File file) {
        return JAXPUtils.getSystemId(file);
    }

    @Override // org.apache.tools.ant.taskdefs.XSLTLiaison2
    public void configure(XSLTProcess xSLTProcess) {
        this.project = xSLTProcess.getProject();
        XSLTProcess.Factory factory = xSLTProcess.getFactory();
        if (factory != null) {
            setFactory(factory.getName());
            StreamUtils.enumerationAsStream(factory.getAttributes()).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.TraXLiaison$$ExternalSyntheticLambda0
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.m2101lambda$configure$1$orgapachetoolsanttaskdefsoptionalTraXLiaison((XSLTProcess.Factory.Attribute) obj);
                }
            });
            factory.getFeatures().forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.TraXLiaison$$ExternalSyntheticLambda1
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.m2102lambda$configure$2$orgapachetoolsanttaskdefsoptionalTraXLiaison((XSLTProcess.Factory.Feature) obj);
                }
            });
        }
        XMLCatalog xMLCatalog = xSLTProcess.getXMLCatalog();
        if (xMLCatalog != null) {
            setEntityResolver(xMLCatalog);
            setURIResolver(xMLCatalog);
        }
        StreamUtils.enumerationAsStream(xSLTProcess.getOutputProperties()).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.TraXLiaison$$ExternalSyntheticLambda2
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.m2103lambda$configure$3$orgapachetoolsanttaskdefsoptionalTraXLiaison((XSLTProcess.OutputProperty) obj);
            }
        });
        this.suppressWarnings = xSLTProcess.getSuppressWarnings();
        this.traceConfiguration = xSLTProcess.getTraceConfiguration();
    }

    /* JADX INFO: renamed from: lambda$configure$1$org-apache-tools-ant-taskdefs-optional-TraXLiaison, reason: not valid java name */
    /* synthetic */ void m2101lambda$configure$1$orgapachetoolsanttaskdefsoptionalTraXLiaison(XSLTProcess.Factory.Attribute attribute) {
        setAttribute(attribute.getName(), attribute.getValue());
    }

    /* JADX INFO: renamed from: lambda$configure$2$org-apache-tools-ant-taskdefs-optional-TraXLiaison, reason: not valid java name */
    /* synthetic */ void m2102lambda$configure$2$orgapachetoolsanttaskdefsoptionalTraXLiaison(XSLTProcess.Factory.Feature feature) {
        setFeature(feature.getName(), feature.getValue());
    }

    /* JADX INFO: renamed from: lambda$configure$3$org-apache-tools-ant-taskdefs-optional-TraXLiaison, reason: not valid java name */
    /* synthetic */ void m2103lambda$configure$3$orgapachetoolsanttaskdefsoptionalTraXLiaison(XSLTProcess.OutputProperty outputProperty) {
        setOutputProperty(outputProperty.getName(), outputProperty.getValue());
    }

    private void applyReflectionHackForExtensionMethods() {
        if (JavaEnvUtils.isAtLeastJavaVersion(JavaEnvUtils.JAVA_9)) {
            return;
        }
        try {
            Field declaredField = this.tfactory.getClass().getDeclaredField("_isNotSecureProcessing");
            declaredField.setAccessible(true);
            declaredField.set(this.tfactory, Boolean.TRUE);
        } catch (Exception e) {
            Project project = this.project;
            if (project != null) {
                project.log(e.toString(), 4);
            }
        }
    }
}
