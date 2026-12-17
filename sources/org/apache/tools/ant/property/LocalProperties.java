package org.apache.tools.ant.property;

import java.util.Set;
import org.apache.tools.ant.MagicNames;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.PropertyHelper;

/* JADX INFO: loaded from: classes2.dex */
public class LocalProperties extends InheritableThreadLocal<LocalPropertyStack> implements PropertyHelper.PropertyEvaluator, PropertyHelper.PropertySetter, PropertyHelper.PropertyEnumerator {
    public static synchronized LocalProperties get(Project project) {
        LocalProperties localProperties;
        localProperties = (LocalProperties) project.getReference(MagicNames.REFID_LOCAL_PROPERTIES);
        if (localProperties == null) {
            localProperties = new LocalProperties();
            project.addReference(MagicNames.REFID_LOCAL_PROPERTIES, localProperties);
            PropertyHelper.getPropertyHelper(project).add(localProperties);
        }
        return localProperties;
    }

    private LocalProperties() {
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // java.lang.ThreadLocal
    public synchronized LocalPropertyStack initialValue() {
        return new LocalPropertyStack();
    }

    public void addLocal(String str) {
        ((LocalPropertyStack) get()).addLocal(str);
    }

    public void enterScope() {
        ((LocalPropertyStack) get()).enterScope();
    }

    public void exitScope() {
        ((LocalPropertyStack) get()).exitScope();
    }

    public void copy() {
        set(((LocalPropertyStack) get()).copy());
    }

    @Override // org.apache.tools.ant.PropertyHelper.PropertyEvaluator
    public Object evaluate(String str, PropertyHelper propertyHelper) {
        return ((LocalPropertyStack) get()).evaluate(str, propertyHelper);
    }

    @Override // org.apache.tools.ant.PropertyHelper.PropertySetter
    public boolean setNew(String str, Object obj, PropertyHelper propertyHelper) {
        return ((LocalPropertyStack) get()).setNew(str, obj, propertyHelper);
    }

    @Override // org.apache.tools.ant.PropertyHelper.PropertySetter
    public boolean set(String str, Object obj, PropertyHelper propertyHelper) {
        return ((LocalPropertyStack) get()).set(str, obj, propertyHelper);
    }

    @Override // org.apache.tools.ant.PropertyHelper.PropertyEnumerator
    public Set<String> getPropertyNames() {
        return ((LocalPropertyStack) get()).getPropertyNames();
    }
}
