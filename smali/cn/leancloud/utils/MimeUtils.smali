###### Class cn.leancloud.utils.MimeUtils (cn.leancloud.utils.MimeUtils)
.class public final Lcn/leancloud/utils/MimeUtils;
.super Ljava/lang/Object;
.source "MimeUtils.java"


# static fields
.field private static final extensionToMimeTypeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final mimeTypeToExtensionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 7
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcn/leancloud/utils/MimeUtils;->mimeTypeToExtensionMap:Ljava/util/Map;

    .line 8
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcn/leancloud/utils/MimeUtils;->extensionToMimeTypeMap:Ljava/util/Map;

    const-string v0, "application/andrew-inset"

    const-string v1, "ez"

    .line 21
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/dsptype"

    const-string/jumbo v1, "tsp"

    .line 22
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/futuresplash"

    const-string/jumbo v1, "spl"

    .line 23
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/hta"

    const-string v2, "hta"

    .line 24
    invoke-static {v0, v2}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/mac-binhex40"

    const-string v2, "hqx"

    .line 25
    invoke-static {v0, v2}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/mac-compactpro"

    const-string v2, "cpt"

    .line 26
    invoke-static {v0, v2}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/mathematica"

    const-string v3, "nb"

    .line 27
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/msaccess"

    const-string v3, "mdb"

    .line 28
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/oda"

    const-string v3, "oda"

    .line 29
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/ogg"

    const-string v3, "ogg"

    .line 30
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/pdf"

    const-string v3, "pdf"

    .line 31
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/pgp-keys"

    const-string v3, "key"

    .line 32
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/pgp-signature"

    const-string v3, "pgp"

    .line 33
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/pics-rules"

    const-string v3, "prf"

    .line 34
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/pkix-cert"

    const-string v3, "cer"

    .line 35
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/rar"

    const-string v3, "rar"

    .line 36
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/rdf+xml"

    const-string v3, "rdf"

    .line 37
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/rss+xml"

    const-string v3, "rss"

    .line 38
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/zip"

    const-string/jumbo v3, "zip"

    .line 39
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.android.package-archive"

    const-string v3, "apk"

    .line 40
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.cinderella"

    const-string v3, "cdy"

    .line 41
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.ms-pki.stl"

    const-string/jumbo v3, "stl"

    .line 42
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.oasis.opendocument.database"

    const-string v3, "odb"

    .line 43
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.oasis.opendocument.formula"

    const-string v3, "odf"

    .line 44
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.oasis.opendocument.graphics"

    const-string v3, "odg"

    .line 45
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.oasis.opendocument.graphics-template"

    const-string v3, "otg"

    .line 46
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.oasis.opendocument.image"

    const-string v3, "odi"

    .line 47
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.oasis.opendocument.spreadsheet"

    const-string v3, "ods"

    .line 48
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.oasis.opendocument.spreadsheet-template"

    const-string v3, "ots"

    .line 49
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.oasis.opendocument.text"

    const-string v3, "odt"

    .line 50
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.oasis.opendocument.text-master"

    const-string v3, "odm"

    .line 51
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.oasis.opendocument.text-template"

    const-string v3, "ott"

    .line 52
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.oasis.opendocument.text-web"

    const-string v3, "oth"

    .line 53
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.google-earth.kml+xml"

    const-string v3, "kml"

    .line 54
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.google-earth.kmz"

    const-string v3, "kmz"

    .line 55
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "doc"

    const-string v3, "application/msword"

    .line 56
    invoke-static {v3, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "dot"

    .line 57
    invoke-static {v3, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.openxmlformats-officedocument.wordprocessingml.document"

    const-string v3, "docx"

    .line 58
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.openxmlformats-officedocument.wordprocessingml.template"

    const-string v3, "dotx"

    .line 59
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.ms-excel"

    const-string/jumbo v3, "xls"

    .line 60
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.ms-excel"

    const-string/jumbo v3, "xlt"

    .line 61
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"

    const-string/jumbo v3, "xlsx"

    .line 62
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.openxmlformats-officedocument.spreadsheetml.template"

    const-string/jumbo v3, "xltx"

    .line 63
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ppt"

    const-string v3, "application/vnd.ms-powerpoint"

    .line 64
    invoke-static {v3, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "pot"

    .line 65
    invoke-static {v3, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "pps"

    .line 66
    invoke-static {v3, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.openxmlformats-officedocument.presentationml.presentation"

    const-string v3, "pptx"

    .line 67
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.openxmlformats-officedocument.presentationml.template"

    const-string v3, "potx"

    .line 68
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.openxmlformats-officedocument.presentationml.slideshow"

    const-string v3, "ppsx"

    .line 69
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.rim.cod"

    const-string v3, "cod"

    .line 70
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.smaf"

    const-string v3, "mmf"

    .line 71
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.stardivision.calc"

    const-string v3, "sdc"

    .line 72
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.stardivision.draw"

    const-string v3, "sda"

    .line 73
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.stardivision.impress"

    const-string v3, "sdd"

    .line 74
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.stardivision.impress"

    const-string v3, "sdp"

    .line 75
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.stardivision.math"

    const-string/jumbo v3, "smf"

    .line 76
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.stardivision.writer"

    const-string v3, "sdw"

    .line 77
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.stardivision.writer"

    const-string/jumbo v3, "vor"

    .line 78
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.stardivision.writer-global"

    const-string v3, "sgl"

    .line 79
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.sun.xml.calc"

    const-string/jumbo v3, "sxc"

    .line 80
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.sun.xml.calc.template"

    const-string/jumbo v3, "stc"

    .line 81
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.sun.xml.draw"

    const-string/jumbo v3, "sxd"

    .line 82
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.sun.xml.draw.template"

    const-string/jumbo v3, "std"

    .line 83
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.sun.xml.impress"

    const-string/jumbo v3, "sxi"

    .line 84
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.sun.xml.impress.template"

    const-string/jumbo v3, "sti"

    .line 85
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.sun.xml.math"

    const-string/jumbo v3, "sxm"

    .line 86
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.sun.xml.writer"

    const-string/jumbo v3, "sxw"

    .line 87
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.sun.xml.writer.global"

    const-string/jumbo v3, "sxg"

    .line 88
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.sun.xml.writer.template"

    const-string/jumbo v3, "stw"

    .line 89
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/vnd.visio"

    const-string/jumbo v3, "vsd"

    .line 90
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-abiword"

    const-string v3, "abw"

    .line 91
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-apple-diskimage"

    const-string v3, "dmg"

    .line 92
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-bcpio"

    const-string v3, "bcpio"

    .line 93
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-bittorrent"

    const-string/jumbo v3, "torrent"

    .line 94
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-cdf"

    const-string v3, "cdf"

    .line 95
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-cdlink"

    const-string/jumbo v3, "vcd"

    .line 96
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-chess-pgn"

    const-string v3, "pgn"

    .line 97
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-cpio"

    const-string v3, "cpio"

    .line 98
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-debian-package"

    const-string v3, "deb"

    .line 99
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-debian-package"

    const-string/jumbo v3, "udeb"

    .line 100
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "dcr"

    const-string v3, "application/x-director"

    .line 101
    invoke-static {v3, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "dir"

    .line 102
    invoke-static {v3, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "dxr"

    .line 103
    invoke-static {v3, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-dms"

    const-string v3, "dms"

    .line 104
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-doom"

    const-string/jumbo v3, "wad"

    .line 105
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-dvi"

    const-string v3, "dvi"

    .line 106
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-flac"

    const-string v3, "flac"

    .line 107
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "pfa"

    const-string v3, "application/x-font"

    .line 108
    invoke-static {v3, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "pfb"

    .line 109
    invoke-static {v3, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "gsf"

    .line 110
    invoke-static {v3, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "pcf"

    .line 111
    invoke-static {v3, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "pcf.Z"

    .line 112
    invoke-static {v3, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-freemind"

    const-string v3, "mm"

    .line 113
    invoke-static {v0, v3}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-futuresplash"

    .line 114
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-gnumeric"

    const-string v1, "gnumeric"

    .line 115
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-go-sgf"

    const-string v1, "sgf"

    .line 116
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-graphing-calculator"

    const-string v1, "gcf"

    .line 117
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "tgz"

    const-string v1, "application/x-gtar"

    .line 118
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "gtar"

    .line 119
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "taz"

    .line 120
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-hdf"

    const-string v1, "hdf"

    .line 121
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-ica"

    const-string v1, "ica"

    .line 122
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-internet-signup"

    const-string v1, "ins"

    .line 123
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-internet-signup"

    const-string v1, "isp"

    .line 124
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-iphone"

    const-string v1, "iii"

    .line 125
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-iso9660-image"

    const-string v1, "iso"

    .line 126
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-jmol"

    const-string v1, "jmz"

    .line 127
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-kchart"

    const-string v1, "chrt"

    .line 128
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-killustrator"

    const-string v1, "kil"

    .line 129
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "skp"

    const-string v1, "application/x-koan"

    .line 130
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "skd"

    .line 131
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "skt"

    .line 132
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "skm"

    .line 133
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-kpresenter"

    const-string v1, "kpr"

    .line 134
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-kpresenter"

    const-string v1, "kpt"

    .line 135
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-kspread"

    const-string v1, "ksp"

    .line 136
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-kword"

    const-string v1, "kwd"

    .line 137
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-kword"

    const-string v1, "kwt"

    .line 138
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-latex"

    const-string v1, "latex"

    .line 139
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-lha"

    const-string v1, "lha"

    .line 140
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-lzh"

    const-string v1, "lzh"

    .line 141
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-lzx"

    const-string v1, "lzx"

    .line 142
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "frm"

    const-string v1, "application/x-maker"

    .line 143
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "maker"

    .line 144
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "frame"

    .line 145
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "fb"

    .line 146
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "book"

    .line 147
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "fbdoc"

    .line 148
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-mif"

    const-string v1, "mif"

    .line 149
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-ms-wmd"

    const-string/jumbo v1, "wmd"

    .line 150
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-ms-wmz"

    const-string/jumbo v1, "wmz"

    .line 151
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-msi"

    const-string v1, "msi"

    .line 152
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-ns-proxy-autoconfig"

    const-string v1, "pac"

    .line 153
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-nwc"

    const-string v1, "nwc"

    .line 154
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-object"

    const-string v1, "o"

    .line 155
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-oz-application"

    const-string v1, "oza"

    .line 156
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-pem-file"

    const-string v1, "pem"

    .line 157
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-pkcs12"

    const-string v1, "p12"

    .line 158
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-pkcs12"

    const-string v1, "pfx"

    .line 159
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-pkcs7-certreqresp"

    const-string v1, "p7r"

    .line 160
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-pkcs7-crl"

    const-string v1, "crl"

    .line 161
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-quicktimeplayer"

    const-string v1, "qtl"

    .line 162
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-shar"

    const-string v1, "shar"

    .line 163
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-shockwave-flash"

    const-string/jumbo v1, "swf"

    .line 164
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-stuffit"

    const-string v1, "sit"

    .line 165
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-sv4cpio"

    const-string/jumbo v1, "sv4cpio"

    .line 166
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-sv4crc"

    const-string/jumbo v1, "sv4crc"

    .line 167
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-tar"

    const-string/jumbo v1, "tar"

    .line 168
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-texinfo"

    const-string/jumbo v1, "texinfo"

    .line 169
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-texinfo"

    const-string/jumbo v1, "texi"

    .line 170
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-troff"

    const-string/jumbo v1, "t"

    .line 171
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-troff"

    const-string v1, "roff"

    .line 172
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-troff-man"

    const-string v1, "man"

    .line 173
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-ustar"

    const-string/jumbo v1, "ustar"

    .line 174
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-wais-source"

    const-string/jumbo v1, "src"

    .line 175
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-wingz"

    const-string/jumbo v1, "wz"

    .line 176
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-webarchive"

    const-string/jumbo v1, "webarchive"

    .line 177
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-webarchive-xml"

    const-string/jumbo v1, "webarchivexml"

    .line 178
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-x509-ca-cert"

    const-string v1, "crt"

    .line 179
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-x509-user-cert"

    .line 180
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-x509-server-cert"

    .line 181
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-xcf"

    const-string/jumbo v1, "xcf"

    .line 182
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/x-xfig"

    const-string v1, "fig"

    .line 183
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "application/xhtml+xml"

    const-string/jumbo v1, "xhtml"

    .line 184
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio/3gpp"

    const-string v1, "3gpp"

    .line 185
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio/amr"

    const-string v1, "amr"

    .line 186
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio/basic"

    const-string/jumbo v1, "snd"

    .line 187
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mid"

    const-string v1, "audio/midi"

    .line 188
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "midi"

    .line 189
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "kar"

    .line 190
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "xmf"

    .line 191
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio/mobile-xmf"

    const-string v1, "mxmf"

    .line 192
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mp3"

    const-string v1, "audio/mpeg"

    .line 194
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mpga"

    .line 195
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mpega"

    .line 196
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mp2"

    .line 197
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "m4a"

    .line 198
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio/mpegurl"

    const-string v1, "m3u"

    .line 199
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio/prs.sid"

    const-string v1, "sid"

    .line 200
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "aif"

    const-string v1, "audio/x-aiff"

    .line 201
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "aiff"

    .line 202
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "aifc"

    .line 203
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio/x-gsm"

    const-string v1, "gsm"

    .line 204
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio/x-mpegurl"

    const-string v1, "m3u"

    .line 205
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio/x-ms-wma"

    const-string/jumbo v1, "wma"

    .line 206
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio/x-ms-wax"

    const-string/jumbo v1, "wax"

    .line 207
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ra"

    const-string v1, "audio/x-pn-realaudio"

    .line 208
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "rm"

    .line 209
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ram"

    .line 210
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio/x-realaudio"

    const-string v1, "ra"

    .line 211
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio/x-scpls"

    const-string v1, "pls"

    .line 212
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio/x-sd2"

    const-string v1, "sd2"

    .line 213
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio/x-wav"

    const-string/jumbo v1, "wav"

    .line 214
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/bmp"

    const-string v1, "bmp"

    .line 215
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/gif"

    const-string v1, "gif"

    .line 216
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/ico"

    const-string v1, "cur"

    .line 217
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/ico"

    const-string v1, "ico"

    .line 218
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/ief"

    const-string v1, "ief"

    .line 219
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "jpeg"

    const-string v1, "image/jpeg"

    .line 220
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "jpg"

    .line 221
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "jpe"

    .line 222
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/pcx"

    const-string v1, "pcx"

    .line 223
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/png"

    const-string v1, "png"

    .line 224
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/svg+xml"

    const-string/jumbo v1, "svg"

    .line 225
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/svg+xml"

    const-string/jumbo v1, "svgz"

    .line 226
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/tiff"

    const-string/jumbo v1, "tiff"

    .line 227
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/tiff"

    const-string/jumbo v1, "tif"

    .line 228
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/vnd.djvu"

    const-string v1, "djvu"

    .line 229
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/vnd.djvu"

    const-string v1, "djv"

    .line 230
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/vnd.wap.wbmp"

    const-string/jumbo v1, "wbmp"

    .line 231
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-cmu-raster"

    const-string v1, "ras"

    .line 232
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-coreldraw"

    const-string v1, "cdr"

    .line 233
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-coreldrawpattern"

    const-string v1, "pat"

    .line 234
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-coreldrawtemplate"

    const-string v1, "cdt"

    .line 235
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-corelphotopaint"

    .line 236
    invoke-static {v0, v2}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-icon"

    const-string v1, "ico"

    .line 237
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-jg"

    const-string v1, "art"

    .line 238
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-jng"

    const-string v1, "jng"

    .line 239
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-ms-bmp"

    const-string v1, "bmp"

    .line 240
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-photoshop"

    const-string v1, "psd"

    .line 241
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-portable-anymap"

    const-string v1, "pnm"

    .line 242
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-portable-bitmap"

    const-string v1, "pbm"

    .line 243
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-portable-graymap"

    const-string v1, "pgm"

    .line 244
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-portable-pixmap"

    const-string v1, "ppm"

    .line 245
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-rgb"

    const-string v1, "rgb"

    .line 246
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-xbitmap"

    const-string/jumbo v1, "xbm"

    .line 247
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-xpixmap"

    const-string/jumbo v1, "xpm"

    .line 248
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "image/x-xwindowdump"

    const-string/jumbo v1, "xwd"

    .line 249
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "model/iges"

    const-string v1, "igs"

    .line 250
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "model/iges"

    const-string v1, "iges"

    .line 251
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "msh"

    const-string v1, "model/mesh"

    .line 252
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mesh"

    .line 253
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "silo"

    .line 254
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/calendar"

    const-string v1, "ics"

    .line 255
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/calendar"

    const-string v1, "icz"

    .line 256
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/comma-separated-values"

    const-string v1, "csv"

    .line 257
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/css"

    const-string v1, "css"

    .line 258
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/html"

    const-string v1, "htm"

    .line 259
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/html"

    const-string v1, "html"

    .line 260
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/h323"

    const-string v1, "323"

    .line 261
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/iuls"

    const-string/jumbo v1, "uls"

    .line 262
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/mathml"

    const-string v1, "mml"

    .line 263
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "txt"

    const-string/jumbo v1, "text/plain"

    .line 265
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "asc"

    .line 266
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text"

    .line 267
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "diff"

    .line 268
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "po"

    .line 269
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/richtext"

    const-string v1, "rtx"

    .line 270
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/rtf"

    const-string v1, "rtf"

    .line 271
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/texmacs"

    const-string/jumbo v1, "ts"

    .line 272
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/text"

    const-string v1, "phps"

    .line 273
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/tab-separated-values"

    const-string/jumbo v1, "tsv"

    .line 274
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/xml"

    const-string/jumbo v1, "xml"

    .line 275
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-bibtex"

    const-string v1, "bib"

    .line 276
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-boo"

    const-string v1, "boo"

    .line 277
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "hpp"

    const-string/jumbo v1, "text/x-c++hdr"

    .line 278
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "h++"

    .line 279
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "hxx"

    .line 280
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "hh"

    .line 281
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "cpp"

    const-string/jumbo v1, "text/x-c++src"

    .line 282
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "c++"

    .line 283
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "cc"

    .line 284
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "cxx"

    .line 285
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-chdr"

    const-string v1, "h"

    .line 286
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-component"

    const-string v1, "htc"

    .line 287
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-csh"

    const-string v1, "csh"

    .line 288
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-csrc"

    const-string v1, "c"

    .line 289
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-dsrc"

    const-string v1, "d"

    .line 290
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-haskell"

    const-string v1, "hs"

    .line 291
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-java"

    const-string v1, "java"

    .line 292
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-literate-haskell"

    const-string v1, "lhs"

    .line 293
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-moc"

    const-string v1, "moc"

    .line 294
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-pascal"

    const-string v1, "p"

    .line 295
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-pascal"

    const-string v1, "pas"

    .line 296
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-pcs-gcd"

    const-string v1, "gcd"

    .line 297
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-setext"

    const-string v1, "etx"

    .line 298
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-tcl"

    const-string/jumbo v1, "tcl"

    .line 299
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "tex"

    const-string/jumbo v1, "text/x-tex"

    .line 300
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ltx"

    .line 301
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "sty"

    .line 302
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "cls"

    .line 303
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-vcalendar"

    const-string/jumbo v1, "vcs"

    .line 304
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "text/x-vcard"

    const-string/jumbo v1, "vcf"

    .line 305
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "3gpp"

    const-string/jumbo v1, "video/3gpp"

    .line 306
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "3gp"

    .line 307
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "3g2"

    .line 308
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/dl"

    const-string v1, "dl"

    .line 309
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/dv"

    const-string v1, "dif"

    .line 310
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/dv"

    const-string v1, "dv"

    .line 311
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/fli"

    const-string v1, "fli"

    .line 312
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/m4v"

    const-string v1, "m4v"

    .line 313
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mpeg"

    const-string/jumbo v1, "video/mpeg"

    .line 314
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mpg"

    .line 315
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mpe"

    .line 316
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/mp4"

    const-string v2, "mp4"

    .line 317
    invoke-static {v0, v2}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "VOB"

    .line 318
    invoke-static {v1, v0}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/quicktime"

    const-string v1, "qt"

    .line 319
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/quicktime"

    const-string v1, "mov"

    .line 320
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/vnd.mpegurl"

    const-string v1, "mxu"

    .line 321
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/x-la-asf"

    const-string v1, "lsf"

    .line 322
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/x-la-asf"

    const-string v1, "lsx"

    .line 323
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/x-mng"

    const-string v1, "mng"

    .line 324
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/x-ms-asf"

    const-string v1, "asf"

    .line 325
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/x-ms-asf"

    const-string v1, "asx"

    .line 326
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/x-ms-wm"

    const-string/jumbo v1, "wm"

    .line 327
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/x-ms-wmv"

    const-string/jumbo v1, "wmv"

    .line 328
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/x-ms-wmx"

    const-string/jumbo v1, "wmx"

    .line 329
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/x-ms-wvx"

    const-string/jumbo v1, "wvx"

    .line 330
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/x-msvideo"

    const-string v1, "avi"

    .line 331
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/x-sgi-movie"

    const-string v1, "movie"

    .line 332
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "video/x-webex"

    const-string/jumbo v1, "wrf"

    .line 333
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "x-conference/x-cooltalk"

    const-string v1, "ice"

    .line 334
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "x-epoc/x-sisx-app"

    const-string v1, "sisx"

    .line 335
    invoke-static {v0, v1}, Lcn/leancloud/utils/MimeUtils;->add(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 397
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 347
    sget-object v0, Lcn/leancloud/utils/MimeUtils;->mimeTypeToExtensionMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 348
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 350
    :cond_b
    sget-object v0, Lcn/leancloud/utils/MimeUtils;->extensionToMimeTypeMap:Ljava/util/Map;

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static guessExtensionFromMimeType(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_12

    .line 400
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_12

    .line 403
    :cond_9
    sget-object v0, Lcn/leancloud/utils/MimeUtils;->mimeTypeToExtensionMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_12
    :goto_12
    const/4 p0, 0x0

    return-object p0
.end method

.method public static guessMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_12

    .line 406
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_12

    .line 409
    :cond_9
    sget-object v0, Lcn/leancloud/utils/MimeUtils;->extensionToMimeTypeMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_12
    :goto_12
    const/4 p0, 0x0

    return-object p0
.end method
