###### Class org.eclipse.jgit.nls.TranslationBundle (org.eclipse.jgit.nls.TranslationBundle)
.class public abstract Lorg/eclipse/jgit/nls/TranslationBundle;
.super Ljava/lang/Object;
.source "TranslationBundle.java"


# instance fields
.field private effectiveLocale:Ljava/util/Locale;

.field private resourceBundle:Ljava/util/ResourceBundle;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public effectiveLocale()Ljava/util/Locale;
    .registers 2

    .line 103
    iget-object v0, p0, Lorg/eclipse/jgit/nls/TranslationBundle;->effectiveLocale:Ljava/util/Locale;

    return-object v0
.end method

.method load(Ljava/util/Locale;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TranslationBundleLoadingException;
        }
    .end annotation

    .line 136
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 138
    :try_start_4
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 139
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    .line 138
    invoke-static {v1, p1, v2}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;Ljava/util/Locale;Ljava/lang/ClassLoader;)Ljava/util/ResourceBundle;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/nls/TranslationBundle;->resourceBundle:Ljava/util/ResourceBundle;
    :try_end_12
    .catch Ljava/util/MissingResourceException; {:try_start_4 .. :try_end_12} :catch_54

    .line 143
    invoke-virtual {v1}, Ljava/util/ResourceBundle;->getLocale()Ljava/util/Locale;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/nls/TranslationBundle;->effectiveLocale:Ljava/util/Locale;

    .line 145
    invoke-virtual {v0}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1e
    if-lt v3, v2, :cond_21

    return-void

    :cond_21
    aget-object v4, v1, v3

    .line 146
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    const-class v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_51

    .line 148
    :try_start_2f
    iget-object v5, p0, Lorg/eclipse/jgit/nls/TranslationBundle;->resourceBundle:Ljava/util/ResourceBundle;

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 149
    invoke-virtual {v4, p0, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_3c
    .catch Ljava/util/MissingResourceException; {:try_start_2f .. :try_end_3c} :catch_46
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2f .. :try_end_3c} :catch_3f
    .catch Ljava/lang/IllegalAccessException; {:try_start_2f .. :try_end_3c} :catch_3d

    goto :goto_51

    :catch_3d
    move-exception p1

    goto :goto_40

    :catch_3f
    move-exception p1

    .line 153
    :goto_40
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0, p1}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_46
    move-exception v1

    .line 151
    new-instance v2, Lorg/eclipse/jgit/errors/TranslationStringMissingException;

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, p1, v3, v1}, Lorg/eclipse/jgit/errors/TranslationStringMissingException;-><init>(Ljava/lang/Class;Ljava/util/Locale;Ljava/lang/String;Ljava/lang/Exception;)V

    throw v2

    :cond_51
    :goto_51
    add-int/lit8 v3, v3, 0x1

    goto :goto_1e

    :catch_54
    move-exception v1

    .line 141
    new-instance v2, Lorg/eclipse/jgit/errors/TranslationBundleLoadingException;

    invoke-direct {v2, v0, p1, v1}, Lorg/eclipse/jgit/errors/TranslationBundleLoadingException;-><init>(Ljava/lang/Class;Ljava/util/Locale;Ljava/lang/Exception;)V

    throw v2
.end method

.method public resourceBundle()Ljava/util/ResourceBundle;
    .registers 2

    .line 112
    iget-object v0, p0, Lorg/eclipse/jgit/nls/TranslationBundle;->resourceBundle:Ljava/util/ResourceBundle;

    return-object v0
.end method
