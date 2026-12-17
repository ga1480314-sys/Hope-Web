package org.apache.tools.ant;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Properties;
import java.util.Set;
import java.util.Stack;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.stream.Collectors;
import org.apache.commons.lang3.StringUtils;
import org.apache.tools.ant.launch.Launcher;
import org.apache.tools.ant.taskdefs.Definer;
import org.apache.tools.ant.taskdefs.Property;
import org.apache.tools.ant.taskdefs.Typedef;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes2.dex */
public class ComponentHelper {
    private static final String ANT_PROPERTY_TASK = "property";
    private static final String BUILD_SYSCLASSPATH_ONLY = "only";
    public static final String COMPONENT_HELPER_REFERENCE = "ant.ComponentHelper";
    private static final String ERROR_NO_TASK_LIST_LOAD = "Can't load default task list";
    private static final String ERROR_NO_TYPE_LIST_LOAD = "Can't load default type list";
    private static Properties[] defaultDefinitions = new Properties[2];
    private ComponentHelper next;
    private Project project;
    private final Map<String, List<AntTypeDefinition>> restrictedDefinitions = new HashMap();
    private final Hashtable<String, AntTypeDefinition> antTypeTable = new Hashtable<>();
    private final Hashtable<String, Class<?>> taskClassDefinitions = new Hashtable<>();
    private boolean rebuildTaskClassDefinitions = true;
    private final Hashtable<String, Class<?>> typeClassDefinitions = new Hashtable<>();
    private boolean rebuildTypeClassDefinitions = true;
    private final HashSet<String> checkedNamespaces = new HashSet<>();
    private Stack<String> antLibStack = new Stack<>();
    private String antLibCurrentUri = null;

    public Project getProject() {
        return this.project;
    }

    public static ComponentHelper getComponentHelper(Project project) {
        if (project == null) {
            return null;
        }
        ComponentHelper componentHelper = (ComponentHelper) project.getReference(COMPONENT_HELPER_REFERENCE);
        if (componentHelper != null) {
            return componentHelper;
        }
        ComponentHelper componentHelper2 = new ComponentHelper();
        componentHelper2.setProject(project);
        project.addReference(COMPONENT_HELPER_REFERENCE, componentHelper2);
        return componentHelper2;
    }

    protected ComponentHelper() {
    }

    public void setNext(ComponentHelper componentHelper) {
        this.next = componentHelper;
    }

    public ComponentHelper getNext() {
        return this.next;
    }

    public void setProject(Project project) {
        this.project = project;
    }

    private synchronized Set<String> getCheckedNamespace() {
        return (Set) this.checkedNamespaces.clone();
    }

    private Map<String, List<AntTypeDefinition>> getRestrictedDefinition() {
        ArrayList arrayList;
        HashMap map = new HashMap();
        synchronized (this.restrictedDefinitions) {
            for (Map.Entry<String, List<AntTypeDefinition>> entry : this.restrictedDefinitions.entrySet()) {
                List<AntTypeDefinition> value = entry.getValue();
                synchronized (value) {
                    arrayList = new ArrayList(value);
                }
                map.put(entry.getKey(), arrayList);
            }
        }
        return map;
    }

    public void initSubProject(ComponentHelper componentHelper) {
        Hashtable hashtable = (Hashtable) componentHelper.antTypeTable.clone();
        synchronized (this.antTypeTable) {
            for (AntTypeDefinition antTypeDefinition : hashtable.values()) {
                this.antTypeTable.put(antTypeDefinition.getName(), antTypeDefinition);
            }
        }
        Set<String> checkedNamespace = componentHelper.getCheckedNamespace();
        synchronized (this) {
            this.checkedNamespaces.addAll(checkedNamespace);
        }
        Map<String, List<AntTypeDefinition>> restrictedDefinition = componentHelper.getRestrictedDefinition();
        synchronized (this.restrictedDefinitions) {
            this.restrictedDefinitions.putAll(restrictedDefinition);
        }
    }

    public Object createComponent(UnknownElement unknownElement, String str, String str2) throws BuildException {
        Object objCreateComponent = createComponent(str2);
        if (objCreateComponent instanceof Task) {
            Task task = (Task) objCreateComponent;
            task.setLocation(unknownElement.getLocation());
            task.setTaskType(str2);
            task.setTaskName(unknownElement.getTaskName());
            task.setOwningTarget(unknownElement.getOwningTarget());
            task.init();
        }
        return objCreateComponent;
    }

    public Object createComponent(String str) {
        AntTypeDefinition definition = getDefinition(str);
        if (definition == null) {
            return null;
        }
        return definition.create(this.project);
    }

    public Class<?> getComponentClass(String str) {
        AntTypeDefinition definition = getDefinition(str);
        if (definition == null) {
            return null;
        }
        return definition.getExposedClass(this.project);
    }

    public AntTypeDefinition getDefinition(String str) {
        checkNamespace(str);
        return this.antTypeTable.get(str);
    }

    public void initDefaultDefinitions() {
        initTasks();
        initTypes();
        new DefaultDefinitions(this).execute();
    }

    public void addTaskDefinition(String str, Class<?> cls) {
        checkTaskClass(cls);
        AntTypeDefinition antTypeDefinition = new AntTypeDefinition();
        antTypeDefinition.setName(str);
        antTypeDefinition.setClassLoader(cls.getClassLoader());
        antTypeDefinition.setClass(cls);
        antTypeDefinition.setAdapterClass(TaskAdapter.class);
        antTypeDefinition.setClassName(cls.getName());
        antTypeDefinition.setAdaptToClass(Task.class);
        updateDataTypeDefinition(antTypeDefinition);
    }

    public void checkTaskClass(Class<?> cls) throws BuildException {
        if (!Modifier.isPublic(cls.getModifiers())) {
            String str = cls + " is not public";
            this.project.log(str, 0);
            throw new BuildException(str);
        }
        if (Modifier.isAbstract(cls.getModifiers())) {
            String str2 = cls + " is abstract";
            this.project.log(str2, 0);
            throw new BuildException(str2);
        }
        try {
            cls.getConstructor(null);
            if (Task.class.isAssignableFrom(cls)) {
                return;
            }
            TaskAdapter.checkTaskClass(cls, this.project);
        } catch (NoSuchMethodException unused) {
            String str3 = "No public no-arg constructor in " + cls;
            this.project.log(str3, 0);
            throw new BuildException(str3);
        }
    }

    public Hashtable<String, Class<?>> getTaskDefinitions() {
        synchronized (this.taskClassDefinitions) {
            synchronized (this.antTypeTable) {
                if (this.rebuildTaskClassDefinitions) {
                    this.taskClassDefinitions.clear();
                    this.antTypeTable.entrySet().stream().filter(new Predicate() { // from class: org.apache.tools.ant.ComponentHelper$$ExternalSyntheticLambda2
                        @Override // java.util.function.Predicate
                        public final boolean test(Object obj) {
                            return this.f$0.m2036lambda$getTaskDefinitions$0$orgapachetoolsantComponentHelper((Map.Entry) obj);
                        }
                    }).forEach(new Consumer() { // from class: org.apache.tools.ant.ComponentHelper$$ExternalSyntheticLambda3
                        @Override // java.util.function.Consumer
                        public final void accept(Object obj) {
                            this.f$0.m2037lambda$getTaskDefinitions$1$orgapachetoolsantComponentHelper((Map.Entry) obj);
                        }
                    });
                    this.rebuildTaskClassDefinitions = false;
                }
            }
        }
        return this.taskClassDefinitions;
    }

    /* JADX INFO: renamed from: lambda$getTaskDefinitions$0$org-apache-tools-ant-ComponentHelper, reason: not valid java name */
    /* synthetic */ boolean m2036lambda$getTaskDefinitions$0$orgapachetoolsantComponentHelper(Map.Entry entry) {
        return ((AntTypeDefinition) entry.getValue()).getExposedClass(this.project) != null && Task.class.isAssignableFrom(((AntTypeDefinition) entry.getValue()).getExposedClass(this.project));
    }

    /* JADX INFO: renamed from: lambda$getTaskDefinitions$1$org-apache-tools-ant-ComponentHelper, reason: not valid java name */
    /* synthetic */ void m2037lambda$getTaskDefinitions$1$orgapachetoolsantComponentHelper(Map.Entry entry) {
        this.taskClassDefinitions.put((String) entry.getKey(), ((AntTypeDefinition) entry.getValue()).getTypeClass(this.project));
    }

    public Hashtable<String, Class<?>> getDataTypeDefinitions() {
        synchronized (this.typeClassDefinitions) {
            synchronized (this.antTypeTable) {
                if (this.rebuildTypeClassDefinitions) {
                    this.typeClassDefinitions.clear();
                    this.antTypeTable.entrySet().stream().filter(new Predicate() { // from class: org.apache.tools.ant.ComponentHelper$$ExternalSyntheticLambda4
                        @Override // java.util.function.Predicate
                        public final boolean test(Object obj) {
                            return this.f$0.m2034lambda$getDataTypeDefinitions$2$orgapachetoolsantComponentHelper((Map.Entry) obj);
                        }
                    }).forEach(new Consumer() { // from class: org.apache.tools.ant.ComponentHelper$$ExternalSyntheticLambda5
                        @Override // java.util.function.Consumer
                        public final void accept(Object obj) {
                            this.f$0.m2035lambda$getDataTypeDefinitions$3$orgapachetoolsantComponentHelper((Map.Entry) obj);
                        }
                    });
                    this.rebuildTypeClassDefinitions = false;
                }
            }
        }
        return this.typeClassDefinitions;
    }

    /* JADX INFO: renamed from: lambda$getDataTypeDefinitions$2$org-apache-tools-ant-ComponentHelper, reason: not valid java name */
    /* synthetic */ boolean m2034lambda$getDataTypeDefinitions$2$orgapachetoolsantComponentHelper(Map.Entry entry) {
        return (((AntTypeDefinition) entry.getValue()).getExposedClass(this.project) == null || Task.class.isAssignableFrom(((AntTypeDefinition) entry.getValue()).getExposedClass(this.project))) ? false : true;
    }

    /* JADX INFO: renamed from: lambda$getDataTypeDefinitions$3$org-apache-tools-ant-ComponentHelper, reason: not valid java name */
    /* synthetic */ void m2035lambda$getDataTypeDefinitions$3$orgapachetoolsantComponentHelper(Map.Entry entry) {
        this.typeClassDefinitions.put((String) entry.getKey(), ((AntTypeDefinition) entry.getValue()).getTypeClass(this.project));
    }

    public List<AntTypeDefinition> getRestrictedDefinitions(String str) {
        List<AntTypeDefinition> list;
        synchronized (this.restrictedDefinitions) {
            list = this.restrictedDefinitions.get(str);
        }
        return list;
    }

    public void addDataTypeDefinition(String str, Class<?> cls) {
        AntTypeDefinition antTypeDefinition = new AntTypeDefinition();
        antTypeDefinition.setName(str);
        antTypeDefinition.setClass(cls);
        updateDataTypeDefinition(antTypeDefinition);
        this.project.log(" +User datatype: " + str + "     " + cls.getName(), 4);
    }

    public void addDataTypeDefinition(AntTypeDefinition antTypeDefinition) {
        if (!antTypeDefinition.isRestrict()) {
            updateDataTypeDefinition(antTypeDefinition);
        } else {
            updateRestrictedDefinition(antTypeDefinition);
        }
    }

    public Hashtable<String, AntTypeDefinition> getAntTypeTable() {
        return this.antTypeTable;
    }

    public Task createTask(String str) throws BuildException {
        Task taskCreateNewTask = createNewTask(str);
        if (taskCreateNewTask != null || !str.equals("property")) {
            return taskCreateNewTask;
        }
        addTaskDefinition("property", Property.class);
        return createNewTask(str);
    }

    private Task createNewTask(String str) throws BuildException {
        Object objCreateComponent;
        Class<?> componentClass = getComponentClass(str);
        if (componentClass == null || !Task.class.isAssignableFrom(componentClass) || (objCreateComponent = createComponent(str)) == null) {
            return null;
        }
        if (!(objCreateComponent instanceof Task)) {
            throw new BuildException("Expected a Task from '" + str + "' but got an instance of " + objCreateComponent.getClass().getName() + " instead");
        }
        Task task = (Task) objCreateComponent;
        task.setTaskType(str);
        task.setTaskName(str);
        this.project.log("   +Task: " + str, 4);
        return task;
    }

    public Object createDataType(String str) throws BuildException {
        return createComponent(str);
    }

    public String getElementName(Object obj) {
        return getElementName(obj, false);
    }

    public String getElementName(Object obj, boolean z) {
        Class<?> cls = obj.getClass();
        String name = cls.getName();
        synchronized (this.antTypeTable) {
            Iterator<AntTypeDefinition> it = this.antTypeTable.values().iterator();
            while (true) {
                if (it.hasNext()) {
                    AntTypeDefinition next = it.next();
                    if (name.equals(next.getClassName()) && cls == next.getExposedClass(this.project)) {
                        String name2 = next.getName();
                        if (!z) {
                            name2 = "The <" + name2 + "> type";
                        }
                        return name2;
                    }
                } else {
                    return getUnmappedElementName(obj.getClass(), z);
                }
            }
        }
    }

    public static String getElementName(Project project, Object obj, boolean z) {
        if (project == null) {
            project = Project.getProject(obj);
        }
        if (project == null) {
            return getUnmappedElementName(obj.getClass(), z);
        }
        return getComponentHelper(project).getElementName(obj, z);
    }

    private static String getUnmappedElementName(Class<?> cls, boolean z) {
        if (z) {
            String name = cls.getName();
            return name.substring(name.lastIndexOf(46) + 1);
        }
        return cls.toString();
    }

    private boolean validDefinition(AntTypeDefinition antTypeDefinition) {
        return (antTypeDefinition.getTypeClass(this.project) == null || antTypeDefinition.getExposedClass(this.project) == null) ? false : true;
    }

    private boolean sameDefinition(AntTypeDefinition antTypeDefinition, AntTypeDefinition antTypeDefinition2) {
        boolean zValidDefinition = validDefinition(antTypeDefinition);
        return (zValidDefinition == validDefinition(antTypeDefinition2)) && (!zValidDefinition || antTypeDefinition.sameDefinition(antTypeDefinition2, this.project));
    }

    private void updateRestrictedDefinition(AntTypeDefinition antTypeDefinition) {
        List<AntTypeDefinition> listComputeIfAbsent;
        String name = antTypeDefinition.getName();
        synchronized (this.restrictedDefinitions) {
            listComputeIfAbsent = this.restrictedDefinitions.computeIfAbsent(name, new Function() { // from class: org.apache.tools.ant.ComponentHelper$$ExternalSyntheticLambda1
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ComponentHelper.lambda$updateRestrictedDefinition$4((String) obj);
                }
            });
        }
        synchronized (listComputeIfAbsent) {
            Iterator<AntTypeDefinition> it = listComputeIfAbsent.iterator();
            while (it.hasNext()) {
                if (it.next().getClassName().equals(antTypeDefinition.getClassName())) {
                    it.remove();
                    break;
                }
            }
            listComputeIfAbsent.add(antTypeDefinition);
        }
    }

    static /* synthetic */ List lambda$updateRestrictedDefinition$4(String str) {
        return new ArrayList();
    }

    private void updateDataTypeDefinition(AntTypeDefinition antTypeDefinition) {
        String name = antTypeDefinition.getName();
        synchronized (this.antTypeTable) {
            this.rebuildTaskClassDefinitions = true;
            this.rebuildTypeClassDefinitions = true;
            AntTypeDefinition antTypeDefinition2 = this.antTypeTable.get(name);
            if (antTypeDefinition2 != null) {
                if (sameDefinition(antTypeDefinition, antTypeDefinition2)) {
                    return;
                }
                Class<?> exposedClass = antTypeDefinition2.getExposedClass(this.project);
                this.project.log("Trying to override old definition of " + (exposedClass != null && Task.class.isAssignableFrom(exposedClass) ? "task " : "datatype ") + name, antTypeDefinition.similarDefinition(antTypeDefinition2, this.project) ? 3 : 1);
            }
            this.project.log(" +Datatype " + name + StringUtils.SPACE + antTypeDefinition.getClassName(), 4);
            this.antTypeTable.put(name, antTypeDefinition);
        }
    }

    public void enterAntLib(String str) {
        this.antLibCurrentUri = str;
        this.antLibStack.push(str);
    }

    public String getCurrentAntlibUri() {
        return this.antLibCurrentUri;
    }

    public void exitAntLib() {
        this.antLibStack.pop();
        this.antLibCurrentUri = this.antLibStack.isEmpty() ? null : this.antLibStack.peek();
    }

    private void initTasks() {
        ClassLoader classLoader = getClassLoader(null);
        Properties defaultDefinitions2 = getDefaultDefinitions(false);
        for (String str : defaultDefinitions2.stringPropertyNames()) {
            AntTypeDefinition antTypeDefinition = new AntTypeDefinition();
            antTypeDefinition.setName(str);
            antTypeDefinition.setClassName(defaultDefinitions2.getProperty(str));
            antTypeDefinition.setClassLoader(classLoader);
            antTypeDefinition.setAdaptToClass(Task.class);
            antTypeDefinition.setAdapterClass(TaskAdapter.class);
            this.antTypeTable.put(str, antTypeDefinition);
        }
    }

    private ClassLoader getClassLoader(ClassLoader classLoader) {
        return (this.project.getCoreLoader() == null || BUILD_SYSCLASSPATH_ONLY.equals(this.project.getProperty(MagicNames.BUILD_SYSCLASSPATH))) ? classLoader : this.project.getCoreLoader();
    }

    private static synchronized Properties getDefaultDefinitions(boolean z) throws BuildException {
        char c;
        c = z ? (char) 1 : (char) 0;
        if (defaultDefinitions[c] == null) {
            String str = z ? MagicNames.TYPEDEFS_PROPERTIES_RESOURCE : MagicNames.TASKDEF_PROPERTIES_RESOURCE;
            String str2 = z ? ERROR_NO_TYPE_LIST_LOAD : ERROR_NO_TASK_LIST_LOAD;
            try {
                InputStream resourceAsStream = ComponentHelper.class.getResourceAsStream(str);
                try {
                    if (resourceAsStream == null) {
                        throw new BuildException(str2);
                    }
                    Properties properties = new Properties();
                    properties.load(resourceAsStream);
                    defaultDefinitions[c] = properties;
                    if (resourceAsStream != null) {
                        resourceAsStream.close();
                    }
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
            } catch (IOException e) {
                throw new BuildException(str2, e);
            }
        }
        return defaultDefinitions[c];
    }

    private void initTypes() {
        ClassLoader classLoader = getClassLoader(null);
        Properties defaultDefinitions2 = getDefaultDefinitions(true);
        for (String str : defaultDefinitions2.stringPropertyNames()) {
            AntTypeDefinition antTypeDefinition = new AntTypeDefinition();
            antTypeDefinition.setName(str);
            antTypeDefinition.setClassName(defaultDefinitions2.getProperty(str));
            antTypeDefinition.setClassLoader(classLoader);
            this.antTypeTable.put(str, antTypeDefinition);
        }
    }

    private synchronized void checkNamespace(String str) {
        String strExtractUriFromComponentName = ProjectHelper.extractUriFromComponentName(str);
        if (strExtractUriFromComponentName.isEmpty()) {
            strExtractUriFromComponentName = ProjectHelper.ANT_CORE_URI;
        }
        if (strExtractUriFromComponentName.startsWith("antlib:")) {
            if (this.checkedNamespaces.contains(strExtractUriFromComponentName)) {
                return;
            }
            this.checkedNamespaces.add(strExtractUriFromComponentName);
            if (this.antTypeTable.isEmpty()) {
                initDefaultDefinitions();
            }
            Typedef typedef = new Typedef();
            typedef.setProject(this.project);
            typedef.init();
            typedef.setURI(strExtractUriFromComponentName);
            typedef.setTaskName(strExtractUriFromComponentName);
            typedef.setResource(Definer.makeResourceFromURI(strExtractUriFromComponentName));
            typedef.setOnError(new Definer.OnError("ignore"));
            typedef.execute();
        }
    }

    public String diagnoseCreationFailure(String str, String str2) {
        String absolutePath;
        boolean z;
        boolean z2;
        boolean z3;
        StringWriter stringWriter = new StringWriter();
        PrintWriter printWriter = new PrintWriter(stringWriter);
        printWriter.println("Problem: failed to create " + str2 + StringUtils.SPACE + str);
        File file = new File(System.getProperty("user.home"), Launcher.USER_LIBDIR);
        String property = System.getProperty("ant.home");
        boolean z4 = true;
        boolean z5 = false;
        if (property != null) {
            absolutePath = new File(property, Launcher.ANT_PRIVATELIB).getAbsolutePath();
            z = false;
        } else {
            absolutePath = "ANT_HOME" + File.separatorChar + Launcher.ANT_PRIVATELIB;
            z = true;
        }
        StringBuilder sb = new StringBuilder("        -");
        sb.append(absolutePath);
        sb.append('\n');
        if (z) {
            sb.append("        -the IDE Ant configuration dialogs");
        } else {
            sb.append("        -");
            sb.append(file);
            sb.append("\n        -a directory added on the command line with the -lib argument");
        }
        String string = sb.toString();
        AntTypeDefinition definition = getDefinition(str);
        if (definition == null) {
            printUnknownDefinition(printWriter, str, string);
        } else {
            String className = definition.getClassName();
            boolean zStartsWith = className.startsWith("org.apache.tools.ant.");
            boolean z6 = className.startsWith("org.apache.tools.ant.types.optional") || className.startsWith("org.apache.tools.ant.taskdefs.optional");
            Class<?> clsInnerGetTypeClass = null;
            try {
                clsInnerGetTypeClass = definition.innerGetTypeClass();
                z2 = false;
                z3 = false;
            } catch (ClassNotFoundException unused) {
                z3 = !z6;
                printClassNotFound(printWriter, className, z6, string);
                z2 = true;
            } catch (NoClassDefFoundError e) {
                printNotLoadDependentClass(printWriter, z6, e, string);
                z2 = true;
                z3 = false;
            }
            if (clsInnerGetTypeClass != null) {
                try {
                    definition.innerCreateAndSet(clsInnerGetTypeClass, this.project);
                    printWriter.println("The component could be instantiated.");
                } catch (IllegalAccessException unused2) {
                    printWriter.println("Cause: The constructor for " + className + " is private and cannot be invoked.");
                    z5 = true;
                } catch (InstantiationException unused3) {
                    printWriter.println("Cause: The class " + className + " is abstract and cannot be instantiated.");
                    z5 = true;
                } catch (NoClassDefFoundError e2) {
                    printWriter.println("Cause:  A class needed by class " + className + " cannot be found: ");
                    printWriter.println("       " + e2.getMessage());
                    printWriter.println("Action: Determine what extra JAR files are needed, and place them in:");
                    printWriter.println(string);
                } catch (NoSuchMethodException unused4) {
                    printWriter.println("Cause: The class " + className + " has no compatible constructor.");
                    z5 = true;
                } catch (InvocationTargetException e3) {
                    Throwable targetException = e3.getTargetException();
                    printWriter.println("Cause: The constructor threw the exception");
                    printWriter.println(targetException.toString());
                    targetException.printStackTrace(printWriter);
                    z5 = true;
                }
            }
            z4 = z2;
            printWriter.println();
            printWriter.println("Do not panic, this is a common problem.");
            if (z3) {
                printWriter.println("It may just be a typographical error in the build file or the task/type declaration.");
            }
            if (z4) {
                printWriter.println("The commonest cause is a missing JAR.");
            }
            if (z5) {
                printWriter.println("This is quite a low level problem, which may need consultation with the author of the task.");
                if (zStartsWith) {
                    printWriter.println("This may be the Ant team. Please file a defect or contact the developer team.");
                } else {
                    printWriter.println("This does not appear to be a task bundled with Ant.");
                    printWriter.println("Please take it up with the supplier of the third-party " + str2 + BranchConfig.LOCAL_REPOSITORY);
                    printWriter.println("If you have written it yourself, you probably have a bug to fix.");
                }
            } else {
                printWriter.println();
                printWriter.println("This is not a bug; it is a configuration problem");
            }
        }
        printWriter.flush();
        printWriter.close();
        return stringWriter.toString();
    }

    private void printUnknownDefinition(PrintWriter printWriter, String str, String str2) {
        boolean zStartsWith = str.startsWith("antlib:");
        String strExtractUriFromComponentName = ProjectHelper.extractUriFromComponentName(str);
        printWriter.println("Cause: The name is undefined.");
        printWriter.println("Action: Check the spelling.");
        printWriter.println("Action: Check that any custom tasks/types have been declared.");
        printWriter.println("Action: Check that any <presetdef>/<macrodef> declarations have taken place.");
        if (strExtractUriFromComponentName.isEmpty()) {
            return;
        }
        List<AntTypeDefinition> listFindTypeMatches = findTypeMatches(strExtractUriFromComponentName);
        if (listFindTypeMatches.isEmpty()) {
            printWriter.println("No types or tasks have been defined in this namespace yet");
            if (zStartsWith) {
                printWriter.println();
                printWriter.println("This appears to be an antlib declaration. ");
                printWriter.println("Action: Check that the implementing library exists in one of:");
                printWriter.println(str2);
                return;
            }
            return;
        }
        printWriter.println();
        printWriter.println("The definitions in the namespace " + strExtractUriFromComponentName + " are:");
        Iterator<AntTypeDefinition> it = listFindTypeMatches.iterator();
        while (it.hasNext()) {
            printWriter.println("    " + ProjectHelper.extractNameFromComponentName(it.next().getName()));
        }
    }

    private void printClassNotFound(PrintWriter printWriter, String str, boolean z, String str2) {
        printWriter.println("Cause: the class " + str + " was not found.");
        if (z) {
            printWriter.println("        This looks like one of Ant's optional components.");
            printWriter.println("Action: Check that the appropriate optional JAR exists in");
            printWriter.println(str2);
        } else {
            printWriter.println("Action: Check that the component has been correctly declared");
            printWriter.println("        and that the implementing JAR is in one of:");
            printWriter.println(str2);
        }
    }

    private void printNotLoadDependentClass(PrintWriter printWriter, boolean z, NoClassDefFoundError noClassDefFoundError, String str) {
        printWriter.println("Cause: Could not load a dependent class " + noClassDefFoundError.getMessage());
        if (z) {
            printWriter.println("       It is not enough to have Ant's optional JARs");
            printWriter.println("       you need the JAR files that the optional tasks depend upon.");
            printWriter.println("       Ant's optional task dependencies are listed in the manual.");
        } else {
            printWriter.println("       This class may be in a separate JAR that is not installed.");
        }
        printWriter.println("Action: Determine what extra JAR files are needed, and place them in one of:");
        printWriter.println(str);
    }

    private List<AntTypeDefinition> findTypeMatches(final String str) {
        List<AntTypeDefinition> list;
        synchronized (this.antTypeTable) {
            list = (List) this.antTypeTable.values().stream().filter(new Predicate() { // from class: org.apache.tools.ant.ComponentHelper$$ExternalSyntheticLambda0
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return ((AntTypeDefinition) obj).getName().startsWith(str);
                }
            }).collect(Collectors.toList());
        }
        return list;
    }
}
