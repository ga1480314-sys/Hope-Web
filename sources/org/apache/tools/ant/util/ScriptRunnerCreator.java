package org.apache.tools.ant.util;

import java.util.Collections;
import java.util.EnumMap;
import java.util.EnumSet;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.function.Supplier;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;

/* JADX INFO: loaded from: classes2.dex */
public class ScriptRunnerCreator {
    private static final String BSF_MANAGER = "org.apache.bsf.BSFManager";
    private static final String BSF_PACK = "org.apache.bsf";
    private static final String BSF_RUNNER = "org.apache.tools.ant.util.optional.ScriptRunner";
    private static final String JAVAX_MANAGER = "javax.script.ScriptEngineManager";
    private static final String JAVAX_RUNNER = "org.apache.tools.ant.util.optional.JavaxScriptRunner";
    private static final Map<ScriptManager, ScriptRunnerFactory> RUNNER_FACTORIES;
    private static final String UTIL_OPT = "org.apache.tools.ant.util.optional";
    private Project project;

    /* JADX INFO: Access modifiers changed from: private */
    static class ScriptRunnerFactory {
        final String managerClass;
        final String runnerClass;

        ScriptRunnerFactory(String str, String str2) {
            this.managerClass = str;
            this.runnerClass = str2;
        }

        boolean validateManager(Project project, String str, ClassLoader classLoader) {
            try {
                Class.forName(this.managerClass, true, classLoader);
                return true;
            } catch (Exception unused) {
                return false;
            }
        }

        ScriptRunnerBase getRunner(Project project, String str, ClassLoader classLoader) {
            if (!validateManager(project, str, classLoader)) {
                return null;
            }
            try {
                ScriptRunnerBase scriptRunnerBase = (ScriptRunnerBase) Class.forName(this.runnerClass, true, classLoader).asSubclass(ScriptRunnerBase.class).getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
                scriptRunnerBase.setProject(project);
                scriptRunnerBase.setLanguage(str);
                scriptRunnerBase.setScriptClassLoader(classLoader);
                return scriptRunnerBase;
            } catch (Exception e) {
                throw ReflectUtil.toBuildException(e);
            }
        }
    }

    static {
        EnumMap enumMap = new EnumMap(ScriptManager.class);
        enumMap.put(ScriptManager.bsf, new ScriptRunnerFactory(BSF_MANAGER, BSF_RUNNER) { // from class: org.apache.tools.ant.util.ScriptRunnerCreator.1
            @Override // org.apache.tools.ant.util.ScriptRunnerCreator.ScriptRunnerFactory
            boolean validateManager(Project project, String str, ClassLoader classLoader) {
                if (classLoader.getResource(LoaderUtils.classNameToResource(ScriptRunnerCreator.BSF_MANAGER)) == null) {
                    return false;
                }
                new ScriptFixBSFPath().fixClassLoader(classLoader, str);
                return true;
            }
        });
        enumMap.put(ScriptManager.javax, new ScriptRunnerFactory(JAVAX_MANAGER, JAVAX_RUNNER));
        RUNNER_FACTORIES = Collections.unmodifiableMap(enumMap);
    }

    public ScriptRunnerCreator(Project project) {
        this.project = project;
    }

    @Deprecated
    public synchronized ScriptRunnerBase createRunner(String str, String str2, ClassLoader classLoader) {
        return createRunner(ScriptManager.valueOf(str), str2, classLoader);
    }

    public synchronized ScriptRunnerBase createRunner(ScriptManager scriptManager, final String str, final ClassLoader classLoader) {
        final EnumSet enumSetOf;
        Stream stream;
        Map<ScriptManager, ScriptRunnerFactory> map;
        try {
            if (str == null) {
                throw new BuildException("script language must be specified");
            }
            if (scriptManager == null) {
                throw new BuildException("Unsupported language prefix " + scriptManager);
            }
            if (scriptManager == ScriptManager.auto) {
                enumSetOf = EnumSet.complementOf(EnumSet.of(ScriptManager.auto));
            } else {
                enumSetOf = EnumSet.of(scriptManager);
            }
            stream = enumSetOf.stream();
            map = RUNNER_FACTORIES;
            Objects.requireNonNull(map);
        } catch (Throwable th) {
            throw th;
        }
        return (ScriptRunnerBase) stream.map(new ScriptRunnerCreator$$ExternalSyntheticLambda0(map)).map(new Function() { // from class: org.apache.tools.ant.util.ScriptRunnerCreator$$ExternalSyntheticLambda2
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return this.f$0.m2154lambda$createRunner$0$orgapachetoolsantutilScriptRunnerCreator(str, classLoader, (ScriptRunnerCreator.ScriptRunnerFactory) obj);
            }
        }).filter(new Predicate() { // from class: org.apache.tools.ant.util.ScriptRunnerCreator$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Objects.nonNull((ScriptRunnerBase) obj);
            }
        }).findFirst().orElseThrow(new Supplier() { // from class: org.apache.tools.ant.util.ScriptRunnerCreator$$ExternalSyntheticLambda4
            @Override // java.util.function.Supplier
            public final Object get() {
                return ScriptRunnerCreator.lambda$createRunner$2(enumSetOf);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$createRunner$0$org-apache-tools-ant-util-ScriptRunnerCreator, reason: not valid java name */
    /* synthetic */ ScriptRunnerBase m2154lambda$createRunner$0$orgapachetoolsantutilScriptRunnerCreator(String str, ClassLoader classLoader, ScriptRunnerFactory scriptRunnerFactory) {
        return scriptRunnerFactory.getRunner(this.project, str, classLoader);
    }

    static /* synthetic */ BuildException lambda$createRunner$2(Set set) {
        Stream stream = set.stream();
        Map<ScriptManager, ScriptRunnerFactory> map = RUNNER_FACTORIES;
        Objects.requireNonNull(map);
        return new BuildException((String) stream.map(new ScriptRunnerCreator$$ExternalSyntheticLambda0(map)).map(new Function() { // from class: org.apache.tools.ant.util.ScriptRunnerCreator$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((ScriptRunnerCreator.ScriptRunnerFactory) obj).managerClass;
            }
        }).collect(Collectors.joining("|", "Unable to load script engine manager (", ")")));
    }
}
