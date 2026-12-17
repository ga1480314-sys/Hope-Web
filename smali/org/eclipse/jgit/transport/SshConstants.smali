###### Class org.eclipse.jgit.transport.SshConstants (org.eclipse.jgit.transport.SshConstants)
.class public final Lorg/eclipse/jgit/transport/SshConstants;
.super Ljava/lang/Object;
.source "SshConstants.java"


# static fields
.field public static final BATCH_MODE:Ljava/lang/String; = "BatchMode"

.field public static final CANONICAL_DOMAINS:Ljava/lang/String; = "CanonicalDomains"

.field public static final CERTIFICATE_FILE:Ljava/lang/String; = "CertificateFile"

.field public static final CIPHERS:Ljava/lang/String; = "Ciphers"

.field public static final COMPRESSION:Ljava/lang/String; = "Compression"

.field public static final CONFIG:Ljava/lang/String; = "config"

.field public static final CONNECTION_ATTEMPTS:Ljava/lang/String; = "ConnectionAttempts"

.field public static final CONTROL_PATH:Ljava/lang/String; = "ControlPath"

.field public static final DEFAULT_IDENTITIES:[Ljava/lang/String;

.field public static final FALSE:Ljava/lang/String; = "false"

.field public static final GLOBAL_KNOWN_HOSTS_FILE:Ljava/lang/String; = "GlobalKnownHostsFile"

.field public static final HASH_KNOWN_HOSTS:Ljava/lang/String; = "HashKnownHosts"

.field public static final HOST:Ljava/lang/String; = "Host"

.field public static final HOST_KEY_ALGORITHMS:Ljava/lang/String; = "HostKeyAlgorithms"

.field public static final HOST_NAME:Ljava/lang/String; = "HostName"

.field public static final IDENTITIES_ONLY:Ljava/lang/String; = "IdentitiesOnly"

.field public static final IDENTITY_AGENT:Ljava/lang/String; = "IdentityAgent"

.field public static final IDENTITY_FILE:Ljava/lang/String; = "IdentityFile"

.field public static final ID_DSA:Ljava/lang/String; = "id_dsa"

.field public static final ID_ECDSA:Ljava/lang/String; = "id_ecdsa"

.field public static final ID_ED25519:Ljava/lang/String; = "id_ed25519"

.field public static final ID_RSA:Ljava/lang/String; = "id_rsa"

.field public static final KEX_ALGORITHMS:Ljava/lang/String; = "KexAlgorithms"

.field public static final KNOWN_HOSTS:Ljava/lang/String; = "known_hosts"

.field public static final LOCAL_COMMAND:Ljava/lang/String; = "LocalCommand"

.field public static final LOCAL_FORWARD:Ljava/lang/String; = "LocalForward"

.field public static final MACS:Ljava/lang/String; = "MACs"

.field public static final NO:Ljava/lang/String; = "no"

.field public static final NUMBER_OF_PASSWORD_PROMPTS:Ljava/lang/String; = "NumberOfPasswordPrompts"

.field public static final OFF:Ljava/lang/String; = "off"

.field public static final ON:Ljava/lang/String; = "on"

.field public static final PORT:Ljava/lang/String; = "Port"

.field public static final PREFERRED_AUTHENTICATIONS:Ljava/lang/String; = "PreferredAuthentications"

.field public static final PROXY_COMMAND:Ljava/lang/String; = "ProxyCommand"

.field public static final PROXY_JUMP:Ljava/lang/String; = "ProxyJump"

.field public static final PUBKEY_ACCEPTED_ALGORITHMS:Ljava/lang/String; = "PubkeyAcceptedAlgorithms"

.field public static final REMOTE_COMMAND:Ljava/lang/String; = "RemoteCommand"

.field public static final REMOTE_FORWARD:Ljava/lang/String; = "RemoteForward"

.field public static final SEND_ENV:Ljava/lang/String; = "SendEnv"

.field public static final SFTP_SCHEME:Ljava/lang/String; = "sftp"

.field public static final SSH_DEFAULT_PORT:I = 0x16

.field public static final SSH_DIR:Ljava/lang/String; = ".ssh"

.field public static final SSH_SCHEME:Ljava/lang/String; = "ssh"

.field public static final STRICT_HOST_KEY_CHECKING:Ljava/lang/String; = "StrictHostKeyChecking"

.field public static final TRUE:Ljava/lang/String; = "true"

.field public static final USER:Ljava/lang/String; = "User"

.field public static final USER_KNOWN_HOSTS_FILE:Ljava/lang/String; = "UserKnownHostsFile"

.field public static final YES:Ljava/lang/String; = "yes"


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-string v0, "id_ecdsa"

    const-string v1, "id_ed25519"

    const-string v2, "id_rsa"

    const-string v3, "id_dsa"

    .line 210
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 209
    sput-object v0, Lorg/eclipse/jgit/transport/SshConstants;->DEFAULT_IDENTITIES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
