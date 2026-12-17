package org.apache.tools.ant.filters;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.Reader;
import java.util.Hashtable;
import java.util.Map;
import java.util.Properties;
import java.util.SortedMap;
import java.util.TreeMap;
import java.util.function.Consumer;
import org.apache.tools.ant.types.Parameter;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.resources.FileResource;
import org.apache.tools.ant.util.FileUtils;

/* JADX INFO: loaded from: classes2.dex */
public final class ReplaceTokens extends BaseParamFilterReader implements ChainableReader {
    private static final String DEFAULT_BEGIN_TOKEN = "@";
    private static final String DEFAULT_END_TOKEN = "@";
    private String beginToken;
    private String endToken;
    private Hashtable<String, String> hash;
    private String readBuffer;
    private String replaceData;
    private int replaceIndex;
    private final TreeMap<String, String> resolvedTokens;
    private boolean resolvedTokensBuilt;

    public ReplaceTokens() {
        this.hash = new Hashtable<>();
        this.resolvedTokens = new TreeMap<>();
        this.resolvedTokensBuilt = false;
        this.readBuffer = "";
        this.replaceData = null;
        this.replaceIndex = -1;
        this.beginToken = "@";
        this.endToken = "@";
    }

    public ReplaceTokens(Reader reader) {
        super(reader);
        this.hash = new Hashtable<>();
        this.resolvedTokens = new TreeMap<>();
        this.resolvedTokensBuilt = false;
        this.readBuffer = "";
        this.replaceData = null;
        this.replaceIndex = -1;
        this.beginToken = "@";
        this.endToken = "@";
    }

    @Override // java.io.FilterReader, java.io.Reader
    public int read() throws IOException {
        if (!getInitialized()) {
            initialize();
            setInitialized(true);
        }
        if (!this.resolvedTokensBuilt) {
            for (Map.Entry<String, String> entry : this.hash.entrySet()) {
                this.resolvedTokens.put(this.beginToken + entry.getKey() + this.endToken, entry.getValue());
            }
            this.resolvedTokensBuilt = true;
        }
        String str = this.replaceData;
        if (str != null) {
            if (this.replaceIndex < str.length()) {
                String str2 = this.replaceData;
                int i = this.replaceIndex;
                this.replaceIndex = i + 1;
                return str2.charAt(i);
            }
            this.replaceData = null;
        }
        if (this.readBuffer.isEmpty()) {
            int i2 = this.in.read();
            if (i2 == -1) {
                return i2;
            }
            this.readBuffer += ((char) i2);
        }
        while (true) {
            SortedMap<String, String> sortedMapTailMap = this.resolvedTokens.tailMap(this.readBuffer);
            if (sortedMapTailMap.isEmpty() || !sortedMapTailMap.firstKey().startsWith(this.readBuffer)) {
                return getFirstCharacterFromReadBuffer();
            }
            if (this.readBuffer.equals(sortedMapTailMap.firstKey())) {
                this.replaceData = this.resolvedTokens.get(this.readBuffer);
                this.replaceIndex = 0;
                this.readBuffer = "";
                return read();
            }
            int i3 = this.in.read();
            if (i3 != -1) {
                this.readBuffer += ((char) i3);
            } else {
                return getFirstCharacterFromReadBuffer();
            }
        }
    }

    private int getFirstCharacterFromReadBuffer() {
        if (this.readBuffer.isEmpty()) {
            return -1;
        }
        char cCharAt = this.readBuffer.charAt(0);
        this.readBuffer = this.readBuffer.substring(1);
        return cCharAt;
    }

    public void setBeginToken(String str) {
        this.beginToken = str;
    }

    private String getBeginToken() {
        return this.beginToken;
    }

    public void setEndToken(String str) {
        this.endToken = str;
    }

    private String getEndToken() {
        return this.endToken;
    }

    public void setPropertiesResource(Resource resource) {
        makeTokensFromProperties(resource);
    }

    public void addConfiguredToken(Token token) {
        this.hash.put(token.getKey(), token.getValue());
        this.resolvedTokensBuilt = false;
    }

    private Properties getProperties(Resource resource) {
        Properties properties = new Properties();
        InputStream inputStream = null;
        try {
            try {
                inputStream = resource.getInputStream();
                properties.load(inputStream);
            } catch (IOException e) {
                if (getProject() != null) {
                    getProject().log("getProperties failed, " + e.getMessage(), 0);
                } else {
                    e.printStackTrace();
                }
            }
            return properties;
        } finally {
            FileUtils.close(inputStream);
        }
    }

    private void setTokens(Hashtable<String, String> hashtable) {
        this.hash = hashtable;
    }

    private Hashtable<String, String> getTokens() {
        return this.hash;
    }

    @Override // org.apache.tools.ant.filters.ChainableReader
    public Reader chain(Reader reader) {
        ReplaceTokens replaceTokens = new ReplaceTokens(reader);
        replaceTokens.setBeginToken(getBeginToken());
        replaceTokens.setEndToken(getEndToken());
        replaceTokens.setTokens(getTokens());
        replaceTokens.setInitialized(true);
        return replaceTokens;
    }

    private void initialize() {
        Parameter[] parameters = getParameters();
        if (parameters != null) {
            for (Parameter parameter : parameters) {
                if (parameter != null) {
                    String type = parameter.getType();
                    if ("tokenchar".equals(type)) {
                        String name = parameter.getName();
                        if ("begintoken".equals(name)) {
                            this.beginToken = parameter.getValue();
                        } else if ("endtoken".equals(name)) {
                            this.endToken = parameter.getValue();
                        }
                    } else if ("token".equals(type)) {
                        this.hash.put(parameter.getName(), parameter.getValue());
                    } else if ("propertiesfile".equals(type)) {
                        makeTokensFromProperties(new FileResource(new File(parameter.getValue())));
                    }
                }
            }
        }
    }

    private void makeTokensFromProperties(Resource resource) {
        final Properties properties = getProperties(resource);
        properties.stringPropertyNames().forEach(new Consumer() { // from class: org.apache.tools.ant.filters.ReplaceTokens$$ExternalSyntheticLambda0
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.m2053lambda$makeTokensFromProperties$0$orgapachetoolsantfiltersReplaceTokens(properties, (String) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$makeTokensFromProperties$0$org-apache-tools-ant-filters-ReplaceTokens, reason: not valid java name */
    /* synthetic */ void m2053lambda$makeTokensFromProperties$0$orgapachetoolsantfiltersReplaceTokens(Properties properties, String str) {
        this.hash.put(str, properties.getProperty(str));
    }

    public static class Token {
        private String key;
        private String value;

        public final void setKey(String str) {
            this.key = str;
        }

        public final void setValue(String str) {
            this.value = str;
        }

        public final String getKey() {
            return this.key;
        }

        public final String getValue() {
            return this.value;
        }
    }
}
