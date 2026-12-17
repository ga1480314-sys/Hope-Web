###### Class org.apache.commons.lang3.SystemUtils (org.apache.commons.lang3.SystemUtils)
.class public Lorg/apache/commons/lang3/SystemUtils;
.super Ljava/lang/Object;
.source "SystemUtils.java"


# static fields
.field public static final AWT_TOOLKIT:Ljava/lang/String;

.field public static final FILE_ENCODING:Ljava/lang/String;

.field public static final FILE_SEPARATOR:Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final IS_JAVA_10:Z

.field public static final IS_JAVA_11:Z

.field public static final IS_JAVA_12:Z

.field public static final IS_JAVA_13:Z

.field public static final IS_JAVA_14:Z

.field public static final IS_JAVA_15:Z

.field public static final IS_JAVA_16:Z

.field public static final IS_JAVA_17:Z

.field public static final IS_JAVA_18:Z

.field public static final IS_JAVA_19:Z

.field public static final IS_JAVA_1_1:Z

.field public static final IS_JAVA_1_2:Z

.field public static final IS_JAVA_1_3:Z

.field public static final IS_JAVA_1_4:Z

.field public static final IS_JAVA_1_5:Z

.field public static final IS_JAVA_1_6:Z

.field public static final IS_JAVA_1_7:Z

.field public static final IS_JAVA_1_8:Z

.field public static final IS_JAVA_1_9:Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final IS_JAVA_20:Z

.field public static final IS_JAVA_21:Z

.field public static final IS_JAVA_9:Z

.field public static final IS_OS_400:Z

.field public static final IS_OS_AIX:Z

.field public static final IS_OS_FREE_BSD:Z

.field public static final IS_OS_HP_UX:Z

.field public static final IS_OS_IRIX:Z

.field public static final IS_OS_LINUX:Z

.field public static final IS_OS_MAC:Z

.field public static final IS_OS_MAC_OSX:Z

.field public static final IS_OS_MAC_OSX_BIG_SUR:Z

.field public static final IS_OS_MAC_OSX_CATALINA:Z

.field public static final IS_OS_MAC_OSX_CHEETAH:Z

.field public static final IS_OS_MAC_OSX_EL_CAPITAN:Z

.field public static final IS_OS_MAC_OSX_HIGH_SIERRA:Z

.field public static final IS_OS_MAC_OSX_JAGUAR:Z

.field public static final IS_OS_MAC_OSX_LEOPARD:Z

.field public static final IS_OS_MAC_OSX_LION:Z

.field public static final IS_OS_MAC_OSX_MAVERICKS:Z

.field public static final IS_OS_MAC_OSX_MOJAVE:Z

.field public static final IS_OS_MAC_OSX_MONTEREY:Z

.field public static final IS_OS_MAC_OSX_MOUNTAIN_LION:Z

.field public static final IS_OS_MAC_OSX_PANTHER:Z

.field public static final IS_OS_MAC_OSX_PUMA:Z

.field public static final IS_OS_MAC_OSX_SIERRA:Z

.field public static final IS_OS_MAC_OSX_SNOW_LEOPARD:Z

.field public static final IS_OS_MAC_OSX_TIGER:Z

.field public static final IS_OS_MAC_OSX_VENTURA:Z

.field public static final IS_OS_MAC_OSX_YOSEMITE:Z

.field public static final IS_OS_NET_BSD:Z

.field public static final IS_OS_OPEN_BSD:Z

.field public static final IS_OS_OS2:Z

.field public static final IS_OS_SOLARIS:Z

.field public static final IS_OS_SUN_OS:Z

.field public static final IS_OS_UNIX:Z

.field public static final IS_OS_WINDOWS:Z

.field public static final IS_OS_WINDOWS_10:Z

.field public static final IS_OS_WINDOWS_11:Z

.field public static final IS_OS_WINDOWS_2000:Z

.field public static final IS_OS_WINDOWS_2003:Z

.field public static final IS_OS_WINDOWS_2008:Z

.field public static final IS_OS_WINDOWS_2012:Z

.field public static final IS_OS_WINDOWS_7:Z

.field public static final IS_OS_WINDOWS_8:Z

.field public static final IS_OS_WINDOWS_95:Z

.field public static final IS_OS_WINDOWS_98:Z

.field public static final IS_OS_WINDOWS_ME:Z

.field public static final IS_OS_WINDOWS_NT:Z

.field public static final IS_OS_WINDOWS_VISTA:Z

.field public static final IS_OS_WINDOWS_XP:Z

.field public static final IS_OS_ZOS:Z

.field public static final JAVA_AWT_FONTS:Ljava/lang/String;

.field public static final JAVA_AWT_GRAPHICSENV:Ljava/lang/String;

.field public static final JAVA_AWT_HEADLESS:Ljava/lang/String;

.field public static final JAVA_AWT_PRINTERJOB:Ljava/lang/String;

.field public static final JAVA_CLASS_PATH:Ljava/lang/String;

.field public static final JAVA_CLASS_VERSION:Ljava/lang/String;

.field public static final JAVA_COMPILER:Ljava/lang/String;

.field public static final JAVA_ENDORSED_DIRS:Ljava/lang/String;

.field public static final JAVA_EXT_DIRS:Ljava/lang/String;

.field public static final JAVA_HOME:Ljava/lang/String;

.field public static final JAVA_HOME_KEY:Ljava/lang/String; = "java.home"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final JAVA_IO_TMPDIR:Ljava/lang/String;

.field public static final JAVA_IO_TMPDIR_KEY:Ljava/lang/String; = "java.io.tmpdir"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final JAVA_LIBRARY_PATH:Ljava/lang/String;

.field public static final JAVA_RUNTIME_NAME:Ljava/lang/String;

.field public static final JAVA_RUNTIME_VERSION:Ljava/lang/String;

.field public static final JAVA_SPECIFICATION_NAME:Ljava/lang/String;

.field public static final JAVA_SPECIFICATION_VENDOR:Ljava/lang/String;

.field public static final JAVA_SPECIFICATION_VERSION:Ljava/lang/String;

.field private static final JAVA_SPECIFICATION_VERSION_AS_ENUM:Lorg/apache/commons/lang3/JavaVersion;

.field public static final JAVA_UTIL_PREFS_PREFERENCES_FACTORY:Ljava/lang/String;

.field public static final JAVA_VENDOR:Ljava/lang/String;

.field public static final JAVA_VENDOR_URL:Ljava/lang/String;

.field public static final JAVA_VERSION:Ljava/lang/String;

.field public static final JAVA_VM_INFO:Ljava/lang/String;

.field public static final JAVA_VM_NAME:Ljava/lang/String;

.field public static final JAVA_VM_SPECIFICATION_NAME:Ljava/lang/String;

.field public static final JAVA_VM_SPECIFICATION_VENDOR:Ljava/lang/String;

.field public static final JAVA_VM_SPECIFICATION_VERSION:Ljava/lang/String;

.field public static final JAVA_VM_VENDOR:Ljava/lang/String;

.field public static final JAVA_VM_VERSION:Ljava/lang/String;

.field public static final LINE_SEPARATOR:Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OS_ARCH:Ljava/lang/String;

.field public static final OS_NAME:Ljava/lang/String;

.field private static final OS_NAME_WINDOWS_PREFIX:Ljava/lang/String; = "Windows"

.field public static final OS_VERSION:Ljava/lang/String;

.field public static final PATH_SEPARATOR:Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final USER_COUNTRY:Ljava/lang/String;

.field public static final USER_DIR:Ljava/lang/String;

.field public static final USER_DIR_KEY:Ljava/lang/String; = "user.dir"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final USER_HOME:Ljava/lang/String;

.field public static final USER_HOME_KEY:Ljava/lang/String; = "user.home"

.field public static final USER_LANGUAGE:Ljava/lang/String;

.field public static final USER_NAME:Ljava/lang/String;

.field public static final USER_NAME_KEY:Ljava/lang/String; = "user.name"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final USER_TIMEZONE:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 66
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getFileEncoding()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->FILE_ENCODING:Ljava/lang/String;

    .line 93
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getFileSeparator()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->FILE_SEPARATOR:Ljava/lang/String;

    .line 111
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaAwtFonts()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_AWT_FONTS:Ljava/lang/String;

    .line 129
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaAwtGraphicsenv()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_AWT_GRAPHICSENV:Ljava/lang/String;

    .line 150
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaAwtHeadless()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_AWT_HEADLESS:Ljava/lang/String;

    .line 168
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaAwtPrinterjob()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_AWT_PRINTERJOB:Ljava/lang/String;

    .line 186
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaClassPath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_CLASS_PATH:Ljava/lang/String;

    .line 204
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaClassVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_CLASS_VERSION:Ljava/lang/String;

    .line 223
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaCompiler()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_COMPILER:Ljava/lang/String;

    .line 241
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaEndorsedDirs()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_ENDORSED_DIRS:Ljava/lang/String;

    .line 259
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaExtDirs()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_EXT_DIRS:Ljava/lang/String;

    .line 277
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaHome()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_HOME:Ljava/lang/String;

    .line 295
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaIoTmpdir()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_IO_TMPDIR:Ljava/lang/String;

    .line 313
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaLibraryPath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_LIBRARY_PATH:Ljava/lang/String;

    .line 332
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaRuntimeName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_RUNTIME_NAME:Ljava/lang/String;

    .line 351
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaRuntimeVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_RUNTIME_VERSION:Ljava/lang/String;

    .line 369
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaSpecificationName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_SPECIFICATION_NAME:Ljava/lang/String;

    .line 387
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaSpecificationVendor()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_SPECIFICATION_VENDOR:Ljava/lang/String;

    .line 405
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaSpecificationVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_SPECIFICATION_VERSION:Ljava/lang/String;

    .line 407
    invoke-static {v0}, Lorg/apache/commons/lang3/JavaVersion;->get(Ljava/lang/String;)Lorg/apache/commons/lang3/JavaVersion;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_SPECIFICATION_VERSION_AS_ENUM:Lorg/apache/commons/lang3/JavaVersion;

    .line 426
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaUtilPrefsPreferencesFactory()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_UTIL_PREFS_PREFERENCES_FACTORY:Ljava/lang/String;

    .line 444
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaVendor()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_VENDOR:Ljava/lang/String;

    .line 462
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaVendorUrl()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_VENDOR_URL:Ljava/lang/String;

    .line 480
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_VERSION:Ljava/lang/String;

    .line 499
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaVmInfo()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_VM_INFO:Ljava/lang/String;

    .line 517
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaVmName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_VM_NAME:Ljava/lang/String;

    .line 535
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaVmSpecificationName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_VM_SPECIFICATION_NAME:Ljava/lang/String;

    .line 553
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaVmSpecificationVendor()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_VM_SPECIFICATION_VENDOR:Ljava/lang/String;

    .line 571
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaVmSpecificationVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_VM_SPECIFICATION_VERSION:Ljava/lang/String;

    .line 589
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaVmVendor()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_VM_VENDOR:Ljava/lang/String;

    .line 607
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaVmVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_VM_VERSION:Ljava/lang/String;

    .line 627
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getLineSeparator()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->LINE_SEPARATOR:Ljava/lang/String;

    .line 645
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getOsArch()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->OS_ARCH:Ljava/lang/String;

    .line 663
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getOsName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->OS_NAME:Ljava/lang/String;

    .line 681
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getOsVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->OS_VERSION:Ljava/lang/String;

    .line 702
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getPathSeparator()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->PATH_SEPARATOR:Ljava/lang/String;

    .line 721
    new-instance v0, Lorg/apache/commons/lang3/SystemUtils$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/apache/commons/lang3/SystemUtils$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "user.country"

    invoke-static {v1, v0}, Lorg/apache/commons/lang3/SystemProperties;->getProperty(Ljava/lang/String;Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->USER_COUNTRY:Ljava/lang/String;

    .line 740
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getUserDir()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->USER_DIR:Ljava/lang/String;

    .line 758
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getUserHome()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->USER_HOME:Ljava/lang/String;

    .line 777
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getUserLanguage()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->USER_LANGUAGE:Ljava/lang/String;

    .line 795
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getUserName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->USER_NAME:Ljava/lang/String;

    .line 813
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getUserTimezone()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->USER_TIMEZONE:Ljava/lang/String;

    const-string v0, "1.1"

    .line 830
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_1_1:Z

    const-string v0, "1.2"

    .line 842
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_1_2:Z

    const-string v0, "1.3"

    .line 854
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_1_3:Z

    const-string v0, "1.4"

    .line 866
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_1_4:Z

    const-string v0, "1.5"

    .line 878
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_1_5:Z

    const-string v0, "1.6"

    .line 890
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_1_6:Z

    const-string v0, "1.7"

    .line 904
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_1_7:Z

    const-string v0, "1.8"

    .line 918
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_1_8:Z

    const-string v0, "9"

    .line 935
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_1_9:Z

    .line 949
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_9:Z

    const-string v0, "10"

    .line 963
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_10:Z

    const-string v0, "11"

    .line 977
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_11:Z

    const-string v1, "12"

    .line 991
    invoke-static {v1}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v2

    sput-boolean v2, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_12:Z

    const-string v2, "13"

    .line 1005
    invoke-static {v2}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_13:Z

    const-string v3, "14"

    .line 1019
    invoke-static {v3}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_14:Z

    const-string v3, "15"

    .line 1033
    invoke-static {v3}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_15:Z

    const-string v3, "16"

    .line 1046
    invoke-static {v3}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_16:Z

    const-string v3, "17"

    .line 1059
    invoke-static {v3}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_17:Z

    const-string v3, "18"

    .line 1072
    invoke-static {v3}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_18:Z

    const-string v3, "19"

    .line 1085
    invoke-static {v3}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_19:Z

    const-string v3, "20"

    .line 1098
    invoke-static {v3}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_20:Z

    const-string v3, "21"

    .line 1111
    invoke-static {v3}, Lorg/apache/commons/lang3/SystemUtils;->getJavaVersionMatches(Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lorg/apache/commons/lang3/SystemUtils;->IS_JAVA_21:Z

    const-string v3, "AIX"

    .line 1132
    invoke-static {v3}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_AIX:Z

    const-string v4, "HP-UX"

    .line 1146
    invoke-static {v4}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v4

    sput-boolean v4, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_HP_UX:Z

    const-string v5, "OS/400"

    .line 1160
    invoke-static {v5}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v5

    sput-boolean v5, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_400:Z

    const-string v5, "Irix"

    .line 1174
    invoke-static {v5}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v5

    sput-boolean v5, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_IRIX:Z

    const-string v6, "Linux"

    .line 1188
    invoke-static {v6}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-nez v6, :cond_1e6

    const-string v6, "LINUX"

    invoke-static {v6}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1e4

    goto :goto_1e6

    :cond_1e4
    move v6, v7

    goto :goto_1e7

    :cond_1e6
    :goto_1e6
    move v6, v8

    :goto_1e7
    sput-boolean v6, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_LINUX:Z

    const-string v9, "Mac"

    .line 1202
    invoke-static {v9}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v9

    sput-boolean v9, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC:Z

    const-string v9, "Mac OS X"

    .line 1216
    invoke-static {v9}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v10

    sput-boolean v10, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX:Z

    const-string v11, "10.0"

    .line 1230
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_CHEETAH:Z

    const-string v11, "10.1"

    .line 1244
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_PUMA:Z

    const-string v11, "10.2"

    .line 1258
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_JAGUAR:Z

    const-string v11, "10.3"

    .line 1272
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_PANTHER:Z

    const-string v11, "10.4"

    .line 1286
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_TIGER:Z

    const-string v11, "10.5"

    .line 1300
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_LEOPARD:Z

    const-string v11, "10.6"

    .line 1314
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_SNOW_LEOPARD:Z

    const-string v11, "10.7"

    .line 1328
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_LION:Z

    const-string v11, "10.8"

    .line 1342
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_MOUNTAIN_LION:Z

    const-string v11, "10.9"

    .line 1356
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_MAVERICKS:Z

    const-string v11, "10.10"

    .line 1370
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_YOSEMITE:Z

    const-string v11, "10.11"

    .line 1384
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_EL_CAPITAN:Z

    const-string v11, "10.12"

    .line 1398
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_SIERRA:Z

    const-string v11, "10.13"

    .line 1412
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_HIGH_SIERRA:Z

    const-string v11, "10.14"

    .line 1426
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_MOJAVE:Z

    const-string v11, "10.15"

    .line 1440
    invoke-static {v9, v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_CATALINA:Z

    .line 1454
    invoke-static {v9, v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_BIG_SUR:Z

    .line 1467
    invoke-static {v9, v1}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_MONTEREY:Z

    .line 1480
    invoke-static {v9, v2}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_MAC_OSX_VENTURA:Z

    const-string v0, "FreeBSD"

    .line 1494
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_FREE_BSD:Z

    const-string v1, "OpenBSD"

    .line 1508
    invoke-static {v1}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_OPEN_BSD:Z

    const-string v2, "NetBSD"

    .line 1522
    invoke-static {v2}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v2

    sput-boolean v2, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_NET_BSD:Z

    const-string v9, "OS/2"

    .line 1536
    invoke-static {v9}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v9

    sput-boolean v9, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_OS2:Z

    const-string v9, "Solaris"

    .line 1550
    invoke-static {v9}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v9

    sput-boolean v9, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_SOLARIS:Z

    const-string v11, "SunOS"

    .line 1564
    invoke-static {v11}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v11

    sput-boolean v11, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_SUN_OS:Z

    if-nez v3, :cond_2cf

    if-nez v4, :cond_2cf

    if-nez v5, :cond_2cf

    if-nez v6, :cond_2cf

    if-nez v10, :cond_2cf

    if-nez v9, :cond_2cf

    if-nez v11, :cond_2cf

    if-nez v0, :cond_2cf

    if-nez v1, :cond_2cf

    if-eqz v2, :cond_2d0

    :cond_2cf
    move v7, v8

    .line 1578
    :cond_2d0
    sput-boolean v7, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_UNIX:Z

    const-string v0, "Windows"

    .line 1593
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS:Z

    const-string v0, "Windows 2000"

    .line 1607
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS_2000:Z

    const-string v0, "Windows 2003"

    .line 1621
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS_2003:Z

    const-string v0, "Windows Server 2008"

    .line 1635
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS_2008:Z

    const-string v0, "Windows Server 2012"

    .line 1649
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS_2012:Z

    const-string v0, "Windows 95"

    .line 1663
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS_95:Z

    const-string v0, "Windows 98"

    .line 1677
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS_98:Z

    const-string v0, "Windows Me"

    .line 1691
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS_ME:Z

    const-string v0, "Windows NT"

    .line 1705
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS_NT:Z

    const-string v0, "Windows XP"

    .line 1719
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS_XP:Z

    const-string v0, "Windows Vista"

    .line 1733
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS_VISTA:Z

    const-string v0, "Windows 7"

    .line 1747
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS_7:Z

    const-string v0, "Windows 8"

    .line 1761
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS_8:Z

    const-string v0, "Windows 10"

    .line 1775
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS_10:Z

    const-string v0, "Windows 11"

    .line 1796
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS_11:Z

    const-string/jumbo v0, "z/OS"

    .line 1815
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemUtils;->getOsMatchesName(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_ZOS:Z

    .line 1876
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getAwtToolkit()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/lang3/SystemUtils;->AWT_TOOLKIT:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 2156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getEnvironmentVariable(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 1895
    :try_start_0
    invoke-static {p0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_4} :catch_8

    if-nez p0, :cond_7

    goto :goto_8

    :cond_7
    move-object p1, p0

    :catch_8
    :goto_8
    return-object p1
.end method

.method public static getHostName()Ljava/lang/String;
    .registers 1

    .line 1916
    sget-boolean v0, Lorg/apache/commons/lang3/SystemUtils;->IS_OS_WINDOWS:Z

    if-eqz v0, :cond_7

    const-string v0, "COMPUTERNAME"

    goto :goto_9

    :cond_7
    const-string v0, "HOSTNAME"

    :goto_9
    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getJavaHome()Ljava/io/File;
    .registers 2

    .line 1929
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaHome()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getJavaIoTmpDir()Ljava/io/File;
    .registers 2

    .line 1942
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getJavaIoTmpdir()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static getJavaVersionMatches(Ljava/lang/String;)Z
    .registers 2

    .line 1952
    sget-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_SPECIFICATION_VERSION:Ljava/lang/String;

    invoke-static {v0, p0}, Lorg/apache/commons/lang3/SystemUtils;->isJavaVersionMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static getOsMatches(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 1963
    sget-object v0, Lorg/apache/commons/lang3/SystemUtils;->OS_NAME:Ljava/lang/String;

    sget-object v1, Lorg/apache/commons/lang3/SystemUtils;->OS_VERSION:Ljava/lang/String;

    invoke-static {v0, v1, p0, p1}, Lorg/apache/commons/lang3/SystemUtils;->isOSMatch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static getOsMatchesName(Ljava/lang/String;)Z
    .registers 2

    .line 1973
    sget-object v0, Lorg/apache/commons/lang3/SystemUtils;->OS_NAME:Ljava/lang/String;

    invoke-static {v0, p0}, Lorg/apache/commons/lang3/SystemUtils;->isOSNameMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static getUserDir()Ljava/io/File;
    .registers 2

    .line 1986
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getUserDir()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getUserHome()Ljava/io/File;
    .registers 2

    .line 1999
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getUserHome()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getUserName()Ljava/lang/String;
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2014
    invoke-static {}, Lorg/apache/commons/lang3/SystemProperties;->getUserName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getUserName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "user.name"

    .line 2028
    invoke-static {v0, p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isJavaAwtHeadless()Z
    .registers 2

    .line 2040
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lorg/apache/commons/lang3/SystemUtils;->JAVA_AWT_HEADLESS:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isJavaVersionAtLeast(Lorg/apache/commons/lang3/JavaVersion;)Z
    .registers 2

    .line 2050
    sget-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_SPECIFICATION_VERSION_AS_ENUM:Lorg/apache/commons/lang3/JavaVersion;

    invoke-virtual {v0, p0}, Lorg/apache/commons/lang3/JavaVersion;->atLeast(Lorg/apache/commons/lang3/JavaVersion;)Z

    move-result p0

    return p0
.end method

.method public static isJavaVersionAtMost(Lorg/apache/commons/lang3/JavaVersion;)Z
    .registers 2

    .line 2065
    sget-object v0, Lorg/apache/commons/lang3/SystemUtils;->JAVA_SPECIFICATION_VERSION_AS_ENUM:Lorg/apache/commons/lang3/JavaVersion;

    invoke-virtual {v0, p0}, Lorg/apache/commons/lang3/JavaVersion;->atMost(Lorg/apache/commons/lang3/JavaVersion;)Z

    move-result p0

    return p0
.end method

.method static isJavaVersionMatch(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 2083
    :cond_4
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static isOSMatch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_13

    if-nez p1, :cond_6

    goto :goto_13

    .line 2102
    :cond_6
    invoke-static {p0, p2}, Lorg/apache/commons/lang3/SystemUtils;->isOSNameMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_13

    invoke-static {p1, p3}, Lorg/apache/commons/lang3/SystemUtils;->isOSVersionMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_13

    const/4 v0, 0x1

    :cond_13
    :goto_13
    return v0
.end method

.method static isOSNameMatch(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 2119
    :cond_4
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static isOSVersionMatch(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 2133
    invoke-static {p0}, Lorg/apache/commons/lang3/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    const-string v0, "\\."

    .line 2138
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 2139
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    move v0, v1

    .line 2140
    :goto_13
    array-length v2, p1

    array-length v3, p0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v0, v2, :cond_29

    .line 2141
    aget-object v2, p1, v0

    aget-object v3, p0, v0

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_26

    return v1

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_29
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$static$0()Ljava/lang/String;
    .registers 1

    const-string v0, "user.region"

    .line 722
    invoke-static {v0}, Lorg/apache/commons/lang3/SystemProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.commons.lang3.SystemUtils$$ExternalSyntheticLambda0 (org.apache.commons.lang3.SystemUtils$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/commons/lang3/SystemUtils$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/apache/commons/lang3/SystemUtils;->lambda$static$0()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
