###### Class org.eclipse.jgit.revwalk.EndGenerator (org.eclipse.jgit.revwalk.EndGenerator)
.class Lorg/eclipse/jgit/revwalk/EndGenerator;
.super Lorg/eclipse/jgit/revwalk/Generator;
.source "EndGenerator.java"


# static fields
.field static final INSTANCE:Lorg/eclipse/jgit/revwalk/EndGenerator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 14
    new-instance v0, Lorg/eclipse/jgit/revwalk/EndGenerator;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/EndGenerator;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/revwalk/EndGenerator;->INSTANCE:Lorg/eclipse/jgit/revwalk/EndGenerator;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 17
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/Generator;-><init>(Z)V

    return-void
.end method


# virtual methods
.method next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method outputType()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
