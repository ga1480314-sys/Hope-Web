package org.apache.tools.ant.helper;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.Locale;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.IntrospectionHelper;
import org.apache.tools.ant.Location;
import org.apache.tools.ant.MagicNames;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.ProjectHelper;
import org.apache.tools.ant.RuntimeConfigurable;
import org.apache.tools.ant.Target;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.TaskContainer;
import org.apache.tools.ant.TypeAdapter;
import org.apache.tools.ant.UnknownElement;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.JAXPUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;
import org.xml.sax.AttributeList;
import org.xml.sax.DocumentHandler;
import org.xml.sax.HandlerBase;
import org.xml.sax.InputSource;
import org.xml.sax.Locator;
import org.xml.sax.Parser;
import org.xml.sax.SAXException;
import org.xml.sax.SAXParseException;
import org.xml.sax.helpers.XMLReaderAdapter;

/* JADX INFO: loaded from: classes2.dex */
public class ProjectHelperImpl extends ProjectHelper {
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private File buildFile;
    private File buildFileParent;
    private Target implicitTarget;
    private Locator locator;
    private Parser parser;
    private Project project;

    public ProjectHelperImpl() {
        Target target = new Target();
        this.implicitTarget = target;
        target.setName("");
    }

    @Override // org.apache.tools.ant.ProjectHelper
    public void parse(Project project, Object obj) throws BuildException {
        if (!(obj instanceof File)) {
            throw new BuildException("Only File source supported by default plugin");
        }
        File file = (File) obj;
        this.project = project;
        this.buildFile = new File(file.getAbsolutePath());
        this.buildFileParent = new File(this.buildFile.getParent());
        try {
            this.parser = JAXPUtils.getParser();
        } catch (BuildException unused) {
            this.parser = new XMLReaderAdapter(JAXPUtils.getXMLReader());
        }
        try {
            InputStream inputStreamNewInputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
            try {
                String uri = FILE_UTILS.toURI(file.getAbsolutePath());
                InputSource inputSource = new InputSource(inputStreamNewInputStream);
                inputSource.setSystemId(uri);
                project.log("parsing buildfile " + file + " with URI = " + uri, 3);
                RootHandler rootHandler = new RootHandler(this);
                this.parser.setDocumentHandler(rootHandler);
                this.parser.setEntityResolver(rootHandler);
                this.parser.setErrorHandler(rootHandler);
                this.parser.setDTDHandler(rootHandler);
                this.parser.parse(inputSource);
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
            throw new BuildException(e);
        } catch (UnsupportedEncodingException e2) {
            throw new BuildException("Encoding of project file is invalid.", e2);
        } catch (IOException e3) {
            throw new BuildException("Error reading project file: " + e3.getMessage(), e3);
        } catch (SAXParseException e4) {
            Location location = new Location(e4.getSystemId(), e4.getLineNumber(), e4.getColumnNumber());
            Exception exception = e4.getException();
            if (exception instanceof BuildException) {
                BuildException buildException = (BuildException) exception;
                if (buildException.getLocation() == Location.UNKNOWN_LOCATION) {
                    buildException.setLocation(location);
                    throw buildException;
                }
                throw buildException;
            }
            throw new BuildException(e4.getMessage(), exception, location);
        } catch (SAXException e5) {
            Exception exception2 = e5.getException();
            if (exception2 instanceof BuildException) {
                throw ((BuildException) exception2);
            }
            throw new BuildException(e5.getMessage(), exception2);
        }
    }

    static class AbstractHandler extends HandlerBase {
        ProjectHelperImpl helperImpl;
        protected DocumentHandler parentHandler;

        public AbstractHandler(ProjectHelperImpl projectHelperImpl, DocumentHandler documentHandler) {
            this.parentHandler = documentHandler;
            this.helperImpl = projectHelperImpl;
            projectHelperImpl.parser.setDocumentHandler(this);
        }

        @Override // org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void startElement(String str, AttributeList attributeList) throws SAXParseException {
            throw new SAXParseException("Unexpected element \"" + str + "\"", this.helperImpl.locator);
        }

        @Override // org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void characters(char[] cArr, int i, int i2) throws SAXParseException {
            String strTrim = new String(cArr, i, i2).trim();
            if (!strTrim.isEmpty()) {
                throw new SAXParseException("Unexpected text \"" + strTrim + "\"", this.helperImpl.locator);
            }
        }

        @Override // org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void endElement(String str) throws SAXException {
            this.helperImpl.parser.setDocumentHandler(this.parentHandler);
        }
    }

    static class RootHandler extends HandlerBase {
        ProjectHelperImpl helperImpl;

        public RootHandler(ProjectHelperImpl projectHelperImpl) {
            this.helperImpl = projectHelperImpl;
        }

        @Override // org.xml.sax.HandlerBase, org.xml.sax.EntityResolver
        public InputSource resolveEntity(String str, String str2) {
            this.helperImpl.project.log("resolving systemId: " + str2, 3);
            if (!str2.startsWith("file:")) {
                return null;
            }
            String strFromURI = ProjectHelperImpl.FILE_UTILS.fromURI(str2);
            File file = new File(strFromURI);
            if (!file.isAbsolute()) {
                file = ProjectHelperImpl.FILE_UTILS.resolveFile(this.helperImpl.buildFileParent, strFromURI);
                this.helperImpl.project.log("Warning: '" + str2 + "' in " + this.helperImpl.buildFile + " should be expressed simply as '" + strFromURI.replace('\\', FastIgnoreRule.PATH_SEPARATOR) + "' for compliance with other XML tools", 1);
            }
            try {
                InputSource inputSource = new InputSource(Files.newInputStream(file.toPath(), new OpenOption[0]));
                inputSource.setSystemId(ProjectHelperImpl.FILE_UTILS.toURI(file.getAbsolutePath()));
                return inputSource;
            } catch (IOException unused) {
                this.helperImpl.project.log(file.getAbsolutePath() + " could not be found", 1);
                return null;
            }
        }

        @Override // org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void startElement(String str, AttributeList attributeList) throws SAXParseException {
            if ("project".equals(str)) {
                new ProjectHandler(this.helperImpl, this).init(str, attributeList);
                return;
            }
            throw new SAXParseException("Config file is not of expected XML type", this.helperImpl.locator);
        }

        @Override // org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void setDocumentLocator(Locator locator) {
            this.helperImpl.locator = locator;
        }
    }

    static class ProjectHandler extends AbstractHandler {
        public ProjectHandler(ProjectHelperImpl projectHelperImpl, DocumentHandler documentHandler) {
            super(projectHelperImpl, documentHandler);
        }

        public void init(String str, AttributeList attributeList) throws SAXParseException {
            String str2 = null;
            String str3 = null;
            String str4 = null;
            String str5 = null;
            for (int i = 0; i < attributeList.getLength(); i++) {
                String name = attributeList.getName(i);
                String value = attributeList.getValue(i);
                name.hashCode();
                switch (name) {
                    case "basedir":
                        str5 = value;
                        break;
                    case "id":
                        str4 = value;
                        break;
                    case "name":
                        str3 = value;
                        break;
                    case "default":
                        str2 = value;
                        break;
                    default:
                        throw new SAXParseException("Unexpected attribute \"" + name + "\"", this.helperImpl.locator);
                }
            }
            if (str2 != null && !str2.isEmpty()) {
                this.helperImpl.project.setDefault(str2);
                if (str3 != null) {
                    this.helperImpl.project.setName(str3);
                    this.helperImpl.project.addReference(str3, this.helperImpl.project);
                }
                if (str4 != null) {
                    this.helperImpl.project.addReference(str4, this.helperImpl.project);
                }
                if (this.helperImpl.project.getProperty(MagicNames.PROJECT_BASEDIR) != null) {
                    this.helperImpl.project.setBasedir(this.helperImpl.project.getProperty(MagicNames.PROJECT_BASEDIR));
                } else if (str5 == null) {
                    this.helperImpl.project.setBasedir(this.helperImpl.buildFileParent.getAbsolutePath());
                } else if (new File(str5).isAbsolute()) {
                    this.helperImpl.project.setBasedir(str5);
                } else {
                    this.helperImpl.project.setBaseDir(ProjectHelperImpl.FILE_UTILS.resolveFile(this.helperImpl.buildFileParent, str5));
                }
                this.helperImpl.project.addTarget("", this.helperImpl.implicitTarget);
                return;
            }
            throw new BuildException("The default attribute is required");
        }

        @Override // org.apache.tools.ant.helper.ProjectHelperImpl.AbstractHandler, org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void startElement(String str, AttributeList attributeList) throws SAXParseException {
            if (!"target".equals(str)) {
                ProjectHelperImpl.handleElement(this.helperImpl, this, this.helperImpl.implicitTarget, str, attributeList);
            } else {
                handleTarget(str, attributeList);
            }
        }

        private void handleTarget(String str, AttributeList attributeList) throws SAXParseException {
            new TargetHandler(this.helperImpl, this).init(str, attributeList);
        }
    }

    static class TargetHandler extends AbstractHandler {
        private Target target;

        public TargetHandler(ProjectHelperImpl projectHelperImpl, DocumentHandler documentHandler) {
            super(projectHelperImpl, documentHandler);
        }

        public void init(String str, AttributeList attributeList) throws SAXParseException {
            String str2 = null;
            String str3 = null;
            String str4 = null;
            String str5 = null;
            String str6 = null;
            String str7 = "";
            for (int i = 0; i < attributeList.getLength(); i++) {
                String name = attributeList.getName(i);
                String value = attributeList.getValue(i);
                name.hashCode();
                switch (name) {
                    case "description":
                        str5 = value;
                        break;
                    case "unless":
                        str4 = value;
                        break;
                    case "id":
                        str6 = value;
                        break;
                    case "if":
                        str3 = value;
                        break;
                    case "name":
                        if (value.isEmpty()) {
                            throw new BuildException("name attribute must not be empty", new Location(this.helperImpl.locator));
                        }
                        str2 = value;
                        break;
                        break;
                    case "depends":
                        str7 = value;
                        break;
                    default:
                        throw new SAXParseException("Unexpected attribute \"" + name + "\"", this.helperImpl.locator);
                }
            }
            if (str2 == null) {
                throw new SAXParseException("target element appears without a name attribute", this.helperImpl.locator);
            }
            Target target = new Target();
            this.target = target;
            target.addDependency("");
            this.target.setName(str2);
            this.target.setIf(str3);
            this.target.setUnless(str4);
            this.target.setDescription(str5);
            this.helperImpl.project.addTarget(str2, this.target);
            if (str6 != null && !str6.isEmpty()) {
                this.helperImpl.project.addReference(str6, this.target);
            }
            if (str7.isEmpty()) {
                return;
            }
            this.target.setDepends(str7);
        }

        @Override // org.apache.tools.ant.helper.ProjectHelperImpl.AbstractHandler, org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void startElement(String str, AttributeList attributeList) throws SAXParseException {
            ProjectHelperImpl.handleElement(this.helperImpl, this, this.target, str, attributeList);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void handleElement(ProjectHelperImpl projectHelperImpl, DocumentHandler documentHandler, Target target, String str, AttributeList attributeList) throws SAXParseException {
        if ("description".equals(str)) {
            new DescriptionHandler(projectHelperImpl, documentHandler);
        } else if (projectHelperImpl.project.getDataTypeDefinitions().get(str) != null) {
            new DataTypeHandler(projectHelperImpl, documentHandler, target).init(str, attributeList);
        } else {
            new TaskHandler(projectHelperImpl, documentHandler, target, null, target).init(str, attributeList);
        }
    }

    static class DescriptionHandler extends AbstractHandler {
        public DescriptionHandler(ProjectHelperImpl projectHelperImpl, DocumentHandler documentHandler) {
            super(projectHelperImpl, documentHandler);
        }

        @Override // org.apache.tools.ant.helper.ProjectHelperImpl.AbstractHandler, org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void characters(char[] cArr, int i, int i2) {
            String str = new String(cArr, i, i2);
            String description = this.helperImpl.project.getDescription();
            if (description == null) {
                this.helperImpl.project.setDescription(str);
            } else {
                this.helperImpl.project.setDescription(description + str);
            }
        }
    }

    static class TaskHandler extends AbstractHandler {
        private TaskContainer container;
        private RuntimeConfigurable parentWrapper;
        private Target target;
        private Task task;
        private RuntimeConfigurable wrapper;

        public TaskHandler(ProjectHelperImpl projectHelperImpl, DocumentHandler documentHandler, TaskContainer taskContainer, RuntimeConfigurable runtimeConfigurable, Target target) {
            super(projectHelperImpl, documentHandler);
            this.wrapper = null;
            this.container = taskContainer;
            this.parentWrapper = runtimeConfigurable;
            this.target = target;
        }

        public void init(String str, AttributeList attributeList) throws SAXParseException {
            try {
                this.task = this.helperImpl.project.createTask(str);
            } catch (BuildException unused) {
            }
            if (this.task == null) {
                UnknownElement unknownElement = new UnknownElement(str);
                this.task = unknownElement;
                unknownElement.setProject(this.helperImpl.project);
                this.task.setTaskName(str);
            }
            this.task.setLocation(new Location(this.helperImpl.locator));
            this.helperImpl.configureId(this.task, attributeList);
            this.task.setOwningTarget(this.target);
            this.container.addTask(this.task);
            this.task.init();
            RuntimeConfigurable runtimeConfigurableWrapper = this.task.getRuntimeConfigurableWrapper();
            this.wrapper = runtimeConfigurableWrapper;
            runtimeConfigurableWrapper.setAttributes(attributeList);
            RuntimeConfigurable runtimeConfigurable = this.parentWrapper;
            if (runtimeConfigurable != null) {
                runtimeConfigurable.addChild(this.wrapper);
            }
        }

        @Override // org.apache.tools.ant.helper.ProjectHelperImpl.AbstractHandler, org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void characters(char[] cArr, int i, int i2) {
            this.wrapper.addText(cArr, i, i2);
        }

        @Override // org.apache.tools.ant.helper.ProjectHelperImpl.AbstractHandler, org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void startElement(String str, AttributeList attributeList) throws SAXParseException {
            if (this.task instanceof TaskContainer) {
                new TaskHandler(this.helperImpl, this, (TaskContainer) this.task, this.wrapper, this.target).init(str, attributeList);
            } else {
                new NestedElementHandler(this.helperImpl, this, this.task, this.wrapper, this.target).init(str, attributeList);
            }
        }
    }

    static class NestedElementHandler extends AbstractHandler {
        private Object child;
        private RuntimeConfigurable childWrapper;
        private Object parent;
        private RuntimeConfigurable parentWrapper;
        private Target target;

        public NestedElementHandler(ProjectHelperImpl projectHelperImpl, DocumentHandler documentHandler, Object obj, RuntimeConfigurable runtimeConfigurable, Target target) {
            super(projectHelperImpl, documentHandler);
            this.childWrapper = null;
            if (obj instanceof TypeAdapter) {
                this.parent = ((TypeAdapter) obj).getProxy();
            } else {
                this.parent = obj;
            }
            this.parentWrapper = runtimeConfigurable;
            this.target = target;
        }

        public void init(String str, AttributeList attributeList) throws SAXParseException {
            IntrospectionHelper helper = IntrospectionHelper.getHelper(this.helperImpl.project, this.parent.getClass());
            try {
                String lowerCase = str.toLowerCase(Locale.ENGLISH);
                if (!(this.parent instanceof UnknownElement)) {
                    this.child = helper.createElement(this.helperImpl.project, this.parent, lowerCase);
                } else {
                    UnknownElement unknownElement = new UnknownElement(lowerCase);
                    unknownElement.setProject(this.helperImpl.project);
                    ((UnknownElement) this.parent).addChild(unknownElement);
                    this.child = unknownElement;
                }
                this.helperImpl.configureId(this.child, attributeList);
                RuntimeConfigurable runtimeConfigurable = new RuntimeConfigurable(this.child, str);
                this.childWrapper = runtimeConfigurable;
                runtimeConfigurable.setAttributes(attributeList);
                this.parentWrapper.addChild(this.childWrapper);
            } catch (BuildException e) {
                throw new SAXParseException(e.getMessage(), this.helperImpl.locator, e);
            }
        }

        @Override // org.apache.tools.ant.helper.ProjectHelperImpl.AbstractHandler, org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void characters(char[] cArr, int i, int i2) {
            this.childWrapper.addText(cArr, i, i2);
        }

        @Override // org.apache.tools.ant.helper.ProjectHelperImpl.AbstractHandler, org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void startElement(String str, AttributeList attributeList) throws SAXParseException {
            if (this.child instanceof TaskContainer) {
                new TaskHandler(this.helperImpl, this, (TaskContainer) this.child, this.childWrapper, this.target).init(str, attributeList);
            } else {
                new NestedElementHandler(this.helperImpl, this, this.child, this.childWrapper, this.target).init(str, attributeList);
            }
        }
    }

    static class DataTypeHandler extends AbstractHandler {
        private Object element;
        private Target target;
        private RuntimeConfigurable wrapper;

        public DataTypeHandler(ProjectHelperImpl projectHelperImpl, DocumentHandler documentHandler, Target target) {
            super(projectHelperImpl, documentHandler);
            this.wrapper = null;
            this.target = target;
        }

        public void init(String str, AttributeList attributeList) throws SAXParseException {
            try {
                Object objCreateDataType = this.helperImpl.project.createDataType(str);
                this.element = objCreateDataType;
                if (objCreateDataType == null) {
                    throw new BuildException("Unknown data type " + str);
                }
                RuntimeConfigurable runtimeConfigurable = new RuntimeConfigurable(this.element, str);
                this.wrapper = runtimeConfigurable;
                runtimeConfigurable.setAttributes(attributeList);
                this.target.addDataType(this.wrapper);
            } catch (BuildException e) {
                throw new SAXParseException(e.getMessage(), this.helperImpl.locator, e);
            }
        }

        @Override // org.apache.tools.ant.helper.ProjectHelperImpl.AbstractHandler, org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void characters(char[] cArr, int i, int i2) {
            this.wrapper.addText(cArr, i, i2);
        }

        @Override // org.apache.tools.ant.helper.ProjectHelperImpl.AbstractHandler, org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void startElement(String str, AttributeList attributeList) throws SAXParseException {
            new NestedElementHandler(this.helperImpl, this, this.element, this.wrapper, this.target).init(str, attributeList);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void configureId(Object obj, AttributeList attributeList) {
        String value = attributeList.getValue("id");
        if (value != null) {
            this.project.addReference(value, obj);
        }
    }
}
