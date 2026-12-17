package org.apache.tools.ant.taskdefs;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.HashMap;
import java.util.Map;
import java.util.Properties;
import java.util.function.BiConsumer;
import org.apache.tools.ant.AntClassLoader;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.PropertyHelper;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.property.ResolvePropertyMap;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.types.Reference;
import org.apache.tools.ant.util.FileUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes2.dex */
public class Property extends Task {
    private File basedir;
    protected Path classpath;
    protected String env;
    private Project fallback;
    protected File file;
    protected String name;
    protected String prefix;
    private boolean prefixValues;
    protected Reference ref;
    private boolean relative;
    protected String resource;
    private String runtime;
    private Object untypedValue;
    protected URL url;
    protected boolean userProperty;
    protected String value;
    private boolean valueAttributeUsed;

    public Property() {
        this(false);
    }

    protected Property(boolean z) {
        this(z, null);
    }

    protected Property(boolean z, Project project) {
        this.valueAttributeUsed = false;
        this.relative = false;
        this.prefixValues = false;
        this.userProperty = z;
        this.fallback = project;
    }

    public void setRelative(boolean z) {
        this.relative = z;
    }

    public void setBasedir(File file) {
        this.basedir = file;
    }

    public void setName(String str) {
        this.name = str;
    }

    public String getName() {
        return this.name;
    }

    public void setLocation(File file) {
        if (this.relative) {
            internalSetValue(file);
        } else {
            setValue(file.getAbsolutePath());
        }
    }

    public void setValue(Object obj) {
        this.valueAttributeUsed = true;
        internalSetValue(obj);
    }

    private void internalSetValue(Object obj) {
        this.untypedValue = obj;
        this.value = obj == null ? null : obj.toString();
    }

    public void setValue(String str) {
        setValue((Object) str);
    }

    public void addText(String str) {
        if (!this.valueAttributeUsed) {
            String strReplaceProperties = getProject().replaceProperties(str);
            String value = getValue();
            if (value != null) {
                strReplaceProperties = value + strReplaceProperties;
            }
            internalSetValue(strReplaceProperties);
            return;
        }
        if (!str.trim().isEmpty()) {
            throw new BuildException("can't combine nested text with value attribute");
        }
    }

    public String getValue() {
        return this.value;
    }

    public void setFile(File file) {
        this.file = file;
    }

    public File getFile() {
        return this.file;
    }

    public void setUrl(URL url) {
        this.url = url;
    }

    public URL getUrl() {
        return this.url;
    }

    public void setPrefix(String str) {
        this.prefix = str;
        if (str == null || str.endsWith(BranchConfig.LOCAL_REPOSITORY)) {
            return;
        }
        this.prefix += BranchConfig.LOCAL_REPOSITORY;
    }

    public String getPrefix() {
        return this.prefix;
    }

    public void setPrefixValues(boolean z) {
        this.prefixValues = z;
    }

    public boolean getPrefixValues() {
        return this.prefixValues;
    }

    public void setRefid(Reference reference) {
        this.ref = reference;
    }

    public Reference getRefid() {
        return this.ref;
    }

    public void setResource(String str) {
        this.resource = str;
    }

    public String getResource() {
        return this.resource;
    }

    public void setEnvironment(String str) {
        this.env = str;
    }

    public String getEnvironment() {
        return this.env;
    }

    public void setRuntime(String str) {
        this.runtime = str;
    }

    public String getRuntime() {
        return this.runtime;
    }

    public void setClasspath(Path path) {
        Path path2 = this.classpath;
        if (path2 == null) {
            this.classpath = path;
        } else {
            path2.append(path);
        }
    }

    public Path createClasspath() {
        if (this.classpath == null) {
            this.classpath = new Path(getProject());
        }
        return this.classpath.createPath();
    }

    public void setClasspathRef(Reference reference) {
        createClasspath().setRefid(reference);
    }

    public Path getClasspath() {
        return this.classpath;
    }

    @Deprecated
    public void setUserProperty(boolean z) {
        log("DEPRECATED: Ignoring request to set user property in Property task.", 1);
    }

    public String toString() {
        String str = this.value;
        return str == null ? "" : str;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        Reference reference;
        Object obj;
        if (getProject() == null) {
            throw new IllegalStateException("project has not been set");
        }
        String str = this.name;
        if (str != null) {
            if (this.untypedValue == null && this.ref == null) {
                throw new BuildException("You must specify value, location or refid with the name attribute", getLocation());
            }
        } else if (this.url == null && this.file == null && this.resource == null && this.env == null && this.runtime == null) {
            throw new BuildException("You must specify url, file, resource, environment or runtime when not using the name attribute", getLocation());
        }
        if (this.url == null && this.file == null && this.resource == null && this.prefix != null) {
            throw new BuildException("Prefix is only valid when loading from a url, file or resource", getLocation());
        }
        if (str != null && (obj = this.untypedValue) != null) {
            if (this.relative) {
                try {
                    File file = obj instanceof File ? (File) obj : new File(this.untypedValue.toString());
                    File baseDir = this.basedir;
                    if (baseDir == null) {
                        baseDir = getProject().getBaseDir();
                    }
                    addProperty(this.name, FileUtils.getRelativePath(baseDir, file).replace(FastIgnoreRule.PATH_SEPARATOR, File.separatorChar));
                } catch (Exception e) {
                    throw new BuildException(e, getLocation());
                }
            } else {
                addProperty(str, obj);
            }
        }
        File file2 = this.file;
        if (file2 != null) {
            loadFile(file2);
        }
        URL url = this.url;
        if (url != null) {
            loadUrl(url);
        }
        String str2 = this.resource;
        if (str2 != null) {
            loadResource(str2);
        }
        String str3 = this.env;
        if (str3 != null) {
            loadEnvironment(str3);
        }
        String str4 = this.runtime;
        if (str4 != null) {
            loadRuntime(str4);
        }
        String str5 = this.name;
        if (str5 == null || (reference = this.ref) == null) {
            return;
        }
        try {
            addProperty(str5, reference.getReferencedObject(getProject()).toString());
        } catch (BuildException e2) {
            Project project = this.fallback;
            if (project != null) {
                addProperty(this.name, this.ref.getReferencedObject(project).toString());
                return;
            }
            throw e2;
        }
    }

    protected void loadUrl(URL url) throws BuildException {
        Properties properties = new Properties();
        log("Loading " + url, 3);
        try {
            InputStream inputStreamOpenStream = url.openStream();
            try {
                loadProperties(properties, inputStreamOpenStream, url.getFile().endsWith(".xml"));
                if (inputStreamOpenStream != null) {
                    inputStreamOpenStream.close();
                }
                addProperties(properties);
            } catch (Throwable th) {
                if (inputStreamOpenStream != null) {
                    try {
                        inputStreamOpenStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (IOException e) {
            throw new BuildException(e, getLocation());
        }
    }

    private void loadProperties(Properties properties, InputStream inputStream, boolean z) throws IOException {
        if (z) {
            properties.loadFromXML(inputStream);
        } else {
            properties.load(inputStream);
        }
    }

    protected void loadFile(File file) throws BuildException {
        Properties properties = new Properties();
        log("Loading " + file.getAbsolutePath(), 3);
        try {
            if (file.exists()) {
                InputStream inputStreamNewInputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
                try {
                    loadProperties(properties, inputStreamNewInputStream, file.getName().endsWith(".xml"));
                    if (inputStreamNewInputStream != null) {
                        inputStreamNewInputStream.close();
                    }
                    addProperties(properties);
                    return;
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
            }
            log("Unable to find property file: " + file.getAbsolutePath(), 3);
        } catch (IOException e) {
            throw new BuildException(e, getLocation());
        }
    }

    protected void loadResource(String str) {
        InputStream resourceAsStream;
        Properties properties = new Properties();
        log("Resource Loading " + str, 3);
        ClassLoader classLoader = this.classpath == null ? getClass().getClassLoader() : getProject().createClassLoader(this.classpath);
        try {
            try {
                if (classLoader == null) {
                    resourceAsStream = ClassLoader.getSystemResourceAsStream(str);
                } else {
                    resourceAsStream = classLoader.getResourceAsStream(str);
                }
                try {
                    if (resourceAsStream == null) {
                        log("Unable to find resource " + str, 1);
                    } else {
                        loadProperties(properties, resourceAsStream, str.endsWith(".xml"));
                        addProperties(properties);
                    }
                    if (resourceAsStream != null) {
                        resourceAsStream.close();
                    }
                    if (this.classpath == null || classLoader == null) {
                        return;
                    }
                    ((AntClassLoader) classLoader).cleanup();
                } catch (Throwable th) {
                    if (resourceAsStream != null) {
                        try {
                            resourceAsStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                if (this.classpath != null && classLoader != null) {
                    ((AntClassLoader) classLoader).cleanup();
                }
                throw th3;
            }
        } catch (IOException e) {
            throw new BuildException(e, getLocation());
        }
    }

    protected void loadEnvironment(String str) {
        Properties properties = new Properties();
        if (!str.endsWith(BranchConfig.LOCAL_REPOSITORY)) {
            str = str + BranchConfig.LOCAL_REPOSITORY;
        }
        log("Loading Environment " + str, 3);
        for (Map.Entry<String, String> entry : Execute.getEnvironmentVariables().entrySet()) {
            properties.put(str + entry.getKey(), entry.getValue());
        }
        addProperties(properties);
    }

    protected void loadRuntime(String str) {
        Properties properties = new Properties();
        if (!str.endsWith(BranchConfig.LOCAL_REPOSITORY)) {
            str = str + BranchConfig.LOCAL_REPOSITORY;
        }
        log("Loading Runtime properties " + str, 3);
        Runtime runtime = Runtime.getRuntime();
        properties.put(str + "availableProcessors", String.valueOf(runtime.availableProcessors()));
        properties.put(str + "freeMemory", String.valueOf(runtime.freeMemory()));
        properties.put(str + "maxMemory", String.valueOf(runtime.maxMemory()));
        properties.put(str + "totalMemory", String.valueOf(runtime.totalMemory()));
        addProperties(properties);
    }

    protected void addProperties(Properties properties) {
        final HashMap map = new HashMap();
        properties.forEach(new BiConsumer() { // from class: org.apache.tools.ant.taskdefs.Property$$ExternalSyntheticLambda0
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                Property.lambda$addProperties$0(map, obj, obj2);
            }
        });
        resolveAllProperties(map);
        map.forEach(new BiConsumer() { // from class: org.apache.tools.ant.taskdefs.Property$$ExternalSyntheticLambda1
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                this.f$0.m2080lambda$addProperties$1$orgapachetoolsanttaskdefsProperty((String) obj, obj2);
            }
        });
    }

    static /* synthetic */ void lambda$addProperties$0(Map map, Object obj, Object obj2) {
        if (obj instanceof String) {
            map.put((String) obj, obj2);
        }
    }

    /* JADX INFO: renamed from: lambda$addProperties$1$org-apache-tools-ant-taskdefs-Property, reason: not valid java name */
    /* synthetic */ void m2080lambda$addProperties$1$orgapachetoolsanttaskdefsProperty(String str, Object obj) {
        if (this.prefix != null) {
            str = this.prefix + str;
        }
        addProperty(str, obj);
    }

    protected void addProperty(String str, String str2) {
        addProperty(str, (Object) str2);
    }

    protected void addProperty(String str, Object obj) {
        PropertyHelper propertyHelper = PropertyHelper.getPropertyHelper(getProject());
        if (this.userProperty) {
            if (propertyHelper.getUserProperty(str) == null) {
                propertyHelper.setInheritedProperty(str, obj);
                return;
            } else {
                log("Override ignored for " + str, 3);
                return;
            }
        }
        propertyHelper.setNewProperty(str, obj);
    }

    private void resolveAllProperties(Map<String, Object> map) throws BuildException {
        PropertyHelper propertyHelper = PropertyHelper.getPropertyHelper(getProject());
        new ResolvePropertyMap(getProject(), propertyHelper, propertyHelper.getExpanders()).resolveAllProperties(map, getPrefix(), getPrefixValues());
    }
}
