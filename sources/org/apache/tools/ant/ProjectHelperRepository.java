package org.apache.tools.ant;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.lang.reflect.Constructor;
import java.net.URL;
import java.net.URLConnection;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.stream.Stream;
import org.apache.tools.ant.helper.ProjectHelper2;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.util.LoaderUtils;
import org.apache.tools.ant.util.StreamUtils;

/* JADX INFO: loaded from: classes2.dex */
public class ProjectHelperRepository {
    private static Constructor<ProjectHelper2> PROJECTHELPER2_CONSTRUCTOR;
    private List<Constructor<? extends ProjectHelper>> helpers = new ArrayList();
    private static final String DEBUG_PROJECT_HELPER_REPOSITORY = "ant.project-helper-repo.debug";
    private static final boolean DEBUG = "true".equals(System.getProperty(DEBUG_PROJECT_HELPER_REPOSITORY));
    private static ProjectHelperRepository instance = new ProjectHelperRepository();

    static {
        try {
            PROJECTHELPER2_CONSTRUCTOR = ProjectHelper2.class.getConstructor(new Class[0]);
        } catch (Exception e) {
            throw new BuildException(e);
        }
    }

    public static ProjectHelperRepository getInstance() {
        return instance;
    }

    private ProjectHelperRepository() {
        collectProjectHelpers();
    }

    private void collectProjectHelpers() {
        registerProjectHelper(getProjectHelperBySystemProperty());
        try {
            ClassLoader contextClassLoader = LoaderUtils.getContextClassLoader();
            if (contextClassLoader != null) {
                Iterator it = Collections.list(contextClassLoader.getResources("META-INF/services/org.apache.tools.ant.ProjectHelper")).iterator();
                while (it.hasNext()) {
                    URLConnection uRLConnectionOpenConnection = ((URL) it.next()).openConnection();
                    uRLConnectionOpenConnection.setUseCaches(false);
                    registerProjectHelper(getProjectHelperByService(uRLConnectionOpenConnection.getInputStream()));
                }
            }
            InputStream systemResourceAsStream = ClassLoader.getSystemResourceAsStream("META-INF/services/org.apache.tools.ant.ProjectHelper");
            if (systemResourceAsStream != null) {
                registerProjectHelper(getProjectHelperByService(systemResourceAsStream));
            }
        } catch (Exception e) {
            System.err.println("Unable to load ProjectHelper from service META-INF/services/org.apache.tools.ant.ProjectHelper (" + e.getClass().getName() + ": " + e.getMessage() + ")");
            if (DEBUG) {
                e.printStackTrace(System.err);
            }
        }
    }

    public void registerProjectHelper(String str) throws BuildException {
        registerProjectHelper(getHelperConstructor(str));
    }

    public void registerProjectHelper(Class<? extends ProjectHelper> cls) throws BuildException {
        try {
            registerProjectHelper(cls.getConstructor(new Class[0]));
        } catch (NoSuchMethodException unused) {
            throw new BuildException("Couldn't find no-arg constructor in " + cls.getName());
        }
    }

    private void registerProjectHelper(Constructor<? extends ProjectHelper> constructor) {
        if (constructor == null) {
            return;
        }
        if (DEBUG) {
            System.out.println("ProjectHelper " + constructor.getClass().getName() + " registered.");
        }
        this.helpers.add(constructor);
    }

    private Constructor<? extends ProjectHelper> getProjectHelperBySystemProperty() {
        String property = System.getProperty("org.apache.tools.ant.ProjectHelper");
        if (property == null) {
            return null;
        }
        try {
            return getHelperConstructor(property);
        } catch (SecurityException e) {
            System.err.println("Unable to load ProjectHelper class \"" + property + " specified in system property org.apache.tools.ant.ProjectHelper (" + e.getMessage() + ")");
            if (!DEBUG) {
                return null;
            }
            e.printStackTrace(System.err);
            return null;
        }
    }

    private Constructor<? extends ProjectHelper> getProjectHelperByService(InputStream inputStream) {
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream, StandardCharsets.UTF_8));
            String line = bufferedReader.readLine();
            bufferedReader.close();
            if (line == null || line.isEmpty()) {
                return null;
            }
            return getHelperConstructor(line);
        } catch (Exception e) {
            System.out.println("Unable to load ProjectHelper from service META-INF/services/org.apache.tools.ant.ProjectHelper (" + e.getMessage() + ")");
            if (!DEBUG) {
                return null;
            }
            e.printStackTrace(System.err);
            return null;
        }
    }

    private Constructor<? extends ProjectHelper> getHelperConstructor(String str) throws BuildException {
        Class<?> clsLoadClass;
        ClassLoader contextClassLoader = LoaderUtils.getContextClassLoader();
        if (contextClassLoader != null) {
            try {
                try {
                    clsLoadClass = contextClassLoader.loadClass(str);
                } catch (Exception e) {
                    throw new BuildException(e);
                }
            } catch (ClassNotFoundException unused) {
                clsLoadClass = null;
            }
        } else {
            clsLoadClass = null;
        }
        if (clsLoadClass == null) {
            clsLoadClass = Class.forName(str);
        }
        return clsLoadClass.asSubclass(ProjectHelper.class).getConstructor(new Class[0]);
    }

    public ProjectHelper getProjectHelperForBuildFile(final Resource resource) throws BuildException {
        ProjectHelper projectHelper = (ProjectHelper) StreamUtils.iteratorAsStream(getHelpers()).filter(new Predicate() { // from class: org.apache.tools.ant.ProjectHelperRepository$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((ProjectHelper) obj).canParseBuildFile(resource);
            }
        }).findFirst().orElse(null);
        if (projectHelper == null) {
            throw new BuildException("BUG: at least the ProjectHelper2 should have supported the file " + resource);
        }
        if (DEBUG) {
            System.out.println("ProjectHelper " + projectHelper.getClass().getName() + " selected for the build file " + resource);
        }
        return projectHelper;
    }

    public ProjectHelper getProjectHelperForAntlib(final Resource resource) throws BuildException {
        ProjectHelper projectHelper = (ProjectHelper) StreamUtils.iteratorAsStream(getHelpers()).filter(new Predicate() { // from class: org.apache.tools.ant.ProjectHelperRepository$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((ProjectHelper) obj).canParseAntlibDescriptor(resource);
            }
        }).findFirst().orElse(null);
        if (projectHelper == null) {
            throw new BuildException("BUG: at least the ProjectHelper2 should have supported the file " + resource);
        }
        if (DEBUG) {
            System.out.println("ProjectHelper " + projectHelper.getClass().getName() + " selected for the antlib " + resource);
        }
        return projectHelper;
    }

    public Iterator<ProjectHelper> getHelpers() {
        final Stream.Builder builder = Stream.builder();
        List<Constructor<? extends ProjectHelper>> list = this.helpers;
        Objects.requireNonNull(builder);
        list.forEach(new Consumer() { // from class: org.apache.tools.ant.ProjectHelperRepository$$ExternalSyntheticLambda2
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                builder.add((Constructor) obj);
            }
        });
        Stream map = builder.add(PROJECTHELPER2_CONSTRUCTOR).build().map(new Function() { // from class: org.apache.tools.ant.ProjectHelperRepository$$ExternalSyntheticLambda3
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ProjectHelperRepository.lambda$getHelpers$2((Constructor) obj);
            }
        });
        final Class<ProjectHelper> cls = ProjectHelper.class;
        Objects.requireNonNull(ProjectHelper.class);
        return map.map(new Function() { // from class: org.apache.tools.ant.ProjectHelperRepository$$ExternalSyntheticLambda4
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return (ProjectHelper) cls.cast((ProjectHelper) obj);
            }
        }).iterator();
    }

    static /* synthetic */ ProjectHelper lambda$getHelpers$2(Constructor constructor) {
        try {
            return (ProjectHelper) constructor.newInstance(new Object[0]);
        } catch (Exception unused) {
            throw new BuildException("Failed to invoke no-arg constructor on " + constructor.getName());
        }
    }
}
