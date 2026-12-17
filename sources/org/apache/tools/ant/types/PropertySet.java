package org.apache.tools.ant.types;

import java.util.AbstractMap;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Properties;
import java.util.Set;
import java.util.Stack;
import java.util.TreeMap;
import java.util.function.BinaryOperator;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.PropertyHelper;
import org.apache.tools.ant.types.resources.MappedResource;
import org.apache.tools.ant.types.resources.PropertyResource;
import org.apache.tools.ant.types.selectors.FilenameSelector;
import org.apache.tools.ant.util.FileNameMapper;
import org.apache.tools.ant.util.regexp.RegexpMatcher;
import org.apache.tools.ant.util.regexp.RegexpMatcherFactory;

/* JADX INFO: loaded from: classes2.dex */
public class PropertySet extends DataType implements ResourceCollection {
    private Set<String> cachedNames;
    private Mapper mapper;
    private boolean dynamic = true;
    private boolean negate = false;
    private List<PropertyRef> ptyRefs = new ArrayList();
    private List<PropertySet> setRefs = new ArrayList();
    private boolean noAttributeSet = true;

    static /* synthetic */ String lambda$getAllSystemProperties$0(String str) {
        return str;
    }

    static /* synthetic */ Object lambda$getAllSystemProperties$2(Object obj, Object obj2) {
        return obj2;
    }

    public static class PropertyRef {
        private String builtin;
        private int count;
        private String name;
        private String prefix;
        private String regex;

        public void setName(String str) {
            assertValid("name", str);
            this.name = str;
        }

        public void setRegex(String str) {
            assertValid(FilenameSelector.REGEX_KEY, str);
            this.regex = str;
        }

        public void setPrefix(String str) {
            assertValid("prefix", str);
            this.prefix = str;
        }

        public void setBuiltin(BuiltinPropertySetName builtinPropertySetName) {
            String value = builtinPropertySetName.getValue();
            assertValid("builtin", value);
            this.builtin = value;
        }

        private void assertValid(String str, String str2) {
            if (str2 == null || str2.length() < 1) {
                throw new BuildException("Invalid attribute: " + str);
            }
            int i = this.count + 1;
            this.count = i;
            if (i != 1) {
                throw new BuildException("Attributes name, regex, and prefix are mutually exclusive");
            }
        }

        public String toString() {
            return "name=" + this.name + ", regex=" + this.regex + ", prefix=" + this.prefix + ", builtin=" + this.builtin;
        }
    }

    public void appendName(String str) {
        PropertyRef propertyRef = new PropertyRef();
        propertyRef.setName(str);
        addPropertyref(propertyRef);
    }

    public void appendRegex(String str) {
        PropertyRef propertyRef = new PropertyRef();
        propertyRef.setRegex(str);
        addPropertyref(propertyRef);
    }

    public void appendPrefix(String str) {
        PropertyRef propertyRef = new PropertyRef();
        propertyRef.setPrefix(str);
        addPropertyref(propertyRef);
    }

    public void appendBuiltin(BuiltinPropertySetName builtinPropertySetName) {
        PropertyRef propertyRef = new PropertyRef();
        propertyRef.setBuiltin(builtinPropertySetName);
        addPropertyref(propertyRef);
    }

    public void setMapper(String str, String str2, String str3) {
        Mapper mapperCreateMapper = createMapper();
        Mapper.MapperType mapperType = new Mapper.MapperType();
        mapperType.setValue(str);
        mapperCreateMapper.setType(mapperType);
        mapperCreateMapper.setFrom(str2);
        mapperCreateMapper.setTo(str3);
    }

    public void addPropertyref(PropertyRef propertyRef) {
        assertNotReference();
        setChecked(false);
        this.ptyRefs.add(propertyRef);
    }

    public void addPropertyset(PropertySet propertySet) {
        assertNotReference();
        setChecked(false);
        this.setRefs.add(propertySet);
    }

    public Mapper createMapper() {
        assertNotReference();
        if (this.mapper != null) {
            throw new BuildException("Too many <mapper>s!");
        }
        this.mapper = new Mapper(getProject());
        setChecked(false);
        return this.mapper;
    }

    public void add(FileNameMapper fileNameMapper) {
        createMapper().add(fileNameMapper);
    }

    public void setDynamic(boolean z) {
        assertNotReference();
        this.dynamic = z;
    }

    public void setNegate(boolean z) {
        assertNotReference();
        this.negate = z;
    }

    public boolean getDynamic() {
        if (isReference()) {
            return getRef().dynamic;
        }
        dieOnCircularReference();
        return this.dynamic;
    }

    public Mapper getMapper() {
        if (isReference()) {
            return getRef().mapper;
        }
        dieOnCircularReference();
        return this.mapper;
    }

    private Map<String, Object> getAllSystemProperties() {
        return (Map) System.getProperties().stringPropertyNames().stream().collect(Collectors.toMap(new Function() { // from class: org.apache.tools.ant.types.PropertySet$$ExternalSyntheticLambda4
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return PropertySet.lambda$getAllSystemProperties$0((String) obj);
            }
        }, new Function() { // from class: org.apache.tools.ant.types.PropertySet$$ExternalSyntheticLambda5
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return System.getProperties().getProperty((String) obj);
            }
        }, new BinaryOperator() { // from class: org.apache.tools.ant.types.PropertySet$$ExternalSyntheticLambda6
            @Override // java.util.function.BiFunction
            public final Object apply(Object obj, Object obj2) {
                return PropertySet.lambda$getAllSystemProperties$2(obj, obj2);
            }
        }));
    }

    public Properties getProperties() {
        Properties properties = new Properties();
        properties.putAll(getPropertyMap());
        return properties;
    }

    private Map<String, Object> getPropertyMap() {
        String[] strArrMapFileName;
        if (isReference()) {
            return getRef().getPropertyMap();
        }
        dieOnCircularReference();
        Mapper mapper = getMapper();
        FileNameMapper implementation = mapper == null ? null : mapper.getImplementation();
        Map<String, Object> effectiveProperties = getEffectiveProperties();
        Set<String> propertyNames = getPropertyNames(effectiveProperties);
        HashMap map = new HashMap();
        for (String str : propertyNames) {
            Object obj = effectiveProperties.get(str);
            if (obj != null) {
                if (implementation != null && (strArrMapFileName = implementation.mapFileName(str)) != null) {
                    str = strArrMapFileName[0];
                }
                map.put(str, obj);
            }
        }
        return map;
    }

    private Map<String, Object> getEffectiveProperties() {
        Map<String, Object> allSystemProperties;
        Project project = getProject();
        if (project == null) {
            allSystemProperties = getAllSystemProperties();
        } else {
            final PropertyHelper propertyHelper = PropertyHelper.getPropertyHelper(project);
            allSystemProperties = (Map) project.getPropertyNames().stream().map(new Function() { // from class: org.apache.tools.ant.types.PropertySet$$ExternalSyntheticLambda8
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return PropertySet.lambda$getEffectiveProperties$3(propertyHelper, (String) obj);
                }
            }).filter(new Predicate() { // from class: org.apache.tools.ant.types.PropertySet$$ExternalSyntheticLambda9
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return PropertySet.lambda$getEffectiveProperties$4((AbstractMap.SimpleImmutableEntry) obj);
                }
            }).collect(Collectors.toMap(new Function() { // from class: org.apache.tools.ant.types.PropertySet$$ExternalSyntheticLambda10
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return (String) ((AbstractMap.SimpleImmutableEntry) obj).getKey();
                }
            }, new Function() { // from class: org.apache.tools.ant.types.PropertySet$$ExternalSyntheticLambda1
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((AbstractMap.SimpleImmutableEntry) obj).getValue();
                }
            }));
        }
        Iterator<PropertySet> it = this.setRefs.iterator();
        while (it.hasNext()) {
            allSystemProperties.putAll(it.next().getPropertyMap());
        }
        return allSystemProperties;
    }

    static /* synthetic */ AbstractMap.SimpleImmutableEntry lambda$getEffectiveProperties$3(PropertyHelper propertyHelper, String str) {
        return new AbstractMap.SimpleImmutableEntry(str, propertyHelper.getProperty(str));
    }

    static /* synthetic */ boolean lambda$getEffectiveProperties$4(AbstractMap.SimpleImmutableEntry simpleImmutableEntry) {
        return simpleImmutableEntry.getValue() != null;
    }

    private Set<String> getPropertyNames(Map<String, Object> map) {
        Set<String> set;
        Set<String> set2;
        if (getDynamic() || (set2 = this.cachedNames) == null) {
            set = set2;
            HashSet hashSet = new HashSet();
            addPropertyNames(hashSet, map);
            Iterator<PropertySet> it = this.setRefs.iterator();
            while (it.hasNext()) {
                hashSet.addAll(it.next().getPropertyMap().keySet());
            }
            HashSet hashSet2 = hashSet;
            if (this.negate) {
                HashSet hashSet3 = new HashSet(map.keySet());
                hashSet3.removeAll(hashSet);
                hashSet2 = hashSet3;
            }
            set = hashSet2;
            if (!getDynamic()) {
                this.cachedNames = hashSet2;
                set = hashSet2;
            }
        }
        set = set2;
        return set;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:64:0x00cf A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:65:0x00e0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:66:0x00ed A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:67:0x00d7 A[SYNTHETIC] */
    private void addPropertyNames(Set<String> set, Map<String, Object> map) {
        if (isReference()) {
            getRef().addPropertyNames(set, map);
        }
        dieOnCircularReference();
        for (PropertyRef propertyRef : this.ptyRefs) {
            if (propertyRef.name != null) {
                if (map.get(propertyRef.name) != null) {
                    set.add(propertyRef.name);
                }
            } else if (propertyRef.prefix == null) {
                if (propertyRef.regex == null) {
                    if (propertyRef.builtin != null) {
                        String str = propertyRef.builtin;
                        str.hashCode();
                        byte b = -1;
                        switch (str) {
                            case "commandline":
                                b = 0;
                            case "system":
                                b = 1;
                            case "all":
                                b = 2;
                            default:
                                switch (b) {
                                    case 0:
                                        set.addAll(getProject().getUserProperties().keySet());
                                        break;
                                    case 1:
                                        set.addAll(getAllSystemProperties().keySet());
                                        break;
                                    case 2:
                                        set.addAll(map.keySet());
                                        break;
                                    default:
                                        throw new BuildException("Impossible: Invalid builtin attribute!");
                                }
                        }
                    } else {
                        throw new BuildException("Impossible: Invalid PropertyRef!");
                    }
                } else {
                    RegexpMatcher regexpMatcherNewRegexpMatcher = new RegexpMatcherFactory().newRegexpMatcher();
                    regexpMatcherNewRegexpMatcher.setPattern(propertyRef.regex);
                    for (String str2 : map.keySet()) {
                        if (regexpMatcherNewRegexpMatcher.matches(str2)) {
                            set.add(str2);
                        }
                    }
                }
            } else {
                for (String str3 : map.keySet()) {
                    if (str3.startsWith(propertyRef.prefix)) {
                        set.add(str3);
                    }
                }
            }
        }
    }

    protected PropertySet getRef() {
        return (PropertySet) getCheckedRef(PropertySet.class);
    }

    @Override // org.apache.tools.ant.types.DataType
    public final void setRefid(Reference reference) {
        if (!this.noAttributeSet) {
            throw tooManyAttributes();
        }
        super.setRefid(reference);
    }

    protected final void assertNotReference() {
        if (isReference()) {
            throw tooManyAttributes();
        }
        this.noAttributeSet = false;
    }

    public static class BuiltinPropertySetName extends EnumeratedAttribute {
        static final String ALL = "all";
        static final String COMMANDLINE = "commandline";
        static final String SYSTEM = "system";

        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{ALL, SYSTEM, COMMANDLINE};
        }
    }

    @Override // org.apache.tools.ant.types.DataType
    public String toString() {
        if (isReference()) {
            return getRef().toString();
        }
        dieOnCircularReference();
        return (String) new TreeMap(getPropertyMap()).entrySet().stream().map(new Function() { // from class: org.apache.tools.ant.types.PropertySet$$ExternalSyntheticLambda7
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return PropertySet.lambda$toString$5((Map.Entry) obj);
            }
        }).collect(Collectors.joining(", "));
    }

    static /* synthetic */ String lambda$toString$5(Map.Entry entry) {
        return ((String) entry.getKey()) + "=" + entry.getValue();
    }

    @Override // java.lang.Iterable
    public Iterator<Resource> iterator() {
        if (isReference()) {
            return getRef().iterator();
        }
        dieOnCircularReference();
        Stream map = getPropertyNames(getEffectiveProperties()).stream().map(new Function() { // from class: org.apache.tools.ant.types.PropertySet$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return this.f$0.m2133lambda$iterator$6$orgapachetoolsanttypesPropertySet((String) obj);
            }
        });
        final Optional map2 = Optional.ofNullable(getMapper()).map(new Function() { // from class: org.apache.tools.ant.types.PropertySet$$ExternalSyntheticLambda2
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Mapper) obj).getImplementation();
            }
        });
        if (map2.isPresent()) {
            map = map.map(new Function() { // from class: org.apache.tools.ant.types.PropertySet$$ExternalSyntheticLambda3
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return PropertySet.lambda$iterator$7(map2, (Resource) obj);
                }
            });
        }
        return map.iterator();
    }

    /* JADX INFO: renamed from: lambda$iterator$6$org-apache-tools-ant-types-PropertySet, reason: not valid java name */
    /* synthetic */ Resource m2133lambda$iterator$6$orgapachetoolsanttypesPropertySet(String str) {
        return new PropertyResource(getProject(), str);
    }

    static /* synthetic */ Resource lambda$iterator$7(Optional optional, Resource resource) {
        return new MappedResource(resource, (FileNameMapper) optional.get());
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public int size() {
        return isReference() ? getRef().size() : getProperties().size();
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public boolean isFilesystemOnly() {
        if (isReference()) {
            return getRef().isFilesystemOnly();
        }
        dieOnCircularReference();
        return false;
    }

    @Override // org.apache.tools.ant.types.DataType
    protected synchronized void dieOnCircularReference(Stack<Object> stack, Project project) throws BuildException {
        if (isChecked()) {
            return;
        }
        if (isReference()) {
            super.dieOnCircularReference(stack, project);
        } else {
            Mapper mapper = this.mapper;
            if (mapper != null) {
                pushAndInvokeCircularReferenceCheck(mapper, stack, project);
            }
            Iterator<PropertySet> it = this.setRefs.iterator();
            while (it.hasNext()) {
                pushAndInvokeCircularReferenceCheck(it.next(), stack, project);
            }
            setChecked(true);
        }
    }
}
