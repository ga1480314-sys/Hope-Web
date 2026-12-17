package org.apache.tools.ant.taskdefs;

import java.io.BufferedInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.Charset;
import java.util.List;
import java.util.Vector;
import java.util.function.Consumer;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.filters.util.ChainReaderHelper;
import org.apache.tools.ant.types.FilterChain;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;

/* JADX INFO: loaded from: classes2.dex */
public class LoadResource extends Task {
    private Resource src;
    private boolean failOnError = true;
    private boolean quiet = false;
    private String encoding = null;
    private String property = null;
    private final List<FilterChain> filterChains = new Vector();

    public final void setEncoding(String str) {
        this.encoding = str;
    }

    public final void setProperty(String str) {
        this.property = str;
    }

    public final void setFailonerror(boolean z) {
        this.failOnError = z;
    }

    public void setQuiet(boolean z) {
        this.quiet = z;
        if (z) {
            this.failOnError = false;
        }
    }

    @Override // org.apache.tools.ant.Task
    public final void execute() throws BuildException {
        String fully;
        Resource resource = this.src;
        if (resource == null) {
            throw new BuildException("source resource not defined");
        }
        if (this.property == null) {
            throw new BuildException("output property not defined");
        }
        if (this.quiet && this.failOnError) {
            throw new BuildException("quiet and failonerror cannot both be set to true");
        }
        if (!resource.isExists()) {
            String str = this.src + " doesn't exist";
            if (this.failOnError) {
                throw new BuildException(str);
            }
            log(str, this.quiet ? 3 : 0);
            return;
        }
        log("loading " + this.src + " into property " + this.property, 3);
        String str2 = this.encoding;
        Charset charsetDefaultCharset = str2 == null ? Charset.defaultCharset() : Charset.forName(str2);
        try {
            long size = this.src.getSize();
            log("resource size = " + (size != -1 ? String.valueOf(size) : "unknown"), 4);
            final int i = (int) size;
            if (i != 0) {
                ChainReaderHelper.ChainReader assembledReader = new ChainReaderHelper(getProject(), new InputStreamReader(new BufferedInputStream(this.src.getInputStream()), charsetDefaultCharset), this.filterChains).with(new Consumer() { // from class: org.apache.tools.ant.taskdefs.LoadResource$$ExternalSyntheticLambda0
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        this.f$0.m2072lambda$execute$0$orgapachetoolsanttaskdefsLoadResource(i, (ChainReaderHelper) obj);
                    }
                }).getAssembledReader();
                try {
                    fully = assembledReader.readFully();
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
            } else {
                log("Do not set property " + this.property + " as its length is 0.", this.quiet ? 3 : 2);
                fully = null;
            }
            if (fully == null || fully.isEmpty()) {
                return;
            }
            getProject().setNewProperty(this.property, fully);
            log("loaded " + fully.length() + " characters", 3);
            log(this.property + " := " + fully, 4);
        } catch (IOException e) {
            String str3 = "Unable to load resource: " + e;
            if (this.failOnError) {
                throw new BuildException(str3, e, getLocation());
            }
            log(str3, this.quiet ? 3 : 0);
        } catch (BuildException e2) {
            if (this.failOnError) {
                throw e2;
            }
            log(e2.getMessage(), this.quiet ? 3 : 0);
        }
    }

    /* JADX INFO: renamed from: lambda$execute$0$org-apache-tools-ant-taskdefs-LoadResource, reason: not valid java name */
    /* synthetic */ void m2072lambda$execute$0$orgapachetoolsanttaskdefsLoadResource(int i, ChainReaderHelper chainReaderHelper) {
        if (this.src.getSize() != -1) {
            chainReaderHelper.setBufferSize(i);
        }
    }

    public final void addFilterChain(FilterChain filterChain) {
        this.filterChains.add(filterChain);
    }

    public void addConfigured(ResourceCollection resourceCollection) {
        if (resourceCollection.size() != 1) {
            throw new BuildException("only single argument resource collections are supported");
        }
        this.src = resourceCollection.iterator().next();
    }
}
