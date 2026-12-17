package org.apache.tools.ant.taskdefs.optional.script;

import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.function.BinaryOperator;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.function.Supplier;
import java.util.stream.Collectors;
import org.apache.tools.ant.AntTypeDefinition;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.ComponentHelper;
import org.apache.tools.ant.MagicNames;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.ProjectHelper;
import org.apache.tools.ant.taskdefs.DefBase;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.util.ClasspathUtils;
import org.apache.tools.ant.util.ScriptManager;
import org.apache.tools.ant.util.ScriptRunnerBase;
import org.apache.tools.ant.util.ScriptRunnerHelper;

/* JADX INFO: loaded from: classes2.dex */
public class ScriptDef extends DefBase {
    private Set<String> attributeSet;
    private String name;
    private Map<String, NestedElement> nestedElementMap;
    private ScriptRunnerHelper helper = new ScriptRunnerHelper();
    private List<Attribute> attributes = new ArrayList();
    private List<NestedElement> nestedElements = new ArrayList();

    public static /* synthetic */ LinkedHashMap $r8$lambda$Rr5wHpoNM5boD4b5K8greFBFLF8() {
        return new LinkedHashMap();
    }

    static /* synthetic */ String lambda$withDefault$2(String str, String str2) {
        return str2;
    }

    public ScriptDef() {
        this.helper.setSetBeans(false);
    }

    @Override // org.apache.tools.ant.ProjectComponent
    public void setProject(Project project) {
        super.setProject(project);
        this.helper.setProjectComponent(this);
    }

    public void setName(String str) {
        this.name = str;
    }

    public boolean isAttributeSupported(String str) {
        return this.attributeSet.contains(str);
    }

    public static class Attribute {
        private String defaultValue;
        private String name;

        public void setName(String str) {
            this.name = str.toLowerCase(Locale.ENGLISH);
        }

        String getName() {
            return this.name;
        }

        public void setDefault(String str) {
            this.defaultValue = str;
        }

        String getDefault() {
            return this.defaultValue;
        }

        boolean hasDefault() {
            return this.defaultValue != null;
        }
    }

    public void addAttribute(Attribute attribute) {
        this.attributes.add(attribute);
    }

    public static class NestedElement {
        private String className;
        private String name;
        private String type;

        public void setName(String str) {
            this.name = str.toLowerCase(Locale.ENGLISH);
        }

        public void setType(String str) {
            this.type = str;
        }

        public void setClassName(String str) {
            this.className = str;
        }
    }

    public void addElement(NestedElement nestedElement) {
        this.nestedElements.add(nestedElement);
    }

    @Override // org.apache.tools.ant.Task
    public void execute() {
        if (this.name == null) {
            throw new BuildException("scriptdef requires a name attribute to name the script");
        }
        if (this.helper.getLanguage() == null) {
            throw new BuildException("scriptdef requires a language attribute to specify the script language");
        }
        if (this.helper.getSrc() == null && this.helper.getEncoding() != null) {
            throw new BuildException("scriptdef requires a src attribute if the encoding is set");
        }
        if (getAntlibClassLoader() != null || hasCpDelegate()) {
            this.helper.setClassLoader(createLoader());
        }
        this.attributeSet = new HashSet();
        for (Attribute attribute : this.attributes) {
            if (attribute.name != null) {
                if (!this.attributeSet.contains(attribute.name)) {
                    this.attributeSet.add(attribute.name);
                } else {
                    throw new BuildException("scriptdef <%s> declares the %s attribute more than once", this.name, attribute.name);
                }
            } else {
                throw new BuildException("scriptdef <attribute> elements must specify an attribute name");
            }
        }
        this.nestedElementMap = new HashMap();
        for (NestedElement nestedElement : this.nestedElements) {
            if (nestedElement.name != null) {
                if (!this.nestedElementMap.containsKey(nestedElement.name)) {
                    if (nestedElement.className != null || nestedElement.type != null) {
                        if (nestedElement.className == null || nestedElement.type == null) {
                            this.nestedElementMap.put(nestedElement.name, nestedElement);
                        } else {
                            throw new BuildException("scriptdef <element> elements must specify only one of the classname and type attributes");
                        }
                    } else {
                        throw new BuildException("scriptdef <element> elements must specify either a classname or type attribute");
                    }
                } else {
                    throw new BuildException("scriptdef <%s> declares the %s nested element more than once", this.name, nestedElement.name);
                }
            } else {
                throw new BuildException("scriptdef <element> elements must specify an element name");
            }
        }
        Map<String, ScriptDef> mapLookupScriptRepository = lookupScriptRepository();
        String strGenComponentName = ProjectHelper.genComponentName(getURI(), this.name);
        this.name = strGenComponentName;
        mapLookupScriptRepository.put(strGenComponentName, this);
        AntTypeDefinition antTypeDefinition = new AntTypeDefinition();
        antTypeDefinition.setName(this.name);
        antTypeDefinition.setClass(ScriptDefBase.class);
        ComponentHelper.getComponentHelper(getProject()).addDataTypeDefinition(antTypeDefinition);
    }

    private Map<String, ScriptDef> lookupScriptRepository() {
        Map<String, ScriptDef> map;
        Project project = getProject();
        synchronized (project) {
            map = (Map) project.getReference(MagicNames.SCRIPT_REPOSITORY);
            if (map == null) {
                map = new HashMap<>();
                project.addReference(MagicNames.SCRIPT_REPOSITORY, map);
            }
        }
        return map;
    }

    public Object createNestedElement(String str) {
        Object objNewInstance;
        Object objCreateTask;
        NestedElement nestedElement = this.nestedElementMap.get(str);
        if (nestedElement != null) {
            String str2 = nestedElement.className;
            if (str2 == null) {
                objCreateTask = getProject().createTask(nestedElement.type);
                if (objCreateTask == null) {
                    objCreateTask = getProject().createDataType(nestedElement.type);
                }
            } else {
                try {
                    objNewInstance = ClasspathUtils.newInstance(str2, createLoader());
                } catch (BuildException unused) {
                    objNewInstance = ClasspathUtils.newInstance(str2, ScriptDef.class.getClassLoader());
                }
                objCreateTask = objNewInstance;
                getProject().setProjectReference(objCreateTask);
            }
            if (objCreateTask != null) {
                return objCreateTask;
            }
            throw new BuildException("<%s> is unable to create the <%s> nested element", this.name, str);
        }
        throw new BuildException("<%s> does not support the <%s> nested element", this.name, str);
    }

    @Deprecated
    public void executeScript(Map<String, String> map, Map<String, List<Object>> map2) {
        executeScript(map, map2, null);
    }

    public void executeScript(Map<String, String> map, Map<String, List<Object>> map2, ScriptDefBase scriptDefBase) {
        ScriptRunnerBase scriptRunner = this.helper.getScriptRunner();
        scriptRunner.m2152lambda$addBeans$0$orgapachetoolsantutilScriptRunnerBase("attributes", withDefault(map));
        scriptRunner.m2152lambda$addBeans$0$orgapachetoolsantutilScriptRunnerBase("elements", map2);
        scriptRunner.m2152lambda$addBeans$0$orgapachetoolsantutilScriptRunnerBase("project", getProject());
        if (scriptDefBase != null) {
            scriptRunner.m2152lambda$addBeans$0$orgapachetoolsantutilScriptRunnerBase("self", scriptDefBase);
        }
        scriptRunner.executeScript("scriptdef_" + this.name);
    }

    @Deprecated
    public void setManager(String str) {
        this.helper.setManager(str);
    }

    public void setManager(ScriptManager scriptManager) {
        this.helper.setManager(scriptManager);
    }

    public void setLanguage(String str) {
        this.helper.setLanguage(str);
    }

    public void setCompiled(boolean z) {
        this.helper.setCompiled(z);
    }

    public void setSrc(File file) {
        this.helper.setSrc(file);
    }

    public void setEncoding(String str) {
        this.helper.setEncoding(str);
    }

    public void setSetBeans(boolean z) {
        this.helper.setSetBeans(z);
    }

    public void addText(String str) {
        this.helper.addText(str);
    }

    public void add(ResourceCollection resourceCollection) {
        this.helper.add(resourceCollection);
    }

    private Map<String, String> withDefault(Map<String, String> map) {
        Set set = (Set) this.attributeSet.stream().filter(new Predicate() { // from class: org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return this.f$0.m2122lambda$withDefault$0$orgapachetoolsanttaskdefsoptionalscriptScriptDef((String) obj);
            }
        }).map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ScriptDef.lambda$withDefault$1((String) obj);
            }
        }).collect(Collectors.toSet());
        if (!set.isEmpty()) {
            throw new BuildException("Found unsupported attributes " + set);
        }
        if (this.attributes.isEmpty()) {
            return map;
        }
        Map<String, String> map2 = (Map) this.attributes.stream().filter(new Predicate() { // from class: org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((ScriptDef.Attribute) obj).hasDefault();
            }
        }).collect(Collectors.toMap(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda3
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((ScriptDef.Attribute) obj).getName();
            }
        }, new Function() { // from class: org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda4
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((ScriptDef.Attribute) obj).getDefault();
            }
        }, new BinaryOperator() { // from class: org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda5
            @Override // java.util.function.BiFunction
            public final Object apply(Object obj, Object obj2) {
                return ScriptDef.lambda$withDefault$2((String) obj, (String) obj2);
            }
        }, new Supplier() { // from class: org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda6
            @Override // java.util.function.Supplier
            public final Object get() {
                return ScriptDef.$r8$lambda$Rr5wHpoNM5boD4b5K8greFBFLF8();
            }
        }));
        map2.putAll(map);
        return map2;
    }

    static /* synthetic */ String lambda$withDefault$1(String str) {
        return "@" + str;
    }

    /* JADX INFO: renamed from: lambda$withDefault$0$org-apache-tools-ant-taskdefs-optional-script-ScriptDef, reason: not valid java name */
    /* synthetic */ boolean m2122lambda$withDefault$0$orgapachetoolsanttaskdefsoptionalscriptScriptDef(String str) {
        return !isAttributeSupported(str);
    }
}
