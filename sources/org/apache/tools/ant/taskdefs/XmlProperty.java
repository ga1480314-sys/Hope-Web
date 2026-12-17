package org.apache.tools.ant.taskdefs;

import java.io.File;
import java.io.IOException;
import java.util.Arrays;
import java.util.Hashtable;
import java.util.Map;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.XMLCatalog;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.resources.FileResource;
import org.apache.tools.ant.util.FileUtils;
import org.eclipse.jgit.lib.BranchConfig;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NamedNodeMap;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.xml.sax.EntityResolver;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes2.dex */
public class XmlProperty extends Task {
    private static final String ID = "id";
    private static final String PATH = "path";
    private static final String VALUE = "value";
    private Resource src;
    private static final String REF_ID = "refid";
    private static final String LOCATION = "location";
    private static final String PATHID = "pathid";
    private static final String[] ATTRIBUTES = {"id", REF_ID, LOCATION, "value", "path", PATHID};
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private String prefix = "";
    private boolean keepRoot = true;
    private boolean validate = false;
    private boolean collapseAttributes = false;
    private boolean semanticAttributes = false;
    private boolean includeSemanticAttribute = false;
    private File rootDirectory = null;
    private Map<String, String> addedAttributes = new Hashtable();
    private XMLCatalog xmlCatalog = new XMLCatalog();
    private String delimiter = ",";

    @Override // org.apache.tools.ant.Task
    public void init() {
        super.init();
        this.xmlCatalog.setProject(getProject());
    }

    protected EntityResolver getEntityResolver() {
        return this.xmlCatalog;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        Document document;
        Resource resource = getResource();
        if (resource == null) {
            throw new BuildException("XmlProperty task requires a source resource");
        }
        try {
            log("Loading " + this.src, 3);
            if (resource.isExists()) {
                DocumentBuilderFactory documentBuilderFactoryNewInstance = DocumentBuilderFactory.newInstance();
                documentBuilderFactoryNewInstance.setValidating(this.validate);
                documentBuilderFactoryNewInstance.setNamespaceAware(false);
                DocumentBuilder documentBuilderNewDocumentBuilder = documentBuilderFactoryNewInstance.newDocumentBuilder();
                documentBuilderNewDocumentBuilder.setEntityResolver(getEntityResolver());
                FileProvider fileProvider = (FileProvider) this.src.as(FileProvider.class);
                if (fileProvider != null) {
                    document = documentBuilderNewDocumentBuilder.parse(fileProvider.getFile());
                } else {
                    document = documentBuilderNewDocumentBuilder.parse(this.src.getInputStream());
                }
                Element documentElement = document.getDocumentElement();
                this.addedAttributes = new Hashtable();
                if (this.keepRoot) {
                    addNodeRecursively(documentElement, this.prefix, null);
                    return;
                }
                NodeList childNodes = documentElement.getChildNodes();
                int length = childNodes.getLength();
                for (int i = 0; i < length; i++) {
                    addNodeRecursively(childNodes.item(i), this.prefix, null);
                }
                return;
            }
            log("Unable to find property resource: " + resource, 3);
        } catch (IOException e) {
            throw new BuildException("Failed to load " + this.src, e);
        } catch (ParserConfigurationException e2) {
            throw new BuildException(e2);
        } catch (SAXException e3) {
            Exception exception = e3.getException();
            SAXException exception2 = e3;
            if (exception != null) {
                exception2 = e3.getException();
            }
            throw new BuildException("Failed to load " + this.src, exception2);
        }
    }

    private void addNodeRecursively(Node node, String str, Object obj) {
        if (node.getNodeType() != 3) {
            if (!str.trim().isEmpty()) {
                str = str + BranchConfig.LOCAL_REPOSITORY;
            }
            str = str + node.getNodeName();
        }
        Object objProcessNode = processNode(node, str, obj);
        if (node.hasChildNodes()) {
            NodeList childNodes = node.getChildNodes();
            int length = childNodes.getLength();
            for (int i = 0; i < length; i++) {
                addNodeRecursively(childNodes.item(i), str, objProcessNode);
            }
        }
    }

    void addNodeRecursively(Node node, String str) {
        addNodeRecursively(node, str, null);
    }

    /* JADX WARN: Code duplicated, block: B:104:0x01cb  */
    /* JADX WARN: Code duplicated, block: B:107:0x01d1  */
    /* JADX WARN: Code duplicated, block: B:118:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:95:0x01b2  */
    public Object processNode(Node node, String str, Object obj) {
        String nodeValue;
        Path path;
        String nodeValue2;
        String str2 = null;
        if (node.hasAttributes()) {
            NamedNodeMap attributes = node.getAttributes();
            Node namedItem = attributes.getNamedItem("id");
            nodeValue = (!this.semanticAttributes || namedItem == null) ? null : namedItem.getNodeValue();
            path = null;
            int i = 0;
            while (i < attributes.getLength()) {
                Node nodeItem = attributes.item(i);
                if (!this.semanticAttributes) {
                    addProperty(str + getAttributeName(nodeItem), getAttributeValue(nodeItem), str2);
                    attributes = attributes;
                } else {
                    String nodeName = nodeItem.getNodeName();
                    String attributeValue = getAttributeValue(nodeItem);
                    boolean z = obj instanceof Path;
                    Path path2 = z ? (Path) obj : null;
                    if ("id".equals(nodeName)) {
                        continue;
                    } else if (path2 != null && "path".equals(nodeName)) {
                        path2.setPath(attributeValue);
                    } else if (path2 != null && z && REF_ID.equals(nodeName)) {
                        path2.setPath(attributeValue);
                    } else if (path2 != null && z && LOCATION.equals(nodeName)) {
                        path2.setLocation(resolveFile(attributeValue));
                    } else if (!PATHID.equals(nodeName)) {
                        addProperty(str + getAttributeName(nodeItem), attributeValue, nodeValue);
                    } else {
                        if (obj != null) {
                            throw new BuildException("XmlProperty does not support nested paths");
                        }
                        path = new Path(getProject());
                        getProject().addReference(attributeValue, path);
                    }
                }
                i++;
                attributes = attributes;
                str2 = null;
            }
        } else {
            nodeValue = null;
            path = null;
        }
        boolean z2 = true;
        boolean z3 = node.getNodeType() == 1 && this.semanticAttributes && node.hasAttributes() && !(node.getAttributes().getNamedItem("value") == null && node.getAttributes().getNamedItem(LOCATION) == null && node.getAttributes().getNamedItem(REF_ID) == null && node.getAttributes().getNamedItem("path") == null && node.getAttributes().getNamedItem(PATHID) == null);
        if (node.getNodeType() == 3) {
            nodeValue2 = getAttributeValue(node);
        } else {
            if (node.getNodeType() == 1 && node.getChildNodes().getLength() == 1 && node.getFirstChild().getNodeType() == 4) {
                nodeValue2 = node.getFirstChild().getNodeValue();
                if (!nodeValue2.isEmpty() || z3) {
                }
            } else if ((node.getNodeType() == 1 && node.getChildNodes().getLength() == 0 && !z3) || (node.getNodeType() == 1 && node.getChildNodes().getLength() == 1 && node.getFirstChild().getNodeType() == 3 && node.getFirstChild().getNodeValue().isEmpty() && !z3)) {
                nodeValue2 = "";
            } else {
                z2 = false;
                nodeValue2 = null;
            }
            if (nodeValue2 != null) {
                if (this.semanticAttributes && nodeValue == null && (obj instanceof String)) {
                    nodeValue = (String) obj;
                }
                if (nodeValue2.trim().isEmpty() || z2) {
                    addProperty(str, nodeValue2, nodeValue);
                }
            }
            if (path != null) {
                return path;
            }
            return nodeValue;
        }
        z2 = false;
        if (nodeValue2 != null) {
            if (this.semanticAttributes) {
                nodeValue = (String) obj;
            }
            if (nodeValue2.trim().isEmpty()) {
                addProperty(str, nodeValue2, nodeValue);
            } else {
                addProperty(str, nodeValue2, nodeValue);
            }
        }
        if (path != null) {
            return path;
        }
        return nodeValue;
    }

    private void addProperty(String str, String str2, String str3) {
        String str4 = str + ":" + str2;
        if (str3 != null) {
            str4 = str4 + "(id=" + str3 + ")";
        }
        log(str4, 4);
        if (this.addedAttributes.containsKey(str)) {
            str2 = this.addedAttributes.get(str) + getDelimiter() + str2;
            getProject().setProperty(str, str2);
            this.addedAttributes.put(str, str2);
        } else if (getProject().getProperty(str) == null) {
            getProject().setNewProperty(str, str2);
            this.addedAttributes.put(str, str2);
        } else {
            log("Override ignored for property " + str, 3);
        }
        if (str3 != null) {
            getProject().addReference(str3, str2);
        }
    }

    private String getAttributeName(Node node) {
        String nodeName = node.getNodeName();
        if (!this.semanticAttributes) {
            return (this.collapseAttributes ? new StringBuilder(BranchConfig.LOCAL_REPOSITORY).append(nodeName) : new StringBuilder("(").append(nodeName).append(")")).toString();
        }
        if (REF_ID.equals(nodeName)) {
            return "";
        }
        return (!isSemanticAttribute(nodeName) || this.includeSemanticAttribute) ? BranchConfig.LOCAL_REPOSITORY + nodeName : "";
    }

    private static boolean isSemanticAttribute(String str) {
        return Arrays.asList(ATTRIBUTES).contains(str);
    }

    private String getAttributeValue(Node node) {
        Object reference;
        String strTrim = node.getNodeValue().trim();
        if (this.semanticAttributes) {
            String nodeName = node.getNodeName();
            strTrim = getProject().replaceProperties(strTrim);
            if (LOCATION.equals(nodeName)) {
                return resolveFile(strTrim).getPath();
            }
            if (REF_ID.equals(nodeName) && (reference = getProject().getReference(strTrim)) != null) {
                return reference.toString();
            }
        }
        return strTrim;
    }

    public void setFile(File file) {
        setSrcResource(new FileResource(file));
    }

    public void setSrcResource(Resource resource) {
        if (resource.isDirectory()) {
            throw new BuildException("the source can't be a directory");
        }
        if (resource.as(FileProvider.class) != null || supportsNonFileResources()) {
            this.src = resource;
            return;
        }
        throw new BuildException("Only FileSystem resources are supported.");
    }

    public void addConfigured(ResourceCollection resourceCollection) {
        if (resourceCollection.size() != 1) {
            throw new BuildException("only single argument resource collections are supported as archives");
        }
        setSrcResource(resourceCollection.iterator().next());
    }

    public void setPrefix(String str) {
        this.prefix = str.trim();
    }

    public void setKeeproot(boolean z) {
        this.keepRoot = z;
    }

    public void setValidate(boolean z) {
        this.validate = z;
    }

    public void setCollapseAttributes(boolean z) {
        this.collapseAttributes = z;
    }

    public void setSemanticAttributes(boolean z) {
        this.semanticAttributes = z;
    }

    public void setRootDirectory(File file) {
        this.rootDirectory = file;
    }

    public void setIncludeSemanticAttribute(boolean z) {
        this.includeSemanticAttribute = z;
    }

    public void addConfiguredXMLCatalog(XMLCatalog xMLCatalog) {
        this.xmlCatalog.addConfiguredXMLCatalog(xMLCatalog);
    }

    protected File getFile() {
        FileProvider fileProvider = (FileProvider) this.src.as(FileProvider.class);
        if (fileProvider != null) {
            return fileProvider.getFile();
        }
        return null;
    }

    protected Resource getResource() {
        File file = getFile();
        FileProvider fileProvider = (FileProvider) this.src.as(FileProvider.class);
        if (file == null) {
            return this.src;
        }
        return (fileProvider == null || !fileProvider.getFile().equals(file)) ? new FileResource(file) : this.src;
    }

    protected String getPrefix() {
        return this.prefix;
    }

    protected boolean getKeeproot() {
        return this.keepRoot;
    }

    protected boolean getValidate() {
        return this.validate;
    }

    protected boolean getCollapseAttributes() {
        return this.collapseAttributes;
    }

    protected boolean getSemanticAttributes() {
        return this.semanticAttributes;
    }

    protected File getRootDirectory() {
        return this.rootDirectory;
    }

    @Deprecated
    protected boolean getIncludeSementicAttribute() {
        return getIncludeSemanticAttribute();
    }

    protected boolean getIncludeSemanticAttribute() {
        return this.includeSemanticAttribute;
    }

    private File resolveFile(String str) {
        FileUtils fileUtils = FILE_UTILS;
        File baseDir = this.rootDirectory;
        if (baseDir == null) {
            baseDir = getProject().getBaseDir();
        }
        return fileUtils.resolveFile(baseDir, str);
    }

    protected boolean supportsNonFileResources() {
        return getClass().equals(XmlProperty.class);
    }

    public String getDelimiter() {
        return this.delimiter;
    }

    public void setDelimiter(String str) {
        this.delimiter = str;
    }
}
