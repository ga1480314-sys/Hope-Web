package org.apache.tools.ant.taskdefs;

import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Properties;
import java.util.Vector;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.filters.util.ChainReaderHelper;
import org.apache.tools.ant.types.FilterChain;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.types.Reference;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.resources.FileResource;
import org.apache.tools.ant.types.resources.JavaResource;

/* JADX INFO: loaded from: classes2.dex */
public class LoadProperties extends Task {
    private Resource src = null;
    private final List<FilterChain> filterChains = new Vector();
    private String encoding = null;
    private String prefix = null;
    private boolean prefixValues = true;

    public final void setSrcFile(File file) {
        addConfigured(new FileResource(file));
    }

    public void setResource(String str) {
        getRequiredJavaResource().setName(str);
    }

    public final void setEncoding(String str) {
        this.encoding = str;
    }

    public void setClasspath(Path path) {
        getRequiredJavaResource().setClasspath(path);
    }

    public Path createClasspath() {
        return getRequiredJavaResource().createClasspath();
    }

    public void setClasspathRef(Reference reference) {
        getRequiredJavaResource().setClasspathRef(reference);
    }

    public Path getClasspath() {
        return getRequiredJavaResource().getClasspath();
    }

    public void setPrefix(String str) {
        this.prefix = str;
    }

    public void setPrefixValues(boolean z) {
        this.prefixValues = z;
    }

    @Override // org.apache.tools.ant.Task
    public final void execute() throws BuildException {
        Resource resource = this.src;
        if (resource == null) {
            throw new BuildException("A source resource is required.");
        }
        if (!resource.isExists()) {
            if (this.src instanceof JavaResource) {
                log("Unable to find resource " + this.src, 1);
                return;
            }
            throw new BuildException("Source resource does not exist: " + this.src);
        }
        String str = this.encoding;
        try {
            ChainReaderHelper.ChainReader assembledReader = new ChainReaderHelper(getProject(), new InputStreamReader(new BufferedInputStream(this.src.getInputStream()), str == null ? Charset.defaultCharset() : Charset.forName(str)), this.filterChains).getAssembledReader();
            try {
                String fully = assembledReader.readFully();
                if (fully != null && !fully.isEmpty()) {
                    if (!fully.endsWith("\n")) {
                        fully = fully + "\n";
                    }
                    ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(fully.getBytes(StandardCharsets.ISO_8859_1));
                    Properties properties = new Properties();
                    properties.load(byteArrayInputStream);
                    Property property = new Property();
                    property.bindToOwner(this);
                    property.setPrefix(this.prefix);
                    property.setPrefixValues(this.prefixValues);
                    property.addProperties(properties);
                }
                if (assembledReader != null) {
                    assembledReader.close();
                }
            } catch (Throwable th) {
                if (assembledReader != null) {
                    try {
                        assembledReader.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (IOException e) {
            throw new BuildException("Unable to load file: " + e, e, getLocation());
        }
    }

    public final void addFilterChain(FilterChain filterChain) {
        this.filterChains.add(filterChain);
    }

    public synchronized void addConfigured(ResourceCollection resourceCollection) {
        if (this.src != null) {
            throw new BuildException("only a single source is supported");
        }
        if (resourceCollection.size() != 1) {
            throw new BuildException("only single-element resource collections are supported");
        }
        this.src = resourceCollection.iterator().next();
    }

    private synchronized JavaResource getRequiredJavaResource() {
        Resource resource = this.src;
        if (resource == null) {
            JavaResource javaResource = new JavaResource();
            this.src = javaResource;
            javaResource.setProject(getProject());
        } else if (!(resource instanceof JavaResource)) {
            throw new BuildException("expected a java resource as source");
        }
        return (JavaResource) this.src;
    }
}
