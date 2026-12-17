package cn.leancloud;

import cn.leancloud.annotation.LCClassName;
import cn.leancloud.utils.LogUtil;
import cn.leancloud.utils.StringUtil;
import java.util.HashMap;
import java.util.Map;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public class Transformer {
    private static LCLogger logger = LogUtil.getLogger(Transformer.class);
    private static Pattern classnamePattern = Pattern.compile("^[a-zA-Z_][a-zA-Z_0-9]*$");
    private static final Map<String, Class<? extends LCObject>> subClassesMAP = new HashMap();
    private static final Map<Class<? extends LCObject>, String> subClassesReverseMAP = new HashMap();

    static Class<? extends LCObject> getSubClass(String str) {
        return subClassesMAP.get(str);
    }

    public static String getSubClassName(Class cls) {
        if (LCUser.class.isAssignableFrom(cls)) {
            return "_User";
        }
        if (LCRole.class.isAssignableFrom(cls)) {
            return LCRole.CLASS_NAME;
        }
        if (LCStatus.class.isAssignableFrom(cls)) {
            return LCStatus.CLASS_NAME;
        }
        if (LCFile.class.isAssignableFrom(cls)) {
            return LCFile.CLASS_NAME;
        }
        if (LCFriendship.class.isAssignableFrom(cls)) {
            return LCFriendship.CLASS_NAME;
        }
        if (LCBlockRelation.class.isAssignableFrom(cls)) {
            return LCBlockRelation.CLASS_NAME;
        }
        return LCFriendshipRequest.class.isAssignableFrom(cls) ? LCFriendshipRequest.CLASS_NAME : subClassesReverseMAP.get(cls);
    }

    public static <T extends LCObject> void registerClass(Class<T> cls) {
        LCClassName lCClassName = (LCClassName) cls.getAnnotation(LCClassName.class);
        if (lCClassName == null) {
            throw new IllegalArgumentException("The class is not annotated by @AVClassName");
        }
        String strValue = lCClassName.value();
        checkClassName(strValue);
        subClassesMAP.put(strValue, cls);
        subClassesReverseMAP.put(cls, strValue);
    }

    public static <T extends LCObject> T transform(LCObject lCObject, String str) {
        if (lCObject == null) {
            return null;
        }
        T t = (T) objectFromClassName(str);
        t.resetByRawData(lCObject);
        return t;
    }

    public static <T extends LCObject> T transform(LCObject lCObject, Class<T> cls) {
        T tNewInstance;
        if (lCObject == null) {
            return null;
        }
        if (subClassesReverseMAP.containsKey(cls)) {
            try {
                tNewInstance = cls.newInstance();
            } catch (Exception e) {
                logger.w("newInstance failed. cause: " + e.getMessage());
                tNewInstance = (T) new LCObject(cls.getSimpleName());
            }
        } else if (LCUser.class.isAssignableFrom(cls)) {
            tNewInstance = new LCUser();
        } else if (LCRole.class.isAssignableFrom(cls)) {
            tNewInstance = new LCRole();
        } else if (LCStatus.class.isAssignableFrom(cls)) {
            tNewInstance = new LCStatus();
        } else if (LCFile.class.isAssignableFrom(cls)) {
            tNewInstance = new LCFile();
        } else if (LCFriendshipRequest.class.isAssignableFrom(cls)) {
            tNewInstance = new LCFriendshipRequest();
        } else if (LCFriendship.class.isAssignableFrom(cls)) {
            tNewInstance = new LCFriendship();
        } else if (LCBlockRelation.class.isAssignableFrom(cls)) {
            tNewInstance = new LCBlockRelation();
        } else {
            tNewInstance = (T) new LCObject(cls.getSimpleName());
        }
        tNewInstance.resetByRawData(lCObject);
        return tNewInstance;
    }

    public static void checkClassName(String str) {
        if (StringUtil.isEmpty(str)) {
            throw new IllegalArgumentException("Blank class name");
        }
        if (!classnamePattern.matcher(str).matches()) {
            throw new IllegalArgumentException("Invalid class name");
        }
    }

    public static LCObject objectFromClassName(String str) {
        LCObject lCObject;
        if ("_User".equals(str)) {
            return new LCUser();
        }
        if (LCStatus.CLASS_NAME.equals(str)) {
            return new LCStatus();
        }
        if (LCRole.CLASS_NAME.equals(str)) {
            return new LCRole();
        }
        if (LCFile.CLASS_NAME.equals(str)) {
            return new LCFile();
        }
        if (LCInstallation.CLASS_NAME.equals(str)) {
            return new LCInstallation();
        }
        if (LCFriendshipRequest.CLASS_NAME.equals(str)) {
            return new LCFriendshipRequest();
        }
        if (LCFriendship.CLASS_NAME.equals(str)) {
            return new LCFriendship();
        }
        if (LCBlockRelation.CLASS_NAME.equals(str)) {
            return new LCBlockRelation();
        }
        Map<String, Class<? extends LCObject>> map = subClassesMAP;
        if (map.containsKey(str)) {
            try {
                lCObject = map.get(str).newInstance();
            } catch (Exception e) {
                logger.w("failed to create subClass: " + str, e);
                lCObject = new LCObject(str);
            }
        } else {
            lCObject = new LCObject(str);
        }
        return lCObject;
    }

    private Transformer() {
    }
}
