package org.apache.tools.ant.util;

import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;

/* JADX INFO: loaded from: classes2.dex */
public class ReflectUtil {
    private ReflectUtil() {
    }

    public static <T> T newInstance(Class<T> cls, Class<?>[] clsArr, Object[] objArr) {
        try {
            return cls.getConstructor(clsArr).newInstance(objArr);
        } catch (Exception e) {
            throwBuildException(e);
            return null;
        }
    }

    public static <T> T invoke(Object obj, String str) {
        try {
            return (T) obj.getClass().getMethod(str, new Class[0]).invoke(obj, new Object[0]);
        } catch (Exception e) {
            throwBuildException(e);
            return null;
        }
    }

    public static <T> T invokeStatic(Object obj, String str) {
        try {
            return (T) ((Class) obj).getMethod(str, new Class[0]).invoke(obj, new Object[0]);
        } catch (Exception e) {
            throwBuildException(e);
            return null;
        }
    }

    public static <T> T invoke(Object obj, String str, Class<?> cls, Object obj2) {
        try {
            return (T) obj.getClass().getMethod(str, cls).invoke(obj, obj2);
        } catch (Exception e) {
            throwBuildException(e);
            return null;
        }
    }

    public static <T> T invoke(Object obj, String str, Class<?> cls, Object obj2, Class<?> cls2, Object obj3) {
        try {
            return (T) obj.getClass().getMethod(str, cls, cls2).invoke(obj, obj2, obj3);
        } catch (Exception e) {
            throwBuildException(e);
            return null;
        }
    }

    public static <T> T getField(Object obj, String str) throws BuildException {
        try {
            Field declaredField = obj.getClass().getDeclaredField(str);
            declaredField.setAccessible(true);
            return (T) declaredField.get(obj);
        } catch (Exception e) {
            throwBuildException(e);
            return null;
        }
    }

    public static void throwBuildException(Exception exc) throws BuildException {
        throw toBuildException(exc);
    }

    public static BuildException toBuildException(Exception exc) {
        if (exc instanceof InvocationTargetException) {
            Throwable targetException = ((InvocationTargetException) exc).getTargetException();
            if (targetException instanceof BuildException) {
                return (BuildException) targetException;
            }
            return new BuildException(targetException);
        }
        return new BuildException(exc);
    }

    public static boolean respondsTo(Object obj, String str) throws BuildException {
        try {
            return Stream.of((Object[]) obj.getClass().getMethods()).map(new Function() { // from class: org.apache.tools.ant.util.ReflectUtil$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj2) {
                    return ((Method) obj2).getName();
                }
            }).anyMatch(Predicate.isEqual(str));
        } catch (Exception e) {
            throw toBuildException(e);
        }
    }
}
