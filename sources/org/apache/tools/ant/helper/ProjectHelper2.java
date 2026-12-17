package org.apache.tools.ant.helper;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLConnection;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Stack;
import org.apache.commons.text.StringSubstitutor;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.ExtensionPoint;
import org.apache.tools.ant.Location;
import org.apache.tools.ant.MagicNames;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.ProjectHelper;
import org.apache.tools.ant.RuntimeConfigurable;
import org.apache.tools.ant.Target;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.UnknownElement;
import org.apache.tools.ant.launch.Locator;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.resources.URLProvider;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.JAXPUtils;
import org.apache.tools.zip.ZipFile;
import org.eclipse.jgit.ignore.FastIgnoreRule;
import org.xml.sax.Attributes;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;
import org.xml.sax.SAXParseException;
import org.xml.sax.XMLReader;
import org.xml.sax.helpers.DefaultHandler;

/* JADX INFO: loaded from: classes2.dex */
public class ProjectHelper2 extends ProjectHelper {
    private static final String REFID_CONTEXT = "ant.parsing.context";
    public static final String REFID_TARGETS = "ant.targets";
    private static AntHandler elementHandler = new ElementHandler();
    private static AntHandler targetHandler = new TargetHandler();
    private static AntHandler mainHandler = new MainHandler();
    private static AntHandler projectHandler = new ProjectHandler();
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();

    @Override // org.apache.tools.ant.ProjectHelper
    public boolean canParseAntlibDescriptor(Resource resource) {
        return true;
    }

    @Override // org.apache.tools.ant.ProjectHelper
    public UnknownElement parseAntlibDescriptor(Project project, Resource resource) {
        URLProvider uRLProvider = (URLProvider) resource.as(URLProvider.class);
        if (uRLProvider == null) {
            throw new BuildException("Unsupported resource type: " + resource);
        }
        return parseUnknownElement(project, uRLProvider.getURL());
    }

    public UnknownElement parseUnknownElement(Project project, URL url) throws Throwable {
        Target target = new Target();
        target.setProject(project);
        AntXMLContext antXMLContext = new AntXMLContext(project);
        antXMLContext.addTarget(target);
        antXMLContext.setImplicitTarget(target);
        parse(antXMLContext.getProject(), url, new RootHandler(antXMLContext, elementHandler));
        Task[] tasks = target.getTasks();
        if (tasks.length != 1) {
            throw new BuildException("No tasks defined");
        }
        return (UnknownElement) tasks[0];
    }

    @Override // org.apache.tools.ant.ProjectHelper
    public void parse(Project project, Object obj) throws Throwable {
        getImportStack().addElement(obj);
        AntXMLContext antXMLContext = (AntXMLContext) project.getReference(REFID_CONTEXT);
        if (antXMLContext == null) {
            antXMLContext = new AntXMLContext(project);
            project.addReference(REFID_CONTEXT, antXMLContext);
            project.addReference(REFID_TARGETS, antXMLContext.getTargets());
        }
        if (getImportStack().size() > 1) {
            antXMLContext.setIgnoreProjectTag(true);
            Target currentTarget = antXMLContext.getCurrentTarget();
            Target implicitTarget = antXMLContext.getImplicitTarget();
            Map<String, Target> currentTargets = antXMLContext.getCurrentTargets();
            try {
                Target target = new Target();
                target.setProject(project);
                target.setName("");
                antXMLContext.setCurrentTarget(target);
                antXMLContext.setCurrentTargets(new HashMap());
                antXMLContext.setImplicitTarget(target);
                parse(project, obj, new RootHandler(antXMLContext, mainHandler));
                target.execute();
                return;
            } finally {
                antXMLContext.setCurrentTarget(currentTarget);
                antXMLContext.setImplicitTarget(implicitTarget);
                antXMLContext.setCurrentTargets(currentTargets);
            }
        }
        antXMLContext.setCurrentTargets(new HashMap());
        parse(project, obj, new RootHandler(antXMLContext, mainHandler));
        antXMLContext.getImplicitTarget().execute();
        resolveExtensionOfAttributes(project);
    }

    /* JADX WARN: Code duplicated, block: B:103:0x01c0  */
    /* JADX WARN: Code duplicated, block: B:105:0x005b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:20:0x0047  */
    /* JADX WARN: Code duplicated, block: B:21:0x0059 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:26:0x006f A[Catch: all -> 0x0115, IOException -> 0x0119, UnsupportedEncodingException -> 0x013c, FileNotFoundException -> 0x0157, SAXException -> 0x015f, SAXParseException -> 0x017a, TryCatch #6 {FileNotFoundException -> 0x0157, UnsupportedEncodingException -> 0x013c, IOException -> 0x0119, SAXParseException -> 0x017a, SAXException -> 0x015f, all -> 0x0115, blocks: (B:24:0x0068, B:26:0x006f, B:27:0x0088, B:31:0x009d, B:35:0x00b7), top: B:107:0x0068 }] */
    /* JADX WARN: Code duplicated, block: B:27:0x0088 A[Catch: all -> 0x0115, IOException -> 0x0119, UnsupportedEncodingException -> 0x013c, FileNotFoundException -> 0x0157, SAXException -> 0x015f, SAXParseException -> 0x017a, TryCatch #6 {FileNotFoundException -> 0x0157, UnsupportedEncodingException -> 0x013c, IOException -> 0x0119, SAXParseException -> 0x017a, SAXException -> 0x015f, all -> 0x0115, blocks: (B:24:0x0068, B:26:0x006f, B:27:0x0088, B:31:0x009d, B:35:0x00b7), top: B:107:0x0068 }] */
    /* JADX WARN: Code duplicated, block: B:29:0x009a  */
    /* JADX WARN: Code duplicated, block: B:35:0x00b7 A[Catch: all -> 0x0115, IOException -> 0x0119, UnsupportedEncodingException -> 0x013c, FileNotFoundException -> 0x0157, SAXException -> 0x015f, SAXParseException -> 0x017a, TRY_ENTER, TRY_LEAVE, TryCatch #6 {FileNotFoundException -> 0x0157, UnsupportedEncodingException -> 0x013c, IOException -> 0x0119, SAXParseException -> 0x017a, SAXException -> 0x015f, all -> 0x0115, blocks: (B:24:0x0068, B:26:0x006f, B:27:0x0088, B:31:0x009d, B:35:0x00b7), top: B:107:0x0068 }] */
    /* JADX WARN: Code duplicated, block: B:39:0x00cc A[Catch: IOException -> 0x010b, UnsupportedEncodingException -> 0x010d, FileNotFoundException -> 0x010f, SAXException -> 0x0111, SAXParseException -> 0x0113, all -> 0x01b1, TryCatch #3 {all -> 0x01b1, blocks: (B:37:0x00c5, B:39:0x00cc, B:40:0x00cf, B:44:0x00e9, B:33:0x00aa, B:61:0x011b, B:62:0x013b, B:65:0x013e, B:66:0x0156, B:69:0x0159, B:70:0x015e, B:73:0x0161, B:75:0x0169, B:79:0x0173, B:80:0x0176, B:81:0x0177, B:82:0x0179, B:85:0x017c, B:87:0x0195, B:89:0x019f, B:90:0x01a2, B:91:0x01a3, B:95:0x01ad, B:96:0x01b0), top: B:107:0x0068 }] */
    /* JADX WARN: Code duplicated, block: B:42:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:43:0x00e7  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v22 */
    /* JADX WARN: Type inference failed for: r6v6, types: [java.net.URL] */
    /* JADX WARN: Type inference failed for: r6v7 */
    public void parse(Project project, Object obj, RootHandler rootHandler) throws Throwable {
        File file;
        ZipFile zipFile;
        URL url;
        String string;
        String string2;
        ZipFile zipFile2;
        InputStream inputStream;
        InputSource inputSource;
        String str;
        AntXMLContext antXMLContext = rootHandler.context;
        try {
            try {
                if (obj instanceof File) {
                    file = (File) obj;
                } else {
                    if (obj instanceof URL) {
                        url = (URL) obj;
                    } else {
                        if (obj instanceof Resource) {
                            Resource resource = (Resource) obj;
                            FileProvider fileProvider = (FileProvider) resource.as(FileProvider.class);
                            if (fileProvider != null) {
                                file = fileProvider.getFile();
                            } else {
                                URLProvider uRLProvider = (URLProvider) resource.as(URLProvider.class);
                                if (uRLProvider != null) {
                                    url = uRLProvider.getURL();
                                }
                                if (file != null) {
                                    file = FILE_UTILS.normalize(file.getAbsolutePath());
                                    antXMLContext.setBuildFile(file);
                                    string = file.toString();
                                } else if (zipFile != 0) {
                                    try {
                                        antXMLContext.setBuildFile((File) null);
                                        antXMLContext.setBuildFile((URL) zipFile);
                                        string = zipFile.toString();
                                    } catch (MalformedURLException e) {
                                        throw new BuildException(e);
                                    }
                                } else {
                                    throw new BuildException("Source " + obj.getClass().getName() + " not supported by this plugin");
                                }
                                XMLReader namespaceXMLReader = JAXPUtils.getNamespaceXMLReader();
                                if (file != null) {
                                    String uri = FILE_UTILS.toURI(file.getAbsolutePath());
                                    inputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
                                    string2 = uri;
                                    zipFile2 = null;
                                } else {
                                    string2 = zipFile.toString();
                                    int iIndexOf = string2.indexOf("!/");
                                    if (!string2.startsWith("jar:file") && iIndexOf > -1) {
                                        zipFile2 = new ZipFile(Locator.fromJarURI(string2), "UTF-8");
                                        try {
                                            inputStream = zipFile2.getInputStream(zipFile2.getEntry(string2.substring(iIndexOf + 2)));
                                        } catch (FileNotFoundException e2) {
                                            e = e2;
                                            throw new BuildException(e);
                                        } catch (UnsupportedEncodingException e3) {
                                            e = e3;
                                            throw new BuildException("Encoding of project file " + string + " is invalid.", e);
                                        } catch (IOException e4) {
                                            e = e4;
                                            throw new BuildException("Error reading project file " + string + ": " + e.getMessage(), e);
                                        } catch (SAXParseException e5) {
                                            e = e5;
                                            Location location = new Location(e.getSystemId(), e.getLineNumber(), e.getColumnNumber());
                                            Exception exception = e.getException();
                                            if (exception instanceof BuildException) {
                                                BuildException buildException = (BuildException) exception;
                                                if (buildException.getLocation() == Location.UNKNOWN_LOCATION) {
                                                    buildException.setLocation(location);
                                                    throw buildException;
                                                }
                                                throw buildException;
                                            }
                                            String message = e.getMessage();
                                            if (exception != null) {
                                                e = exception;
                                            }
                                            throw new BuildException(message, e, location);
                                        } catch (SAXException e6) {
                                            e = e6;
                                            Exception exception2 = e.getException();
                                            if (exception2 instanceof BuildException) {
                                                throw ((BuildException) exception2);
                                            }
                                            String message2 = e.getMessage();
                                            if (exception2 != null) {
                                                e = exception2;
                                            }
                                            throw new BuildException(message2, e);
                                        }
                                    } else {
                                        URLConnection uRLConnectionOpenConnection = zipFile.openConnection();
                                        uRLConnectionOpenConnection.setUseCaches(false);
                                        InputStream inputStream2 = uRLConnectionOpenConnection.getInputStream();
                                        zipFile2 = null;
                                        inputStream = inputStream2;
                                    }
                                }
                                inputSource = new InputSource(inputStream);
                                if (string2 != null) {
                                    inputSource.setSystemId(string2);
                                }
                                StringBuilder sbAppend = new StringBuilder("parsing buildfile ").append(string).append(" with URI = ").append(string2);
                                if (zipFile2 != null) {
                                    str = " from a zip file";
                                } else {
                                    str = "";
                                }
                                project.log(sbAppend.append(str).toString(), 3);
                                namespaceXMLReader.setContentHandler(rootHandler);
                                namespaceXMLReader.setEntityResolver(rootHandler);
                                namespaceXMLReader.setErrorHandler(rootHandler);
                                namespaceXMLReader.setDTDHandler(rootHandler);
                                namespaceXMLReader.parse(inputSource);
                                FileUtils.close(inputStream);
                                ZipFile.closeQuietly(zipFile2);
                                return;
                            }
                        }
                        file = null;
                        zipFile = 0;
                        if (file != null) {
                            file = FILE_UTILS.normalize(file.getAbsolutePath());
                            antXMLContext.setBuildFile(file);
                            string = file.toString();
                        } else if (zipFile != 0) {
                            antXMLContext.setBuildFile((File) null);
                            antXMLContext.setBuildFile((URL) zipFile);
                            string = zipFile.toString();
                        } else {
                            throw new BuildException("Source " + obj.getClass().getName() + " not supported by this plugin");
                        }
                        XMLReader namespaceXMLReader2 = JAXPUtils.getNamespaceXMLReader();
                        if (file != null) {
                            String uri2 = FILE_UTILS.toURI(file.getAbsolutePath());
                            inputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
                            string2 = uri2;
                            zipFile2 = null;
                        } else {
                            string2 = zipFile.toString();
                            int iIndexOf2 = string2.indexOf("!/");
                            if (!string2.startsWith("jar:file")) {
                                URLConnection uRLConnectionOpenConnection2 = zipFile.openConnection();
                                uRLConnectionOpenConnection2.setUseCaches(false);
                                InputStream inputStream3 = uRLConnectionOpenConnection2.getInputStream();
                                zipFile2 = null;
                                inputStream = inputStream3;
                            } else {
                                URLConnection uRLConnectionOpenConnection3 = zipFile.openConnection();
                                uRLConnectionOpenConnection3.setUseCaches(false);
                                InputStream inputStream4 = uRLConnectionOpenConnection3.getInputStream();
                                zipFile2 = null;
                                inputStream = inputStream4;
                            }
                        }
                        inputSource = new InputSource(inputStream);
                        if (string2 != null) {
                            inputSource.setSystemId(string2);
                        }
                        StringBuilder sbAppend2 = new StringBuilder("parsing buildfile ").append(string).append(" with URI = ").append(string2);
                        if (zipFile2 != null) {
                            str = " from a zip file";
                        } else {
                            str = "";
                        }
                        project.log(sbAppend2.append(str).toString(), 3);
                        namespaceXMLReader2.setContentHandler(rootHandler);
                        namespaceXMLReader2.setEntityResolver(rootHandler);
                        namespaceXMLReader2.setErrorHandler(rootHandler);
                        namespaceXMLReader2.setDTDHandler(rootHandler);
                        namespaceXMLReader2.parse(inputSource);
                        FileUtils.close(inputStream);
                        ZipFile.closeQuietly(zipFile2);
                        return;
                    }
                    zipFile = url;
                    file = null;
                    if (file != null) {
                        file = FILE_UTILS.normalize(file.getAbsolutePath());
                        antXMLContext.setBuildFile(file);
                        string = file.toString();
                    } else if (zipFile != 0) {
                        antXMLContext.setBuildFile((File) null);
                        antXMLContext.setBuildFile((URL) zipFile);
                        string = zipFile.toString();
                    } else {
                        throw new BuildException("Source " + obj.getClass().getName() + " not supported by this plugin");
                    }
                    XMLReader namespaceXMLReader3 = JAXPUtils.getNamespaceXMLReader();
                    if (file != null) {
                        String uri3 = FILE_UTILS.toURI(file.getAbsolutePath());
                        inputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
                        string2 = uri3;
                        zipFile2 = null;
                    } else {
                        string2 = zipFile.toString();
                        int iIndexOf3 = string2.indexOf("!/");
                        if (!string2.startsWith("jar:file")) {
                            URLConnection uRLConnectionOpenConnection4 = zipFile.openConnection();
                            uRLConnectionOpenConnection4.setUseCaches(false);
                            InputStream inputStream5 = uRLConnectionOpenConnection4.getInputStream();
                            zipFile2 = null;
                            inputStream = inputStream5;
                        } else {
                            URLConnection uRLConnectionOpenConnection5 = zipFile.openConnection();
                            uRLConnectionOpenConnection5.setUseCaches(false);
                            InputStream inputStream6 = uRLConnectionOpenConnection5.getInputStream();
                            zipFile2 = null;
                            inputStream = inputStream6;
                        }
                    }
                    inputSource = new InputSource(inputStream);
                    if (string2 != null) {
                        inputSource.setSystemId(string2);
                    }
                    StringBuilder sbAppend3 = new StringBuilder("parsing buildfile ").append(string).append(" with URI = ").append(string2);
                    if (zipFile2 != null) {
                        str = " from a zip file";
                    } else {
                        str = "";
                    }
                    project.log(sbAppend3.append(str).toString(), 3);
                    namespaceXMLReader3.setContentHandler(rootHandler);
                    namespaceXMLReader3.setEntityResolver(rootHandler);
                    namespaceXMLReader3.setErrorHandler(rootHandler);
                    namespaceXMLReader3.setDTDHandler(rootHandler);
                    namespaceXMLReader3.parse(inputSource);
                    FileUtils.close(inputStream);
                    ZipFile.closeQuietly(zipFile2);
                    return;
                }
                XMLReader namespaceXMLReader4 = JAXPUtils.getNamespaceXMLReader();
                if (file != null) {
                    String uri4 = FILE_UTILS.toURI(file.getAbsolutePath());
                    inputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
                    string2 = uri4;
                    zipFile2 = null;
                } else {
                    string2 = zipFile.toString();
                    int iIndexOf4 = string2.indexOf("!/");
                    if (!string2.startsWith("jar:file")) {
                        URLConnection uRLConnectionOpenConnection6 = zipFile.openConnection();
                        uRLConnectionOpenConnection6.setUseCaches(false);
                        InputStream inputStream7 = uRLConnectionOpenConnection6.getInputStream();
                        zipFile2 = null;
                        inputStream = inputStream7;
                    } else {
                        URLConnection uRLConnectionOpenConnection7 = zipFile.openConnection();
                        uRLConnectionOpenConnection7.setUseCaches(false);
                        InputStream inputStream8 = uRLConnectionOpenConnection7.getInputStream();
                        zipFile2 = null;
                        inputStream = inputStream8;
                    }
                }
                inputSource = new InputSource(inputStream);
                if (string2 != null) {
                    inputSource.setSystemId(string2);
                }
                StringBuilder sbAppend4 = new StringBuilder("parsing buildfile ").append(string).append(" with URI = ").append(string2);
                if (zipFile2 != null) {
                    str = " from a zip file";
                } else {
                    str = "";
                }
                project.log(sbAppend4.append(str).toString(), 3);
                namespaceXMLReader4.setContentHandler(rootHandler);
                namespaceXMLReader4.setEntityResolver(rootHandler);
                namespaceXMLReader4.setErrorHandler(rootHandler);
                namespaceXMLReader4.setDTDHandler(rootHandler);
                namespaceXMLReader4.parse(inputSource);
                FileUtils.close(inputStream);
                ZipFile.closeQuietly(zipFile2);
                return;
            } catch (Throwable th) {
                th = th;
                FileUtils.close((InputStream) null);
                ZipFile.closeQuietly(zipFile);
                throw th;
            }
        } catch (FileNotFoundException e7) {
            e = e7;
        } catch (UnsupportedEncodingException e8) {
            e = e8;
        } catch (IOException e9) {
            e = e9;
        } catch (SAXParseException e10) {
            e = e10;
        } catch (SAXException e11) {
            e = e11;
        } catch (Throwable th2) {
            th = th2;
            zipFile = 0;
            FileUtils.close((InputStream) null);
            ZipFile.closeQuietly(zipFile);
            throw th;
        }
        zipFile = 0;
        if (file != null) {
            file = FILE_UTILS.normalize(file.getAbsolutePath());
            antXMLContext.setBuildFile(file);
            string = file.toString();
        } else if (zipFile != 0) {
            antXMLContext.setBuildFile((File) null);
            antXMLContext.setBuildFile((URL) zipFile);
            string = zipFile.toString();
        } else {
            throw new BuildException("Source " + obj.getClass().getName() + " not supported by this plugin");
        }
    }

    protected static AntHandler getMainHandler() {
        return mainHandler;
    }

    protected static void setMainHandler(AntHandler antHandler) {
        mainHandler = antHandler;
    }

    protected static AntHandler getProjectHandler() {
        return projectHandler;
    }

    protected static void setProjectHandler(AntHandler antHandler) {
        projectHandler = antHandler;
    }

    protected static AntHandler getTargetHandler() {
        return targetHandler;
    }

    protected static void setTargetHandler(AntHandler antHandler) {
        targetHandler = antHandler;
    }

    protected static AntHandler getElementHandler() {
        return elementHandler;
    }

    protected static void setElementHandler(AntHandler antHandler) {
        elementHandler = antHandler;
    }

    public static class AntHandler {
        protected void checkNamespace(String str) {
        }

        public void onEndChild(String str, String str2, String str3, AntXMLContext antXMLContext) throws SAXParseException {
        }

        public void onEndElement(String str, String str2, AntXMLContext antXMLContext) {
        }

        public void onStartElement(String str, String str2, String str3, Attributes attributes, AntXMLContext antXMLContext) throws SAXParseException {
        }

        public AntHandler onStartChild(String str, String str2, String str3, Attributes attributes, AntXMLContext antXMLContext) throws SAXParseException {
            throw new SAXParseException("Unexpected element \"" + str3 + " \"", antXMLContext.getLocator());
        }

        public void characters(char[] cArr, int i, int i2, AntXMLContext antXMLContext) throws SAXParseException {
            String strTrim = new String(cArr, i, i2).trim();
            if (!strTrim.isEmpty()) {
                throw new SAXParseException("Unexpected text \"" + strTrim + "\"", antXMLContext.getLocator());
            }
        }
    }

    public static class RootHandler extends DefaultHandler {
        private Stack<AntHandler> antHandlers;
        private AntXMLContext context;
        private AntHandler currentHandler;

        public RootHandler(AntXMLContext antXMLContext, AntHandler antHandler) {
            Stack<AntHandler> stack = new Stack<>();
            this.antHandlers = stack;
            this.currentHandler = antHandler;
            stack.push(antHandler);
            this.context = antXMLContext;
        }

        public AntHandler getCurrentAntHandler() {
            return this.currentHandler;
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.EntityResolver
        public InputSource resolveEntity(String str, String str2) {
            this.context.getProject().log("resolving systemId: " + str2, 3);
            if (str2.startsWith("file:")) {
                String strFromURI = ProjectHelper2.FILE_UTILS.fromURI(str2);
                File file = new File(strFromURI);
                if (!file.isAbsolute()) {
                    file = ProjectHelper2.FILE_UTILS.resolveFile(this.context.getBuildFileParent(), strFromURI);
                    this.context.getProject().log("Warning: '" + str2 + "' in " + this.context.getBuildFile() + " should be expressed simply as '" + strFromURI.replace('\\', FastIgnoreRule.PATH_SEPARATOR) + "' for compliance with other XML tools", 1);
                }
                this.context.getProject().log("file=" + file, 4);
                try {
                    InputSource inputSource = new InputSource(Files.newInputStream(file.toPath(), new OpenOption[0]));
                    inputSource.setSystemId(ProjectHelper2.FILE_UTILS.toURI(file.getAbsolutePath()));
                    return inputSource;
                } catch (IOException unused) {
                    this.context.getProject().log(file.getAbsolutePath() + " could not be found", 1);
                }
            }
            this.context.getProject().log("could not resolve systemId", 4);
            return null;
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public void startElement(String str, String str2, String str3, Attributes attributes) throws SAXParseException {
            AntHandler antHandlerOnStartChild = this.currentHandler.onStartChild(str, str2, str3, attributes, this.context);
            this.antHandlers.push(this.currentHandler);
            this.currentHandler = antHandlerOnStartChild;
            antHandlerOnStartChild.onStartElement(str, str2, str3, attributes, this.context);
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public void setDocumentLocator(org.xml.sax.Locator locator) {
            this.context.setLocator(locator);
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public void endElement(String str, String str2, String str3) throws SAXException {
            this.currentHandler.onEndElement(str, str2, this.context);
            AntHandler antHandlerPop = this.antHandlers.pop();
            this.currentHandler = antHandlerPop;
            if (antHandlerPop != null) {
                antHandlerPop.onEndChild(str, str2, str3, this.context);
            }
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public void characters(char[] cArr, int i, int i2) throws SAXParseException {
            this.currentHandler.characters(cArr, i, i2, this.context);
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public void startPrefixMapping(String str, String str2) {
            this.context.startPrefixMapping(str, str2);
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public void endPrefixMapping(String str) {
            this.context.endPrefixMapping(str);
        }
    }

    public static class MainHandler extends AntHandler {
        @Override // org.apache.tools.ant.helper.ProjectHelper2.AntHandler
        public AntHandler onStartChild(String str, String str2, String str3, Attributes attributes, AntXMLContext antXMLContext) throws SAXParseException {
            if ("project".equals(str2) && (str.isEmpty() || str.equals(ProjectHelper.ANT_CORE_URI))) {
                return ProjectHelper2.projectHandler;
            }
            if (str2.equals(str3)) {
                throw new SAXParseException("Unexpected element \"{" + str + StringSubstitutor.DEFAULT_VAR_END + str2 + "\" {antlib:org.apache.tools.ant}" + str2, antXMLContext.getLocator());
            }
            throw new SAXParseException("Unexpected element \"" + str3 + "\" " + str2, antXMLContext.getLocator());
        }
    }

    public static class ProjectHandler extends AntHandler {
        @Override // org.apache.tools.ant.helper.ProjectHelper2.AntHandler
        public void onStartElement(String str, String str2, String str3, Attributes attributes, AntXMLContext antXMLContext) throws SAXParseException {
            Object url;
            Object buildFileURL;
            Project project = antXMLContext.getProject();
            antXMLContext.getImplicitTarget().setLocation(new Location(antXMLContext.getLocator()));
            String str4 = null;
            boolean z = false;
            for (int i = 0; i < attributes.getLength(); i++) {
                String uri = attributes.getURI(i);
                if (uri == null || uri.isEmpty() || uri.equals(str)) {
                    String value = attributes.getValue(i);
                    String localName = attributes.getLocalName(i);
                    localName.hashCode();
                    switch (localName) {
                        case "basedir":
                            if (antXMLContext.isIgnoringProjectTag()) {
                                break;
                            } else {
                                str4 = value;
                                break;
                            }
                            break;
                        case "id":
                            if (value != null && !antXMLContext.isIgnoringProjectTag()) {
                                project.addReference(value, project);
                                break;
                            } else {
                                break;
                            }
                            break;
                        case "name":
                            if (value != null) {
                                antXMLContext.setCurrentProjectName(value);
                                if (!antXMLContext.isIgnoringProjectTag()) {
                                    project.setName(value);
                                    project.addReference(value, project);
                                } else if (ProjectHelper.isInIncludeMode() && !value.isEmpty() && ProjectHelper.getCurrentTargetPrefix() != null && ProjectHelper.getCurrentTargetPrefix().endsWith(ProjectHelper.USE_PROJECT_NAME_AS_TARGET_PREFIX)) {
                                    ProjectHelper.setCurrentTargetPrefix(ProjectHelper.getCurrentTargetPrefix().replace(ProjectHelper.USE_PROJECT_NAME_AS_TARGET_PREFIX, value));
                                }
                                z = true;
                                break;
                            } else {
                                break;
                            }
                            break;
                        case "default":
                            if (value != null && !value.isEmpty() && !antXMLContext.isIgnoringProjectTag()) {
                                project.setDefault(value);
                                break;
                            } else {
                                break;
                            }
                            break;
                        default:
                            throw new SAXParseException("Unexpected attribute \"" + attributes.getQName(i) + "\"", antXMLContext.getLocator());
                    }
                }
            }
            String str5 = "ant.file." + antXMLContext.getCurrentProjectName();
            String property = project.getProperty(str5);
            String str6 = "ant.file.type." + antXMLContext.getCurrentProjectName();
            String property2 = project.getProperty(str6);
            if (property != null && z) {
                if ("url".equals(property2)) {
                    try {
                        url = new URL(property);
                        buildFileURL = antXMLContext.getBuildFileURL();
                    } catch (MalformedURLException e) {
                        throw new BuildException("failed to parse " + property + " as URL while looking at a duplicate project name.", e);
                    }
                } else {
                    url = new File(property);
                    buildFileURL = antXMLContext.getBuildFile();
                }
                if (antXMLContext.isIgnoringProjectTag() && !url.equals(buildFileURL)) {
                    project.log("Duplicated project name in import. Project " + antXMLContext.getCurrentProjectName() + " defined first in " + property + " and again in " + buildFileURL, 1);
                }
            }
            if (z) {
                if (antXMLContext.getBuildFile() != null) {
                    project.setUserProperty(str5, antXMLContext.getBuildFile().toString());
                    project.setUserProperty(str6, "file");
                } else if (antXMLContext.getBuildFileURL() != null) {
                    project.setUserProperty(str5, antXMLContext.getBuildFileURL().toString());
                    project.setUserProperty(str6, "url");
                }
            }
            if (antXMLContext.isIgnoringProjectTag()) {
                return;
            }
            if (project.getProperty(MagicNames.PROJECT_BASEDIR) != null) {
                project.setBasedir(project.getProperty(MagicNames.PROJECT_BASEDIR));
            } else if (str4 == null) {
                project.setBasedir(antXMLContext.getBuildFileParent().getAbsolutePath());
            } else if (!new File(str4).isAbsolute()) {
                project.setBaseDir(ProjectHelper2.FILE_UTILS.resolveFile(antXMLContext.getBuildFileParent(), str4));
            } else {
                project.setBasedir(str4);
            }
            project.addTarget("", antXMLContext.getImplicitTarget());
            antXMLContext.setCurrentTarget(antXMLContext.getImplicitTarget());
        }

        @Override // org.apache.tools.ant.helper.ProjectHelper2.AntHandler
        public AntHandler onStartChild(String str, String str2, String str3, Attributes attributes, AntXMLContext antXMLContext) throws SAXParseException {
            return (("target".equals(str2) || "extension-point".equals(str2)) && (str.isEmpty() || str.equals(ProjectHelper.ANT_CORE_URI))) ? ProjectHelper2.targetHandler : ProjectHelper2.elementHandler;
        }
    }

    public static class TargetHandler extends AntHandler {
        @Override // org.apache.tools.ant.helper.ProjectHelper2.AntHandler
        public void onStartElement(String str, String str2, String str3, Attributes attributes, AntXMLContext antXMLContext) throws SAXParseException {
            String targetPrefix;
            boolean z;
            Target target;
            Project project = antXMLContext.getProject();
            Target target2 = "target".equals(str2) ? new Target() : new ExtensionPoint();
            target2.setProject(project);
            target2.setLocation(new Location(antXMLContext.getLocator()));
            antXMLContext.addTarget(target2);
            String str4 = "";
            String str5 = null;
            String str6 = null;
            ProjectHelper.OnMissingExtensionPoint onMissingExtensionPointValueOf = null;
            for (int i = 0; i < attributes.getLength(); i++) {
                String uri = attributes.getURI(i);
                if (uri != null && !uri.isEmpty()) {
                    if (!uri.equals(str)) {
                        continue;
                    }
                }
                String value = attributes.getValue(i);
                String localName = attributes.getLocalName(i);
                localName.hashCode();
                switch (localName) {
                    case "description":
                        target2.setDescription(value);
                        break;
                    case "unless":
                        target2.setUnless(value);
                        break;
                    case "extensionOf":
                        str6 = value;
                        break;
                    case "id":
                        if (value != null && !value.isEmpty()) {
                            antXMLContext.getProject().addReference(value, target2);
                            break;
                        } else {
                            break;
                        }
                        break;
                    case "if":
                        target2.setIf(value);
                        break;
                    case "name":
                        if (value.isEmpty()) {
                            throw new BuildException("name attribute must not be empty");
                        }
                        str5 = value;
                        break;
                        break;
                    case "depends":
                        str4 = value;
                        break;
                    case "onMissingExtensionPoint":
                        try {
                            onMissingExtensionPointValueOf = ProjectHelper.OnMissingExtensionPoint.valueOf(value);
                            break;
                        } catch (IllegalArgumentException unused) {
                            throw new BuildException("Invalid onMissingExtensionPoint " + value);
                        }
                        break;
                    default:
                        throw new SAXParseException("Unexpected attribute \"" + attributes.getQName(i) + "\"", antXMLContext.getLocator());
                }
            }
            if (str5 == null) {
                throw new SAXParseException("target element appears without a name attribute", antXMLContext.getLocator());
            }
            boolean z2 = antXMLContext.isIgnoringProjectTag() && ProjectHelper.isInIncludeMode();
            String currentPrefixSeparator = ProjectHelper.getCurrentPrefixSeparator();
            if (z2) {
                targetPrefix = getTargetPrefix(antXMLContext);
                if (targetPrefix == null) {
                    throw new BuildException("can't include build file " + antXMLContext.getBuildFileURL() + ", no as attribute has been given and the project tag doesn't specify a name attribute");
                }
                str5 = targetPrefix + currentPrefixSeparator + str5;
            } else {
                targetPrefix = null;
            }
            if (antXMLContext.getCurrentTargets().get(str5) != null) {
                throw new BuildException("Duplicate target '" + str5 + "'", target2.getLocation());
            }
            if (project.getTargets().containsKey(str5)) {
                project.log("Already defined in main or a previous import, ignore " + str5, 3);
                z = false;
            } else {
                target2.setName(str5);
                antXMLContext.getCurrentTargets().put(str5, target2);
                project.addOrReplaceTarget(str5, target2);
                z = true;
            }
            if (!str4.isEmpty()) {
                if (!z2) {
                    target2.setDepends(str4);
                } else {
                    Iterator<String> it = Target.parseDepends(str4, str5, "depends").iterator();
                    while (it.hasNext()) {
                        target2.addDependency(targetPrefix + currentPrefixSeparator + it.next());
                    }
                }
            }
            if (!z2 && antXMLContext.isIgnoringProjectTag() && (targetPrefix = getTargetPrefix(antXMLContext)) != null) {
                String str7 = targetPrefix + currentPrefixSeparator + str5;
                if (z) {
                    target = "target".equals(str2) ? new Target(target2) : new ExtensionPoint(target2);
                } else {
                    target = target2;
                }
                target.setName(str7);
                antXMLContext.getCurrentTargets().put(str7, target);
                project.addOrReplaceTarget(str7, target);
            }
            if (onMissingExtensionPointValueOf != null && str6 == null) {
                throw new BuildException("onMissingExtensionPoint attribute cannot be specified unless extensionOf is specified", target2.getLocation());
            }
            if (str6 != null) {
                ProjectHelper projectHelper = (ProjectHelper) antXMLContext.getProject().getReference("ant.projectHelper");
                for (String str8 : Target.parseDepends(str6, str5, "extensionOf")) {
                    if (onMissingExtensionPointValueOf == null) {
                        onMissingExtensionPointValueOf = ProjectHelper.OnMissingExtensionPoint.FAIL;
                    }
                    if (ProjectHelper.isInIncludeMode()) {
                        projectHelper.getExtensionStack().add(new String[]{str8, target2.getName(), onMissingExtensionPointValueOf.name(), targetPrefix + currentPrefixSeparator});
                    } else {
                        projectHelper.getExtensionStack().add(new String[]{str8, target2.getName(), onMissingExtensionPointValueOf.name()});
                    }
                }
            }
        }

        private String getTargetPrefix(AntXMLContext antXMLContext) {
            String currentTargetPrefix = ProjectHelper.getCurrentTargetPrefix();
            if (currentTargetPrefix != null && currentTargetPrefix.isEmpty()) {
                currentTargetPrefix = null;
            }
            if (currentTargetPrefix != null) {
                return currentTargetPrefix;
            }
            String currentProjectName = antXMLContext.getCurrentProjectName();
            if (currentProjectName == null || !currentProjectName.isEmpty()) {
                return currentProjectName;
            }
            return null;
        }

        @Override // org.apache.tools.ant.helper.ProjectHelper2.AntHandler
        public AntHandler onStartChild(String str, String str2, String str3, Attributes attributes, AntXMLContext antXMLContext) throws SAXParseException {
            return ProjectHelper2.elementHandler;
        }

        @Override // org.apache.tools.ant.helper.ProjectHelper2.AntHandler
        public void onEndElement(String str, String str2, AntXMLContext antXMLContext) {
            antXMLContext.setCurrentTarget(antXMLContext.getImplicitTarget());
        }
    }

    public static class ElementHandler extends AntHandler {
        @Override // org.apache.tools.ant.helper.ProjectHelper2.AntHandler
        public void onStartElement(String str, String str2, String str3, Attributes attributes, AntXMLContext antXMLContext) throws SAXParseException {
            RuntimeConfigurable runtimeConfigurableCurrentWrapper = antXMLContext.currentWrapper();
            Object proxy = runtimeConfigurableCurrentWrapper != null ? runtimeConfigurableCurrentWrapper.getProxy() : null;
            UnknownElement unknownElement = new UnknownElement(str2);
            unknownElement.setProject(antXMLContext.getProject());
            unknownElement.setNamespace(str);
            unknownElement.setQName(str3);
            unknownElement.setTaskType(ProjectHelper.genComponentName(unknownElement.getNamespace(), str2));
            unknownElement.setTaskName(str3);
            unknownElement.setLocation(new Location(antXMLContext.getLocator().getSystemId(), antXMLContext.getLocator().getLineNumber(), antXMLContext.getLocator().getColumnNumber()));
            unknownElement.setOwningTarget(antXMLContext.getCurrentTarget());
            if (proxy != null) {
                ((UnknownElement) proxy).addChild(unknownElement);
            } else {
                antXMLContext.getCurrentTarget().addTask(unknownElement);
            }
            antXMLContext.configureId(unknownElement, attributes);
            RuntimeConfigurable runtimeConfigurable = new RuntimeConfigurable(unknownElement, unknownElement.getTaskName());
            for (int i = 0; i < attributes.getLength(); i++) {
                String localName = attributes.getLocalName(i);
                String uri = attributes.getURI(i);
                if (uri != null && !uri.isEmpty() && !uri.equals(str)) {
                    localName = uri + ":" + attributes.getQName(i);
                }
                String value = attributes.getValue(i);
                if (ProjectHelper.ANT_TYPE.equals(localName) || (ProjectHelper.ANT_CORE_URI.equals(uri) && ProjectHelper.ANT_TYPE.equals(attributes.getLocalName(i)))) {
                    int iIndexOf = value.indexOf(":");
                    if (iIndexOf >= 0) {
                        String strSubstring = value.substring(0, iIndexOf);
                        String prefixMapping = antXMLContext.getPrefixMapping(strSubstring);
                        if (prefixMapping == null) {
                            throw new BuildException("Unable to find XML NS prefix \"" + strSubstring + "\"");
                        }
                        value = ProjectHelper.genComponentName(prefixMapping, value.substring(iIndexOf + 1));
                    }
                    localName = ProjectHelper.ANT_TYPE;
                }
                runtimeConfigurable.setAttribute(localName, value);
            }
            if (runtimeConfigurableCurrentWrapper != null) {
                runtimeConfigurableCurrentWrapper.addChild(runtimeConfigurable);
            }
            antXMLContext.pushWrapper(runtimeConfigurable);
        }

        @Override // org.apache.tools.ant.helper.ProjectHelper2.AntHandler
        public void characters(char[] cArr, int i, int i2, AntXMLContext antXMLContext) throws SAXParseException {
            antXMLContext.currentWrapper().addText(cArr, i, i2);
        }

        @Override // org.apache.tools.ant.helper.ProjectHelper2.AntHandler
        public AntHandler onStartChild(String str, String str2, String str3, Attributes attributes, AntXMLContext antXMLContext) throws SAXParseException {
            return ProjectHelper2.elementHandler;
        }

        @Override // org.apache.tools.ant.helper.ProjectHelper2.AntHandler
        public void onEndElement(String str, String str2, AntXMLContext antXMLContext) {
            antXMLContext.popWrapper();
        }
    }
}
