package org.apache.tools.ant.util.optional;

import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.function.BiConsumer;
import java.util.function.Function;
import java.util.stream.Collectors;
import javax.script.Compilable;
import javax.script.CompiledScript;
import javax.script.ScriptEngine;
import javax.script.ScriptEngineManager;
import javax.script.SimpleBindings;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.MagicNames;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.util.JavaEnvUtils;
import org.apache.tools.ant.util.ScriptRunnerBase;

/* JADX INFO: loaded from: classes2.dex */
public class JavaxScriptRunner extends ScriptRunnerBase {
    private static final String DROP_GRAAL_SECURITY_RESTRICTIONS = "polyglot.js.allowAllAccess";
    private static final String ENABLE_NASHORN_COMPAT_IN_GRAAL = "polyglot.js.nashorn-compat";
    private static final List<String> JS_LANGUAGES = Arrays.asList("js", "javascript");
    private CompiledScript compiledScript;
    private ScriptEngine keptEngine;

    @Override // org.apache.tools.ant.util.ScriptRunnerBase
    public String getManagerName() {
        return "javax";
    }

    @Override // org.apache.tools.ant.util.ScriptRunnerBase
    public boolean supportsLanguage() {
        if (this.keptEngine != null) {
            return true;
        }
        checkLanguage();
        ClassLoader classLoaderReplaceContextLoader = replaceContextLoader();
        try {
            return createEngine() != null;
        } catch (Exception unused) {
            return false;
        } finally {
            restoreContextLoader(classLoaderReplaceContextLoader);
        }
    }

    @Override // org.apache.tools.ant.util.ScriptRunnerBase
    public void executeScript(String str) throws BuildException {
        evaluateScript(str);
    }

    @Override // org.apache.tools.ant.util.ScriptRunnerBase
    public Object evaluateScript(String str) throws BuildException {
        checkLanguage();
        ClassLoader classLoaderReplaceContextLoader = replaceContextLoader();
        try {
            try {
                try {
                    if (getCompiled()) {
                        String str2 = String.format("%s.%s.%d.%d", MagicNames.SCRIPT_CACHE, getLanguage(), Integer.valueOf(Objects.hashCode(getScript())), Integer.valueOf(Objects.hashCode(getClass().getClassLoader())));
                        if (this.compiledScript == null) {
                            this.compiledScript = (CompiledScript) getProject().getReference(str2);
                        }
                        if (this.compiledScript == null) {
                            Compilable compilableCreateEngine = createEngine();
                            if (compilableCreateEngine == null) {
                                throw new BuildException("Unable to create javax script engine for %s", getLanguage());
                            }
                            if (compilableCreateEngine instanceof Compilable) {
                                getProject().log("compile script " + str, 3);
                                this.compiledScript = compilableCreateEngine.compile(getScript());
                            } else {
                                getProject().log("script compilation not available for " + str, 3);
                                this.compiledScript = null;
                            }
                            getProject().addReference(str2, this.compiledScript);
                        }
                        if (this.compiledScript != null) {
                            final SimpleBindings simpleBindings = new SimpleBindings();
                            Objects.requireNonNull(simpleBindings);
                            applyBindings(new BiConsumer() { // from class: org.apache.tools.ant.util.optional.JavaxScriptRunner$$ExternalSyntheticLambda2
                                @Override // java.util.function.BiConsumer
                                public final void accept(Object obj, Object obj2) {
                                    simpleBindings.put((String) obj, obj2);
                                }
                            });
                            getProject().log("run compiled script " + str2, 4);
                            Object objEval = this.compiledScript.eval(simpleBindings);
                            restoreContextLoader(classLoaderReplaceContextLoader);
                            return objEval;
                        }
                    }
                    final ScriptEngine scriptEngineCreateEngine = createEngine();
                    if (scriptEngineCreateEngine == null) {
                        throw new BuildException("Unable to create javax script engine for " + getLanguage());
                    }
                    Objects.requireNonNull(scriptEngineCreateEngine);
                    applyBindings(new BiConsumer() { // from class: org.apache.tools.ant.util.optional.JavaxScriptRunner$$ExternalSyntheticLambda3
                        @Override // java.util.function.BiConsumer
                        public final void accept(Object obj, Object obj2) {
                            scriptEngineCreateEngine.put((String) obj, obj2);
                        }
                    });
                    Object objEval2 = scriptEngineCreateEngine.eval(getScript());
                    restoreContextLoader(classLoaderReplaceContextLoader);
                    return objEval2;
                } catch (BuildException e) {
                    throw unwrap(e);
                }
            } catch (Exception e2) {
                e = e2;
                Throwable cause = e.getCause();
                if (cause != null) {
                    if (cause instanceof BuildException) {
                        throw ((BuildException) cause);
                    }
                    e = cause;
                }
                throw new BuildException(e);
            }
        } catch (Throwable th) {
            restoreContextLoader(classLoaderReplaceContextLoader);
            throw th;
        }
    }

    private void applyBindings(BiConsumer<String, Object> biConsumer) {
        Map<String, Object> beans = getBeans();
        if ("FX".equalsIgnoreCase(getLanguage())) {
            beans = (Map) beans.entrySet().stream().collect(Collectors.toMap(new Function() { // from class: org.apache.tools.ant.util.optional.JavaxScriptRunner$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    Map.Entry entry = (Map.Entry) obj;
                    return String.format("%s:%s", entry.getKey(), entry.getValue().getClass().getName());
                }
            }, new Function() { // from class: org.apache.tools.ant.util.optional.JavaxScriptRunner$$ExternalSyntheticLambda1
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((Map.Entry) obj).getValue();
                }
            }));
        }
        beans.forEach(biConsumer);
    }

    private ScriptEngine createEngine() {
        ScriptEngine scriptEngine = this.keptEngine;
        if (scriptEngine != null) {
            return scriptEngine;
        }
        if (languageIsJavaScript()) {
            maybeEnableNashornCompatibility();
        }
        ScriptEngine engineByName = new ScriptEngineManager().getEngineByName(getLanguage());
        if (engineByName == null && JavaEnvUtils.isAtLeastJavaVersion("15") && languageIsJavaScript()) {
            getProject().log("Java 15 has removed Nashorn, you must provide an engine for running JavaScript yourself. GraalVM JavaScript currently is the preferred option.", 1);
        }
        maybeApplyGraalJsProperties(engineByName);
        if (engineByName != null && getKeepEngine()) {
            this.keptEngine = engineByName;
        }
        return engineByName;
    }

    private void maybeApplyGraalJsProperties(ScriptEngine scriptEngine) {
        if (scriptEngine == null || !scriptEngine.getClass().getName().contains("Graal")) {
            return;
        }
        scriptEngine.getBindings(100).put(DROP_GRAAL_SECURITY_RESTRICTIONS, true);
    }

    private void maybeEnableNashornCompatibility() {
        if (getProject() != null) {
            System.setProperty(ENABLE_NASHORN_COMPAT_IN_GRAAL, Project.toBoolean(getProject().getProperty(MagicNames.DISABLE_NASHORN_COMPAT)) ? "false" : "true");
        }
    }

    private boolean languageIsJavaScript() {
        return JS_LANGUAGES.contains(getLanguage());
    }

    private static BuildException unwrap(Throwable th) {
        BuildException buildException = th instanceof BuildException ? (BuildException) th : null;
        while (th.getCause() != null) {
            th = th.getCause();
            if (th instanceof BuildException) {
                buildException = (BuildException) th;
            }
        }
        return buildException;
    }
}
