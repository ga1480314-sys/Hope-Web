package org.apache.tools.ant.util;

import java.io.IOException;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.StringWriter;
import java.io.Writer;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.function.Consumer;
import java.util.function.Function;
import org.w3c.dom.Attr;
import org.w3c.dom.Element;
import org.w3c.dom.NamedNodeMap;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.w3c.dom.Text;

/* JADX INFO: loaded from: classes2.dex */
public class DOMElementWriter {
    private static final int HEX = 16;
    private static final String NS = "ns";
    private static final String[] WS_ENTITIES = new String[5];
    protected String[] knownEntities;
    private XmlNamespacePolicy namespacePolicy;
    private int nextPrefix;
    private Map<String, String> nsPrefixMap;
    private Map<Element, List<String>> nsURIByElement;
    private boolean xmlDeclaration;

    public static boolean isLegalXmlCharacter(char c) {
        if (c == '\t' || c == '\n' || c == '\r') {
            return true;
        }
        if (c < ' ') {
            return false;
        }
        if (c <= 55295) {
            return true;
        }
        return c >= 57344 && c <= 65533;
    }

    static {
        for (int i = 9; i < 14; i++) {
            WS_ENTITIES[i - 9] = "&#x" + Integer.toHexString(i) + ";";
        }
    }

    public static class XmlNamespacePolicy {
        public static final XmlNamespacePolicy IGNORE = new XmlNamespacePolicy(false, false);
        public static final XmlNamespacePolicy ONLY_QUALIFY_ELEMENTS = new XmlNamespacePolicy(true, false);
        public static final XmlNamespacePolicy QUALIFY_ALL = new XmlNamespacePolicy(true, true);
        private boolean qualifyAttributes;
        private boolean qualifyElements;

        public XmlNamespacePolicy(boolean z, boolean z2) {
            this.qualifyElements = z;
            this.qualifyAttributes = z2;
        }
    }

    public DOMElementWriter() {
        this.xmlDeclaration = true;
        this.namespacePolicy = XmlNamespacePolicy.IGNORE;
        this.nsPrefixMap = new HashMap();
        this.nextPrefix = 0;
        this.nsURIByElement = new HashMap();
        this.knownEntities = new String[]{"gt", "amp", "lt", "apos", "quot"};
    }

    public DOMElementWriter(boolean z) {
        this(z, XmlNamespacePolicy.IGNORE);
    }

    public DOMElementWriter(boolean z, XmlNamespacePolicy xmlNamespacePolicy) {
        this.xmlDeclaration = true;
        this.namespacePolicy = XmlNamespacePolicy.IGNORE;
        this.nsPrefixMap = new HashMap();
        this.nextPrefix = 0;
        this.nsURIByElement = new HashMap();
        this.knownEntities = new String[]{"gt", "amp", "lt", "apos", "quot"};
        this.xmlDeclaration = z;
        this.namespacePolicy = xmlNamespacePolicy;
    }

    public void write(Element element, OutputStream outputStream) throws IOException {
        OutputStreamWriter outputStreamWriter = new OutputStreamWriter(outputStream, StandardCharsets.UTF_8);
        writeXMLDeclaration(outputStreamWriter);
        write(element, outputStreamWriter, 0, "  ");
        outputStreamWriter.flush();
    }

    public void writeXMLDeclaration(Writer writer) throws IOException {
        if (this.xmlDeclaration) {
            writer.write("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
        }
    }

    public void write(Element element, Writer writer, int i, String str) throws IOException {
        NodeList childNodes = element.getChildNodes();
        boolean z = childNodes.getLength() > 0;
        openElement(element, writer, i, str, z);
        if (z) {
            boolean z2 = false;
            for (int i2 = 0; i2 < childNodes.getLength(); i2++) {
                Node nodeItem = childNodes.item(i2);
                short nodeType = nodeItem.getNodeType();
                if (nodeType == 1) {
                    if (i2 == 0) {
                        writer.write(System.lineSeparator());
                    }
                    write((Element) nodeItem, writer, i + 1, str);
                    z2 = true;
                } else if (nodeType == 3) {
                    writer.write(encode(nodeItem.getNodeValue()));
                } else if (nodeType == 4) {
                    writer.write("<![CDATA[");
                    encodedata(writer, ((Text) nodeItem).getData());
                    writer.write("]]>");
                } else if (nodeType == 5) {
                    writer.write(38);
                    writer.write(nodeItem.getNodeName());
                    writer.write(59);
                } else if (nodeType == 7) {
                    writer.write("<?");
                    writer.write(nodeItem.getNodeName());
                    String nodeValue = nodeItem.getNodeValue();
                    if (nodeValue != null && !nodeValue.isEmpty()) {
                        writer.write(32);
                        writer.write(nodeValue);
                    }
                    writer.write("?>");
                } else if (nodeType == 8) {
                    writer.write("<!--");
                    writer.write(encode(nodeItem.getNodeValue()));
                    writer.write("-->");
                }
            }
            closeElement(element, writer, i, str, z2);
        }
    }

    public void openElement(Element element, Writer writer, int i, String str) throws IOException {
        openElement(element, writer, i, str, true);
    }

    public void openElement(Element element, Writer writer, int i, String str, boolean z) throws IOException {
        for (int i2 = 0; i2 < i; i2++) {
            writer.write(str);
        }
        writer.write("<");
        if (this.namespacePolicy.qualifyElements) {
            String namespaceURI = getNamespaceURI(element);
            String string = this.nsPrefixMap.get(namespaceURI);
            if (string == null) {
                if (this.nsPrefixMap.isEmpty()) {
                    string = "";
                } else {
                    StringBuilder sb = new StringBuilder(NS);
                    int i3 = this.nextPrefix;
                    this.nextPrefix = i3 + 1;
                    string = sb.append(i3).toString();
                }
                this.nsPrefixMap.put(namespaceURI, string);
                addNSDefinition(element, namespaceURI);
            }
            if (!string.isEmpty()) {
                writer.write(string);
                writer.write(":");
            }
        }
        writer.write(element.getTagName());
        NamedNodeMap attributes = element.getAttributes();
        for (int i4 = 0; i4 < attributes.getLength(); i4++) {
            Attr attr = (Attr) attributes.item(i4);
            writer.write(org.apache.commons.lang3.StringUtils.SPACE);
            if (this.namespacePolicy.qualifyAttributes) {
                String namespaceURI2 = getNamespaceURI(attr);
                String string2 = this.nsPrefixMap.get(namespaceURI2);
                if (string2 == null) {
                    StringBuilder sb2 = new StringBuilder(NS);
                    int i5 = this.nextPrefix;
                    this.nextPrefix = i5 + 1;
                    string2 = sb2.append(i5).toString();
                    this.nsPrefixMap.put(namespaceURI2, string2);
                    addNSDefinition(element, namespaceURI2);
                }
                writer.write(string2);
                writer.write(":");
            }
            writer.write(attr.getName());
            writer.write("=\"");
            writer.write(encodeAttributeValue(attr.getValue()));
            writer.write("\"");
        }
        List<String> list = this.nsURIByElement.get(element);
        if (list != null) {
            for (String str2 : list) {
                String str3 = this.nsPrefixMap.get(str2);
                writer.write(" xmlns");
                if (!str3.isEmpty()) {
                    writer.write(":");
                    writer.write(str3);
                }
                writer.write("=\"");
                writer.write(str2);
                writer.write("\"");
            }
        }
        if (z) {
            writer.write(">");
            return;
        }
        removeNSDefinitions(element);
        writer.write(String.format(" />%n", new Object[0]));
        writer.flush();
    }

    public void closeElement(Element element, Writer writer, int i, String str, boolean z) throws IOException {
        if (z) {
            for (int i2 = 0; i2 < i; i2++) {
                writer.write(str);
            }
        }
        writer.write("</");
        if (this.namespacePolicy.qualifyElements) {
            String str2 = this.nsPrefixMap.get(getNamespaceURI(element));
            if (str2 != null && !str2.isEmpty()) {
                writer.write(str2);
                writer.write(":");
            }
            removeNSDefinitions(element);
        }
        writer.write(element.getTagName());
        writer.write(String.format(">%n", new Object[0]));
        writer.flush();
    }

    public String encode(String str) {
        return encode(str, false);
    }

    public String encodeAttributeValue(String str) {
        return encode(str, true);
    }

    private String encode(String str, boolean z) {
        StringBuilder sb = new StringBuilder(str.length());
        for (char c : str.toCharArray()) {
            if (c == '\t' || c == '\n' || c == '\r') {
                if (z) {
                    sb.append(WS_ENTITIES[c - '\t']);
                } else {
                    sb.append(c);
                }
            } else if (c == '\"') {
                sb.append("&quot;");
            } else if (c == '<') {
                sb.append("&lt;");
            } else if (c == '>') {
                sb.append("&gt;");
            } else if (c == '&') {
                sb.append("&amp;");
            } else if (c == '\'') {
                sb.append("&apos;");
            } else if (isLegalCharacter(c)) {
                sb.append(c);
            }
        }
        return sb.substring(0);
    }

    public String encodedata(String str) {
        StringWriter stringWriter = new StringWriter();
        try {
            encodedata(stringWriter, str);
            return stringWriter.toString();
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    public void encodedata(Writer writer, String str) throws IOException {
        int length = str.length();
        int iIndexOf = str.indexOf("]]>");
        int i = 0;
        while (i < length) {
            int i2 = iIndexOf < 0 ? length : iIndexOf;
            while (i < i2) {
                int i3 = i;
                while (i3 < i2 && isLegalCharacter(str.charAt(i3))) {
                    i3++;
                }
                writer.write(str, i, i3 - i);
                i = i3 + 1;
            }
            if (iIndexOf >= 0) {
                writer.write("]]]]><![CDATA[>");
                int i4 = iIndexOf + 3;
                i = i4;
                iIndexOf = str.indexOf("]]>", i4);
            } else {
                i = i2;
            }
        }
    }

    public boolean isReference(String str) {
        if (str.charAt(0) == '&' && str.endsWith(";")) {
            if (str.charAt(1) == '#') {
                if (str.charAt(2) == 'x') {
                    try {
                        Integer.parseInt(str.substring(3, str.length() - 1), 16);
                        return true;
                    } catch (NumberFormatException unused) {
                        return false;
                    }
                }
                try {
                    Integer.parseInt(str.substring(2, str.length() - 1));
                    return true;
                } catch (NumberFormatException unused2) {
                    return false;
                }
            }
            String strSubstring = str.substring(1, str.length() - 1);
            for (String str2 : this.knownEntities) {
                if (strSubstring.equals(str2)) {
                    return true;
                }
            }
        }
        return false;
    }

    public boolean isLegalCharacter(char c) {
        return isLegalXmlCharacter(c);
    }

    private void removeNSDefinitions(Element element) {
        List<String> list = this.nsURIByElement.get(element);
        if (list != null) {
            final Map<String, String> map = this.nsPrefixMap;
            Objects.requireNonNull(map);
            list.forEach(new Consumer() { // from class: org.apache.tools.ant.util.DOMElementWriter$$ExternalSyntheticLambda1
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    map.remove((String) obj);
                }
            });
            this.nsURIByElement.remove(element);
        }
    }

    private void addNSDefinition(Element element, String str) {
        this.nsURIByElement.computeIfAbsent(element, new Function() { // from class: org.apache.tools.ant.util.DOMElementWriter$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return DOMElementWriter.lambda$addNSDefinition$0((Element) obj);
            }
        }).add(str);
    }

    static /* synthetic */ List lambda$addNSDefinition$0(Element element) {
        return new ArrayList();
    }

    private static String getNamespaceURI(Node node) {
        String namespaceURI = node.getNamespaceURI();
        return namespaceURI == null ? "" : namespaceURI;
    }
}
