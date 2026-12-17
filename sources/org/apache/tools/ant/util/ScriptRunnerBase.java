package org.apache.tools.ant.util;

import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.Charset;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.HashMap;
import java.util.Map;
import java.util.function.BiConsumer;
import java.util.function.Consumer;
import java.util.function.IntPredicate;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.ProjectComponent;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.resources.PropertyResource;
import org.apache.tools.ant.types.resources.StringResource;

/* JADX INFO: loaded from: classes2.dex */
public abstract class ScriptRunnerBase {
    private boolean compiled;
    private String encoding;
    private String language;
    private Project project;
    private ClassLoader scriptLoader;
    private boolean keepEngine = false;
    private String script = "";
    private final Map<String, Object> beans = new HashMap();

    public abstract Object evaluateScript(String str);

    public abstract void executeScript(String str);

    public abstract String getManagerName();

    public abstract boolean supportsLanguage();

    public void addBeans(Map<String, ?> map) {
        map.forEach(new BiConsumer() { // from class: org.apache.tools.ant.util.ScriptRunnerBase$$ExternalSyntheticLambda2
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                this.f$0.m2152lambda$addBeans$0$orgapachetoolsantutilScriptRunnerBase((String) obj, obj2);
            }
        });
    }

    /* JADX INFO: renamed from: addBean, reason: merged with bridge method [inline-methods] */
    public void m2152lambda$addBeans$0$orgapachetoolsantutilScriptRunnerBase(String str, Object obj) {
        if (!str.isEmpty() && Character.isJavaIdentifierStart(str.charAt(0)) && str.chars().skip(1L).allMatch(new IntPredicate() { // from class: org.apache.tools.ant.util.ScriptRunnerBase$$ExternalSyntheticLambda3
            @Override // java.util.function.IntPredicate
            public final boolean test(int i) {
                return Character.isJavaIdentifierPart(i);
            }
        })) {
            this.beans.put(str, obj);
        }
    }

    protected Map<String, Object> getBeans() {
        return this.beans;
    }

    public void setLanguage(String str) {
        this.language = str;
    }

    public String getLanguage() {
        return this.language;
    }

    public void setScriptClassLoader(ClassLoader classLoader) {
        this.scriptLoader = classLoader;
    }

    protected ClassLoader getScriptClassLoader() {
        return this.scriptLoader;
    }

    public void setKeepEngine(boolean z) {
        this.keepEngine = z;
    }

    public boolean getKeepEngine() {
        return this.keepEngine;
    }

    public final void setCompiled(boolean z) {
        this.compiled = z;
    }

    public final boolean getCompiled() {
        return this.compiled;
    }

    public void setEncoding(String str) {
        this.encoding = str;
    }

    public void setSrc(File file) {
        String path = file.getPath();
        if (!file.exists()) {
            throw new BuildException("file " + path + " not found.");
        }
        try {
            InputStream inputStreamNewInputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
            try {
                String str = this.encoding;
                readSource(inputStreamNewInputStream, path, str == null ? Charset.defaultCharset() : Charset.forName(str));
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
        } catch (IOException e) {
            throw new BuildException("file " + path + " not found.", e);
        }
    }

    private void readSource(InputStream inputStream, String str, Charset charset) {
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream, charset));
            try {
                this.script += FileUtils.safeReadFully(bufferedReader);
                bufferedReader.close();
            } catch (Throwable th) {
                try {
                    bufferedReader.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (IOException e) {
            throw new BuildException("Failed to read " + str, e);
        }
    }

    public void loadResource(Resource resource) {
        if (resource instanceof StringResource) {
            this.script += ((StringResource) resource).getValue();
            return;
        }
        if (resource instanceof PropertyResource) {
            this.script += ((PropertyResource) resource).getValue();
            return;
        }
        String longString = resource.toLongString();
        try {
            InputStream inputStream = resource.getInputStream();
            try {
                readSource(inputStream, longString, Charset.defaultCharset());
                if (inputStream != null) {
                    inputStream.close();
                }
            } catch (Throwable th) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (IOException e) {
            throw new BuildException("Failed to open " + longString, e);
        } catch (UnsupportedOperationException e2) {
            throw new BuildException("Failed to open " + longString + " - it is not readable", e2);
        }
    }

    public void loadResources(ResourceCollection resourceCollection) {
        resourceCollection.forEach(new Consumer() { // from class: org.apache.tools.ant.util.ScriptRunnerBase$$ExternalSyntheticLambda0
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.loadResource((Resource) obj);
            }
        });
    }

    public void addText(String str) {
        this.script += str;
    }

    public String getScript() {
        return this.script;
    }

    public void clearScript() {
        this.script = "";
    }

    public void setProject(Project project) {
        this.project = project;
    }

    public Project getProject() {
        return this.project;
    }

    public void bindToComponent(ProjectComponent projectComponent) {
        this.project = projectComponent.getProject();
        final HashMap map = new HashMap();
        this.project.getPropertyNames().forEach(new Consumer() { // from class: org.apache.tools.ant.util.ScriptRunnerBase$$ExternalSyntheticLambda1
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.m2153lambda$bindToComponent$1$orgapachetoolsantutilScriptRunnerBase(map, (String) obj);
            }
        });
        addBeans(map);
        addBeans(this.project.getCopyOfTargets());
        addBeans(this.project.getCopyOfReferences());
        m2152lambda$addBeans$0$orgapachetoolsantutilScriptRunnerBase("project", this.project);
        m2152lambda$addBeans$0$orgapachetoolsantutilScriptRunnerBase("self", projectComponent);
    }

    /* JADX INFO: renamed from: lambda$bindToComponent$1$org-apache-tools-ant-util-ScriptRunnerBase, reason: not valid java name */
    /* synthetic */ void m2153lambda$bindToComponent$1$orgapachetoolsantutilScriptRunnerBase(Map map, String str) {
        map.put(str, this.project.getProperty(str));
    }

    public void bindToComponentMinimum(ProjectComponent projectComponent) {
        Project project = projectComponent.getProject();
        this.project = project;
        m2152lambda$addBeans$0$orgapachetoolsantutilScriptRunnerBase("project", project);
        m2152lambda$addBeans$0$orgapachetoolsantutilScriptRunnerBase("self", projectComponent);
    }

    protected void checkLanguage() {
        if (this.language == null) {
            throw new BuildException("script language must be specified");
        }
    }

    protected ClassLoader replaceContextLoader() {
        ClassLoader contextClassLoader = Thread.currentThread().getContextClassLoader();
        if (getScriptClassLoader() == null) {
            setScriptClassLoader(getClass().getClassLoader());
        }
        Thread.currentThread().setContextClassLoader(getScriptClassLoader());
        return contextClassLoader;
    }

    protected void restoreContextLoader(ClassLoader classLoader) {
        Thread.currentThread().setContextClassLoader(classLoader);
    }
}
