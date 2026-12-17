package org.apache.tools.ant;

import java.io.File;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Hashtable;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;
import java.util.OptionalDouble;
import java.util.OptionalInt;
import java.util.OptionalLong;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.function.Supplier;
import org.apache.tools.ant.taskdefs.PreSetDef;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.resources.FileResource;
import org.apache.tools.ant.util.StringUtils;

/* JADX INFO: loaded from: classes2.dex */
public final class IntrospectionHelper {
    private static final String ELLIPSIS = "...";
    private static final int MAX_REPORT_NESTED_TEXT = 20;
    protected static final String NOT_SUPPORTED_CHILD_POSTFIX = "\" element.";
    protected static final String NOT_SUPPORTED_CHILD_PREFIX = " doesn't support the nested \"";
    private final Method addText;
    private final Class<?> bean;
    private static final Map<String, IntrospectionHelper> HELPERS = new Hashtable();
    private static final Map<Class<?>, Class<?>> PRIMITIVE_TYPE_MAP = new HashMap(8);
    private final Map<String, Class<?>> attributeTypes = new Hashtable();
    private final Map<String, AttributeSetter> attributeSetters = new Hashtable();
    private final Map<String, Class<?>> nestedTypes = new Hashtable();
    private final Map<String, NestedCreator> nestedCreators = new Hashtable();
    private final List<Method> addTypeMethods = new ArrayList();

    static {
        Class<?>[] clsArr = {Boolean.TYPE, Byte.TYPE, Character.TYPE, Short.TYPE, Integer.TYPE, Long.TYPE, Float.TYPE, Double.TYPE};
        Class<?>[] clsArr2 = {Boolean.class, Byte.class, Character.class, Short.class, Integer.class, Long.class, Float.class, Double.class};
        for (int i = 0; i < 8; i++) {
            PRIMITIVE_TYPE_MAP.put(clsArr[i], clsArr2[i]);
        }
    }

    private IntrospectionHelper(Class<?> cls) {
        Constructor<?> constructor;
        Constructor<?> constructor2;
        AttributeSetter attributeSetterCreateAttributeSetter;
        this.bean = cls;
        Method method = null;
        for (Method method2 : cls.getMethods()) {
            String name = method2.getName();
            Class<?> returnType = method2.getReturnType();
            Class<?>[] parameterTypes = method2.getParameterTypes();
            if (parameterTypes.length == 1 && Void.TYPE.equals(returnType) && ("add".equals(name) || "addConfigured".equals(name))) {
                insertAddTypeMethod(method2);
            } else if ((!ProjectComponent.class.isAssignableFrom(cls) || parameterTypes.length != 1 || !isHiddenSetMethod(name, parameterTypes[0])) && (!isContainer() || parameterTypes.length != 1 || !"addTask".equals(name) || !Task.class.equals(parameterTypes[0]))) {
                if ("addText".equals(name) && Void.TYPE.equals(returnType) && parameterTypes.length == 1 && String.class.equals(parameterTypes[0])) {
                    method = method2;
                } else if (name.startsWith("set") && Void.TYPE.equals(returnType) && parameterTypes.length == 1 && !parameterTypes[0].isArray()) {
                    String propertyName = getPropertyName(name, "set");
                    AttributeSetter attributeSetter = this.attributeSetters.get(propertyName);
                    if ((attributeSetter == null || (!String.class.equals(parameterTypes[0]) && (!File.class.equals(parameterTypes[0]) || (!Resource.class.equals(attributeSetter.type) && !FileProvider.class.equals(attributeSetter.type))))) && (attributeSetterCreateAttributeSetter = createAttributeSetter(method2, parameterTypes[0], propertyName)) != null) {
                        this.attributeTypes.put(propertyName, parameterTypes[0]);
                        this.attributeSetters.put(propertyName, attributeSetterCreateAttributeSetter);
                    }
                } else if (name.startsWith("create") && !returnType.isArray() && !returnType.isPrimitive() && parameterTypes.length == 0) {
                    String propertyName2 = getPropertyName(name, "create");
                    if (this.nestedCreators.get(propertyName2) == null) {
                        this.nestedTypes.put(propertyName2, returnType);
                        this.nestedCreators.put(propertyName2, new CreateNestedCreator(method2));
                    }
                } else if (name.startsWith("addConfigured") && Void.TYPE.equals(returnType) && parameterTypes.length == 1 && !String.class.equals(parameterTypes[0]) && !parameterTypes[0].isArray() && !parameterTypes[0].isPrimitive()) {
                    try {
                        constructor2 = parameterTypes[0].getConstructor(new Class[0]);
                    } catch (NoSuchMethodException unused) {
                        constructor2 = parameterTypes[0].getConstructor(Project.class);
                    }
                    try {
                        String propertyName3 = getPropertyName(name, "addConfigured");
                        this.nestedTypes.put(propertyName3, parameterTypes[0]);
                        this.nestedCreators.put(propertyName3, new AddNestedCreator(method2, constructor2, 2));
                    } catch (NoSuchMethodException unused2) {
                    }
                } else if (name.startsWith("add") && Void.TYPE.equals(returnType) && parameterTypes.length == 1 && !String.class.equals(parameterTypes[0]) && !parameterTypes[0].isArray() && !parameterTypes[0].isPrimitive()) {
                    try {
                        constructor = parameterTypes[0].getConstructor(new Class[0]);
                    } catch (NoSuchMethodException unused3) {
                        constructor = parameterTypes[0].getConstructor(Project.class);
                    }
                    String propertyName4 = getPropertyName(name, "add");
                    if (this.nestedTypes.get(propertyName4) == null) {
                        this.nestedTypes.put(propertyName4, parameterTypes[0]);
                        this.nestedCreators.put(propertyName4, new AddNestedCreator(method2, constructor, 1));
                    }
                }
            }
        }
        this.addText = method;
    }

    private boolean isHiddenSetMethod(String str, Class<?> cls) {
        return ("setLocation".equals(str) && Location.class.equals(cls)) || ("setTaskType".equals(str) && String.class.equals(cls));
    }

    public static IntrospectionHelper getHelper(Class<?> cls) {
        return getHelper(null, cls);
    }

    public static IntrospectionHelper getHelper(Project project, Class<?> cls) {
        if (project == null) {
            return new IntrospectionHelper(cls);
        }
        Map<String, IntrospectionHelper> map = HELPERS;
        IntrospectionHelper introspectionHelper = map.get(cls.getName());
        if (introspectionHelper != null && introspectionHelper.bean == cls) {
            return introspectionHelper;
        }
        IntrospectionHelper introspectionHelper2 = new IntrospectionHelper(cls);
        synchronized (map) {
            IntrospectionHelper introspectionHelper3 = map.get(cls.getName());
            if (introspectionHelper3 != null && introspectionHelper3.bean == cls) {
                return introspectionHelper3;
            }
            map.put(cls.getName(), introspectionHelper2);
            return introspectionHelper2;
        }
    }

    public void setAttribute(Project project, Object obj, String str, Object obj2) throws BuildException {
        AttributeSetter attributeSetter = this.attributeSetters.get(str.toLowerCase(Locale.ENGLISH));
        if (attributeSetter != null || obj2 == null) {
            if (attributeSetter != null) {
                try {
                    attributeSetter.setObject(project, obj, obj2);
                    return;
                } catch (IllegalAccessException e) {
                    throw new BuildException(e);
                } catch (InvocationTargetException e2) {
                    throw extractBuildException(e2);
                }
            }
            return;
        }
        if (obj instanceof DynamicAttributeNS) {
            DynamicAttributeNS dynamicAttributeNS = (DynamicAttributeNS) obj;
            String strExtractUriFromComponentName = ProjectHelper.extractUriFromComponentName(ProjectHelper.extractUriFromComponentName(str));
            String strExtractNameFromComponentName = ProjectHelper.extractNameFromComponentName(str);
            dynamicAttributeNS.setDynamicAttribute(strExtractUriFromComponentName, strExtractNameFromComponentName, strExtractUriFromComponentName.isEmpty() ? strExtractNameFromComponentName : strExtractUriFromComponentName + ":" + strExtractNameFromComponentName, obj2.toString());
            return;
        }
        if (obj instanceof DynamicObjectAttribute) {
            ((DynamicObjectAttribute) obj).setDynamicAttribute(str.toLowerCase(Locale.ENGLISH), obj2);
        } else if (obj instanceof DynamicAttribute) {
            ((DynamicAttribute) obj).setDynamicAttribute(str.toLowerCase(Locale.ENGLISH), obj2.toString());
        } else if (!str.contains(":")) {
            throw new UnsupportedAttributeException(getElementName(project, obj) + " doesn't support the \"" + str + "\" attribute.", str);
        }
    }

    public void setAttribute(Project project, Object obj, String str, String str2) throws BuildException {
        setAttribute(project, obj, str, (Object) str2);
    }

    public void addText(Project project, Object obj, String str) throws BuildException {
        Method method = this.addText;
        if (method == null) {
            String strTrim = str.trim();
            if (!strTrim.isEmpty()) {
                throw new BuildException(project.getElementName(obj) + " doesn't support nested text data (\"" + condenseText(strTrim) + "\").");
            }
        } else {
            try {
                method.invoke(obj, str);
            } catch (IllegalAccessException e) {
                throw new BuildException(e);
            } catch (InvocationTargetException e2) {
                throw extractBuildException(e2);
            }
        }
    }

    public void throwNotSupported(Project project, Object obj, String str) {
        throw new UnsupportedElementException(project.getElementName(obj) + NOT_SUPPORTED_CHILD_PREFIX + str + NOT_SUPPORTED_CHILD_POSTFIX, str);
    }

    private NestedCreator getNestedCreator(Project project, String str, Object obj, String str2, UnknownElement unknownElement) throws BuildException {
        String strExtractUriFromComponentName = ProjectHelper.extractUriFromComponentName(str2);
        String strExtractNameFromComponentName = ProjectHelper.extractNameFromComponentName(str2);
        if (strExtractUriFromComponentName.equals(ProjectHelper.ANT_CORE_URI)) {
            strExtractUriFromComponentName = "";
        }
        if (str.equals(ProjectHelper.ANT_CORE_URI)) {
            str = "";
        }
        Method method = null;
        NestedCreator nestedCreatorCreateAddTypeCreator = (strExtractUriFromComponentName.equals(str) || strExtractUriFromComponentName.isEmpty()) ? this.nestedCreators.get(strExtractNameFromComponentName.toLowerCase(Locale.ENGLISH)) : null;
        if (nestedCreatorCreateAddTypeCreator == null) {
            nestedCreatorCreateAddTypeCreator = createAddTypeCreator(project, obj, str2);
        }
        if (nestedCreatorCreateAddTypeCreator == null && ((obj instanceof DynamicElementNS) || (obj instanceof DynamicElement))) {
            final Object objCreateDynamicElement = createDynamicElement(obj, unknownElement != null ? unknownElement.getNamespace() : "", strExtractNameFromComponentName, unknownElement == null ? strExtractNameFromComponentName : unknownElement.getQName());
            if (objCreateDynamicElement != null) {
                nestedCreatorCreateAddTypeCreator = new NestedCreator(method) { // from class: org.apache.tools.ant.IntrospectionHelper.1
                    @Override // org.apache.tools.ant.IntrospectionHelper.NestedCreator
                    Object create(Project project2, Object obj2, Object obj3) {
                        return objCreateDynamicElement;
                    }
                };
            }
        }
        if (nestedCreatorCreateAddTypeCreator == null) {
            throwNotSupported(project, obj, str2);
        }
        return nestedCreatorCreateAddTypeCreator;
    }

    private Object createDynamicElement(Object obj, String str, String str2, String str3) {
        Object objCreateDynamicElement = obj instanceof DynamicElementNS ? ((DynamicElementNS) obj).createDynamicElement(str, str2, str3) : null;
        return (objCreateDynamicElement == null && (obj instanceof DynamicElement)) ? ((DynamicElement) obj).createDynamicElement(str2.toLowerCase(Locale.ENGLISH)) : objCreateDynamicElement;
    }

    @Deprecated
    public Object createElement(Project project, Object obj, String str) throws BuildException {
        try {
            Object objCreate = getNestedCreator(project, "", obj, str, null).create(project, obj, null);
            if (project != null) {
                project.setProjectReference(objCreate);
            }
            return objCreate;
        } catch (IllegalAccessException e) {
            e = e;
            throw new BuildException(e);
        } catch (InstantiationException e2) {
            e = e2;
            throw new BuildException(e);
        } catch (InvocationTargetException e3) {
            throw extractBuildException(e3);
        }
    }

    public Creator getElementCreator(Project project, String str, Object obj, String str2, UnknownElement unknownElement) {
        return new Creator(project, obj, getNestedCreator(project, str, obj, str2, unknownElement));
    }

    public boolean isDynamic() {
        return DynamicElement.class.isAssignableFrom(this.bean) || DynamicElementNS.class.isAssignableFrom(this.bean);
    }

    public boolean isContainer() {
        return TaskContainer.class.isAssignableFrom(this.bean);
    }

    public boolean supportsNestedElement(String str) {
        return supportsNestedElement("", str);
    }

    public boolean supportsNestedElement(String str, String str2) {
        return isDynamic() || !this.addTypeMethods.isEmpty() || supportsReflectElement(str, str2);
    }

    public boolean supportsNestedElement(String str, String str2, Project project, Object obj) {
        return !(this.addTypeMethods.isEmpty() || createAddTypeCreator(project, obj, str2) == null) || isDynamic() || supportsReflectElement(str, str2);
    }

    public boolean supportsReflectElement(String str, String str2) {
        if (!this.nestedCreators.containsKey(ProjectHelper.extractNameFromComponentName(str2).toLowerCase(Locale.ENGLISH))) {
            return false;
        }
        String strExtractUriFromComponentName = ProjectHelper.extractUriFromComponentName(str2);
        if (strExtractUriFromComponentName.equals(ProjectHelper.ANT_CORE_URI) || strExtractUriFromComponentName.isEmpty()) {
            return true;
        }
        if (str.equals(ProjectHelper.ANT_CORE_URI)) {
            str = "";
        }
        return strExtractUriFromComponentName.equals(str);
    }

    public void storeElement(Project project, Object obj, Object obj2, String str) throws BuildException {
        NestedCreator nestedCreator;
        if (str == null || (nestedCreator = this.nestedCreators.get(str.toLowerCase(Locale.ENGLISH))) == null) {
            return;
        }
        try {
            nestedCreator.store(obj, obj2);
        } catch (IllegalAccessException e) {
            e = e;
            throw new BuildException(e);
        } catch (InstantiationException e2) {
            e = e2;
            throw new BuildException(e);
        } catch (InvocationTargetException e3) {
            throw extractBuildException(e3);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static BuildException extractBuildException(InvocationTargetException invocationTargetException) {
        Throwable targetException = invocationTargetException.getTargetException();
        if (targetException instanceof BuildException) {
            return (BuildException) targetException;
        }
        return new BuildException(targetException);
    }

    public Class<?> getElementType(String str) throws BuildException {
        Class<?> cls = this.nestedTypes.get(str);
        if (cls != null) {
            return cls;
        }
        throw new UnsupportedElementException("Class " + this.bean.getName() + NOT_SUPPORTED_CHILD_PREFIX + str + NOT_SUPPORTED_CHILD_POSTFIX, str);
    }

    public Class<?> getAttributeType(String str) throws BuildException {
        Class<?> cls = this.attributeTypes.get(str);
        if (cls != null) {
            return cls;
        }
        throw new UnsupportedAttributeException("Class " + this.bean.getName() + " doesn't support the \"" + str + "\" attribute.", str);
    }

    public Method getAddTextMethod() throws BuildException {
        if (!supportsCharacters()) {
            throw new BuildException("Class " + this.bean.getName() + " doesn't support nested text data.");
        }
        return this.addText;
    }

    public Method getElementMethod(String str) throws BuildException {
        NestedCreator nestedCreator = this.nestedCreators.get(str);
        if (nestedCreator == null) {
            throw new UnsupportedElementException("Class " + this.bean.getName() + NOT_SUPPORTED_CHILD_PREFIX + str + NOT_SUPPORTED_CHILD_POSTFIX, str);
        }
        return nestedCreator.method;
    }

    public Method getAttributeMethod(String str) throws BuildException {
        AttributeSetter attributeSetter = this.attributeSetters.get(str);
        if (attributeSetter == null) {
            throw new UnsupportedAttributeException("Class " + this.bean.getName() + " doesn't support the \"" + str + "\" attribute.", str);
        }
        return attributeSetter.method;
    }

    public boolean supportsCharacters() {
        return this.addText != null;
    }

    public Enumeration<String> getAttributes() {
        return Collections.enumeration(this.attributeSetters.keySet());
    }

    public Map<String, Class<?>> getAttributeMap() {
        return this.attributeTypes.isEmpty() ? Collections.emptyMap() : Collections.unmodifiableMap(this.attributeTypes);
    }

    public Enumeration<String> getNestedElements() {
        return Collections.enumeration(this.nestedTypes.keySet());
    }

    public Map<String, Class<?>> getNestedElementMap() {
        return this.nestedTypes.isEmpty() ? Collections.emptyMap() : Collections.unmodifiableMap(this.nestedTypes);
    }

    public List<Method> getExtensionPoints() {
        return this.addTypeMethods.isEmpty() ? Collections.emptyList() : Collections.unmodifiableList(this.addTypeMethods);
    }

    private AttributeSetter createAttributeSetter(Method method, Class<?> cls, final String str) throws NoSuchMethodException {
        Constructor<?> constructor;
        boolean z;
        if (Optional.class.equals(cls)) {
            Type type = method.getGenericParameterTypes()[0];
            Class<?> cls2 = Object.class;
            if (type instanceof ParameterizedType) {
                Type type2 = ((ParameterizedType) type).getActualTypeArguments()[0];
                if (type2 instanceof Class) {
                    cls2 = (Class) type2;
                } else if (type2 instanceof ParameterizedType) {
                    cls2 = (Class) ((ParameterizedType) type2).getRawType();
                }
            }
            final AttributeSetter attributeSetterCreateAttributeSetter = createAttributeSetter(method, cls2, str);
            return new AttributeSetter(method, cls, new Supplier() { // from class: org.apache.tools.ant.IntrospectionHelper$$ExternalSyntheticLambda0
                @Override // java.util.function.Supplier
                public final Object get() {
                    return Optional.empty();
                }
            }) { // from class: org.apache.tools.ant.IntrospectionHelper.2
                /* JADX INFO: Access modifiers changed from: package-private */
                @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
                public Optional<?> toTargetType(Project project, String str2) throws BuildException {
                    return Optional.ofNullable(attributeSetterCreateAttributeSetter.toTargetType(project, str2));
                }
            };
        }
        if (OptionalInt.class.equals(cls)) {
            return new AnonymousClass3(method, cls, new Supplier() { // from class: org.apache.tools.ant.IntrospectionHelper$$ExternalSyntheticLambda1
                @Override // java.util.function.Supplier
                public final Object get() {
                    return OptionalInt.empty();
                }
            }, createAttributeSetter(method, Integer.class, str));
        }
        if (OptionalLong.class.equals(cls)) {
            return new AnonymousClass4(method, cls, new Supplier() { // from class: org.apache.tools.ant.IntrospectionHelper$$ExternalSyntheticLambda2
                @Override // java.util.function.Supplier
                public final Object get() {
                    return OptionalLong.empty();
                }
            }, createAttributeSetter(method, Long.class, str));
        }
        if (OptionalDouble.class.equals(cls)) {
            return new AnonymousClass5(method, cls, new Supplier() { // from class: org.apache.tools.ant.IntrospectionHelper$$ExternalSyntheticLambda3
                @Override // java.util.function.Supplier
                public final Object get() {
                    return OptionalDouble.empty();
                }
            }, createAttributeSetter(method, Double.class, str));
        }
        final Class<?> orDefault = PRIMITIVE_TYPE_MAP.getOrDefault(cls, cls);
        if (Object.class == orDefault) {
            return new AttributeSetter(method, cls) { // from class: org.apache.tools.ant.IntrospectionHelper.6
                @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
                Object toTargetType(Project project, String str2) throws BuildException {
                    throw new BuildException("Internal ant problem - this should not get called");
                }
            };
        }
        if (String.class.equals(orDefault)) {
            return new AttributeSetter(method, cls) { // from class: org.apache.tools.ant.IntrospectionHelper.7
                @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
                public String toTargetType(Project project, String str2) {
                    return str2;
                }
            };
        }
        if (Character.class.equals(orDefault)) {
            return new AttributeSetter(method, cls) { // from class: org.apache.tools.ant.IntrospectionHelper.8
                @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
                public Character toTargetType(Project project, String str2) {
                    if (str2.isEmpty()) {
                        throw new BuildException("The value \"\" is not a legal value for attribute \"" + str + "\"");
                    }
                    return Character.valueOf(str2.charAt(0));
                }
            };
        }
        if (Boolean.class.equals(orDefault)) {
            return new AttributeSetter(method, cls) { // from class: org.apache.tools.ant.IntrospectionHelper.9
                @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
                public Boolean toTargetType(Project project, String str2) {
                    return Boolean.valueOf(Project.toBoolean(str2));
                }
            };
        }
        if (Class.class.equals(orDefault)) {
            return new AttributeSetter(method, cls) { // from class: org.apache.tools.ant.IntrospectionHelper.10
                @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
                public Class<?> toTargetType(Project project, String str2) {
                    try {
                        return Class.forName(str2);
                    } catch (ClassNotFoundException e) {
                        throw new BuildException(e);
                    }
                }
            };
        }
        if (File.class.equals(orDefault)) {
            return new AttributeSetter(method, cls) { // from class: org.apache.tools.ant.IntrospectionHelper.11
                @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
                Object toTargetType(Project project, String str2) throws BuildException {
                    return project.resolveFile(str2);
                }
            };
        }
        if (Path.class.equals(orDefault)) {
            return new AttributeSetter(method, cls) { // from class: org.apache.tools.ant.IntrospectionHelper.12
                @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
                Object toTargetType(Project project, String str2) throws BuildException {
                    return project.resolveFile(str2).toPath();
                }
            };
        }
        if (Resource.class.equals(orDefault) || FileProvider.class.equals(orDefault)) {
            return new AttributeSetter(method, cls) { // from class: org.apache.tools.ant.IntrospectionHelper.13
                @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
                Object toTargetType(Project project, String str2) throws BuildException {
                    return new FileResource(project.resolveFile(str2));
                }
            };
        }
        if (EnumeratedAttribute.class.isAssignableFrom(orDefault)) {
            return new AttributeSetter(method, cls) { // from class: org.apache.tools.ant.IntrospectionHelper.14
                @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
                public EnumeratedAttribute toTargetType(Project project, String str2) {
                    try {
                        EnumeratedAttribute enumeratedAttribute = (EnumeratedAttribute) orDefault.getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
                        enumeratedAttribute.setValue(str2);
                        return enumeratedAttribute;
                    } catch (IllegalAccessException | IllegalArgumentException | InstantiationException | NoSuchMethodException | SecurityException | InvocationTargetException e) {
                        throw BuildException.of(e);
                    }
                }
            };
        }
        AttributeSetter enumSetter = getEnumSetter(orDefault, method, cls);
        if (enumSetter != null) {
            return enumSetter;
        }
        if (Long.class.equals(orDefault)) {
            return new AttributeSetter(method, cls) { // from class: org.apache.tools.ant.IntrospectionHelper.15
                @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
                public Long toTargetType(Project project, String str2) {
                    try {
                        return Long.valueOf(StringUtils.parseHumanSizes(str2));
                    } catch (NumberFormatException unused) {
                        throw new BuildException(String.format("Can't assign non-numeric value '%s' to attribute %s", str2, str));
                    } catch (Exception e) {
                        throw new BuildException(e);
                    }
                }
            };
        }
        try {
            try {
                constructor = orDefault.getConstructor(Project.class, String.class);
                z = true;
            } catch (NoSuchMethodException unused) {
                constructor = orDefault.getConstructor(String.class);
                z = false;
            }
            return new AnonymousClass16(method, cls, z, constructor, orDefault);
        } catch (NoSuchMethodException unused2) {
            return null;
        }
    }

    /* JADX INFO: renamed from: org.apache.tools.ant.IntrospectionHelper$3, reason: invalid class name */
    class AnonymousClass3 extends AttributeSetter {
        final /* synthetic */ AttributeSetter val$wrapped;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(Method method, Class cls, Supplier supplier, AttributeSetter attributeSetter) {
            super(method, cls, supplier);
            this.val$wrapped = attributeSetter;
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
        public OptionalInt toTargetType(Project project, String str) throws BuildException {
            return (OptionalInt) Optional.ofNullable((Integer) this.val$wrapped.toTargetType(project, str)).map(new Function() { // from class: org.apache.tools.ant.IntrospectionHelper$3$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return OptionalInt.of(((Integer) obj).intValue());
                }
            }).orElseGet(new Supplier() { // from class: org.apache.tools.ant.IntrospectionHelper$3$$ExternalSyntheticLambda1
                @Override // java.util.function.Supplier
                public final Object get() {
                    return OptionalInt.empty();
                }
            });
        }
    }

    /* JADX INFO: renamed from: org.apache.tools.ant.IntrospectionHelper$4, reason: invalid class name */
    class AnonymousClass4 extends AttributeSetter {
        final /* synthetic */ AttributeSetter val$wrapped;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(Method method, Class cls, Supplier supplier, AttributeSetter attributeSetter) {
            super(method, cls, supplier);
            this.val$wrapped = attributeSetter;
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
        public OptionalLong toTargetType(Project project, String str) throws BuildException {
            return (OptionalLong) Optional.ofNullable((Long) this.val$wrapped.toTargetType(project, str)).map(new Function() { // from class: org.apache.tools.ant.IntrospectionHelper$4$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return OptionalLong.of(((Long) obj).longValue());
                }
            }).orElseGet(new Supplier() { // from class: org.apache.tools.ant.IntrospectionHelper$4$$ExternalSyntheticLambda1
                @Override // java.util.function.Supplier
                public final Object get() {
                    return OptionalLong.empty();
                }
            });
        }
    }

    /* JADX INFO: renamed from: org.apache.tools.ant.IntrospectionHelper$5, reason: invalid class name */
    class AnonymousClass5 extends AttributeSetter {
        final /* synthetic */ AttributeSetter val$wrapped;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass5(Method method, Class cls, Supplier supplier, AttributeSetter attributeSetter) {
            super(method, cls, supplier);
            this.val$wrapped = attributeSetter;
        }

        @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
        Object toTargetType(Project project, String str) throws BuildException {
            return Optional.ofNullable((Double) this.val$wrapped.toTargetType(project, str)).map(new Function() { // from class: org.apache.tools.ant.IntrospectionHelper$5$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return OptionalDouble.of(((Double) obj).doubleValue());
                }
            }).orElseGet(new Supplier() { // from class: org.apache.tools.ant.IntrospectionHelper$5$$ExternalSyntheticLambda1
                @Override // java.util.function.Supplier
                public final Object get() {
                    return OptionalDouble.empty();
                }
            });
        }
    }

    /* JADX INFO: renamed from: org.apache.tools.ant.IntrospectionHelper$16, reason: invalid class name */
    class AnonymousClass16 extends AttributeSetter {
        final /* synthetic */ Constructor val$finalConstructor;
        final /* synthetic */ boolean val$finalIncludeProject;
        final /* synthetic */ Class val$reflectedArg;

        static /* synthetic */ boolean lambda$toTargetType$0(Throwable th, Throwable th2) {
            return th2 != th;
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass16(Method method, Class cls, boolean z, Constructor constructor, Class cls2) {
            super(method, cls);
            this.val$finalIncludeProject = z;
            this.val$finalConstructor = constructor;
            this.val$reflectedArg = cls2;
        }

        @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
        public Object toTargetType(Project project, String str) {
            try {
                Object objNewInstance = this.val$finalConstructor.newInstance(this.val$finalIncludeProject ? new Object[]{project, str} : new Object[]{str});
                if (project != null) {
                    project.setProjectReference(objNewInstance);
                }
                return objNewInstance;
            } catch (Exception e) {
                final Throwable th = e;
                while (!(th instanceof IllegalArgumentException)) {
                    Optional optionalFilter = Optional.of(th).map(new Function() { // from class: org.apache.tools.ant.IntrospectionHelper$16$$ExternalSyntheticLambda0
                        @Override // java.util.function.Function
                        public final Object apply(Object obj) {
                            return ((Throwable) obj).getCause();
                        }
                    }).filter(new Predicate() { // from class: org.apache.tools.ant.IntrospectionHelper$16$$ExternalSyntheticLambda1
                        @Override // java.util.function.Predicate
                        public final boolean test(Object obj) {
                            return IntrospectionHelper.AnonymousClass16.lambda$toTargetType$0(th, (Throwable) obj);
                        }
                    });
                    if (optionalFilter.isPresent()) {
                        th = (Throwable) optionalFilter.get();
                    } else {
                        throw BuildException.of(e);
                    }
                }
                throw new BuildException(String.format("Can't convert value '%s' to type %s, reason: %s with message '%s'", str, this.val$reflectedArg, th.getClass(), th.getMessage()));
            }
        }
    }

    private AttributeSetter getEnumSetter(final Class<?> cls, Method method, Class<?> cls2) {
        if (cls.isEnum()) {
            return new AttributeSetter(method, cls2) { // from class: org.apache.tools.ant.IntrospectionHelper.17
                @Override // org.apache.tools.ant.IntrospectionHelper.AttributeSetter
                public Enum<?> toTargetType(Project project, String str) {
                    try {
                        return Enum.valueOf(cls, str);
                    } catch (IllegalArgumentException unused) {
                        throw new BuildException("'" + str + "' is not a permitted value for " + cls.getName());
                    }
                }
            };
        }
        return null;
    }

    private String getElementName(Project project, Object obj) {
        return project.getElementName(obj);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String getPropertyName(String str, String str2) {
        return str.substring(str2.length()).toLowerCase(Locale.ENGLISH);
    }

    public static final class Creator {
        private final NestedCreator nestedCreator;
        private Object nestedObject;
        private final Object parent;
        private String polyType;
        private final Project project;

        private Creator(Project project, Object obj, NestedCreator nestedCreator) {
            this.project = project;
            this.parent = obj;
            this.nestedCreator = nestedCreator;
        }

        public void setPolyType(String str) {
            this.polyType = str;
        }

        public Object create() {
            if (this.polyType != null) {
                if (!this.nestedCreator.isPolyMorphic()) {
                    throw new BuildException("Not allowed to use the polymorphic form for this element");
                }
                Object objCreateComponent = ComponentHelper.getComponentHelper(this.project).createComponent(this.polyType);
                this.nestedObject = objCreateComponent;
                if (objCreateComponent == null) {
                    throw new BuildException("Unable to create object of type " + this.polyType);
                }
            }
            try {
                Object objCreate = this.nestedCreator.create(this.project, this.parent, this.nestedObject);
                this.nestedObject = objCreate;
                Project project = this.project;
                if (project != null) {
                    project.setProjectReference(objCreate);
                }
                return this.nestedObject;
            } catch (IllegalAccessException e) {
                e = e;
                throw new BuildException(e);
            } catch (IllegalArgumentException e2) {
                if (this.polyType == null) {
                    throw e2;
                }
                throw new BuildException("Invalid type used " + this.polyType);
            } catch (InstantiationException e3) {
                e = e3;
                throw new BuildException(e);
            } catch (InvocationTargetException e4) {
                throw IntrospectionHelper.extractBuildException(e4);
            }
        }

        public Object getRealObject() {
            return this.nestedCreator.getRealObject();
        }

        public void store() {
            try {
                this.nestedCreator.store(this.parent, this.nestedObject);
            } catch (IllegalAccessException e) {
                e = e;
                throw new BuildException(e);
            } catch (IllegalArgumentException e2) {
                if (this.polyType == null) {
                    throw e2;
                }
                throw new BuildException("Invalid type used " + this.polyType);
            } catch (InstantiationException e3) {
                e = e3;
                throw new BuildException(e);
            } catch (InvocationTargetException e4) {
                throw IntrospectionHelper.extractBuildException(e4);
            }
        }
    }

    private static abstract class NestedCreator {
        private final Method method;

        abstract Object create(Project project, Object obj, Object obj2) throws IllegalAccessException, InstantiationException, InvocationTargetException;

        Object getRealObject() {
            return null;
        }

        boolean isPolyMorphic() {
            return false;
        }

        void store(Object obj, Object obj2) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        }

        protected NestedCreator(Method method) {
            this.method = method;
        }

        Method getMethod() {
            return this.method;
        }
    }

    private static class CreateNestedCreator extends NestedCreator {
        CreateNestedCreator(Method method) {
            super(method);
        }

        @Override // org.apache.tools.ant.IntrospectionHelper.NestedCreator
        Object create(Project project, Object obj, Object obj2) throws IllegalAccessException, InvocationTargetException {
            return getMethod().invoke(obj, new Object[0]);
        }
    }

    private static class AddNestedCreator extends NestedCreator {
        static final int ADD = 1;
        static final int ADD_CONFIGURED = 2;
        private final int behavior;
        private final Constructor<?> constructor;

        @Override // org.apache.tools.ant.IntrospectionHelper.NestedCreator
        boolean isPolyMorphic() {
            return true;
        }

        AddNestedCreator(Method method, Constructor<?> constructor, int i) {
            super(method);
            this.constructor = constructor;
            this.behavior = i;
        }

        @Override // org.apache.tools.ant.IntrospectionHelper.NestedCreator
        Object create(Project project, Object obj, Object obj2) throws IllegalAccessException, InstantiationException, InvocationTargetException {
            if (obj2 == null) {
                Constructor<?> constructor = this.constructor;
                obj2 = constructor.newInstance(constructor.getParameterTypes().length == 0 ? new Object[0] : new Object[]{project});
            }
            if (obj2 instanceof PreSetDef.PreSetDefinition) {
                obj2 = ((PreSetDef.PreSetDefinition) obj2).createObject(project);
            }
            if (this.behavior == 1) {
                istore(obj, obj2);
            }
            return obj2;
        }

        @Override // org.apache.tools.ant.IntrospectionHelper.NestedCreator
        void store(Object obj, Object obj2) throws IllegalAccessException, InstantiationException, InvocationTargetException {
            if (this.behavior == 2) {
                istore(obj, obj2);
            }
        }

        private void istore(Object obj, Object obj2) throws IllegalAccessException, InvocationTargetException {
            getMethod().invoke(obj, obj2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static abstract class AttributeSetter {
        private final Method method;
        private final Supplier<?> supplyWhenNull;
        private final Class<?> type;

        static /* synthetic */ Object lambda$new$0() {
            return null;
        }

        protected AttributeSetter(Method method, Class<?> cls) {
            this(method, cls, new Supplier() { // from class: org.apache.tools.ant.IntrospectionHelper$AttributeSetter$$ExternalSyntheticLambda0
                @Override // java.util.function.Supplier
                public final Object get() {
                    return IntrospectionHelper.AttributeSetter.lambda$new$0();
                }
            });
        }

        protected AttributeSetter(Method method, Class<?> cls, Supplier<?> supplier) {
            this.method = method;
            this.type = cls;
            this.supplyWhenNull = supplier;
        }

        final void setObject(Project project, Object obj, Object obj2) throws IllegalAccessException, BuildException, InvocationTargetException {
            Class<?> cls = this.type;
            if (cls != null) {
                if (cls.isPrimitive()) {
                    if (obj2 != null) {
                        cls = (Class) IntrospectionHelper.PRIMITIVE_TYPE_MAP.get(this.type);
                    } else {
                        throw new BuildException("Attempt to set primitive %s to null on %s", IntrospectionHelper.getPropertyName(this.method.getName(), "set"), obj);
                    }
                }
                if (obj2 == null) {
                    obj2 = this.supplyWhenNull.get();
                }
                if (obj2 == null || cls.isInstance(obj2)) {
                    this.method.invoke(obj, obj2);
                    return;
                }
            }
            this.method.invoke(obj, toTargetType(project, obj2.toString()));
        }

        Object toTargetType(Project project, String str) {
            throw new UnsupportedOperationException();
        }
    }

    public static void clearCache() {
        HELPERS.clear();
    }

    private NestedCreator createAddTypeCreator(Project project, Object obj, String str) throws BuildException {
        if (this.addTypeMethods.isEmpty()) {
            return null;
        }
        ComponentHelper componentHelper = ComponentHelper.getComponentHelper(project);
        MethodAndObject methodAndObjectCreateRestricted = createRestricted(componentHelper, str, this.addTypeMethods);
        MethodAndObject methodAndObjectCreateTopLevel = createTopLevel(componentHelper, str, this.addTypeMethods);
        if (methodAndObjectCreateRestricted == null && methodAndObjectCreateTopLevel == null) {
            return null;
        }
        if (methodAndObjectCreateRestricted != null && methodAndObjectCreateTopLevel != null) {
            throw new BuildException("ambiguous: type and component definitions for " + str);
        }
        if (methodAndObjectCreateRestricted == null) {
            methodAndObjectCreateRestricted = methodAndObjectCreateTopLevel;
        }
        final Object objCreateObject = methodAndObjectCreateRestricted.object;
        if (methodAndObjectCreateRestricted.object instanceof PreSetDef.PreSetDefinition) {
            objCreateObject = ((PreSetDef.PreSetDefinition) methodAndObjectCreateRestricted.object).createObject(project);
        }
        final Object obj2 = methodAndObjectCreateRestricted.object;
        return new NestedCreator(methodAndObjectCreateRestricted.method) { // from class: org.apache.tools.ant.IntrospectionHelper.18
            @Override // org.apache.tools.ant.IntrospectionHelper.NestedCreator
            Object create(Project project2, Object obj3, Object obj4) throws IllegalAccessException, InvocationTargetException {
                if (!getMethod().getName().endsWith("Configured")) {
                    getMethod().invoke(obj3, objCreateObject);
                }
                return obj2;
            }

            @Override // org.apache.tools.ant.IntrospectionHelper.NestedCreator
            Object getRealObject() {
                return objCreateObject;
            }

            @Override // org.apache.tools.ant.IntrospectionHelper.NestedCreator
            void store(Object obj3, Object obj4) throws IllegalAccessException, InstantiationException, InvocationTargetException {
                if (getMethod().getName().endsWith("Configured")) {
                    getMethod().invoke(obj3, objCreateObject);
                }
            }
        };
    }

    private void insertAddTypeMethod(Method method) {
        Class<?> cls = method.getParameterTypes()[0];
        int size = this.addTypeMethods.size();
        for (int i = 0; i < size; i++) {
            Method method2 = this.addTypeMethods.get(i);
            if (method2.getParameterTypes()[0].equals(cls)) {
                if ("addConfigured".equals(method.getName())) {
                    this.addTypeMethods.set(i, method);
                    return;
                }
                return;
            } else {
                if (method2.getParameterTypes()[0].isAssignableFrom(cls)) {
                    this.addTypeMethods.add(i, method);
                    return;
                }
            }
        }
        this.addTypeMethods.add(method);
    }

    private Method findMatchingMethod(Class<?> cls, List<Method> list) {
        Method method = null;
        if (cls == null) {
            return null;
        }
        Class<?> cls2 = null;
        for (Method method2 : list) {
            Class<?> cls3 = method2.getParameterTypes()[0];
            if (cls3.isAssignableFrom(cls)) {
                if (cls2 == null) {
                    method = method2;
                    cls2 = cls3;
                } else if (!cls3.isAssignableFrom(cls2)) {
                    throw new BuildException("ambiguous: types " + cls2.getName() + " and " + cls3.getName() + " match " + cls.getName());
                }
            }
        }
        return method;
    }

    private String condenseText(String str) {
        return str.length() <= 20 ? str : new StringBuffer(str).replace(8, str.length() - 8, ELLIPSIS).toString();
    }

    private static class MethodAndObject {
        private final Method method;
        private final Object object;

        public MethodAndObject(Method method, Object obj) {
            this.method = method;
            this.object = obj;
        }
    }

    private AntTypeDefinition findRestrictedDefinition(ComponentHelper componentHelper, String str, List<Method> list) {
        List<AntTypeDefinition> restrictedDefinitions = componentHelper.getRestrictedDefinitions(str);
        AntTypeDefinition antTypeDefinition = null;
        if (restrictedDefinitions == null) {
            return null;
        }
        synchronized (restrictedDefinitions) {
            Class<?> cls = null;
            for (AntTypeDefinition antTypeDefinition2 : restrictedDefinitions) {
                Class<?> exposedClass = antTypeDefinition2.getExposedClass(componentHelper.getProject());
                if (exposedClass != null && findMatchingMethod(exposedClass, list) != null) {
                    if (cls != null) {
                        throw new BuildException("ambiguous: restricted definitions for " + str + org.apache.commons.lang3.StringUtils.SPACE + cls + " and " + exposedClass);
                    }
                    antTypeDefinition = antTypeDefinition2;
                    cls = exposedClass;
                }
            }
        }
        return antTypeDefinition;
    }

    private MethodAndObject createRestricted(ComponentHelper componentHelper, String str, List<Method> list) {
        Project project = componentHelper.getProject();
        AntTypeDefinition antTypeDefinitionFindRestrictedDefinition = findRestrictedDefinition(componentHelper, str, list);
        if (antTypeDefinitionFindRestrictedDefinition == null) {
            return null;
        }
        Method methodFindMatchingMethod = findMatchingMethod(antTypeDefinitionFindRestrictedDefinition.getExposedClass(project), list);
        if (methodFindMatchingMethod == null) {
            throw new BuildException("Ant Internal Error - contract mismatch for " + str);
        }
        Object objCreate = antTypeDefinitionFindRestrictedDefinition.create(project);
        if (objCreate == null) {
            throw new BuildException("Failed to create object " + str + " of type " + antTypeDefinitionFindRestrictedDefinition.getTypeClass(project));
        }
        return new MethodAndObject(methodFindMatchingMethod, objCreate);
    }

    private MethodAndObject createTopLevel(ComponentHelper componentHelper, String str, List<Method> list) {
        Method methodFindMatchingMethod;
        Class<?> componentClass = componentHelper.getComponentClass(str);
        if (componentClass == null || (methodFindMatchingMethod = findMatchingMethod(componentClass, this.addTypeMethods)) == null) {
            return null;
        }
        return new MethodAndObject(methodFindMatchingMethod, componentHelper.createComponent(str));
    }
}
