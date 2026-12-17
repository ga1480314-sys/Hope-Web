###### Class textwarrior.KeywordsBox (textwarrior.KeywordsBox)
.class public Ltextwarrior/KeywordsBox;
.super Ljava/lang/Object;
.source "KeywordsBox.java"


# static fields
.field public static cssNames:[Ljava/lang/String;

.field public static cssValues:[Ljava/lang/String;

.field public static htmlAttributes:[Ljava/lang/String;

.field public static htmlElements:[Ljava/lang/String;

.field public static jsFunctions:[Ljava/lang/String;

.field public static jsKeywords:[Ljava/lang/String;

.field public static jsPackNames:[[Ljava/lang/Object;

.field public static phpFuns:[Ljava/lang/String;

.field public static phpKeywords:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 95

    const-string v0, "abstract"

    const-string v1, "boolean"

    const-string v2, "break"

    const-string v3, "byte"

    const-string v4, "case"

    const-string v5, "catch"

    const-string v6, "char"

    const-string v7, "class"

    const-string v8, "const"

    const-string v9, "continue"

    const-string v10, "debugger"

    const-string v11, "default"

    const-string v12, "delete"

    const-string v13, "do"

    const-string v14, "double"

    const-string v15, "else"

    const-string v16, "enum"

    const-string v17, "export"

    const-string v18, "extends"

    const-string v19, "false"

    const-string v20, "final"

    const-string v21, "finally"

    const-string v22, "float"

    const-string v23, "for"

    const-string v24, "function"

    const-string v25, "goto"

    const-string v26, "if"

    const-string v27, "implements"

    const-string v28, "import"

    const-string v29, "in"

    const-string v30, "instanceof"

    const-string v31, "int"

    const-string v32, "interface"

    const-string v33, "long"

    const-string v34, "native"

    const-string v35, "new"

    const-string v36, "null"

    const-string v37, "package"

    const-string v38, "private"

    const-string v39, "protected"

    const-string v40, "public"

    const-string v41, "return"

    const-string v42, "short"

    const-string v43, "static"

    const-string v44, "super"

    const-string v45, "switch"

    const-string v46, "synchronized"

    const-string v47, "this"

    const-string v48, "throw"

    const-string v49, "throws"

    const-string v50, "transient"

    const-string v51, "true"

    const-string v52, "try"

    const-string v53, "typeof"

    const-string v54, "var"

    const-string v55, "void"

    const-string v56, "volatile"

    const-string v57, "while"

    const-string v58, "with"

    .line 4
    filled-new-array/range {v0 .. v58}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ltextwarrior/KeywordsBox;->jsKeywords:[Ljava/lang/String;

    const-string v1, "alert()"

    const-string v2, "confirm()"

    const-string v3, "escape()"

    const-string v4, "eval()"

    const-string v5, "isNaN()"

    const-string v6, "parseFloat()"

    const-string v7, "parseInt()"

    const-string v8, "prompt()"

    .line 15
    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ltextwarrior/KeywordsBox;->jsFunctions:[Ljava/lang/String;

    const/16 v0, 0x9

    new-array v1, v0, [[Ljava/lang/Object;

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "Math"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v6, "E"

    const-string v7, "LN2"

    const-string v8, "LN10"

    const-string v9, "LOG2E"

    const-string v10, "LOG10E"

    const-string v11, "PI"

    const-string v12, "SQRT1_2"

    const-string v13, "SQRT_2"

    const-string v14, "abs()"

    const-string v15, "acos()"

    const-string v16, "asin()"

    const-string v17, "atan()"

    const-string v18, "atan2()"

    const-string v19, "ceil()"

    const-string v20, "cos()"

    const-string v21, "exp()"

    const-string v22, "floor()"

    const-string v23, "log()"

    const-string v24, "max()"

    const-string v25, "min()"

    const-string v26, "pow()"

    const-string v27, "random()"

    const-string v28, "round()"

    const-string v29, "sin()"

    const-string v30, "sqrt()"

    const-string v31, "tan()"

    const-string v32, "toSource()"

    const-string v33, "valueOf()"

    .line 16
    filled-new-array/range {v6 .. v33}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v3, v6

    aput-object v3, v1, v5

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "window"

    aput-object v4, v3, v5

    const-string v7, "frames[]"

    const-string v8, "closed"

    const-string v9, "defaultStatus"

    const-string v10, "document"

    const-string v11, "history"

    const-string v12, "innerheight"

    const-string v13, "innerwidth"

    const-string v14, "length"

    const-string v15, "location"

    const-string v16, "name"

    const-string v17, "Navigator"

    const-string v18, "opener"

    const-string v19, "outerheight"

    const-string v20, "outerwidth"

    const-string v21, "pageXOffset"

    const-string v22, "pageYOffset"

    const-string v23, "parent"

    const-string v24, "Screen"

    const-string v25, "self"

    const-string v26, "status"

    const-string v27, "top"

    const-string v28, "window"

    const-string v29, "screenLeft"

    const-string v30, "screenTop"

    const-string v31, "screenX"

    const-string v32, "screenY"

    const-string v33, "alert()"

    const-string v34, "blur()"

    const-string v35, "clearInterval()"

    const-string v36, "clearTimeout()"

    const-string v37, "close()"

    const-string v38, "confirm()"

    const-string v39, "createPopup()"

    const-string v40, "focus()"

    const-string v41, "moveBy()"

    const-string v42, "moveTo()"

    const-string v43, "open()"

    const-string v44, "print()"

    const-string v45, "prompt()"

    const-string v46, "resizeBy()"

    const-string v47, "resizeTo()"

    const-string v48, "scrollBy()"

    const-string v49, "scrollTo()"

    const-string v50, "setInterval()"

    const-string v51, "setTimeout()"

    filled-new-array/range {v7 .. v51}, [Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    aput-object v3, v1, v6

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "navigator"

    aput-object v4, v3, v5

    const-string v7, "plugins[]"

    const-string v8, "appCodeName"

    const-string v9, "appMinorVersion"

    const-string v10, "appName"

    const-string v11, "appVersion"

    const-string v12, "browserLanguage"

    const-string v13, "cookieEnabled"

    const-string v14, "cpuClass"

    const-string v15, "onLine"

    const-string v16, "platform"

    const-string v17, "systemLanguage"

    const-string v18, "userAgent"

    const-string v19, "userLanguage"

    const-string v20, "javaEnabled()"

    const-string v21, "taintEnabled()"

    filled-new-array/range {v7 .. v21}, [Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    aput-object v3, v1, v2

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "screen"

    aput-object v4, v3, v5

    const-string v7, "availHeight"

    const-string v8, "availWidth"

    const-string v9, "bufferDepth"

    const-string v10, "colorDepth"

    const-string v11, "deviceXDPI"

    const-string v12, "deviceYDPI"

    const-string v13, "fontSmoothingEnabled"

    const-string v14, "height"

    const-string v15, "logicalXDPI"

    const-string v16, "logicalYDPI"

    const-string v17, "pixelDepth"

    const-string v18, "updateInterval"

    const-string v19, "width"

    filled-new-array/range {v7 .. v19}, [Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    const/4 v4, 0x3

    aput-object v3, v1, v4

    new-array v3, v2, [Ljava/lang/Object;

    const-string v7, "history"

    aput-object v7, v3, v5

    const-string v7, "forward()"

    const-string v8, "go()"

    const-string v9, "length"

    const-string v10, "back()"

    filled-new-array {v9, v10, v7, v8}, [Ljava/lang/String;

    move-result-object v7

    aput-object v7, v3, v6

    const/4 v7, 0x4

    aput-object v3, v1, v7

    new-array v3, v2, [Ljava/lang/Object;

    const-string v8, "location"

    aput-object v8, v3, v5

    const-string v9, "hash"

    const-string v10, "host"

    const-string v11, "hostname"

    const-string v12, "href"

    const-string v13, "pathname"

    const-string v14, "port"

    const-string v15, "protocol"

    const-string v16, "search"

    const-string v17, "assign()"

    const-string v18, "reload()"

    const-string v19, "replace()"

    filled-new-array/range {v9 .. v19}, [Ljava/lang/String;

    move-result-object v8

    aput-object v8, v3, v6

    const/4 v8, 0x5

    aput-object v3, v1, v8

    new-array v3, v2, [Ljava/lang/Object;

    const-string v9, "document"

    aput-object v9, v3, v5

    const-string v10, "images[]"

    const-string v11, "links[]"

    const-string v12, "body"

    const-string v13, "cookie"

    const-string v14, "domain"

    const-string v15, "lastModified"

    const-string v16, "referrer"

    const-string v17, "title"

    const-string v18, "URL"

    const-string v19, "close()"

    const-string v20, "getElementById()"

    const-string v21, "getElementsByName()"

    const-string v22, "getElementsByTagName()"

    const-string v23, "createElement()"

    const-string v24, "appendChild()"

    const-string v25, "open()"

    const-string v26, "write()"

    const-string v27, "writeln()"

    filled-new-array/range {v10 .. v27}, [Ljava/lang/String;

    move-result-object v9

    aput-object v9, v3, v6

    const/4 v9, 0x6

    aput-object v3, v1, v9

    new-array v3, v2, [Ljava/lang/Object;

    const-string v10, "JSON"

    aput-object v10, v3, v5

    const-string v10, "stringify()"

    const-string v11, "parse()"

    filled-new-array {v10, v11}, [Ljava/lang/String;

    move-result-object v10

    aput-object v10, v3, v6

    const/4 v10, 0x7

    aput-object v3, v1, v10

    new-array v3, v2, [Ljava/lang/Object;

    const-string v11, "console"

    aput-object v11, v3, v5

    const-string v12, "log()"

    const-string v13, "clear()"

    const-string v14, "assert()"

    const-string v15, "count()"

    const-string v16, "error()"

    const-string v17, "group()"

    const-string v18, "groupCollapsed()"

    const-string v19, "groupEnd()"

    const-string v20, "info()"

    const-string v21, "table()"

    const-string v22, "time()"

    const-string v23, "timeEnd()"

    const-string v24, "trace()"

    const-string v25, "warn()"

    const-string v26, "debug()"

    filled-new-array/range {v12 .. v26}, [Ljava/lang/String;

    move-result-object v11

    aput-object v11, v3, v6

    const/16 v11, 0x8

    aput-object v3, v1, v11

    sput-object v1, Ltextwarrior/KeywordsBox;->jsPackNames:[[Ljava/lang/Object;

    const-string v12, "abstract"

    const-string v13, "and"

    const-string v14, "array"

    const-string v15, "as"

    const-string v16, "break"

    const-string v17, "callable"

    const-string v18, "case"

    const-string v19, "catch"

    const-string v20, "class"

    const-string v21, "clone"

    const-string v22, "const"

    const-string v23, "continue"

    const-string v24, "declare"

    const-string v25, "default"

    const-string v26, "die"

    const-string v27, "do"

    const-string v28, "echo"

    const-string v29, "else"

    const-string v30, "elseif"

    const-string v31, "empty"

    const-string v32, "enddeclare"

    const-string v33, "endfor"

    const-string v34, "endforeach"

    const-string v35, "endif"

    const-string v36, "endswitch"

    const-string v37, "endwhile"

    const-string v38, "eval"

    const-string v39, "exit"

    const-string v40, "extends"

    const-string v41, "final"

    const-string v42, "for"

    const-string v43, "foreach"

    const-string v44, "function"

    const-string v45, "global"

    const-string v46, "goto"

    const-string v47, "if"

    const-string v48, "implements"

    const-string v49, "include"

    const-string v50, "include_once"

    const-string v51, "instanceof"

    const-string v52, "insteadof"

    const-string v53, "interface"

    const-string v54, "isset"

    const-string v55, "list"

    const-string v56, "namespace"

    const-string v57, "new"

    const-string v58, "or"

    const-string v59, "php"

    const-string v60, "print"

    const-string v61, "private"

    const-string v62, "protected"

    const-string v63, "public"

    const-string v64, "require"

    const-string v65, "require_once"

    const-string v66, "return"

    const-string v67, "static"

    const-string v68, "switch"

    const-string v69, "throw"

    const-string v70, "trait"

    const-string v71, "try"

    const-string v72, "unset"

    const-string v73, "use"

    const-string v74, "var"

    const-string v75, "while"

    const-string v76, "xor"

    const-string v77, "EOF"

    const-string v78, "__CLASS__"

    const-string v79, "__DIR__"

    const-string v80, "__FILE__"

    const-string v81, "__FUNCTION__"

    const-string v82, "__LINE__"

    const-string v83, "__METHOD__"

    const-string v84, "__NAMESPACE__"

    const-string v85, "__TRAIT__"

    const-string v86, "PHP_VERSION"

    const-string v87, "PHP_OS"

    const-string v88, "TRUE"

    const-string v89, "FALSE"

    const-string v90, "NULL"

    const-string v91, "E_ERROR"

    const-string v92, "E_WARNING"

    const-string v93, "E_PARSE"

    const-string v94, "E_NOTICE"

    .line 58
    filled-new-array/range {v12 .. v94}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ltextwarrior/KeywordsBox;->phpKeywords:[Ljava/lang/String;

    const/16 v1, 0x200

    new-array v1, v1, [Ljava/lang/String;

    const-string v3, "__halt_compiler()"

    aput-object v3, v1, v5

    const-string v3, "usleep()"

    aput-object v3, v1, v6

    const-string v3, "unpack()"

    aput-object v3, v1, v2

    const-string v3, "uniqid()"

    aput-object v3, v1, v4

    const-string v3, "time_sleep_until()"

    aput-object v3, v1, v7

    const-string v3, "time_nanosleep()"

    aput-object v3, v1, v8

    const-string v3, "sleep()"

    aput-object v3, v1, v9

    const-string v3, "show_source()"

    aput-object v3, v1, v10

    const-string v3, "strip_whitespace()"

    aput-object v3, v1, v11

    const-string v3, "pack()"

    aput-object v3, v1, v0

    const-string v3, "ignore_user_abort()"

    const/16 v12, 0xa

    aput-object v3, v1, v12

    const-string v3, "highlight_string()"

    const/16 v13, 0xb

    aput-object v3, v1, v13

    const-string v3, "highlight_file()"

    const/16 v14, 0xc

    aput-object v3, v1, v14

    const-string v3, "get_browser()"

    const/16 v15, 0xd

    aput-object v3, v1, v15

    const-string v3, "exit()"

    const/16 v16, 0xe

    aput-object v3, v1, v16

    const-string v3, "eval()"

    const/16 v17, 0xf

    aput-object v3, v1, v17

    const-string v3, "die()"

    const/16 v18, 0x10

    aput-object v3, v1, v18

    const-string v3, "defined()"

    const/16 v19, 0x11

    aput-object v3, v1, v19

    const-string v3, "define()"

    const/16 v20, 0x12

    aput-object v3, v1, v20

    const-string v3, "constant()"

    const/16 v21, 0x13

    aput-object v3, v1, v21

    const-string v3, "connection_status()"

    const/16 v22, 0x14

    aput-object v3, v1, v22

    const/16 v3, 0x15

    const-string v23, "connection_aborted()"

    aput-object v23, v1, v3

    const/16 v3, 0x16

    const-string v23, "zip_read()"

    aput-object v23, v1, v3

    const/16 v3, 0x17

    const-string v23, "zip_open()"

    aput-object v23, v1, v3

    const/16 v3, 0x18

    const-string v23, "zip_entry_read()"

    aput-object v23, v1, v3

    const/16 v3, 0x19

    const-string v23, "zip_entry_open()"

    aput-object v23, v1, v3

    const/16 v3, 0x1a

    const-string v23, "zip_entry_name()"

    aput-object v23, v1, v3

    const/16 v3, 0x1b

    const-string v23, "zip_entry_filesize()"

    aput-object v23, v1, v3

    const/16 v3, 0x1c

    const-string v23, "zip_entry_compressionmethod()"

    aput-object v23, v1, v3

    const/16 v3, 0x1d

    const-string v23, "zip_entry_compressedsize()"

    aput-object v23, v1, v3

    const/16 v3, 0x1e

    const-string v23, "zip_entry_close()"

    aput-object v23, v1, v3

    const/16 v3, 0x1f

    const-string v23, "zip_close()"

    aput-object v23, v1, v3

    const/16 v3, 0x20

    const-string v23, "xml_set_unparsed_entity_decl_handler()"

    aput-object v23, v1, v3

    const/16 v3, 0x21

    const-string v23, "xml_set_processing_instruction_handler()"

    aput-object v23, v1, v3

    const/16 v3, 0x22

    const-string v23, "xml_set_object()"

    aput-object v23, v1, v3

    const/16 v3, 0x23

    const-string v23, "xml_set_notation_decl_handler()"

    aput-object v23, v1, v3

    const/16 v3, 0x24

    const-string v23, "xml_set_external_entity_ref_handler()"

    aput-object v23, v1, v3

    const/16 v3, 0x25

    const-string v23, "xml_set_element_handler()"

    aput-object v23, v1, v3

    const/16 v3, 0x26

    const-string v23, "xml_set_default_handler()"

    aput-object v23, v1, v3

    const/16 v3, 0x27

    const-string v23, "xml_set_character_data_handler()"

    aput-object v23, v1, v3

    const/16 v3, 0x28

    const-string v23, "xml_parser_set_option()"

    aput-object v23, v1, v3

    const/16 v3, 0x29

    const-string v23, "xml_parser_get_option()"

    aput-object v23, v1, v3

    const/16 v3, 0x2a

    const-string v23, "xml_parser_free()"

    aput-object v23, v1, v3

    const/16 v3, 0x2b

    const-string v23, "xml_parser_create()"

    aput-object v23, v1, v3

    const/16 v3, 0x2c

    const-string v23, "xml_parser_create_ns()"

    aput-object v23, v1, v3

    const/16 v3, 0x2d

    const-string v23, "xml_parse_into_struct()"

    aput-object v23, v1, v3

    const/16 v3, 0x2e

    const-string v23, "xml_parse()"

    aput-object v23, v1, v3

    const/16 v3, 0x2f

    const-string v23, "xml_get_error_code()"

    aput-object v23, v1, v3

    const/16 v3, 0x30

    const-string v23, "xml_get_current_line_number()"

    aput-object v23, v1, v3

    const/16 v3, 0x31

    const-string v23, "xml_get_current_column_number()"

    aput-object v23, v1, v3

    const/16 v3, 0x32

    const-string v23, "xml_get_current_byte_index()"

    aput-object v23, v1, v3

    const/16 v3, 0x33

    const-string v23, "xml_error_string()"

    aput-object v23, v1, v3

    const/16 v3, 0x34

    const-string v23, "utf8_encode()"

    aput-object v23, v1, v3

    const/16 v3, 0x35

    const-string v23, "utf8_decode()"

    aput-object v23, v1, v3

    const/16 v3, 0x36

    const-string v23, "wordwrap()"

    aput-object v23, v1, v3

    const/16 v3, 0x37

    const-string v23, "vsprintf()"

    aput-object v23, v1, v3

    const/16 v3, 0x38

    const-string v23, "vprintf()"

    aput-object v23, v1, v3

    const/16 v3, 0x39

    const-string v23, "vfprintf()"

    aput-object v23, v1, v3

    const/16 v3, 0x3a

    const-string v23, "ucwords()"

    aput-object v23, v1, v3

    const/16 v3, 0x3b

    const-string v23, "ucfirst()"

    aput-object v23, v1, v3

    const/16 v3, 0x3c

    const-string v23, "trim()"

    aput-object v23, v1, v3

    const/16 v3, 0x3d

    const-string v23, "substr_replace()"

    aput-object v23, v1, v3

    const/16 v3, 0x3e

    const-string v23, "substr_count()"

    aput-object v23, v1, v3

    const/16 v3, 0x3f

    const-string v23, "substr_compare()"

    aput-object v23, v1, v3

    const/16 v3, 0x40

    const-string v23, "substr()"

    aput-object v23, v1, v3

    const/16 v3, 0x41

    const-string v23, "strtr()"

    aput-object v23, v1, v3

    const/16 v3, 0x42

    const-string v23, "strtoupper()"

    aput-object v23, v1, v3

    const/16 v3, 0x43

    const-string v23, "strtolower()"

    aput-object v23, v1, v3

    const/16 v3, 0x44

    const-string v23, "strtok()"

    aput-object v23, v1, v3

    const/16 v3, 0x45

    const-string v23, "strstr()"

    aput-object v23, v1, v3

    const/16 v3, 0x46

    const-string v23, "strspn()"

    aput-object v23, v1, v3

    const/16 v3, 0x47

    const-string v23, "strrpos()"

    aput-object v23, v1, v3

    const/16 v3, 0x48

    const-string v23, "strripos()"

    aput-object v23, v1, v3

    const/16 v3, 0x49

    const-string v23, "strrev()"

    aput-object v23, v1, v3

    const/16 v3, 0x4a

    const-string v23, "strrchr()"

    aput-object v23, v1, v3

    const/16 v3, 0x4b

    const-string v23, "strpos()"

    aput-object v23, v1, v3

    const/16 v3, 0x4c

    const-string v23, "strpbrk()"

    aput-object v23, v1, v3

    const/16 v3, 0x4d

    const-string v23, "strncmp()"

    aput-object v23, v1, v3

    const/16 v3, 0x4e

    const-string v23, "strncasecmp()"

    aput-object v23, v1, v3

    const/16 v3, 0x4f

    const-string v23, "strnatcmp()"

    aput-object v23, v1, v3

    const/16 v3, 0x50

    const-string v23, "strnatcasecmp()"

    aput-object v23, v1, v3

    const/16 v3, 0x51

    const-string v23, "strlen()"

    aput-object v23, v1, v3

    const/16 v3, 0x52

    const-string v23, "stristr()"

    aput-object v23, v1, v3

    const/16 v3, 0x53

    const-string v23, "stripos()"

    aput-object v23, v1, v3

    const/16 v3, 0x54

    const-string v23, "stripslashes()"

    aput-object v23, v1, v3

    const/16 v3, 0x55

    const-string v23, "stripcslashes()"

    aput-object v23, v1, v3

    const/16 v3, 0x56

    const-string v23, "strip_tags()"

    aput-object v23, v1, v3

    const/16 v3, 0x57

    const-string v23, "strcspn()"

    aput-object v23, v1, v3

    const/16 v3, 0x58

    const-string v23, "strcoll()"

    aput-object v23, v1, v3

    const/16 v3, 0x59

    const-string v23, "strcmp()"

    aput-object v23, v1, v3

    const/16 v3, 0x5a

    const-string v23, "strchr()"

    aput-object v23, v1, v3

    const/16 v3, 0x5b

    const-string v23, "strcasecmp()"

    aput-object v23, v1, v3

    const/16 v3, 0x5c

    const-string v23, "str_word_count()"

    aput-object v23, v1, v3

    const/16 v3, 0x5d

    const-string v23, "str_split()"

    aput-object v23, v1, v3

    const/16 v3, 0x5e

    const-string v23, "str_shuffle()"

    aput-object v23, v1, v3

    const/16 v3, 0x5f

    const-string v23, "str_rot13()"

    aput-object v23, v1, v3

    const/16 v3, 0x60

    const-string v23, "str_replace()"

    aput-object v23, v1, v3

    const/16 v3, 0x61

    const-string v23, "str_repeat()"

    aput-object v23, v1, v3

    const/16 v3, 0x62

    const-string v23, "str_pad()"

    aput-object v23, v1, v3

    const/16 v3, 0x63

    const-string v23, "str_ireplace()"

    aput-object v23, v1, v3

    const/16 v3, 0x64

    const-string v23, "sscanf()"

    aput-object v23, v1, v3

    const/16 v3, 0x65

    const-string v23, "sprintf()"

    aput-object v23, v1, v3

    const/16 v3, 0x66

    const-string v23, "soundex()"

    aput-object v23, v1, v3

    const/16 v3, 0x67

    const-string v23, "similar_text()"

    aput-object v23, v1, v3

    const/16 v3, 0x68

    const-string v23, "sha1_file()"

    aput-object v23, v1, v3

    const/16 v3, 0x69

    const-string v23, "sha1()"

    aput-object v23, v1, v3

    const/16 v3, 0x6a

    const-string v23, "setlocale()"

    aput-object v23, v1, v3

    const/16 v3, 0x6b

    const-string v23, "rtrim()"

    aput-object v23, v1, v3

    const/16 v3, 0x6c

    const-string v23, "rtrim()"

    aput-object v23, v1, v3

    const/16 v3, 0x6d

    const-string v23, "PHP"

    aput-object v23, v1, v3

    const/16 v3, 0x6e

    const-string v24, "quotemeta()"

    aput-object v24, v1, v3

    const/16 v3, 0x6f

    const-string v24, "quoted_printable_decode()"

    aput-object v24, v1, v3

    const/16 v3, 0x70

    const-string v24, "printf()"

    aput-object v24, v1, v3

    const/16 v3, 0x71

    const-string v24, "print()"

    aput-object v24, v1, v3

    const/16 v3, 0x72

    const-string v24, "parse_str()"

    aput-object v24, v1, v3

    const/16 v3, 0x73

    const-string v24, "ord()"

    aput-object v24, v1, v3

    const/16 v3, 0x74

    const-string v24, "number_format()"

    aput-object v24, v1, v3

    const/16 v3, 0x75

    const-string v24, "nl2br()"

    aput-object v24, v1, v3

    const/16 v3, 0x76

    const-string v24, "nl_langinfo()"

    aput-object v24, v1, v3

    const/16 v3, 0x77

    const-string v24, "money_format()"

    aput-object v24, v1, v3

    const/16 v3, 0x78

    const-string v24, "metaphone()"

    aput-object v24, v1, v3

    const/16 v3, 0x79

    const-string v24, "md5_file()"

    aput-object v24, v1, v3

    const/16 v3, 0x7a

    const-string v24, "md5()"

    aput-object v24, v1, v3

    const/16 v3, 0x7b

    const-string v24, "ltrim()"

    aput-object v24, v1, v3

    const/16 v3, 0x7c

    const-string v24, "localeconv()"

    aput-object v24, v1, v3

    const/16 v3, 0x7d

    const-string v24, "levenshtein()"

    aput-object v24, v1, v3

    const/16 v3, 0x7e

    const-string v24, ""

    aput-object v24, v1, v3

    const/16 v3, 0x7f

    const-string v24, "implode()"

    aput-object v24, v1, v3

    const/16 v3, 0x80

    const-string v24, "htmlspecialchars()"

    aput-object v24, v1, v3

    const/16 v3, 0x81

    const-string v24, "html_entity_decode()"

    aput-object v24, v1, v3

    const/16 v3, 0x82

    const-string v24, "chars_decode()"

    aput-object v24, v1, v3

    const/16 v3, 0x83

    aput-object v23, v1, v3

    const/16 v3, 0x84

    const-string v24, "htmlentities()"

    aput-object v24, v1, v3

    const/16 v3, 0x85

    const-string v24, "html_entity_decode()"

    aput-object v24, v1, v3

    const/16 v3, 0x86

    const-string v24, "hebrevc()"

    aput-object v24, v1, v3

    const/16 v3, 0x87

    const-string v24, "hebrev()"

    aput-object v24, v1, v3

    const/16 v3, 0x88

    const-string v24, "get_html_translation_table()"

    aput-object v24, v1, v3

    const/16 v3, 0x89

    const-string v24, "fprintf()"

    aput-object v24, v1, v3

    const/16 v3, 0x8a

    const-string v24, "explode()"

    aput-object v24, v1, v3

    const/16 v3, 0x8b

    const-string v24, "echo()"

    aput-object v24, v1, v3

    const/16 v3, 0x8c

    const-string v24, "crypt()"

    aput-object v24, v1, v3

    const/16 v3, 0x8d

    const-string v24, "crc32()"

    aput-object v24, v1, v3

    const/16 v3, 0x8e

    const-string v24, "count_chars()"

    aput-object v24, v1, v3

    const/16 v3, 0x8f

    const-string v24, "convert_uuencode()"

    aput-object v24, v1, v3

    const/16 v3, 0x90

    const-string v24, "convert_uudecode()"

    aput-object v24, v1, v3

    const/16 v3, 0x91

    const-string v24, "convert_cyr_string()"

    aput-object v24, v1, v3

    const/16 v3, 0x92

    const-string v24, "chunk_split()"

    aput-object v24, v1, v3

    const/16 v3, 0x93

    const-string v24, "chr()"

    aput-object v24, v1, v3

    const/16 v3, 0x94

    const-string v24, "chop()"

    aput-object v24, v1, v3

    const/16 v3, 0x95

    const-string v24, "bin2hex()"

    aput-object v24, v1, v3

    const/16 v3, 0x96

    const-string v24, "addslashes()"

    aput-object v24, v1, v3

    const/16 v3, 0x97

    const-string v24, "addcslashes()"

    aput-object v24, v1, v3

    const/16 v3, 0x98

    const-string v24, "xpath()"

    aput-object v24, v1, v3

    const/16 v3, 0x99

    const-string v24, "simplexml_load_string()"

    aput-object v24, v1, v3

    const/16 v3, 0x9a

    const-string v24, "simplexml_load_file()"

    aput-object v24, v1, v3

    const/16 v3, 0x9b

    const-string v24, "simplexml_import_dom()"

    aput-object v24, v1, v3

    const/16 v3, 0x9c

    const-string v24, "registerXPathNamespace()"

    aput-object v24, v1, v3

    const/16 v3, 0x9d

    const-string v24, "getNamespace()"

    aput-object v24, v1, v3

    const/16 v3, 0x9e

    const-string v24, "getName()"

    aput-object v24, v1, v3

    const/16 v3, 0x9f

    const-string v24, "getDocNamespaces()"

    aput-object v24, v1, v3

    const/16 v3, 0xa0

    const-string v24, "children()"

    aput-object v24, v1, v3

    const/16 v3, 0xa1

    const-string v24, "attributes()"

    aput-object v24, v1, v3

    const/16 v3, 0xa2

    const-string v24, "asXML()"

    aput-object v24, v1, v3

    const/16 v3, 0xa3

    const-string v24, "addChild()"

    aput-object v24, v1, v3

    const/16 v3, 0xa4

    const-string v24, "addAttribute()"

    aput-object v24, v1, v3

    const/16 v3, 0xa5

    const-string v24, "__construct()"

    aput-object v24, v1, v3

    const/16 v3, 0xa6

    const-string v24, "mysql_unbuffered_query()"

    aput-object v24, v1, v3

    const/16 v3, 0xa7

    const-string v24, "mysql_thread_id()"

    aput-object v24, v1, v3

    const/16 v3, 0xa8

    const-string v24, "mysql_stat()"

    aput-object v24, v1, v3

    const/16 v3, 0xa9

    const-string v24, "mysql_select_db()"

    aput-object v24, v1, v3

    const/16 v3, 0xaa

    const-string v24, "mysql_result()"

    aput-object v24, v1, v3

    const/16 v3, 0xab

    const-string v24, "mysql_real_escape_string()"

    aput-object v24, v1, v3

    const/16 v3, 0xac

    const-string v24, "mysql_query()"

    aput-object v24, v1, v3

    const/16 v3, 0xad

    const-string v24, "mysql_ping()"

    aput-object v24, v1, v3

    const/16 v3, 0xae

    const-string v24, "mysql_pconnect()"

    aput-object v24, v1, v3

    const/16 v3, 0xaf

    const-string v24, "mysql_num_rows()"

    aput-object v24, v1, v3

    const/16 v3, 0xb0

    const-string v24, "mysql_num_fields()"

    aput-object v24, v1, v3

    const/16 v3, 0xb1

    const-string v24, "mysql_list_processes()"

    aput-object v24, v1, v3

    const/16 v3, 0xb2

    const-string v24, "mysql_list_dbs()"

    aput-object v24, v1, v3

    const/16 v3, 0xb3

    const-string v24, "mysql_insert_id()"

    aput-object v24, v1, v3

    const/16 v3, 0xb4

    const-string v24, "mysql_info()"

    aput-object v24, v1, v3

    const/16 v3, 0xb5

    const-string v24, "mysql_get_server_info()"

    aput-object v24, v1, v3

    const/16 v3, 0xb6

    const-string v24, "mysql_get_proto_info()"

    aput-object v24, v1, v3

    const/16 v3, 0xb7

    const-string v24, "mysql_get_host_info()"

    aput-object v24, v1, v3

    const/16 v3, 0xb8

    const-string v24, "mysql_get_client_info()"

    aput-object v24, v1, v3

    const/16 v3, 0xb9

    const-string v24, "mysql_free_result()"

    aput-object v24, v1, v3

    const/16 v3, 0xba

    const-string v24, "mysql_field_type()"

    aput-object v24, v1, v3

    const/16 v3, 0xbb

    const-string v24, "mysql_field_table()"

    aput-object v24, v1, v3

    const/16 v3, 0xbc

    const-string v24, "mysql_field_seek()"

    aput-object v24, v1, v3

    const/16 v3, 0xbd

    const-string v24, "mysql_field_name()"

    aput-object v24, v1, v3

    const/16 v3, 0xbe

    const-string v24, "mysql_field_len()"

    aput-object v24, v1, v3

    const/16 v3, 0xbf

    const-string v24, "mysql_field_flags()"

    aput-object v24, v1, v3

    const/16 v3, 0xc0

    const-string v24, "mysql_fetch_row()"

    aput-object v24, v1, v3

    const/16 v3, 0xc1

    const-string v24, "mysql_fetch_object()"

    aput-object v24, v1, v3

    const/16 v3, 0xc2

    const-string v24, "mysql_fetch_lengths()"

    aput-object v24, v1, v3

    const/16 v3, 0xc3

    const-string v24, "mysql_fetch_field()"

    aput-object v24, v1, v3

    const/16 v3, 0xc4

    const-string v24, "mysql_fetch_assoc()"

    aput-object v24, v1, v3

    const/16 v3, 0xc5

    const-string v24, "mysql_fetch_array()"

    aput-object v24, v1, v3

    const/16 v3, 0xc6

    const-string v24, "mysql_errno()"

    aput-object v24, v1, v3

    const/16 v3, 0xc7

    const-string v24, "mysql_db_name()"

    aput-object v24, v1, v3

    const/16 v3, 0xc8

    const-string v24, "mysql_data_seek()"

    aput-object v24, v1, v3

    const/16 v3, 0xc9

    const-string v24, "mysql_connect()"

    aput-object v24, v1, v3

    const/16 v3, 0xca

    const-string v24, "mysql_close()"

    aput-object v24, v1, v3

    const/16 v3, 0xcb

    const-string v24, "mysql_client_encoding()"

    aput-object v24, v1, v3

    const/16 v3, 0xcc

    const-string v24, "mysql_affected_rows()"

    aput-object v24, v1, v3

    const/16 v3, 0xcd

    const-string v24, "tanh()"

    aput-object v24, v1, v3

    const/16 v3, 0xce

    const-string v24, "tan()"

    aput-object v24, v1, v3

    const/16 v3, 0xcf

    const-string v24, "srand()"

    aput-object v24, v1, v3

    const/16 v3, 0xd0

    const-string v24, "sqrt()"

    aput-object v24, v1, v3

    const/16 v3, 0xd1

    const-string v24, "sinh()"

    aput-object v24, v1, v3

    const/16 v3, 0xd2

    const-string v24, "sin()"

    aput-object v24, v1, v3

    const/16 v3, 0xd3

    const-string v24, "round()"

    aput-object v24, v1, v3

    const/16 v3, 0xd4

    const-string v24, "rand()"

    aput-object v24, v1, v3

    const/16 v3, 0xd5

    const-string v24, "rad2deg()"

    aput-object v24, v1, v3

    const/16 v3, 0xd6

    const-string v24, "pow()"

    aput-object v24, v1, v3

    const/16 v3, 0xd7

    const-string v24, "pi()"

    aput-object v24, v1, v3

    const/16 v3, 0xd8

    const-string v24, "octdec()"

    aput-object v24, v1, v3

    const/16 v3, 0xd9

    const-string v24, "mt_srand()"

    aput-object v24, v1, v3

    const/16 v3, 0xda

    const-string v24, "mt_rand()"

    aput-object v24, v1, v3

    const/16 v3, 0xdb

    const-string v24, "mt_getrandmax()"

    aput-object v24, v1, v3

    const/16 v3, 0xdc

    const-string v24, "min()"

    aput-object v24, v1, v3

    const/16 v3, 0xdd

    const-string v24, "log1p()"

    aput-object v24, v1, v3

    const/16 v3, 0xde

    const-string v24, "log10()"

    aput-object v24, v1, v3

    const/16 v3, 0xdf

    const-string v24, "lcg_value()"

    aput-object v24, v1, v3

    const/16 v3, 0xe0

    const-string v24, "is_nan()"

    aput-object v24, v1, v3

    const/16 v3, 0xe1

    const-string v24, "is_finite()"

    aput-object v24, v1, v3

    const/16 v3, 0xe2

    const-string v24, "hypot()"

    aput-object v24, v1, v3

    const/16 v3, 0xe3

    const-string v24, "hexdec()"

    aput-object v24, v1, v3

    const/16 v3, 0xe4

    const-string v24, "fmod()"

    aput-object v24, v1, v3

    const/16 v3, 0xe5

    const-string v24, "fmod()"

    aput-object v24, v1, v3

    const/16 v3, 0xe6

    const-string v24, "floor()"

    aput-object v24, v1, v3

    const/16 v3, 0xe7

    const-string v24, "expm1()"

    aput-object v24, v1, v3

    const/16 v3, 0xe8

    const-string v24, "exp()"

    aput-object v24, v1, v3

    const/16 v3, 0xe9

    const-string v24, "deg2rad()"

    aput-object v24, v1, v3

    const/16 v3, 0xea

    const-string v24, "decoct()"

    aput-object v24, v1, v3

    const/16 v3, 0xeb

    const-string v24, "dechex()"

    aput-object v24, v1, v3

    const/16 v3, 0xec

    const-string v24, "decbin()"

    aput-object v24, v1, v3

    const/16 v3, 0xed

    const-string v24, "cosh()"

    aput-object v24, v1, v3

    const/16 v3, 0xee

    const-string v24, "cos()"

    aput-object v24, v1, v3

    const/16 v3, 0xef

    const-string v24, "ceil()"

    aput-object v24, v1, v3

    const/16 v3, 0xf0

    const-string v24, "bindec()"

    aput-object v24, v1, v3

    const/16 v3, 0xf1

    const-string v24, "base_convert()"

    aput-object v24, v1, v3

    const/16 v3, 0xf2

    const-string v24, "atanh()"

    aput-object v24, v1, v3

    const/16 v3, 0xf3

    const-string v24, "atan()"

    aput-object v24, v1, v3

    const/16 v3, 0xf4

    aput-object v23, v1, v3

    const/16 v3, 0xf5

    const-string v24, "asinh()"

    aput-object v24, v1, v3

    const/16 v3, 0xf6

    const-string v24, "asin()"

    aput-object v24, v1, v3

    const/16 v3, 0xf7

    const-string v24, "acosh()"

    aput-object v24, v1, v3

    const/16 v3, 0xf8

    const-string v24, "acos()"

    aput-object v24, v1, v3

    const/16 v3, 0xf9

    const-string v24, "abs()"

    aput-object v24, v1, v3

    const/16 v3, 0xfa

    const-string v24, "mail()"

    aput-object v24, v1, v3

    const/16 v3, 0xfb

    const-string v24, "libxml_use_internal_errors()"

    aput-object v24, v1, v3

    const/16 v3, 0xfc

    const-string v24, "libxml_get_last_error()"

    aput-object v24, v1, v3

    const/16 v3, 0xfd

    const-string v24, "libxml_get_errors()"

    aput-object v24, v1, v3

    const/16 v3, 0xfe

    const-string v24, "libxml_clear_errors()"

    aput-object v24, v1, v3

    const/16 v3, 0xff

    const-string v24, "setrawcookie()"

    aput-object v24, v1, v3

    const/16 v3, 0x100

    const-string v24, "setcookie()"

    aput-object v24, v1, v3

    const/16 v3, 0x101

    const-string v24, "headers_sent()"

    aput-object v24, v1, v3

    const/16 v3, 0x102

    const-string v24, "headers_list()"

    aput-object v24, v1, v3

    const/16 v3, 0x103

    const-string v24, "header()"

    aput-object v24, v1, v3

    const/16 v3, 0x104

    const-string v24, "ftp_systype()"

    aput-object v24, v1, v3

    const/16 v3, 0x105

    const-string v24, "ftp_ssl_connect()"

    aput-object v24, v1, v3

    const/16 v3, 0x106

    const-string v24, "ftp_size()"

    aput-object v24, v1, v3

    const/16 v3, 0x107

    const-string v24, "ftp_site()"

    aput-object v24, v1, v3

    const/16 v3, 0x108

    const-string v24, "ftp_set_option()"

    aput-object v24, v1, v3

    const/16 v3, 0x109

    const-string v24, "ftp_rmdir()"

    aput-object v24, v1, v3

    const/16 v3, 0x10a

    const-string v24, "ftp_rename()"

    aput-object v24, v1, v3

    const/16 v3, 0x10b

    const-string v24, "ftp_rawlist()"

    aput-object v24, v1, v3

    const/16 v3, 0x10c

    const-string v24, "ftp_raw()"

    aput-object v24, v1, v3

    const/16 v3, 0x10d

    const-string v24, "ftp_quit()"

    aput-object v24, v1, v3

    const/16 v3, 0x10e

    const-string v24, "ftp_pwd()"

    aput-object v24, v1, v3

    const/16 v3, 0x10f

    const-string v24, "ftp_put()"

    aput-object v24, v1, v3

    const/16 v3, 0x110

    const-string v24, "ftp_pasv()"

    aput-object v24, v1, v3

    const/16 v3, 0x111

    const-string v24, "ftp_nlist()"

    aput-object v24, v1, v3

    const/16 v3, 0x112

    const-string v24, "ftp_nb_put()"

    aput-object v24, v1, v3

    const/16 v3, 0x113

    const-string v24, "ftp_nb_get()"

    aput-object v24, v1, v3

    const/16 v3, 0x114

    const-string v24, "ftp_nb_fput()"

    aput-object v24, v1, v3

    const/16 v3, 0x115

    const-string v24, "ftp_nb_fget()"

    aput-object v24, v1, v3

    const/16 v3, 0x116

    const-string v24, "ftp_nb_continue()"

    aput-object v24, v1, v3

    const/16 v3, 0x117

    const-string v24, "ftp_mkdir()"

    aput-object v24, v1, v3

    const/16 v3, 0x118

    const-string v24, "ftp_mdtm()"

    aput-object v24, v1, v3

    const/16 v3, 0x119

    const-string v24, "ftp_login()"

    aput-object v24, v1, v3

    const/16 v3, 0x11a

    const-string v24, "ftp_get()"

    aput-object v24, v1, v3

    const/16 v3, 0x11b

    const-string v24, "ftp_get_option()"

    aput-object v24, v1, v3

    const/16 v3, 0x11c

    const-string v24, "ftp_fput()"

    aput-object v24, v1, v3

    const/16 v3, 0x11d

    const-string v24, "ftp_fget()"

    aput-object v24, v1, v3

    const/16 v3, 0x11e

    const-string v24, "ftp_exec()"

    aput-object v24, v1, v3

    const/16 v3, 0x11f

    const-string v24, "ftp_connect()"

    aput-object v24, v1, v3

    const/16 v3, 0x120

    const-string v24, "ftp_close()"

    aput-object v24, v1, v3

    const/16 v3, 0x121

    const-string v24, "ftp_chmod()"

    aput-object v24, v1, v3

    const/16 v3, 0x122

    const-string v24, "ftp_chdir()"

    aput-object v24, v1, v3

    const/16 v3, 0x123

    const-string v24, "ftp_cdup()"

    aput-object v24, v1, v3

    const/16 v3, 0x124

    const-string v24, "ftp_alloc()"

    aput-object v24, v1, v3

    const/16 v3, 0x125

    const-string v24, "filter_var()"

    aput-object v24, v1, v3

    const/16 v3, 0x126

    const-string v24, "filter_var_array()"

    aput-object v24, v1, v3

    const/16 v3, 0x127

    const-string v24, "filter_list()"

    aput-object v24, v1, v3

    const/16 v3, 0x128

    const-string v24, "filter_input_array()"

    aput-object v24, v1, v3

    const/16 v3, 0x129

    const-string v24, "filter_input()"

    aput-object v24, v1, v3

    const/16 v3, 0x12a

    const-string v24, "filter_id()"

    aput-object v24, v1, v3

    const/16 v3, 0x12b

    const-string v24, "filter_has_var()"

    aput-object v24, v1, v3

    const/16 v3, 0x12c

    const-string v24, "unlink()"

    aput-object v24, v1, v3

    const/16 v3, 0x12d

    const-string v24, "umask()"

    aput-object v24, v1, v3

    const/16 v3, 0x12e

    const-string v24, "touch()"

    aput-object v24, v1, v3

    const/16 v3, 0x12f

    const-string v24, "tmpfile()"

    aput-object v24, v1, v3

    const/16 v3, 0x130

    const-string v24, "tempnam()"

    aput-object v24, v1, v3

    const/16 v3, 0x131

    const-string v24, "symlink()"

    aput-object v24, v1, v3

    const/16 v3, 0x132

    const-string v24, "stat()"

    aput-object v24, v1, v3

    const/16 v3, 0x133

    const-string v24, "set_file_buffer()"

    aput-object v24, v1, v3

    const/16 v3, 0x134

    const-string v24, "rmdir()"

    aput-object v24, v1, v3

    const/16 v3, 0x135

    const-string v24, "rewind()"

    aput-object v24, v1, v3

    const/16 v3, 0x136

    const-string v24, "rename()"

    aput-object v24, v1, v3

    const/16 v3, 0x137

    const-string v24, "realpath()"

    aput-object v24, v1, v3

    const/16 v3, 0x138

    const-string v24, "readlink()"

    aput-object v24, v1, v3

    const/16 v3, 0x139

    const-string v24, "readfile()"

    aput-object v24, v1, v3

    const/16 v3, 0x13a

    const-string v24, "popen()"

    aput-object v24, v1, v3

    const/16 v3, 0x13b

    const-string v24, "pclose()"

    aput-object v24, v1, v3

    const/16 v3, 0x13c

    const-string v24, "pathinfo()"

    aput-object v24, v1, v3

    const/16 v3, 0x13d

    const-string v24, "parse_ini_file()"

    aput-object v24, v1, v3

    const/16 v3, 0x13e

    const-string v24, "move_uploaded_file()"

    aput-object v24, v1, v3

    const/16 v3, 0x13f

    const-string v24, "mkdir()"

    aput-object v24, v1, v3

    const/16 v3, 0x140

    const-string v24, "lstat()"

    aput-object v24, v1, v3

    const/16 v3, 0x141

    const-string v24, "linkinfo()"

    aput-object v24, v1, v3

    const/16 v3, 0x142

    const-string v24, "link()"

    aput-object v24, v1, v3

    const/16 v3, 0x143

    const-string v24, "is_writeable()"

    aput-object v24, v1, v3

    const/16 v3, 0x144

    const-string v24, "is_writable()"

    aput-object v24, v1, v3

    const/16 v3, 0x145

    const-string v24, "is_uploaded_file()"

    aput-object v24, v1, v3

    const/16 v3, 0x146

    const-string v24, "is_readable()"

    aput-object v24, v1, v3

    const/16 v3, 0x147

    const-string v24, "is_link()"

    aput-object v24, v1, v3

    const/16 v3, 0x148

    const-string v24, "is_file()"

    aput-object v24, v1, v3

    const/16 v3, 0x149

    const-string v24, "is_executable()"

    aput-object v24, v1, v3

    const/16 v3, 0x14a

    const-string v24, "is_dir()"

    aput-object v24, v1, v3

    const/16 v3, 0x14b

    const-string v24, "glob()"

    aput-object v24, v1, v3

    const/16 v3, 0x14c

    const-string v24, "fwrite()"

    aput-object v24, v1, v3

    const/16 v3, 0x14d

    const-string v24, "ftruncate()"

    aput-object v24, v1, v3

    const/16 v3, 0x14e

    const-string v24, "ftell()"

    aput-object v24, v1, v3

    const/16 v3, 0x14f

    const-string v24, "fstat()"

    aput-object v24, v1, v3

    const/16 v3, 0x150

    const-string v24, "fseek()"

    aput-object v24, v1, v3

    const/16 v3, 0x151

    const-string v24, "fscanf()"

    aput-object v24, v1, v3

    const/16 v3, 0x152

    const-string v24, "fread()"

    aput-object v24, v1, v3

    const/16 v3, 0x153

    const-string v24, "fputs()"

    aput-object v24, v1, v3

    const/16 v3, 0x154

    const-string v24, "fputcsv()"

    aput-object v24, v1, v3

    const/16 v3, 0x155

    const-string v24, "fpassthru()"

    aput-object v24, v1, v3

    const/16 v3, 0x156

    const-string v24, "fopen()"

    aput-object v24, v1, v3

    const/16 v3, 0x157

    const-string v24, "fnmatch()"

    aput-object v24, v1, v3

    const/16 v3, 0x158

    const-string v24, "flock()"

    aput-object v24, v1, v3

    const/16 v3, 0x159

    const-string v24, "filetype()"

    aput-object v24, v1, v3

    const/16 v3, 0x15a

    const-string v24, "filesize()"

    aput-object v24, v1, v3

    const/16 v3, 0x15b

    const-string v24, "fileperms()"

    aput-object v24, v1, v3

    const/16 v3, 0x15c

    const-string v24, "fileowner()"

    aput-object v24, v1, v3

    const/16 v3, 0x15d

    const-string v24, "filemtime()"

    aput-object v24, v1, v3

    const/16 v3, 0x15e

    const-string v24, "fileinode()"

    aput-object v24, v1, v3

    const/16 v3, 0x15f

    const-string v24, "filegroup()"

    aput-object v24, v1, v3

    const/16 v3, 0x160

    const-string v24, "filectime()"

    aput-object v24, v1, v3

    const/16 v3, 0x161

    const-string v24, "fileatime()"

    aput-object v24, v1, v3

    const/16 v3, 0x162

    const-string v24, "file_put_contents()"

    aput-object v24, v1, v3

    const/16 v3, 0x163

    const-string v24, "file_get_contents()"

    aput-object v24, v1, v3

    const/16 v3, 0x164

    const-string v24, "file_exists()"

    aput-object v24, v1, v3

    const/16 v3, 0x165

    const-string v24, "file()"

    aput-object v24, v1, v3

    const/16 v3, 0x166

    const-string v24, "fgetss()"

    aput-object v24, v1, v3

    const/16 v3, 0x167

    const-string v24, "fgets()"

    aput-object v24, v1, v3

    const/16 v3, 0x168

    const-string v24, "fgetcsv()"

    aput-object v24, v1, v3

    const/16 v3, 0x169

    const-string v24, "fgetc()"

    aput-object v24, v1, v3

    const/16 v3, 0x16a

    const-string v24, "fflush()"

    aput-object v24, v1, v3

    const/16 v3, 0x16b

    const-string v24, "feof()"

    aput-object v24, v1, v3

    const/16 v3, 0x16c

    const-string v24, "fclose()"

    aput-object v24, v1, v3

    const/16 v3, 0x16d

    const-string v24, "diskfreespace()"

    aput-object v24, v1, v3

    const/16 v3, 0x16e

    const-string v24, "disk_total_space()"

    aput-object v24, v1, v3

    const/16 v3, 0x16f

    const-string v24, "disk_free_space()"

    aput-object v24, v1, v3

    const/16 v3, 0x170

    const-string v24, "dirname()"

    aput-object v24, v1, v3

    const/16 v3, 0x171

    const-string v24, "clearstatcache()"

    aput-object v24, v1, v3

    const/16 v3, 0x172

    const-string v24, "clearstatcache()"

    aput-object v24, v1, v3

    const/16 v3, 0x173

    const-string v24, "chown()"

    aput-object v24, v1, v3

    const/16 v3, 0x174

    const-string v24, "chmod()"

    aput-object v24, v1, v3

    const/16 v3, 0x175

    const-string v24, "chgrp()"

    aput-object v24, v1, v3

    const/16 v3, 0x176

    const-string v24, "basename()"

    aput-object v24, v1, v3

    const/16 v3, 0x177

    const-string v24, "set_exception_handler()"

    aput-object v24, v1, v3

    const/16 v3, 0x178

    const-string v24, ""

    aput-object v24, v1, v3

    const/16 v3, 0x179

    aput-object v23, v1, v3

    const/16 v3, 0x17a

    const-string v24, "set_exception_handler()"

    aput-object v24, v1, v3

    const/16 v3, 0x17b

    const-string v24, "set_error_handler()"

    aput-object v24, v1, v3

    const/16 v3, 0x17c

    const-string v24, "restore_exception_handler()"

    aput-object v24, v1, v3

    const/16 v3, 0x17d

    const-string v24, "set_exception_handler()"

    aput-object v24, v1, v3

    const/16 v3, 0x17e

    const-string v24, "restore_error_handler()"

    aput-object v24, v1, v3

    const/16 v3, 0x17f

    const-string v24, "set_error_handler()"

    aput-object v24, v1, v3

    const/16 v3, 0x180

    const-string v24, "error_reporting()"

    aput-object v24, v1, v3

    const/16 v3, 0x181

    const-string v24, "error_log()"

    aput-object v24, v1, v3

    const/16 v3, 0x182

    const-string v24, "error_get_last()"

    aput-object v24, v1, v3

    const/16 v3, 0x183

    const-string v24, "debug_print_backtrace()"

    aput-object v24, v1, v3

    const/16 v3, 0x184

    const-string v24, "debug_backtrace()"

    aput-object v24, v1, v3

    const/16 v3, 0x185

    aput-object v23, v1, v3

    const/16 v3, 0x186

    const-string v24, "scandir()"

    aput-object v24, v1, v3

    const/16 v3, 0x187

    const-string v24, "rewinddir()"

    aput-object v24, v1, v3

    const/16 v3, 0x188

    const-string v24, "opendir()"

    aput-object v24, v1, v3

    const/16 v3, 0x189

    const-string v24, "readdir()"

    aput-object v24, v1, v3

    const/16 v3, 0x18a

    const-string v24, "opendir()"

    aput-object v24, v1, v3

    const/16 v3, 0x18b

    const-string v24, "getcwd()"

    aput-object v24, v1, v3

    const/16 v3, 0x18c

    const-string v24, "closedir()"

    aput-object v24, v1, v3

    const/16 v3, 0x18d

    const-string v24, "dir()"

    aput-object v24, v1, v3

    const/16 v3, 0x18e

    const-string v24, "chroot()"

    aput-object v24, v1, v3

    const/16 v3, 0x18f

    const-string v24, "chdir()"

    aput-object v24, v1, v3

    const/16 v3, 0x190

    const-string v24, "time()"

    aput-object v24, v1, v3

    const/16 v3, 0x191

    const-string v24, "strtotime()"

    aput-object v24, v1, v3

    const/16 v3, 0x192

    const-string v24, "strptime()"

    aput-object v24, v1, v3

    const/16 v3, 0x193

    const-string v24, "strftime()"

    aput-object v24, v1, v3

    const/16 v3, 0x194

    const-string v24, "mktime()"

    aput-object v24, v1, v3

    const/16 v3, 0x195

    const-string v24, "microtime()"

    aput-object v24, v1, v3

    const/16 v3, 0x196

    const-string v24, "localtime()"

    aput-object v24, v1, v3

    const/16 v3, 0x197

    const-string v24, "idate()"

    aput-object v24, v1, v3

    const/16 v3, 0x198

    const-string v24, "gmstrftime()"

    aput-object v24, v1, v3

    const/16 v3, 0x199

    const-string v24, "gmmktime()"

    aput-object v24, v1, v3

    const/16 v3, 0x19a

    const-string v24, "gmdate()"

    aput-object v24, v1, v3

    const/16 v3, 0x19b

    const-string v24, "gettimeofday()"

    aput-object v24, v1, v3

    const/16 v3, 0x19c

    const-string v24, "getdate()"

    aput-object v24, v1, v3

    const/16 v3, 0x19d

    const-string v24, "date()"

    aput-object v24, v1, v3

    const/16 v3, 0x19e

    const-string v24, "date_sunset()"

    aput-object v24, v1, v3

    const/16 v3, 0x19f

    const-string v24, "date_sunrise()"

    aput-object v24, v1, v3

    const/16 v3, 0x1a0

    const-string v24, "date_default_timezone_set()"

    aput-object v24, v1, v3

    const/16 v3, 0x1a1

    const-string v24, "date_default_timezone_get()"

    aput-object v24, v1, v3

    const/16 v3, 0x1a2

    const-string v24, "checkdate()"

    aput-object v24, v1, v3

    const/16 v3, 0x1a3

    const-string v24, "UnixToJD()"

    aput-object v24, v1, v3

    const/16 v3, 0x1a4

    const-string v24, "JulianToJD()"

    aput-object v24, v1, v3

    const/16 v3, 0x1a5

    const-string v24, "JewishToJD()"

    aput-object v24, v1, v3

    const/16 v3, 0x1a6

    const-string v24, "JDToUnix()"

    aput-object v24, v1, v3

    const/16 v3, 0x1a7

    aput-object v23, v1, v3

    const/16 v3, 0x1a8

    const-string v24, "JDToGregorian()"

    aput-object v24, v1, v3

    const/16 v3, 0x1a9

    const-string v24, "JDToFrench()"

    aput-object v24, v1, v3

    const/16 v3, 0x1aa

    const-string v24, "JDMonthName()"

    aput-object v24, v1, v3

    const/16 v3, 0x1ab

    const-string v24, "JDDayOfWeek()"

    aput-object v24, v1, v3

    const/16 v3, 0x1ac

    const-string v24, "GregorianToJD()"

    aput-object v24, v1, v3

    const/16 v3, 0x1ad

    const-string v24, "FrenchToJD()"

    aput-object v24, v1, v3

    const/16 v3, 0x1ae

    const-string v24, "easter_days()"

    aput-object v24, v1, v3

    const/16 v3, 0x1af

    const-string v24, "easter_date()"

    aput-object v24, v1, v3

    const/16 v3, 0x1b0

    const-string v24, "cal_to_jd()"

    aput-object v24, v1, v3

    const/16 v3, 0x1b1

    const-string v24, "cal_info()"

    aput-object v24, v1, v3

    const/16 v3, 0x1b2

    const-string v24, "cal_from_jd()"

    aput-object v24, v1, v3

    const/16 v3, 0x1b3

    const-string v24, "cal_days_in_month()"

    aput-object v24, v1, v3

    const/16 v3, 0x1b4

    const-string v24, "uksort()"

    aput-object v24, v1, v3

    const/16 v3, 0x1b5

    const-string v24, "uasort()"

    aput-object v24, v1, v3

    const/16 v3, 0x1b6

    const-string v24, "sort()"

    aput-object v24, v1, v3

    const/16 v3, 0x1b7

    const-string v24, "sizeof()"

    aput-object v24, v1, v3

    const/16 v3, 0x1b8

    const-string v24, "shuffle()"

    aput-object v24, v1, v3

    const/16 v3, 0x1b9

    const-string v24, "rsort()"

    aput-object v24, v1, v3

    const/16 v3, 0x1ba

    const-string v24, "reset()"

    aput-object v24, v1, v3

    const/16 v3, 0x1bb

    const-string v24, "range()"

    aput-object v24, v1, v3

    const/16 v3, 0x1bc

    const-string v24, "prev()"

    aput-object v24, v1, v3

    const/16 v3, 0x1bd

    aput-object v23, v1, v3

    const/16 v3, 0x1be

    const-string v24, "pos()"

    aput-object v24, v1, v3

    const/16 v3, 0x1bf

    const-string v24, "next()"

    aput-object v24, v1, v3

    const/16 v3, 0x1c0

    const-string v24, "natsort()"

    aput-object v24, v1, v3

    const/16 v3, 0x1c1

    const-string v24, "natcasesort()"

    aput-object v24, v1, v3

    const/16 v3, 0x1c2

    const-string v24, "list()"

    aput-object v24, v1, v3

    const/16 v3, 0x1c3

    const-string v24, "ksort()"

    aput-object v24, v1, v3

    const/16 v3, 0x1c4

    const-string v24, "krsort()"

    aput-object v24, v1, v3

    const/16 v3, 0x1c5

    const-string v24, "key()"

    aput-object v24, v1, v3

    const/16 v3, 0x1c6

    const-string v24, "in_array()"

    aput-object v24, v1, v3

    const/16 v3, 0x1c7

    const-string v24, "extract()"

    aput-object v24, v1, v3

    const/16 v3, 0x1c8

    aput-object v23, v1, v3

    const/16 v3, 0x1c9

    const-string v23, "end()"

    aput-object v23, v1, v3

    const/16 v3, 0x1ca

    const-string v23, "each()"

    aput-object v23, v1, v3

    const/16 v3, 0x1cb

    const-string v23, "current()"

    aput-object v23, v1, v3

    const/16 v3, 0x1cc

    const-string v23, "count()"

    aput-object v23, v1, v3

    const/16 v3, 0x1cd

    const-string v23, "compact()"

    aput-object v23, v1, v3

    const/16 v3, 0x1ce

    const-string v23, "asort()"

    aput-object v23, v1, v3

    const/16 v3, 0x1cf

    const-string v23, "arsort()"

    aput-object v23, v1, v3

    const/16 v3, 0x1d0

    const-string v23, "array_walk_recursive()"

    aput-object v23, v1, v3

    const/16 v3, 0x1d1

    const-string v23, "cursive()"

    aput-object v23, v1, v3

    const/16 v3, 0x1d2

    const-string v23, "array_walk()"

    aput-object v23, v1, v3

    const/16 v3, 0x1d3

    const-string v23, "array_values()"

    aput-object v23, v1, v3

    const/16 v3, 0x1d4

    const-string v23, "array_unshift()"

    aput-object v23, v1, v3

    const/16 v3, 0x1d5

    const-string v23, "array_unique()"

    aput-object v23, v1, v3

    const/16 v3, 0x1d6

    const-string v23, "array_uintersect_assoc()"

    aput-object v23, v1, v3

    const/16 v3, 0x1d7

    const-string v23, "array_uintersect()"

    aput-object v23, v1, v3

    const/16 v3, 0x1d8

    const-string v23, "array_udiff_uassoc()"

    aput-object v23, v1, v3

    const/16 v3, 0x1d9

    const-string v23, "array_udiff_assoc()"

    aput-object v23, v1, v3

    const/16 v3, 0x1da

    const-string v23, "array_udiff()"

    aput-object v23, v1, v3

    const/16 v3, 0x1db

    const-string v23, "array_sum()"

    aput-object v23, v1, v3

    const/16 v3, 0x1dc

    const-string v23, "array_splice()"

    aput-object v23, v1, v3

    const/16 v3, 0x1dd

    const-string v23, "array_slice()"

    aput-object v23, v1, v3

    const/16 v3, 0x1de

    const-string v23, "array_shift()"

    aput-object v23, v1, v3

    const/16 v3, 0x1df

    const-string v23, "array_search()"

    aput-object v23, v1, v3

    const/16 v3, 0x1e0

    const-string v23, "array_reverse()"

    aput-object v23, v1, v3

    const/16 v3, 0x1e1

    const-string v23, "array_reduce()"

    aput-object v23, v1, v3

    const/16 v3, 0x1e2

    const-string v23, "array_rand()"

    aput-object v23, v1, v3

    const/16 v3, 0x1e3

    const-string v23, "array_push()"

    aput-object v23, v1, v3

    const/16 v3, 0x1e4

    const-string v23, "array_product()"

    aput-object v23, v1, v3

    const/16 v3, 0x1e5

    const-string v23, "array_pop()"

    aput-object v23, v1, v3

    const/16 v3, 0x1e6

    const-string v23, "array_pad()"

    aput-object v23, v1, v3

    const/16 v3, 0x1e7

    const-string v23, "array_multisort()"

    aput-object v23, v1, v3

    const/16 v3, 0x1e8

    const-string v23, "array_merge_recursive()"

    aput-object v23, v1, v3

    const/16 v3, 0x1e9

    const-string v23, "array_merge()"

    aput-object v23, v1, v3

    const/16 v3, 0x1ea

    const-string v23, "array_map()"

    aput-object v23, v1, v3

    const/16 v3, 0x1eb

    const-string v23, "array_keys()"

    aput-object v23, v1, v3

    const/16 v3, 0x1ec

    const-string v23, "array_key_exists()"

    aput-object v23, v1, v3

    const/16 v3, 0x1ed

    const-string v23, "array_intersect_ukey()"

    aput-object v23, v1, v3

    const/16 v3, 0x1ee

    const-string v23, "array_intersect_uassoc()"

    aput-object v23, v1, v3

    const/16 v3, 0x1ef

    const-string v23, "array_intersect_key()"

    aput-object v23, v1, v3

    const/16 v3, 0x1f0

    const-string v23, "array_intersect_assoc()"

    aput-object v23, v1, v3

    const/16 v3, 0x1f1

    const-string v23, "array_intersect()"

    aput-object v23, v1, v3

    const/16 v3, 0x1f2

    const-string v23, "array_flip()"

    aput-object v23, v1, v3

    const/16 v3, 0x1f3

    const-string v23, "array_filter()"

    aput-object v23, v1, v3

    const/16 v3, 0x1f4

    const-string v23, "array_fill()"

    aput-object v23, v1, v3

    const/16 v3, 0x1f5

    const-string v23, "array_diff_ukey()"

    aput-object v23, v1, v3

    const/16 v3, 0x1f6

    const-string v23, "array_diff_uassoc()"

    aput-object v23, v1, v3

    const/16 v3, 0x1f7

    const-string v23, "array_diff_key()"

    aput-object v23, v1, v3

    const/16 v3, 0x1f8

    const-string v23, "array_diff_assoc()"

    aput-object v23, v1, v3

    const/16 v3, 0x1f9

    const-string v23, "array_diff()"

    aput-object v23, v1, v3

    const/16 v3, 0x1fa

    const-string v23, "array_count_values()"

    aput-object v23, v1, v3

    const/16 v3, 0x1fb

    const-string v23, "array_combine()"

    aput-object v23, v1, v3

    const/16 v3, 0x1fc

    const-string v23, "array_chunk()"

    aput-object v23, v1, v3

    const/16 v3, 0x1fd

    const-string v23, "array_change_key_case()"

    aput-object v23, v1, v3

    const/16 v3, 0x1fe

    const-string v23, "array()"

    aput-object v23, v1, v3

    const/16 v3, 0x1ff

    const-string v23, "phpinfo()"

    aput-object v23, v1, v3

    .line 63
    sput-object v1, Ltextwarrior/KeywordsBox;->phpFuns:[Ljava/lang/String;

    const-string v1, "a;abbr;acronym;address;applet;area;article;aside;audio;b;base;basefont;bdi;bdo;big;blockquote;body;br;button;canvas;caption;center;cite;code;col;command;content;datalist;dd;del;details;dfn;dialog;dir;div;dl;dt;em;embed;fieldset;figcaption;figure;font;footer;form;frame;frameset;h1;h2;h3;h4;h5;h6;head;header;hr;html;i;iframe;img;input;ins;kbd;keygen;label;legend;li;link;map;mark;menu;meta;meter;nav;nobr;noframes;noscript;object;ol;optgroup;option;output;p;param;pre;progress;q;rp;rt;ruby;s;samp;script;section;select;small;source;span;strike;strong;style;sub;summary;sup;table;tbody;td;textarea;tfoot;th;thead;time;title;tr;track;tt;u;ul;var;video;wbr;h4"

    const-string v3, ";"

    .line 94
    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ltextwarrior/KeywordsBox;->htmlElements:[Ljava/lang/String;

    const-string v1, "action;accept-charset;autocomplete;accept;autofocus;async;axis;abbr;align;alt;bgcolor;border;charset;color;class;contenteditable;contextmenu;code;codebase;coords;controls;char;charoff;checked;cite;cols;challenge;content;classid;codetype;cellpadding;cellspacing;colspan;data-animal-type;dir;draggable;dropzone;download;disabled;default;declare;data;defer;datetime;enctype;Frameborder;Framespacing;form;formaction;formenctype;formmethod;formnovalidate;formtarget;face;frameborder;for;frame;hidden;href;hreflang;height;hspace;http-equiv;high;headers;id;icon;ismap;keytype;kind;loop;lang;link;label;longdesc;list;low;muted;media;method;marginheight;marginwidth;max;maxlength;min;name;nohref;novalidate;noresize;noshade;nowrap;onclick;onblur;onhaschange;onload;onchange;oncontextmenu;onformchange;onforminput;oninput;oninvalid;onselect;onsubmit;onkeydown;onkeypress;onkeyup;onabort;onerror;onwaiting;ontoggle;object;open;optimum;password;preload;pattern;placeholder;pubdate;poster;rel;rev;radiogroup;rows;required;reversed;rules;rowspan;readonly;submit;size;scrolling;src;spellcheck;style;shape;span;sandbox;seamless;srcdoc;step;scheme;start;selected;standby;summary;scope;srclang;tabindex;title;translate;target;type;text;usemap;value;vspace;vlink;valign;valuetype;width;wrap"

    const-string v3, ";"

    .line 95
    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ltextwarrior/KeywordsBox;->htmlAttributes:[Ljava/lang/String;

    const/16 v1, 0x1b6

    new-array v1, v1, [Ljava/lang/String;

    const-string v3, "align-items"

    aput-object v3, v1, v5

    const-string v3, "align-content"

    aput-object v3, v1, v6

    const-string v3, "align-self"

    aput-object v3, v1, v2

    const-string v3, "all"

    aput-object v3, v1, v4

    const-string v3, "-webkit-align-items"

    aput-object v3, v1, v7

    const-string v3, "-webkit-align-content"

    aput-object v3, v1, v8

    const-string v3, "-webkit-align-self"

    aput-object v3, v1, v9

    const-string v3, "alignment-adjust"

    aput-object v3, v1, v10

    const-string v3, "alignment-baseline"

    aput-object v3, v1, v11

    const-string v3, "animation"

    aput-object v3, v1, v0

    const-string v3, "animation-delay"

    aput-object v3, v1, v12

    const-string v3, "animation-direction"

    aput-object v3, v1, v13

    const-string v3, "animation-duration"

    aput-object v3, v1, v14

    const-string v3, "animation-fill-mode"

    aput-object v3, v1, v15

    const-string v3, "animation-iteration-count"

    aput-object v3, v1, v16

    const-string v3, "animation-name"

    aput-object v3, v1, v17

    const-string v3, "animation-play-state"

    aput-object v3, v1, v18

    const-string v3, "animation-timing-function"

    aput-object v3, v1, v19

    const-string v3, "-moz-animation-delay"

    aput-object v3, v1, v20

    const-string v3, "-moz-animation-direction"

    aput-object v3, v1, v21

    const-string v3, "-moz-animation-duration"

    aput-object v3, v1, v22

    const/16 v3, 0x15

    const-string v23, "-moz-animation-iteration-count"

    aput-object v23, v1, v3

    const/16 v3, 0x16

    const-string v23, "-moz-animation-name"

    aput-object v23, v1, v3

    const/16 v3, 0x17

    const-string v23, "-moz-animation-play-state"

    aput-object v23, v1, v3

    const/16 v3, 0x18

    const-string v23, "-ms-animation-delay"

    aput-object v23, v1, v3

    const/16 v3, 0x19

    const-string v23, "-ms-animation-direction"

    aput-object v23, v1, v3

    const/16 v3, 0x1a

    const-string v23, "-ms-animation-duration"

    aput-object v23, v1, v3

    const/16 v3, 0x1b

    const-string v23, "-ms-animation-iteration-count"

    aput-object v23, v1, v3

    const/16 v3, 0x1c

    const-string v23, "-ms-animation-name"

    aput-object v23, v1, v3

    const/16 v3, 0x1d

    const-string v23, "-ms-animation-play-state"

    aput-object v23, v1, v3

    const/16 v3, 0x1e

    const-string v23, "-webkit-animation-delay"

    aput-object v23, v1, v3

    const/16 v3, 0x1f

    const-string v23, "-webkit-animation-direction"

    aput-object v23, v1, v3

    const/16 v3, 0x20

    const-string v23, "-webkit-animation-duration"

    aput-object v23, v1, v3

    const/16 v3, 0x21

    const-string v23, "-webkit-animation-fill-mode"

    aput-object v23, v1, v3

    const/16 v3, 0x22

    const-string v23, "-webkit-animation-iteration-count"

    aput-object v23, v1, v3

    const/16 v3, 0x23

    const-string v23, "-webkit-animation-name"

    aput-object v23, v1, v3

    const/16 v3, 0x24

    const-string v23, "-webkit-animation-play-state"

    aput-object v23, v1, v3

    const/16 v3, 0x25

    const-string v23, "-o-animation-delay"

    aput-object v23, v1, v3

    const/16 v3, 0x26

    const-string v23, "-o-animation-direction"

    aput-object v23, v1, v3

    const/16 v3, 0x27

    const-string v23, "-o-animation-duration"

    aput-object v23, v1, v3

    const/16 v3, 0x28

    const-string v23, "-o-animation-iteration-count"

    aput-object v23, v1, v3

    const/16 v3, 0x29

    const-string v23, "-o-animation-name"

    aput-object v23, v1, v3

    const/16 v3, 0x2a

    const-string v23, "-o-animation-play-state"

    aput-object v23, v1, v3

    const/16 v3, 0x2b

    const-string v23, "appearance"

    aput-object v23, v1, v3

    const/16 v3, 0x2c

    const-string v23, "-moz-appearance"

    aput-object v23, v1, v3

    const/16 v3, 0x2d

    const-string v23, "-ms-appearance"

    aput-object v23, v1, v3

    const/16 v3, 0x2e

    const-string v23, "-webkit-appearance"

    aput-object v23, v1, v3

    const/16 v3, 0x2f

    const-string v23, "-o-appearance"

    aput-object v23, v1, v3

    const/16 v3, 0x30

    const-string v23, "azimuth"

    aput-object v23, v1, v3

    const/16 v3, 0x31

    const-string v23, "backface-visibility"

    aput-object v23, v1, v3

    const/16 v3, 0x32

    const-string v23, "background"

    aput-object v23, v1, v3

    const/16 v3, 0x33

    const-string v23, "background-attachment"

    aput-object v23, v1, v3

    const/16 v3, 0x34

    const-string v23, "background-clip"

    aput-object v23, v1, v3

    const/16 v3, 0x35

    const-string v23, "background-color"

    aput-object v23, v1, v3

    const/16 v3, 0x36

    const-string v23, "background-image"

    aput-object v23, v1, v3

    const/16 v3, 0x37

    const-string v23, "background-origin"

    aput-object v23, v1, v3

    const/16 v3, 0x38

    const-string v23, "background-position"

    aput-object v23, v1, v3

    const/16 v3, 0x39

    const-string v23, "background-repeat"

    aput-object v23, v1, v3

    const/16 v3, 0x3a

    const-string v23, "background-size"

    aput-object v23, v1, v3

    const/16 v3, 0x3b

    const-string v23, "baseline-shift"

    aput-object v23, v1, v3

    const/16 v3, 0x3c

    const-string v23, "behavior"

    aput-object v23, v1, v3

    const/16 v3, 0x3d

    const-string v23, "binding"

    aput-object v23, v1, v3

    const/16 v3, 0x3e

    const-string v23, "bleed"

    aput-object v23, v1, v3

    const/16 v3, 0x3f

    const-string v23, "bookmark-label"

    aput-object v23, v1, v3

    const/16 v3, 0x40

    const-string v23, "bookmark-level"

    aput-object v23, v1, v3

    const/16 v3, 0x41

    const-string v23, "bookmark-state"

    aput-object v23, v1, v3

    const/16 v3, 0x42

    const-string v23, "bookmark-target"

    aput-object v23, v1, v3

    const/16 v3, 0x43

    const-string v23, "border"

    aput-object v23, v1, v3

    const/16 v3, 0x44

    const-string v23, "border-bottom"

    aput-object v23, v1, v3

    const/16 v3, 0x45

    const-string v23, "border-bottom-color"

    aput-object v23, v1, v3

    const/16 v3, 0x46

    const-string v23, "border-bottom-left-radius"

    aput-object v23, v1, v3

    const/16 v3, 0x47

    const-string v23, "border-bottom-right-radius"

    aput-object v23, v1, v3

    const/16 v3, 0x48

    const-string v23, "border-bottom-style"

    aput-object v23, v1, v3

    const/16 v3, 0x49

    const-string v23, "border-bottom-width"

    aput-object v23, v1, v3

    const/16 v3, 0x4a

    const-string v23, "border-collapse"

    aput-object v23, v1, v3

    const/16 v3, 0x4b

    const-string v23, "border-color"

    aput-object v23, v1, v3

    const/16 v3, 0x4c

    const-string v23, "border-image"

    aput-object v23, v1, v3

    const/16 v3, 0x4d

    const-string v23, "border-image-outset"

    aput-object v23, v1, v3

    const/16 v3, 0x4e

    const-string v23, "border-image-repeat"

    aput-object v23, v1, v3

    const/16 v3, 0x4f

    const-string v23, "border-image-slice"

    aput-object v23, v1, v3

    const/16 v3, 0x50

    const-string v23, "border-image-source"

    aput-object v23, v1, v3

    const/16 v3, 0x51

    const-string v23, "border-image-width"

    aput-object v23, v1, v3

    const/16 v3, 0x52

    const-string v23, "border-left"

    aput-object v23, v1, v3

    const/16 v3, 0x53

    const-string v23, "border-left-color"

    aput-object v23, v1, v3

    const/16 v3, 0x54

    const-string v23, "border-left-style"

    aput-object v23, v1, v3

    const/16 v3, 0x55

    const-string v23, "border-left-width"

    aput-object v23, v1, v3

    const/16 v3, 0x56

    const-string v23, "border-radius"

    aput-object v23, v1, v3

    const/16 v3, 0x57

    const-string v23, "border-right"

    aput-object v23, v1, v3

    const/16 v3, 0x58

    const-string v23, "border-right-color"

    aput-object v23, v1, v3

    const/16 v3, 0x59

    const-string v23, "border-right-style"

    aput-object v23, v1, v3

    const/16 v3, 0x5a

    const-string v23, "border-right-width"

    aput-object v23, v1, v3

    const/16 v3, 0x5b

    const-string v23, "border-spacing"

    aput-object v23, v1, v3

    const/16 v3, 0x5c

    const-string v23, "border-style"

    aput-object v23, v1, v3

    const/16 v3, 0x5d

    const-string v23, "border-top"

    aput-object v23, v1, v3

    const/16 v3, 0x5e

    const-string v23, "border-top-color"

    aput-object v23, v1, v3

    const/16 v3, 0x5f

    const-string v23, "border-top-left-radius"

    aput-object v23, v1, v3

    const/16 v3, 0x60

    const-string v23, "border-top-right-radius"

    aput-object v23, v1, v3

    const/16 v3, 0x61

    const-string v23, "border-top-style"

    aput-object v23, v1, v3

    const/16 v3, 0x62

    const-string v23, "border-top-width"

    aput-object v23, v1, v3

    const/16 v3, 0x63

    const-string v23, "border-width"

    aput-object v23, v1, v3

    const/16 v3, 0x64

    const-string v23, "bottom"

    aput-object v23, v1, v3

    const/16 v3, 0x65

    const-string v23, "-moz-box-align"

    aput-object v23, v1, v3

    const/16 v3, 0x66

    const-string v23, "-moz-box-decoration-break"

    aput-object v23, v1, v3

    const/16 v3, 0x67

    const-string v23, "-moz-box-direction"

    aput-object v23, v1, v3

    const/16 v3, 0x68

    const-string v23, "-moz-box-flex"

    aput-object v23, v1, v3

    const/16 v3, 0x69

    const-string v23, "-moz-box-flex-group"

    aput-object v23, v1, v3

    const/16 v3, 0x6a

    const-string v23, "-moz-box-lines"

    aput-object v23, v1, v3

    const/16 v3, 0x6b

    const-string v23, "-moz-box-ordinal-group"

    aput-object v23, v1, v3

    const/16 v3, 0x6c

    const-string v23, "-moz-box-orient"

    aput-object v23, v1, v3

    const/16 v3, 0x6d

    const-string v23, "-moz-box-pack"

    aput-object v23, v1, v3

    const/16 v3, 0x6e

    const-string v23, "-o-box-decoration-break"

    aput-object v23, v1, v3

    const/16 v3, 0x6f

    const-string v23, "-webkit-box-align"

    aput-object v23, v1, v3

    const/16 v3, 0x70

    const-string v23, "-webkit-box-decoration-break"

    aput-object v23, v1, v3

    const/16 v3, 0x71

    const-string v23, "-webkit-box-direction"

    aput-object v23, v1, v3

    const/16 v3, 0x72

    const-string v23, "-webkit-box-flex"

    aput-object v23, v1, v3

    const/16 v3, 0x73

    const-string v23, "-webkit-box-flex-group"

    aput-object v23, v1, v3

    const/16 v3, 0x74

    const-string v23, "-webkit-box-lines"

    aput-object v23, v1, v3

    const/16 v3, 0x75

    const-string v23, "-webkit-box-ordinal-group"

    aput-object v23, v1, v3

    const/16 v3, 0x76

    const-string v23, "-webkit-box-orient"

    aput-object v23, v1, v3

    const/16 v3, 0x77

    const-string v23, "-webkit-box-pack"

    aput-object v23, v1, v3

    const/16 v3, 0x78

    const-string v23, "box-decoration-break"

    aput-object v23, v1, v3

    const/16 v3, 0x79

    const-string v23, "box-shadow"

    aput-object v23, v1, v3

    const/16 v3, 0x7a

    const-string v23, "box-sizing"

    aput-object v23, v1, v3

    const/16 v3, 0x7b

    const-string v23, "break-after"

    aput-object v23, v1, v3

    const/16 v3, 0x7c

    const-string v23, "break-before"

    aput-object v23, v1, v3

    const/16 v3, 0x7d

    const-string v23, "break-inside"

    aput-object v23, v1, v3

    const/16 v3, 0x7e

    const-string v23, "caption-side"

    aput-object v23, v1, v3

    const/16 v3, 0x7f

    const-string v23, "clear"

    aput-object v23, v1, v3

    const/16 v3, 0x80

    const-string v23, "clip"

    aput-object v23, v1, v3

    const/16 v3, 0x81

    const-string v23, "-webkit-clip-path"

    aput-object v23, v1, v3

    const/16 v3, 0x82

    const-string v23, "clip-path"

    aput-object v23, v1, v3

    const/16 v3, 0x83

    const-string v23, "clip-rule"

    aput-object v23, v1, v3

    const/16 v3, 0x84

    const-string v23, "color"

    aput-object v23, v1, v3

    const/16 v3, 0x85

    const-string v23, "color-interpolation"

    aput-object v23, v1, v3

    const/16 v3, 0x86

    const-string v23, "color-interpolation-filters"

    aput-object v23, v1, v3

    const/16 v3, 0x87

    const-string v23, "color-profile"

    aput-object v23, v1, v3

    const/16 v3, 0x88

    const-string v23, "color-rendering"

    aput-object v23, v1, v3

    const/16 v3, 0x89

    const-string v23, "column-count"

    aput-object v23, v1, v3

    const/16 v3, 0x8a

    const-string v23, "column-fill"

    aput-object v23, v1, v3

    const/16 v3, 0x8b

    const-string v23, "column-gap"

    aput-object v23, v1, v3

    const/16 v3, 0x8c

    const-string v23, "column-rule"

    aput-object v23, v1, v3

    const/16 v3, 0x8d

    const-string v23, "column-rule-color"

    aput-object v23, v1, v3

    const/16 v3, 0x8e

    const-string v23, "column-rule-style"

    aput-object v23, v1, v3

    const/16 v3, 0x8f

    const-string v23, "column-rule-width"

    aput-object v23, v1, v3

    const/16 v3, 0x90

    const-string v23, "column-span"

    aput-object v23, v1, v3

    const/16 v3, 0x91

    const-string v23, "column-width"

    aput-object v23, v1, v3

    const/16 v3, 0x92

    const-string v23, "columns"

    aput-object v23, v1, v3

    const/16 v3, 0x93

    const-string v23, "content"

    aput-object v23, v1, v3

    const/16 v3, 0x94

    const-string v23, "counter-increment"

    aput-object v23, v1, v3

    const/16 v3, 0x95

    const-string v23, "counter-reset"

    aput-object v23, v1, v3

    const/16 v3, 0x96

    const-string v23, "crop"

    aput-object v23, v1, v3

    const/16 v3, 0x97

    const-string v23, "cue"

    aput-object v23, v1, v3

    const/16 v3, 0x98

    const-string v23, "cue-after"

    aput-object v23, v1, v3

    const/16 v3, 0x99

    const-string v23, "cue-before"

    aput-object v23, v1, v3

    const/16 v3, 0x9a

    const-string v23, "cursor"

    aput-object v23, v1, v3

    const/16 v3, 0x9b

    const-string v23, "direction"

    aput-object v23, v1, v3

    const/16 v3, 0x9c

    const-string v23, "display"

    aput-object v23, v1, v3

    const/16 v3, 0x9d

    const-string v23, "dominant-baseline"

    aput-object v23, v1, v3

    const/16 v3, 0x9e

    const-string v23, "drop-initial-after-adjust"

    aput-object v23, v1, v3

    const/16 v3, 0x9f

    const-string v23, "drop-initial-after-align"

    aput-object v23, v1, v3

    const/16 v3, 0xa0

    const-string v23, "drop-initial-before-adjust"

    aput-object v23, v1, v3

    const/16 v3, 0xa1

    const-string v23, "drop-initial-before-align"

    aput-object v23, v1, v3

    const/16 v3, 0xa2

    const-string v23, "drop-initial-size"

    aput-object v23, v1, v3

    const/16 v3, 0xa3

    const-string v23, "drop-initial-value"

    aput-object v23, v1, v3

    const/16 v3, 0xa4

    const-string v23, "elevation"

    aput-object v23, v1, v3

    const/16 v3, 0xa5

    const-string v23, "empty-cells"

    aput-object v23, v1, v3

    const/16 v3, 0xa6

    const-string v23, "enable-background"

    aput-object v23, v1, v3

    const/16 v3, 0xa7

    const-string v23, "fill"

    aput-object v23, v1, v3

    const/16 v3, 0xa8

    const-string v23, "fill-opacity"

    aput-object v23, v1, v3

    const/16 v3, 0xa9

    const-string v23, "fill-rule"

    aput-object v23, v1, v3

    const/16 v3, 0xaa

    const-string v23, "filter"

    aput-object v23, v1, v3

    const/16 v3, 0xab

    const-string v23, "fit"

    aput-object v23, v1, v3

    const/16 v3, 0xac

    const-string v23, "fit-position"

    aput-object v23, v1, v3

    const/16 v3, 0xad

    const-string v23, "flex"

    aput-object v23, v1, v3

    const/16 v3, 0xae

    const-string v23, "flex-basis"

    aput-object v23, v1, v3

    const/16 v3, 0xaf

    const-string v23, "flex-direction"

    aput-object v23, v1, v3

    const/16 v3, 0xb0

    const-string v23, "flex-flow"

    aput-object v23, v1, v3

    const/16 v3, 0xb1

    const-string v23, "flex-grow"

    aput-object v23, v1, v3

    const/16 v3, 0xb2

    const-string v23, "flex-shrink"

    aput-object v23, v1, v3

    const/16 v3, 0xb3

    const-string v23, "flex-wrap"

    aput-object v23, v1, v3

    const/16 v3, 0xb4

    const-string v23, "-webkit-flex"

    aput-object v23, v1, v3

    const/16 v3, 0xb5

    const-string v23, "-webkit-flex-basis"

    aput-object v23, v1, v3

    const/16 v3, 0xb6

    const-string v23, "-webkit-flex-direction"

    aput-object v23, v1, v3

    const/16 v3, 0xb7

    const-string v23, "-webkit-flex-flow"

    aput-object v23, v1, v3

    const/16 v3, 0xb8

    const-string v23, "-webkit-flex-grow"

    aput-object v23, v1, v3

    const/16 v3, 0xb9

    const-string v23, "-webkit-flex-shrink"

    aput-object v23, v1, v3

    const/16 v3, 0xba

    const-string v23, "-webkit-flex-wrap"

    aput-object v23, v1, v3

    const/16 v3, 0xbb

    const-string v23, "-ms-flex"

    aput-object v23, v1, v3

    const/16 v3, 0xbc

    const-string v23, "-ms-flex-align"

    aput-object v23, v1, v3

    const/16 v3, 0xbd

    const-string v23, "-ms-flex-direction"

    aput-object v23, v1, v3

    const/16 v3, 0xbe

    const-string v23, "-ms-flex-order"

    aput-object v23, v1, v3

    const/16 v3, 0xbf

    const-string v23, "-ms-flex-pack"

    aput-object v23, v1, v3

    const/16 v3, 0xc0

    const-string v23, "-ms-flex-wrap"

    aput-object v23, v1, v3

    const/16 v3, 0xc1

    const-string v23, "float"

    aput-object v23, v1, v3

    const/16 v3, 0xc2

    const-string v23, "float-offset"

    aput-object v23, v1, v3

    const/16 v3, 0xc3

    const-string v23, "flood-color"

    aput-object v23, v1, v3

    const/16 v3, 0xc4

    const-string v23, "flood-opacity"

    aput-object v23, v1, v3

    const/16 v3, 0xc5

    const-string v23, "font"

    aput-object v23, v1, v3

    const/16 v3, 0xc6

    const-string v23, "font-family"

    aput-object v23, v1, v3

    const/16 v3, 0xc7

    const-string v23, "font-feature-settings"

    aput-object v23, v1, v3

    const/16 v3, 0xc8

    const-string v23, "font-kerning"

    aput-object v23, v1, v3

    const/16 v3, 0xc9

    const-string v23, "font-size"

    aput-object v23, v1, v3

    const/16 v3, 0xca

    const-string v23, "font-size-adjust"

    aput-object v23, v1, v3

    const/16 v3, 0xcb

    const-string v23, "font-stretch"

    aput-object v23, v1, v3

    const/16 v3, 0xcc

    const-string v23, "font-style"

    aput-object v23, v1, v3

    const/16 v3, 0xcd

    const-string v23, "font-variant"

    aput-object v23, v1, v3

    const/16 v3, 0xce

    const-string v23, "font-variant-alternates"

    aput-object v23, v1, v3

    const/16 v3, 0xcf

    const-string v23, "font-variant-caps"

    aput-object v23, v1, v3

    const/16 v3, 0xd0

    const-string v23, "font-variant-east-asian"

    aput-object v23, v1, v3

    const/16 v3, 0xd1

    const-string v23, "font-variant-ligatures"

    aput-object v23, v1, v3

    const/16 v3, 0xd2

    const-string v23, "font-variant-numeric"

    aput-object v23, v1, v3

    const/16 v3, 0xd3

    const-string v23, "font-variant-position"

    aput-object v23, v1, v3

    const/16 v3, 0xd4

    const-string v23, "font-weight"

    aput-object v23, v1, v3

    const/16 v3, 0xd5

    const-string v23, "gap"

    aput-object v23, v1, v3

    const/16 v3, 0xd6

    const-string v23, "glyph-orientation-horizontal"

    aput-object v23, v1, v3

    const/16 v3, 0xd7

    const-string v23, "glyph-orientation-vertical"

    aput-object v23, v1, v3

    const/16 v3, 0xd8

    const-string v23, "grid"

    aput-object v23, v1, v3

    const/16 v3, 0xd9

    const-string v23, "grid-area"

    aput-object v23, v1, v3

    const/16 v3, 0xda

    const-string v23, "grid-auto-columns"

    aput-object v23, v1, v3

    const/16 v3, 0xdb

    const-string v23, "grid-auto-flow"

    aput-object v23, v1, v3

    const/16 v3, 0xdc

    const-string v23, "grid-auto-position"

    aput-object v23, v1, v3

    const/16 v3, 0xdd

    const-string v23, "grid-auto-rows"

    aput-object v23, v1, v3

    const/16 v3, 0xde

    const-string v23, "grid-cell-stacking"

    aput-object v23, v1, v3

    const/16 v3, 0xdf

    const-string v23, "grid-column"

    aput-object v23, v1, v3

    const/16 v3, 0xe0

    const-string v23, "grid-columns"

    aput-object v23, v1, v3

    const/16 v3, 0xe1

    const-string v23, "grid-column-align"

    aput-object v23, v1, v3

    const/16 v3, 0xe2

    const-string v23, "grid-column-sizing"

    aput-object v23, v1, v3

    const/16 v3, 0xe3

    const-string v23, "grid-column-start"

    aput-object v23, v1, v3

    const/16 v3, 0xe4

    const-string v23, "grid-column-end"

    aput-object v23, v1, v3

    const/16 v3, 0xe5

    const-string v23, "grid-column-span"

    aput-object v23, v1, v3

    const/16 v3, 0xe6

    const-string v23, "grid-flow"

    aput-object v23, v1, v3

    const/16 v3, 0xe7

    const-string v23, "grid-gap"

    aput-object v23, v1, v3

    const/16 v3, 0xe8

    const-string v23, "grid-layer"

    aput-object v23, v1, v3

    const/16 v3, 0xe9

    const-string v23, "grid-row"

    aput-object v23, v1, v3

    const/16 v3, 0xea

    const-string v23, "grid-rows"

    aput-object v23, v1, v3

    const/16 v3, 0xeb

    const-string v23, "grid-row-align"

    aput-object v23, v1, v3

    const/16 v3, 0xec

    const-string v23, "grid-row-gap"

    aput-object v23, v1, v3

    const/16 v3, 0xed

    const-string v23, "grid-row-start"

    aput-object v23, v1, v3

    const/16 v3, 0xee

    const-string v23, "grid-row-end"

    aput-object v23, v1, v3

    const/16 v3, 0xef

    const-string v23, "grid-row-span"

    aput-object v23, v1, v3

    const/16 v3, 0xf0

    const-string v23, "grid-row-sizing"

    aput-object v23, v1, v3

    const/16 v3, 0xf1

    const-string v23, "grid-template"

    aput-object v23, v1, v3

    const/16 v3, 0xf2

    const-string v23, "grid-template-areas"

    aput-object v23, v1, v3

    const/16 v3, 0xf3

    const-string v23, "grid-template-columns"

    aput-object v23, v1, v3

    const/16 v3, 0xf4

    const-string v23, "grid-template-rows"

    aput-object v23, v1, v3

    const/16 v3, 0xf5

    const-string v23, "hanging-punctuation"

    aput-object v23, v1, v3

    const/16 v3, 0xf6

    const-string v23, "height"

    aput-object v23, v1, v3

    const/16 v3, 0xf7

    const-string v23, "hyphenate-after"

    aput-object v23, v1, v3

    const/16 v3, 0xf8

    const-string v23, "hyphenate-before"

    aput-object v23, v1, v3

    const/16 v3, 0xf9

    const-string v23, "hyphenate-character"

    aput-object v23, v1, v3

    const/16 v3, 0xfa

    const-string v23, "hyphenate-lines"

    aput-object v23, v1, v3

    const/16 v3, 0xfb

    const-string v23, "hyphenate-resource"

    aput-object v23, v1, v3

    const/16 v3, 0xfc

    const-string v23, "hyphens"

    aput-object v23, v1, v3

    const/16 v3, 0xfd

    const-string v23, "icon"

    aput-object v23, v1, v3

    const/16 v3, 0xfe

    const-string v23, "image-orientation"

    aput-object v23, v1, v3

    const/16 v3, 0xff

    const-string v23, "image-rendering"

    aput-object v23, v1, v3

    const/16 v3, 0x100

    const-string v23, "image-resolution"

    aput-object v23, v1, v3

    const/16 v3, 0x101

    const-string v23, "ime-mode"

    aput-object v23, v1, v3

    const/16 v3, 0x102

    const-string v23, "inline-box-align"

    aput-object v23, v1, v3

    const/16 v3, 0x103

    const-string v23, "justify-content"

    aput-object v23, v1, v3

    const/16 v3, 0x104

    const-string v23, "-webkit-justify-content"

    aput-object v23, v1, v3

    const/16 v3, 0x105

    const-string v23, "kerning"

    aput-object v23, v1, v3

    const/16 v3, 0x106

    const-string v23, "left"

    aput-object v23, v1, v3

    const/16 v3, 0x107

    const-string v23, "letter-spacing"

    aput-object v23, v1, v3

    const/16 v3, 0x108

    const-string v23, "line-height"

    aput-object v23, v1, v3

    const/16 v3, 0x109

    const-string v23, "line-break"

    aput-object v23, v1, v3

    const/16 v3, 0x10a

    const-string v23, "line-stacking"

    aput-object v23, v1, v3

    const/16 v3, 0x10b

    const-string v23, "line-stacking-ruby"

    aput-object v23, v1, v3

    const/16 v3, 0x10c

    const-string v23, "line-stacking-shift"

    aput-object v23, v1, v3

    const/16 v3, 0x10d

    const-string v23, "line-stacking-strategy"

    aput-object v23, v1, v3

    const/16 v3, 0x10e

    const-string v23, "list-style"

    aput-object v23, v1, v3

    const/16 v3, 0x10f

    const-string v23, "list-style-image"

    aput-object v23, v1, v3

    const/16 v3, 0x110

    const-string v23, "list-style-position"

    aput-object v23, v1, v3

    const/16 v3, 0x111

    const-string v23, "list-style-type"

    aput-object v23, v1, v3

    const/16 v3, 0x112

    const-string v23, "margin"

    aput-object v23, v1, v3

    const/16 v3, 0x113

    const-string v23, "margin-bottom"

    aput-object v23, v1, v3

    const/16 v3, 0x114

    const-string v23, "margin-left"

    aput-object v23, v1, v3

    const/16 v3, 0x115

    const-string v23, "margin-right"

    aput-object v23, v1, v3

    const/16 v3, 0x116

    const-string v23, "margin-top"

    aput-object v23, v1, v3

    const/16 v3, 0x117

    const-string v23, "mark"

    aput-object v23, v1, v3

    const/16 v3, 0x118

    const-string v23, "mark-after"

    aput-object v23, v1, v3

    const/16 v3, 0x119

    const-string v23, "mark-before"

    aput-object v23, v1, v3

    const/16 v3, 0x11a

    const-string v23, "marker"

    aput-object v23, v1, v3

    const/16 v3, 0x11b

    const-string v23, "marker-end"

    aput-object v23, v1, v3

    const/16 v3, 0x11c

    const-string v23, "marker-mid"

    aput-object v23, v1, v3

    const/16 v3, 0x11d

    const-string v23, "marker-start"

    aput-object v23, v1, v3

    const/16 v3, 0x11e

    const-string v23, "marks"

    aput-object v23, v1, v3

    const/16 v3, 0x11f

    const-string v23, "marquee-direction"

    aput-object v23, v1, v3

    const/16 v3, 0x120

    const-string v23, "marquee-play-count"

    aput-object v23, v1, v3

    const/16 v3, 0x121

    const-string v23, "marquee-speed"

    aput-object v23, v1, v3

    const/16 v3, 0x122

    const-string v23, "marquee-style"

    aput-object v23, v1, v3

    const/16 v3, 0x123

    const-string v23, "mask"

    aput-object v23, v1, v3

    const/16 v3, 0x124

    const-string v23, "max-height"

    aput-object v23, v1, v3

    const/16 v3, 0x125

    const-string v23, "max-width"

    aput-object v23, v1, v3

    const/16 v3, 0x126

    const-string v23, "min-height"

    aput-object v23, v1, v3

    const/16 v3, 0x127

    const-string v23, "min-width"

    aput-object v23, v1, v3

    const/16 v3, 0x128

    const-string v23, "mix-blend-mode"

    aput-object v23, v1, v3

    const/16 v3, 0x129

    const-string v23, "move-to"

    aput-object v23, v1, v3

    const/16 v3, 0x12a

    const-string v23, "nav-down"

    aput-object v23, v1, v3

    const/16 v3, 0x12b

    const-string v23, "nav-index"

    aput-object v23, v1, v3

    const/16 v3, 0x12c

    const-string v23, "nav-left"

    aput-object v23, v1, v3

    const/16 v3, 0x12d

    const-string v23, "nav-right"

    aput-object v23, v1, v3

    const/16 v3, 0x12e

    const-string v23, "nav-up"

    aput-object v23, v1, v3

    const/16 v3, 0x12f

    const-string v23, "object-fit"

    aput-object v23, v1, v3

    const/16 v3, 0x130

    const-string v23, "object-position"

    aput-object v23, v1, v3

    const/16 v3, 0x131

    const-string v23, "opacity"

    aput-object v23, v1, v3

    const/16 v3, 0x132

    const-string v23, "order"

    aput-object v23, v1, v3

    const/16 v3, 0x133

    const-string v23, "-webkit-order"

    aput-object v23, v1, v3

    const/16 v3, 0x134

    const-string v23, "orphans"

    aput-object v23, v1, v3

    const/16 v3, 0x135

    const-string v23, "outline"

    aput-object v23, v1, v3

    const/16 v3, 0x136

    const-string v23, "outline-color"

    aput-object v23, v1, v3

    const/16 v3, 0x137

    const-string v23, "outline-offset"

    aput-object v23, v1, v3

    const/16 v3, 0x138

    const-string v23, "outline-style"

    aput-object v23, v1, v3

    const/16 v3, 0x139

    const-string v23, "outline-width"

    aput-object v23, v1, v3

    const/16 v3, 0x13a

    const-string v23, "overflow"

    aput-object v23, v1, v3

    const/16 v3, 0x13b

    const-string v23, "overflow-style"

    aput-object v23, v1, v3

    const/16 v3, 0x13c

    const-string v23, "overflow-wrap"

    aput-object v23, v1, v3

    const/16 v3, 0x13d

    const-string v23, "overflow-x"

    aput-object v23, v1, v3

    const/16 v3, 0x13e

    const-string v23, "overflow-y"

    aput-object v23, v1, v3

    const/16 v3, 0x13f

    const-string v23, "padding"

    aput-object v23, v1, v3

    const/16 v3, 0x140

    const-string v23, "padding-bottom"

    aput-object v23, v1, v3

    const/16 v3, 0x141

    const-string v23, "padding-left"

    aput-object v23, v1, v3

    const/16 v3, 0x142

    const-string v23, "padding-right"

    aput-object v23, v1, v3

    const/16 v3, 0x143

    const-string v23, "padding-top"

    aput-object v23, v1, v3

    const/16 v3, 0x144

    const-string v23, "page"

    aput-object v23, v1, v3

    const/16 v3, 0x145

    const-string v23, "page-break-after"

    aput-object v23, v1, v3

    const/16 v3, 0x146

    const-string v23, "page-break-before"

    aput-object v23, v1, v3

    const/16 v3, 0x147

    const-string v23, "page-break-inside"

    aput-object v23, v1, v3

    const/16 v3, 0x148

    const-string v23, "page-policy"

    aput-object v23, v1, v3

    const/16 v3, 0x149

    const-string v23, "pause"

    aput-object v23, v1, v3

    const/16 v3, 0x14a

    const-string v23, "pause-after"

    aput-object v23, v1, v3

    const/16 v3, 0x14b

    const-string v23, "pause-before"

    aput-object v23, v1, v3

    const/16 v3, 0x14c

    const-string v23, "perspective"

    aput-object v23, v1, v3

    const/16 v3, 0x14d

    const-string v23, "perspective-origin"

    aput-object v23, v1, v3

    const/16 v3, 0x14e

    const-string v23, "phonemes"

    aput-object v23, v1, v3

    const/16 v3, 0x14f

    const-string v23, "pitch"

    aput-object v23, v1, v3

    const/16 v3, 0x150

    const-string v23, "pitch-range"

    aput-object v23, v1, v3

    const/16 v3, 0x151

    const-string v23, "play-during"

    aput-object v23, v1, v3

    const/16 v3, 0x152

    const-string v23, "pointer-events"

    aput-object v23, v1, v3

    const/16 v3, 0x153

    const-string v23, "position"

    aput-object v23, v1, v3

    const/16 v3, 0x154

    const-string v23, "presentation-level"

    aput-object v23, v1, v3

    const/16 v3, 0x155

    const-string v23, "punctuation-trim"

    aput-object v23, v1, v3

    const/16 v3, 0x156

    const-string v23, "quotes"

    aput-object v23, v1, v3

    const/16 v3, 0x157

    const-string v23, "rendering-intent"

    aput-object v23, v1, v3

    const/16 v3, 0x158

    const-string v23, "resize"

    aput-object v23, v1, v3

    const/16 v3, 0x159

    const-string v23, "rest"

    aput-object v23, v1, v3

    const/16 v3, 0x15a

    const-string v23, "rest-after"

    aput-object v23, v1, v3

    const/16 v3, 0x15b

    const-string v23, "rest-before"

    aput-object v23, v1, v3

    const/16 v3, 0x15c

    const-string v23, "richness"

    aput-object v23, v1, v3

    const/16 v3, 0x15d

    const-string v23, "right"

    aput-object v23, v1, v3

    const/16 v3, 0x15e

    const-string v23, "rotation"

    aput-object v23, v1, v3

    const/16 v3, 0x15f

    const-string v23, "rotation-point"

    aput-object v23, v1, v3

    const/16 v3, 0x160

    const-string v23, "ruby-align"

    aput-object v23, v1, v3

    const/16 v3, 0x161

    const-string v23, "ruby-overhang"

    aput-object v23, v1, v3

    const/16 v3, 0x162

    const-string v23, "ruby-position"

    aput-object v23, v1, v3

    const/16 v3, 0x163

    const-string v23, "ruby-span"

    aput-object v23, v1, v3

    const/16 v3, 0x164

    const-string v23, "shape-rendering"

    aput-object v23, v1, v3

    const/16 v3, 0x165

    const-string v23, "size"

    aput-object v23, v1, v3

    const/16 v3, 0x166

    const-string v23, "speak"

    aput-object v23, v1, v3

    const/16 v3, 0x167

    const-string v23, "speak-header"

    aput-object v23, v1, v3

    const/16 v3, 0x168

    const-string v23, "speak-numeral"

    aput-object v23, v1, v3

    const/16 v3, 0x169

    const-string v23, "speak-punctuation"

    aput-object v23, v1, v3

    const/16 v3, 0x16a

    const-string v23, "speech-rate"

    aput-object v23, v1, v3

    const/16 v3, 0x16b

    const-string v23, "src"

    aput-object v23, v1, v3

    const/16 v3, 0x16c

    const-string v23, "stop-color"

    aput-object v23, v1, v3

    const/16 v3, 0x16d

    const-string v23, "stop-opacity"

    aput-object v23, v1, v3

    const/16 v3, 0x16e

    const-string v23, "stress"

    aput-object v23, v1, v3

    const/16 v3, 0x16f

    const-string v23, "string-set"

    aput-object v23, v1, v3

    const/16 v3, 0x170

    const-string v23, "stroke"

    aput-object v23, v1, v3

    const/16 v3, 0x171

    const-string v23, "stroke-dasharray"

    aput-object v23, v1, v3

    const/16 v3, 0x172

    const-string v23, "stroke-dashoffset"

    aput-object v23, v1, v3

    const/16 v3, 0x173

    const-string v23, "stroke-linecap"

    aput-object v23, v1, v3

    const/16 v3, 0x174

    const-string v23, "stroke-linejoin"

    aput-object v23, v1, v3

    const/16 v3, 0x175

    const-string v23, "stroke-miterlimit"

    aput-object v23, v1, v3

    const/16 v3, 0x176

    const-string v23, "stroke-opacity"

    aput-object v23, v1, v3

    const/16 v3, 0x177

    const-string v23, "stroke-width"

    aput-object v23, v1, v3

    const/16 v3, 0x178

    const-string v23, "table-layout"

    aput-object v23, v1, v3

    const/16 v3, 0x179

    const-string v23, "tab-size"

    aput-object v23, v1, v3

    const/16 v3, 0x17a

    const-string v23, "target"

    aput-object v23, v1, v3

    const/16 v3, 0x17b

    const-string v23, "target-name"

    aput-object v23, v1, v3

    const/16 v3, 0x17c

    const-string v23, "target-new"

    aput-object v23, v1, v3

    const/16 v3, 0x17d

    const-string v23, "target-position"

    aput-object v23, v1, v3

    const/16 v3, 0x17e

    const-string v23, "text-align"

    aput-object v23, v1, v3

    const/16 v3, 0x17f

    const-string v23, "text-align-last"

    aput-object v23, v1, v3

    const/16 v3, 0x180

    const-string v23, "text-anchor"

    aput-object v23, v1, v3

    const/16 v3, 0x181

    const-string v23, "text-decoration"

    aput-object v23, v1, v3

    const/16 v3, 0x182

    const-string v23, "text-decoration-color"

    aput-object v23, v1, v3

    const/16 v3, 0x183

    const-string v23, "text-decoration-line"

    aput-object v23, v1, v3

    const/16 v3, 0x184

    const-string v23, "text-decoration-style"

    aput-object v23, v1, v3

    const/16 v3, 0x185

    const-string v23, "text-decoration-skip"

    aput-object v23, v1, v3

    const/16 v3, 0x186

    const-string v23, "-webkit-text-decoration-skip"

    aput-object v23, v1, v3

    const/16 v3, 0x187

    const-string v23, "text-underline-position"

    aput-object v23, v1, v3

    const/16 v3, 0x188

    const-string v23, "text-emphasis"

    aput-object v23, v1, v3

    const/16 v3, 0x189

    const-string v23, "text-height"

    aput-object v23, v1, v3

    const/16 v3, 0x18a

    const-string v23, "text-indent"

    aput-object v23, v1, v3

    const/16 v3, 0x18b

    const-string v23, "text-justify"

    aput-object v23, v1, v3

    const/16 v3, 0x18c

    const-string v23, "text-outline"

    aput-object v23, v1, v3

    const/16 v3, 0x18d

    const-string v23, "text-overflow"

    aput-object v23, v1, v3

    const/16 v3, 0x18e

    const-string v23, "text-rendering"

    aput-object v23, v1, v3

    const/16 v3, 0x18f

    const-string v23, "text-shadow"

    aput-object v23, v1, v3

    const/16 v3, 0x190

    const-string v23, "text-transform"

    aput-object v23, v1, v3

    const/16 v3, 0x191

    const-string v23, "text-wrap"

    aput-object v23, v1, v3

    const/16 v3, 0x192

    const-string v23, "top"

    aput-object v23, v1, v3

    const/16 v3, 0x193

    const-string v23, "-ms-touch-action"

    aput-object v23, v1, v3

    const/16 v3, 0x194

    const-string v23, "touch-action"

    aput-object v23, v1, v3

    const/16 v3, 0x195

    const-string v23, "transform"

    aput-object v23, v1, v3

    const/16 v3, 0x196

    const-string v23, "transform-origin"

    aput-object v23, v1, v3

    const/16 v3, 0x197

    const-string v23, "transform-style"

    aput-object v23, v1, v3

    const/16 v3, 0x198

    const-string v23, "transition"

    aput-object v23, v1, v3

    const/16 v3, 0x199

    const-string v23, "transition-delay"

    aput-object v23, v1, v3

    const/16 v3, 0x19a

    const-string v23, "transition-duration"

    aput-object v23, v1, v3

    const/16 v3, 0x19b

    const-string v23, "transition-property"

    aput-object v23, v1, v3

    const/16 v3, 0x19c

    const-string v23, "transition-timing-function"

    aput-object v23, v1, v3

    const/16 v3, 0x19d

    const-string v23, "unicode-bidi"

    aput-object v23, v1, v3

    const/16 v3, 0x19e

    const-string v23, "user-modify"

    aput-object v23, v1, v3

    const/16 v3, 0x19f

    const-string v23, "user-select"

    aput-object v23, v1, v3

    const/16 v3, 0x1a0

    const-string v23, "vertical-align"

    aput-object v23, v1, v3

    const/16 v3, 0x1a1

    const-string v23, "visibility"

    aput-object v23, v1, v3

    const/16 v3, 0x1a2

    const-string v23, "voice-balance"

    aput-object v23, v1, v3

    const/16 v3, 0x1a3

    const-string v23, "voice-duration"

    aput-object v23, v1, v3

    const/16 v3, 0x1a4

    const-string v23, "voice-family"

    aput-object v23, v1, v3

    const/16 v3, 0x1a5

    const-string v23, "voice-pitch"

    aput-object v23, v1, v3

    const/16 v3, 0x1a6

    const-string v23, "voice-pitch-range"

    aput-object v23, v1, v3

    const/16 v3, 0x1a7

    const-string v23, "voice-rate"

    aput-object v23, v1, v3

    const/16 v3, 0x1a8

    const-string v23, "voice-stress"

    aput-object v23, v1, v3

    const/16 v3, 0x1a9

    const-string v23, "voice-volume"

    aput-object v23, v1, v3

    const/16 v3, 0x1aa

    const-string v23, "volume"

    aput-object v23, v1, v3

    const/16 v3, 0x1ab

    const-string v23, "white-space"

    aput-object v23, v1, v3

    const/16 v3, 0x1ac

    const-string v23, "white-space-collapse"

    aput-object v23, v1, v3

    const/16 v3, 0x1ad

    const-string v23, "widows"

    aput-object v23, v1, v3

    const/16 v3, 0x1ae

    const-string v23, "width"

    aput-object v23, v1, v3

    const/16 v3, 0x1af

    const-string v23, "will-change"

    aput-object v23, v1, v3

    const/16 v3, 0x1b0

    const-string v23, "word-break"

    aput-object v23, v1, v3

    const/16 v3, 0x1b1

    const-string v23, "word-spacing"

    aput-object v23, v1, v3

    const/16 v3, 0x1b2

    const-string v23, "word-wrap"

    aput-object v23, v1, v3

    const/16 v3, 0x1b3

    const-string v23, "writing-mode"

    aput-object v23, v1, v3

    const/16 v3, 0x1b4

    const-string v23, "z-index"

    aput-object v23, v1, v3

    const/16 v3, 0x1b5

    const-string v23, "zoom"

    aput-object v23, v1, v3

    .line 96
    sput-object v1, Ltextwarrior/KeywordsBox;->cssNames:[Ljava/lang/String;

    const/16 v1, 0x19d

    new-array v1, v1, [Ljava/lang/String;

    const-string v3, "-hp-pre-wrap"

    aput-object v3, v1, v5

    const-string v3, "-moz-box"

    aput-object v3, v1, v6

    const-string v3, "-moz-contain-floats"

    aput-object v3, v1, v2

    const-string v2, "-moz-deck"

    aput-object v2, v1, v4

    const-string v2, "-moz-grid"

    aput-object v2, v1, v7

    const-string v2, "-moz-grid-group"

    aput-object v2, v1, v8

    const-string v2, "-moz-grid-line"

    aput-object v2, v1, v9

    const-string v2, "-moz-groupbox"

    aput-object v2, v1, v10

    const-string v2, "-moz-inline-block"

    aput-object v2, v1, v11

    const-string v2, "-moz-inline-box"

    aput-object v2, v1, v0

    const-string v0, "-moz-inline-grid"

    aput-object v0, v1, v12

    const-string v0, "-moz-inline-stack"

    aput-object v0, v1, v13

    const-string v0, "-moz-inline-table"

    aput-object v0, v1, v14

    const-string v0, "-moz-mac-unified-toolbar"

    aput-object v0, v1, v15

    const-string v0, "-moz-marker"

    aput-object v0, v1, v16

    const-string v0, "-moz-popup"

    aput-object v0, v1, v17

    const-string v0, "-moz-pre-wrap"

    aput-object v0, v1, v18

    const-string v0, "-moz-stack"

    aput-object v0, v1, v19

    const-string v0, "-moz-win-borderless-glass"

    aput-object v0, v1, v20

    const-string v0, "-moz-win-browsertabbar-toolbox"

    aput-object v0, v1, v21

    const-string v0, "-moz-win-communications-toolbox"

    aput-object v0, v1, v22

    const/16 v0, 0x15

    const-string v2, "-moz-win-communicationstext"

    aput-object v2, v1, v0

    const/16 v0, 0x16

    const-string v2, "-moz-win-exclude-glass"

    aput-object v2, v1, v0

    const/16 v0, 0x17

    const-string v2, "-moz-win-glass"

    aput-object v2, v1, v0

    const/16 v0, 0x18

    const-string v2, "-moz-win-media-toolbox"

    aput-object v2, v1, v0

    const/16 v0, 0x19

    const-string v2, "-moz-win-mediatext"

    aput-object v2, v1, v0

    const/16 v0, 0x1a

    const-string v2, "-moz-window-button-box"

    aput-object v2, v1, v0

    const/16 v0, 0x1b

    const-string v2, "-moz-window-button-box-maximized"

    aput-object v2, v1, v0

    const/16 v0, 0x1c

    const-string v2, "-moz-window-button-close"

    aput-object v2, v1, v0

    const/16 v0, 0x1d

    const-string v2, "-moz-window-button-maximize"

    aput-object v2, v1, v0

    const/16 v0, 0x1e

    const-string v2, "-moz-window-button-minimize"

    aput-object v2, v1, v0

    const/16 v0, 0x1f

    const-string v2, "-moz-window-button-restore"

    aput-object v2, v1, v0

    const/16 v0, 0x20

    const-string v2, "-moz-window-frame-bottom"

    aput-object v2, v1, v0

    const/16 v0, 0x21

    const-string v2, "-moz-window-frame-left"

    aput-object v2, v1, v0

    const/16 v0, 0x22

    const-string v2, "-moz-window-frame-right"

    aput-object v2, v1, v0

    const/16 v0, 0x23

    const-string v2, "-moz-window-titlebar"

    aput-object v2, v1, v0

    const/16 v0, 0x24

    const-string v2, "-moz-window-titlebar-maximized"

    aput-object v2, v1, v0

    const/16 v0, 0x25

    const-string v2, "-ms-flexbox"

    aput-object v2, v1, v0

    const/16 v0, 0x26

    const-string v2, "-ms-inline-flexbox"

    aput-object v2, v1, v0

    const/16 v0, 0x27

    const-string v2, "-o-pre-wrap"

    aput-object v2, v1, v0

    const/16 v0, 0x28

    const-string v2, "-pre-wrap"

    aput-object v2, v1, v0

    const/16 v0, 0x29

    const-string v2, "-webkit-box"

    aput-object v2, v1, v0

    const/16 v0, 0x2a

    const-string v2, "-webkit-contain-floats"

    aput-object v2, v1, v0

    const/16 v0, 0x2b

    const-string v2, "-webkit-flex"

    aput-object v2, v1, v0

    const/16 v0, 0x2c

    const-string v2, "-webkit-inline-box"

    aput-object v2, v1, v0

    const/16 v0, 0x2d

    const-string v2, "-webkit-inline-flex"

    aput-object v2, v1, v0

    const/16 v0, 0x2e

    const-string v2, "-webkit-sticky"

    aput-object v2, v1, v0

    const/16 v0, 0x2f

    const-string v2, "above"

    aput-object v2, v1, v0

    const/16 v0, 0x30

    const-string v2, "absolute"

    aput-object v2, v1, v0

    const/16 v0, 0x31

    const-string v2, "active"

    aput-object v2, v1, v0

    const/16 v0, 0x32

    const-string v2, "after-edge"

    aput-object v2, v1, v0

    const/16 v0, 0x33

    const-string v2, "all"

    aput-object v2, v1, v0

    const/16 v0, 0x34

    const-string v2, "alphabetic"

    aput-object v2, v1, v0

    const/16 v0, 0x35

    const-string v2, "always"

    aput-object v2, v1, v0

    const/16 v0, 0x36

    const-string v2, "angle"

    aput-object v2, v1, v0

    const/16 v0, 0x37

    const-string v2, "armenian"

    aput-object v2, v1, v0

    const/16 v0, 0x38

    const-string v2, "auto"

    aput-object v2, v1, v0

    const/16 v0, 0x39

    const-string v2, "avoid"

    aput-object v2, v1, v0

    const/16 v0, 0x3a

    const-string v2, "avoid-column"

    aput-object v2, v1, v0

    const/16 v0, 0x3b

    const-string v2, "avoid-page"

    aput-object v2, v1, v0

    const/16 v0, 0x3c

    const-string v2, "balance"

    aput-object v2, v1, v0

    const/16 v0, 0x3d

    const-string v2, "baseline"

    aput-object v2, v1, v0

    const/16 v0, 0x3e

    const-string v2, "before-edge"

    aput-object v2, v1, v0

    const/16 v0, 0x3f

    const-string v2, "below"

    aput-object v2, v1, v0

    const/16 v0, 0x40

    const-string v2, "bevel"

    aput-object v2, v1, v0

    const/16 v0, 0x41

    const-string v2, "bidi-override"

    aput-object v2, v1, v0

    const/16 v0, 0x42

    const-string v2, "block"

    aput-object v2, v1, v0

    const/16 v0, 0x43

    const-string v2, "block-axis"

    aput-object v2, v1, v0

    const/16 v0, 0x44

    const-string v2, "block-line-height"

    aput-object v2, v1, v0

    const/16 v0, 0x45

    const-string v2, "border-box"

    aput-object v2, v1, v0

    const/16 v0, 0x46

    const-string v2, "both"

    aput-object v2, v1, v0

    const/16 v0, 0x47

    const-string v2, "bottom"

    aput-object v2, v1, v0

    const/16 v0, 0x48

    const-string v2, "box-decoration"

    aput-object v2, v1, v0

    const/16 v0, 0x49

    const-string v2, "break-all"

    aput-object v2, v1, v0

    const/16 v0, 0x4a

    const-string v2, "break-word"

    aput-object v2, v1, v0

    const/16 v0, 0x4b

    const-string v2, "bt-lr"

    aput-object v2, v1, v0

    const/16 v0, 0x4c

    const-string v2, "bt-rl"

    aput-object v2, v1, v0

    const/16 v0, 0x4d

    const-string v2, "butt"

    aput-object v2, v1, v0

    const/16 v0, 0x4e

    const-string v2, "button"

    aput-object v2, v1, v0

    const/16 v0, 0x4f

    const-string v2, "button-arrow-down"

    aput-object v2, v1, v0

    const/16 v0, 0x50

    const-string v2, "button-arrow-next"

    aput-object v2, v1, v0

    const/16 v0, 0x51

    const-string v2, "button-arrow-previous"

    aput-object v2, v1, v0

    const/16 v0, 0x52

    const-string v2, "button-arrow-up"

    aput-object v2, v1, v0

    const/16 v0, 0x53

    const-string v2, "button-bevel"

    aput-object v2, v1, v0

    const/16 v0, 0x54

    const-string v2, "button-focus"

    aput-object v2, v1, v0

    const/16 v0, 0x55

    const-string v2, "capitalize"

    aput-object v2, v1, v0

    const/16 v0, 0x56

    const-string v2, "caps-height"

    aput-object v2, v1, v0

    const/16 v0, 0x57

    const-string v2, "caps-lock-indicator"

    aput-object v2, v1, v0

    const/16 v0, 0x58

    const-string v2, "caption"

    aput-object v2, v1, v0

    const/16 v0, 0x59

    const-string v2, "caret"

    aput-object v2, v1, v0

    const/16 v0, 0x5a

    const-string v2, "center"

    aput-object v2, v1, v0

    const/16 v0, 0x5b

    const-string v2, "central"

    aput-object v2, v1, v0

    const/16 v0, 0x5c

    const-string v2, "checkbox"

    aput-object v2, v1, v0

    const/16 v0, 0x5d

    const-string v2, "checkbox-container"

    aput-object v2, v1, v0

    const/16 v0, 0x5e

    const-string v2, "checkbox-group"

    aput-object v2, v1, v0

    const/16 v0, 0x5f

    const-string v2, "checkbox-label"

    aput-object v2, v1, v0

    const/16 v0, 0x60

    const-string v2, "checkmenuitem"

    aput-object v2, v1, v0

    const/16 v0, 0x61

    const-string v2, "circle"

    aput-object v2, v1, v0

    const/16 v0, 0x62

    const-string v2, "clone"

    aput-object v2, v1, v0

    const/16 v0, 0x63

    const-string v2, "closed"

    aput-object v2, v1, v0

    const/16 v0, 0x64

    const-string v2, "code"

    aput-object v2, v1, v0

    const/16 v0, 0x65

    const-string v2, "collapse"

    aput-object v2, v1, v0

    const/16 v0, 0x66

    const-string v2, "column"

    aput-object v2, v1, v0

    const/16 v0, 0x67

    const-string v2, "column-reverse"

    aput-object v2, v1, v0

    const/16 v0, 0x68

    const-string v2, "columns"

    aput-object v2, v1, v0

    const/16 v0, 0x69

    const-string v2, "combo-box"

    aput-object v2, v1, v0

    const/16 v0, 0x6a

    const-string v2, "consider-shifts"

    aput-object v2, v1, v0

    const/16 v0, 0x6b

    const-string v2, "contain"

    aput-object v2, v1, v0

    const/16 v0, 0x6c

    const-string v2, "contain-floats"

    aput-object v2, v1, v0

    const/16 v0, 0x6d

    const-string v2, "content-box"

    aput-object v2, v1, v0

    const/16 v0, 0x6e

    const-string v2, "contents"

    aput-object v2, v1, v0

    const/16 v0, 0x6f

    const-string v2, "continuous"

    aput-object v2, v1, v0

    const/16 v0, 0x70

    const-string v2, "cover"

    aput-object v2, v1, v0

    const/16 v0, 0x71

    const-string v2, "crispEdges"

    aput-object v2, v1, v0

    const/16 v0, 0x72

    const-string v2, "cue-after"

    aput-object v2, v1, v0

    const/16 v0, 0x73

    const-string v2, "cue-before"

    aput-object v2, v1, v0

    const/16 v0, 0x74

    const-string v2, "decimal"

    aput-object v2, v1, v0

    const/16 v0, 0x75

    const-string v2, "decimal-leading-zero"

    aput-object v2, v1, v0

    const/16 v0, 0x76

    const-string v2, "default-button"

    aput-object v2, v1, v0

    const/16 v0, 0x77

    const-string v2, "desktop"

    aput-object v2, v1, v0

    const/16 v0, 0x78

    const-string v2, "dialog"

    aput-object v2, v1, v0

    const/16 v0, 0x79

    const-string v2, "digits"

    aput-object v2, v1, v0

    const/16 v0, 0x7a

    const-string v2, "disabled"

    aput-object v2, v1, v0

    const/16 v0, 0x7b

    const-string v2, "disc"

    aput-object v2, v1, v0

    const/16 v0, 0x7c

    const-string v2, "disregard-shifts"

    aput-object v2, v1, v0

    const/16 v0, 0x7d

    const-string v2, "distribute"

    aput-object v2, v1, v0

    const/16 v0, 0x7e

    const-string v2, "document"

    aput-object v2, v1, v0

    const/16 v0, 0x7f

    const-string v2, "dualbutton"

    aput-object v2, v1, v0

    const/16 v0, 0x80

    const-string v2, "edges"

    aput-object v2, v1, v0

    const/16 v0, 0x81

    const-string v2, "embed"

    aput-object v2, v1, v0

    const/16 v0, 0x82

    const-string v2, "end"

    aput-object v2, v1, v0

    const/16 v0, 0x83

    const-string v2, "evenodd"

    aput-object v2, v1, v0

    const/16 v0, 0x84

    const-string v2, "exclude-ruby"

    aput-object v2, v1, v0

    const/16 v0, 0x85

    const-string v2, "field"

    aput-object v2, v1, v0

    const/16 v0, 0x86

    const-string v2, "fill"

    aput-object v2, v1, v0

    const/16 v0, 0x87

    const-string v2, "fixed"

    aput-object v2, v1, v0

    const/16 v0, 0x88

    const-string v2, "flex"

    aput-object v2, v1, v0

    const/16 v0, 0x89

    const-string v2, "flex-end"

    aput-object v2, v1, v0

    const/16 v0, 0x8a

    const-string v2, "flex-start"

    aput-object v2, v1, v0

    const/16 v0, 0x8b

    const-string v2, "geometricPrecision"

    aput-object v2, v1, v0

    const/16 v0, 0x8c

    const-string v2, "georgian"

    aput-object v2, v1, v0

    const/16 v0, 0x8d

    const-string v2, "grid"

    aput-object v2, v1, v0

    const/16 v0, 0x8e

    const-string v2, "grid-height"

    aput-object v2, v1, v0

    const/16 v0, 0x8f

    const-string v2, "groupbox"

    aput-object v2, v1, v0

    const/16 v0, 0x90

    const-string v2, "hanging"

    aput-object v2, v1, v0

    const/16 v0, 0x91

    const-string v2, "hidden"

    aput-object v2, v1, v0

    const/16 v0, 0x92

    const-string v2, "hide"

    aput-object v2, v1, v0

    const/16 v0, 0x93

    const-string v2, "higher"

    aput-object v2, v1, v0

    const/16 v0, 0x94

    const-string v2, "horizontal"

    aput-object v2, v1, v0

    const/16 v0, 0x95

    const-string v2, "horizontal-tb"

    aput-object v2, v1, v0

    const/16 v0, 0x96

    const-string v2, "hyperlink"

    aput-object v2, v1, v0

    const/16 v0, 0x97

    const-string v2, "icon"

    aput-object v2, v1, v0

    const/16 v0, 0x98

    const-string v2, "ideographic"

    aput-object v2, v1, v0

    const/16 v0, 0x99

    const-string v2, "inactive"

    aput-object v2, v1, v0

    const/16 v0, 0x9a

    const-string v2, "include-ruby"

    aput-object v2, v1, v0

    const/16 v0, 0x9b

    const-string v2, "inherit"

    aput-object v2, v1, v0

    const/16 v0, 0x9c

    const-string v2, "initial"

    aput-object v2, v1, v0

    const/16 v0, 0x9d

    const-string v2, "ink"

    aput-object v2, v1, v0

    const/16 v0, 0x9e

    const-string v2, "inline"

    aput-object v2, v1, v0

    const/16 v0, 0x9f

    const-string v2, "inline-axis"

    aput-object v2, v1, v0

    const/16 v0, 0xa0

    const-string v2, "inline-block"

    aput-object v2, v1, v0

    const/16 v0, 0xa1

    const-string v2, "inline-flex"

    aput-object v2, v1, v0

    const/16 v0, 0xa2

    const-string v2, "inline-grid"

    aput-object v2, v1, v0

    const/16 v0, 0xa3

    const-string v2, "inline-line-height"

    aput-object v2, v1, v0

    const/16 v0, 0xa4

    const-string v2, "inline-table"

    aput-object v2, v1, v0

    const/16 v0, 0xa5

    const-string v2, "inside"

    aput-object v2, v1, v0

    const/16 v0, 0xa6

    const-string v2, "inter-cluster"

    aput-object v2, v1, v0

    const/16 v0, 0xa7

    const-string v2, "inter-ideograph"

    aput-object v2, v1, v0

    const/16 v0, 0xa8

    const-string v2, "inter-word"

    aput-object v2, v1, v0

    const/16 v0, 0xa9

    const-string v2, "invert"

    aput-object v2, v1, v0

    const/16 v0, 0xaa

    const-string v2, "isolate"

    aput-object v2, v1, v0

    const/16 v0, 0xab

    const-string v2, "isolate-override"

    aput-object v2, v1, v0

    const/16 v0, 0xac

    const-string v2, "justify"

    aput-object v2, v1, v0

    const/16 v0, 0xad

    const-string v2, "kashida"

    aput-object v2, v1, v0

    const/16 v0, 0xae

    const-string v2, "keep-all"

    aput-object v2, v1, v0

    const/16 v0, 0xaf

    const-string v2, "last"

    aput-object v2, v1, v0

    const/16 v0, 0xb0

    const-string v2, "layer"

    aput-object v2, v1, v0

    const/16 v0, 0xb1

    const-string v2, "left"

    aput-object v2, v1, v0

    const/16 v0, 0xb2

    const-string v2, "level"

    aput-object v2, v1, v0

    const/16 v0, 0xb3

    const-string v2, "line"

    aput-object v2, v1, v0

    const/16 v0, 0xb4

    const-string v2, "linearRGB"

    aput-object v2, v1, v0

    const/16 v0, 0xb5

    const-string v2, "list-item"

    aput-object v2, v1, v0

    const/16 v0, 0xb6

    const-string v2, "list-menu"

    aput-object v2, v1, v0

    const/16 v0, 0xb7

    const-string v2, "listbox"

    aput-object v2, v1, v0

    const/16 v0, 0xb8

    const-string v2, "listitem"

    aput-object v2, v1, v0

    const/16 v0, 0xb9

    const-string v2, "loose"

    aput-object v2, v1, v0

    const/16 v0, 0xba

    const-string v2, "lower"

    aput-object v2, v1, v0

    const/16 v0, 0xbb

    const-string v2, "lower-alpha"

    aput-object v2, v1, v0

    const/16 v0, 0xbc

    const-string v2, "lower-greek"

    aput-object v2, v1, v0

    const/16 v0, 0xbd

    const-string v2, "lower-latin"

    aput-object v2, v1, v0

    const/16 v0, 0xbe

    const-string v2, "lower-roman"

    aput-object v2, v1, v0

    const/16 v0, 0xbf

    const-string v2, "lowercase"

    aput-object v2, v1, v0

    const/16 v0, 0xc0

    const-string v2, "lr"

    aput-object v2, v1, v0

    const/16 v0, 0xc1

    const-string v2, "lr-bt"

    aput-object v2, v1, v0

    const/16 v0, 0xc2

    const-string v2, "lr-tb"

    aput-object v2, v1, v0

    const/16 v0, 0xc3

    const-string v2, "ltr"

    aput-object v2, v1, v0

    const/16 v0, 0xc4

    const-string v2, "manipulation"

    aput-object v2, v1, v0

    const/16 v0, 0xc5

    const-string v2, "manual"

    aput-object v2, v1, v0

    const/16 v0, 0xc6

    const-string v2, "match-parent"

    aput-object v2, v1, v0

    const/16 v0, 0xc7

    const-string v2, "mathematical"

    aput-object v2, v1, v0

    const/16 v0, 0xc8

    const-string v2, "max-height"

    aput-object v2, v1, v0

    const/16 v0, 0xc9

    const-string v2, "media-fullscreen-button"

    aput-object v2, v1, v0

    const/16 v0, 0xca

    const-string v2, "media-mute-button"

    aput-object v2, v1, v0

    const/16 v0, 0xcb

    const-string v2, "media-play-button"

    aput-object v2, v1, v0

    const/16 v0, 0xcc

    const-string v2, "media-seek-back-button"

    aput-object v2, v1, v0

    const/16 v0, 0xcd

    const-string v2, "media-seek-forward-button"

    aput-object v2, v1, v0

    const/16 v0, 0xce

    const-string v2, "media-slider"

    aput-object v2, v1, v0

    const/16 v0, 0xcf

    const-string v2, "media-sliderthumb"

    aput-object v2, v1, v0

    const/16 v0, 0xd0

    const-string v2, "meet"

    aput-object v2, v1, v0

    const/16 v0, 0xd1

    const-string v2, "menu"

    aput-object v2, v1, v0

    const/16 v0, 0xd2

    const-string v2, "menu-item"

    aput-object v2, v1, v0

    const/16 v0, 0xd3

    const-string v2, "menuarrow"

    aput-object v2, v1, v0

    const/16 v0, 0xd4

    const-string v2, "menubar"

    aput-object v2, v1, v0

    const/16 v0, 0xd5

    const-string v2, "menucheckbox"

    aput-object v2, v1, v0

    const/16 v0, 0xd6

    const-string v2, "menuimage"

    aput-object v2, v1, v0

    const/16 v0, 0xd7

    const-string v2, "menuitem"

    aput-object v2, v1, v0

    const/16 v0, 0xd8

    const-string v2, "menuitemtext"

    aput-object v2, v1, v0

    const/16 v0, 0xd9

    const-string v2, "menulist"

    aput-object v2, v1, v0

    const/16 v0, 0xda

    const-string v2, "menulist-button"

    aput-object v2, v1, v0

    const/16 v0, 0xdb

    const-string v2, "menulist-text"

    aput-object v2, v1, v0

    const/16 v0, 0xdc

    const-string v2, "menulist-textfield"

    aput-object v2, v1, v0

    const/16 v0, 0xdd

    const-string v2, "menupopup"

    aput-object v2, v1, v0

    const/16 v0, 0xde

    const-string v2, "menuradio"

    aput-object v2, v1, v0

    const/16 v0, 0xdf

    const-string v2, "menuseparator"

    aput-object v2, v1, v0

    const/16 v0, 0xe0

    const-string v2, "message-box"

    aput-object v2, v1, v0

    const/16 v0, 0xe1

    const-string v2, "meterbar"

    aput-object v2, v1, v0

    const/16 v0, 0xe2

    const-string v2, "meterchunk"

    aput-object v2, v1, v0

    const/16 v0, 0xe3

    const-string v2, "middle"

    aput-object v2, v1, v0

    const/16 v0, 0xe4

    const-string v2, "miter"

    aput-object v2, v1, v0

    const/16 v0, 0xe5

    const-string v2, "multiple"

    aput-object v2, v1, v0

    const/16 v0, 0xe6

    const-string v2, "no-change"

    aput-object v2, v1, v0

    const/16 v0, 0xe7

    const-string v2, "no-limit"

    aput-object v2, v1, v0

    const/16 v0, 0xe8

    const-string v2, "none"

    aput-object v2, v1, v0

    const/16 v0, 0xe9

    const-string v2, "nonzero"

    aput-object v2, v1, v0

    const/16 v0, 0xea

    const-string v2, "normal"

    aput-object v2, v1, v0

    const/16 v0, 0xeb

    const-string v2, "nowrap"

    aput-object v2, v1, v0

    const/16 v0, 0xec

    const-string v2, "objects"

    aput-object v2, v1, v0

    const/16 v0, 0xed

    const-string v2, "once"

    aput-object v2, v1, v0

    const/16 v0, 0xee

    const-string v2, "open"

    aput-object v2, v1, v0

    const/16 v0, 0xef

    const-string v2, "optimizeLegibility"

    aput-object v2, v1, v0

    const/16 v0, 0xf0

    const-string v2, "optimizeQuality"

    aput-object v2, v1, v0

    const/16 v0, 0xf1

    const-string v2, "optimizeSpeed"

    aput-object v2, v1, v0

    const/16 v0, 0xf2

    const-string v2, "outline-tree"

    aput-object v2, v1, v0

    const/16 v0, 0xf3

    const-string v2, "outside"

    aput-object v2, v1, v0

    const/16 v0, 0xf4

    const-string v2, "page"

    aput-object v2, v1, v0

    const/16 v0, 0xf5

    const-string v2, "painted"

    aput-object v2, v1, v0

    const/16 v0, 0xf6

    const-string v2, "pan-down"

    aput-object v2, v1, v0

    const/16 v0, 0xf7

    const-string v2, "pan-left"

    aput-object v2, v1, v0

    const/16 v0, 0xf8

    const-string v2, "pan-right"

    aput-object v2, v1, v0

    const/16 v0, 0xf9

    const-string v2, "pan-up"

    aput-object v2, v1, v0

    const/16 v0, 0xfa

    const-string v2, "pan-x"

    aput-object v2, v1, v0

    const/16 v0, 0xfb

    const-string v2, "pan-y"

    aput-object v2, v1, v0

    const/16 v0, 0xfc

    const-string v2, "password"

    aput-object v2, v1, v0

    const/16 v0, 0xfd

    const-string v2, "plaintext"

    aput-object v2, v1, v0

    const/16 v0, 0xfe

    const-string v2, "pop-up-menu"

    aput-object v2, v1, v0

    const/16 v0, 0xff

    const-string v2, "pre"

    aput-object v2, v1, v0

    const/16 v0, 0x100

    const-string v2, "pre-line"

    aput-object v2, v1, v0

    const/16 v0, 0x101

    const-string v2, "pre-wrap"

    aput-object v2, v1, v0

    const/16 v0, 0x102

    const-string v2, "progressbar"

    aput-object v2, v1, v0

    const/16 v0, 0x103

    const-string v2, "progressbar-vertical"

    aput-object v2, v1, v0

    const/16 v0, 0x104

    const-string v2, "progresschunk"

    aput-object v2, v1, v0

    const/16 v0, 0x105

    const-string v2, "progresschunk-vertical"

    aput-object v2, v1, v0

    const/16 v0, 0x106

    const-string v2, "pull-down-menu"

    aput-object v2, v1, v0

    const/16 v0, 0x107

    const-string v2, "push-button"

    aput-object v2, v1, v0

    const/16 v0, 0x108

    const-string v2, "radio"

    aput-object v2, v1, v0

    const/16 v0, 0x109

    const-string v2, "radio-button"

    aput-object v2, v1, v0

    const/16 v0, 0x10a

    const-string v2, "radio-container"

    aput-object v2, v1, v0

    const/16 v0, 0x10b

    const-string v2, "radio-group"

    aput-object v2, v1, v0

    const/16 v0, 0x10c

    const-string v2, "radio-label"

    aput-object v2, v1, v0

    const/16 v0, 0x10d

    const-string v2, "radiomenuitem"

    aput-object v2, v1, v0

    const/16 v0, 0x10e

    const-string v2, "range"

    aput-object v2, v1, v0

    const/16 v0, 0x10f

    const-string v2, "range-thumb"

    aput-object v2, v1, v0

    const/16 v0, 0x110

    const-string v2, "read-only"

    aput-object v2, v1, v0

    const/16 v0, 0x111

    const-string v2, "read-write"

    aput-object v2, v1, v0

    const/16 v0, 0x112

    const-string v2, "relative"

    aput-object v2, v1, v0

    const/16 v0, 0x113

    const-string v2, "reset-size"

    aput-object v2, v1, v0

    const/16 v0, 0x114

    const-string v2, "resizer"

    aput-object v2, v1, v0

    const/16 v0, 0x115

    const-string v2, "resizerpanel"

    aput-object v2, v1, v0

    const/16 v0, 0x116

    const-string v2, "reverse"

    aput-object v2, v1, v0

    const/16 v0, 0x117

    const-string v2, "right"

    aput-object v2, v1, v0

    const/16 v0, 0x118

    const-string v2, "rl"

    aput-object v2, v1, v0

    const/16 v0, 0x119

    const-string v2, "rl-bt"

    aput-object v2, v1, v0

    const/16 v0, 0x11a

    const-string v2, "rl-tb"

    aput-object v2, v1, v0

    const/16 v0, 0x11b

    const-string v2, "round"

    aput-object v2, v1, v0

    const/16 v0, 0x11c

    const-string v2, "row"

    aput-object v2, v1, v0

    const/16 v0, 0x11d

    const-string v2, "row-reverse"

    aput-object v2, v1, v0

    const/16 v0, 0x11e

    const-string v2, "rows"

    aput-object v2, v1, v0

    const/16 v0, 0x11f

    const-string v2, "rtl"

    aput-object v2, v1, v0

    const/16 v0, 0x120

    const-string v2, "ruby"

    aput-object v2, v1, v0

    const/16 v0, 0x121

    const-string v2, "ruby-base"

    aput-object v2, v1, v0

    const/16 v0, 0x122

    const-string v2, "ruby-base-container"

    aput-object v2, v1, v0

    const/16 v0, 0x123

    const-string v2, "ruby-text"

    aput-object v2, v1, v0

    const/16 v0, 0x124

    const-string v2, "ruby-text-container"

    aput-object v2, v1, v0

    const/16 v0, 0x125

    const-string v2, "run-in"

    aput-object v2, v1, v0

    const/16 v0, 0x126

    const-string v2, "sRGB"

    aput-object v2, v1, v0

    const/16 v0, 0x127

    const-string v2, "scale-down"

    aput-object v2, v1, v0

    const/16 v0, 0x128

    const-string v2, "scale-horizontal"

    aput-object v2, v1, v0

    const/16 v0, 0x129

    const-string v2, "scale-vertical"

    aput-object v2, v1, v0

    const/16 v0, 0x12a

    const-string v2, "scalethumb-horizontal"

    aput-object v2, v1, v0

    const/16 v0, 0x12b

    const-string v2, "scalethumb-vertical"

    aput-object v2, v1, v0

    const/16 v0, 0x12c

    const-string v2, "scalethumbend"

    aput-object v2, v1, v0

    const/16 v0, 0x12d

    const-string v2, "scalethumbstart"

    aput-object v2, v1, v0

    const/16 v0, 0x12e

    const-string v2, "scalethumbtick"

    aput-object v2, v1, v0

    const/16 v0, 0x12f

    const-string v2, "scroll"

    aput-object v2, v1, v0

    const/16 v0, 0x130

    const-string v2, "scrollbarbutton-down"

    aput-object v2, v1, v0

    const/16 v0, 0x131

    const-string v2, "scrollbarbutton-left"

    aput-object v2, v1, v0

    const/16 v0, 0x132

    const-string v2, "scrollbarbutton-right"

    aput-object v2, v1, v0

    const/16 v0, 0x133

    const-string v2, "scrollbarbutton-up"

    aput-object v2, v1, v0

    const/16 v0, 0x134

    const-string v2, "scrollbargripper-horizontal"

    aput-object v2, v1, v0

    const/16 v0, 0x135

    const-string v2, "scrollbargripper-vertical"

    aput-object v2, v1, v0

    const/16 v0, 0x136

    const-string v2, "scrollbarthumb-horizontal"

    aput-object v2, v1, v0

    const/16 v0, 0x137

    const-string v2, "scrollbarthumb-vertical"

    aput-object v2, v1, v0

    const/16 v0, 0x138

    const-string v2, "scrollbartrack-horizontal"

    aput-object v2, v1, v0

    const/16 v0, 0x139

    const-string v2, "scrollbartrack-vertical"

    aput-object v2, v1, v0

    const/16 v0, 0x13a

    const-string v2, "searchfield"

    aput-object v2, v1, v0

    const/16 v0, 0x13b

    const-string v2, "searchfield-cancel-button"

    aput-object v2, v1, v0

    const/16 v0, 0x13c

    const-string v2, "searchfield-decoration"

    aput-object v2, v1, v0

    const/16 v0, 0x13d

    const-string v2, "searchfield-results-button"

    aput-object v2, v1, v0

    const/16 v0, 0x13e

    const-string v2, "searchfield-results-decoration"

    aput-object v2, v1, v0

    const/16 v0, 0x13f

    const-string v2, "separate"

    aput-object v2, v1, v0

    const/16 v0, 0x140

    const-string v2, "separator"

    aput-object v2, v1, v0

    const/16 v0, 0x141

    const-string v2, "sheet"

    aput-object v2, v1, v0

    const/16 v0, 0x142

    const-string v2, "show"

    aput-object v2, v1, v0

    const/16 v0, 0x143

    const-string v2, "signature"

    aput-object v2, v1, v0

    const/16 v0, 0x144

    const-string v2, "single"

    aput-object v2, v1, v0

    const/16 v0, 0x145

    const-string v2, "slice"

    aput-object v2, v1, v0

    const/16 v0, 0x146

    const-string v2, "slider-horizontal"

    aput-object v2, v1, v0

    const/16 v0, 0x147

    const-string v2, "slider-vertical"

    aput-object v2, v1, v0

    const/16 v0, 0x148

    const-string v2, "sliderthumb-horizontal"

    aput-object v2, v1, v0

    const/16 v0, 0x149

    const-string v2, "sliderthumb-vertical"

    aput-object v2, v1, v0

    const/16 v0, 0x14a

    const-string v2, "small-caption"

    aput-object v2, v1, v0

    const/16 v0, 0x14b

    const-string v2, "space-around"

    aput-object v2, v1, v0

    const/16 v0, 0x14c

    const-string v2, "space-between"

    aput-object v2, v1, v0

    const/16 v0, 0x14d

    const-string v2, "space-evenly"

    aput-object v2, v1, v0

    const/16 v0, 0x14e

    const-string v2, "spaces"

    aput-object v2, v1, v0

    const/16 v0, 0x14f

    const-string v2, "spell-out"

    aput-object v2, v1, v0

    const/16 v0, 0x150

    const-string v2, "spinner"

    aput-object v2, v1, v0

    const/16 v0, 0x151

    const-string v2, "spinner-downbutton"

    aput-object v2, v1, v0

    const/16 v0, 0x152

    const-string v2, "spinner-textfield"

    aput-object v2, v1, v0

    const/16 v0, 0x153

    const-string v2, "spinner-upbutton"

    aput-object v2, v1, v0

    const/16 v0, 0x154

    const-string v2, "splitter"

    aput-object v2, v1, v0

    const/16 v0, 0x155

    const-string v2, "square"

    aput-object v2, v1, v0

    const/16 v0, 0x156

    const-string v2, "square-button"

    aput-object v2, v1, v0

    const/16 v0, 0x157

    const-string v2, "start"

    aput-object v2, v1, v0

    const/16 v0, 0x158

    const-string v2, "static"

    aput-object v2, v1, v0

    const/16 v0, 0x159

    const-string v2, "status-bar"

    aput-object v2, v1, v0

    const/16 v0, 0x15a

    const-string v2, "statusbar"

    aput-object v2, v1, v0

    const/16 v0, 0x15b

    const-string v2, "statusbarpanel"

    aput-object v2, v1, v0

    const/16 v0, 0x15c

    const-string v2, "sticky"

    aput-object v2, v1, v0

    const/16 v0, 0x15d

    const-string v2, "stretch"

    aput-object v2, v1, v0

    const/16 v0, 0x15e

    const-string v2, "strict"

    aput-object v2, v1, v0

    const/16 v0, 0x15f

    const-string v2, "stroke"

    aput-object v2, v1, v0

    const/16 v0, 0x160

    const-string v2, "sub"

    aput-object v2, v1, v0

    const/16 v0, 0x161

    const-string v2, "super"

    aput-object v2, v1, v0

    const/16 v0, 0x162

    const-string v2, "tab"

    aput-object v2, v1, v0

    const/16 v0, 0x163

    const-string v2, "tab-scroll-arrow-back"

    aput-object v2, v1, v0

    const/16 v0, 0x164

    const-string v2, "tab-scroll-arrow-forward"

    aput-object v2, v1, v0

    const/16 v0, 0x165

    const-string v2, "table"

    aput-object v2, v1, v0

    const/16 v0, 0x166

    const-string v2, "table-caption"

    aput-object v2, v1, v0

    const/16 v0, 0x167

    const-string v2, "table-cell"

    aput-object v2, v1, v0

    const/16 v0, 0x168

    const-string v2, "table-column"

    aput-object v2, v1, v0

    const/16 v0, 0x169

    const-string v2, "table-column-group"

    aput-object v2, v1, v0

    const/16 v0, 0x16a

    const-string v2, "table-footer-group"

    aput-object v2, v1, v0

    const/16 v0, 0x16b

    const-string v2, "table-header-group"

    aput-object v2, v1, v0

    const/16 v0, 0x16c

    const-string v2, "table-row"

    aput-object v2, v1, v0

    const/16 v0, 0x16d

    const-string v2, "table-row-group"

    aput-object v2, v1, v0

    const/16 v0, 0x16e

    const-string v2, "tabpanel"

    aput-object v2, v1, v0

    const/16 v0, 0x16f

    const-string v2, "tabpanels"

    aput-object v2, v1, v0

    const/16 v0, 0x170

    const-string v2, "tb"

    aput-object v2, v1, v0

    const/16 v0, 0x171

    const-string v2, "tb-lr"

    aput-object v2, v1, v0

    const/16 v0, 0x172

    const-string v2, "tb-rl"

    aput-object v2, v1, v0

    const/16 v0, 0x173

    const-string v2, "text"

    aput-object v2, v1, v0

    const/16 v0, 0x174

    const-string v2, "text-after-edge"

    aput-object v2, v1, v0

    const/16 v0, 0x175

    const-string v2, "text-before-edge"

    aput-object v2, v1, v0

    const/16 v0, 0x176

    const-string v2, "text-bottom"

    aput-object v2, v1, v0

    const/16 v0, 0x177

    const-string v2, "text-top"

    aput-object v2, v1, v0

    const/16 v0, 0x178

    const-string v2, "textarea"

    aput-object v2, v1, v0

    const/16 v0, 0x179

    const-string v2, "textfield"

    aput-object v2, v1, v0

    const/16 v0, 0x17a

    const-string v2, "textfield-multiline"

    aput-object v2, v1, v0

    const/16 v0, 0x17b

    const-string v2, "toolbar"

    aput-object v2, v1, v0

    const/16 v0, 0x17c

    const-string v2, "toolbarbutton"

    aput-object v2, v1, v0

    const/16 v0, 0x17d

    const-string v2, "toolbarbutton-dropdown"

    aput-object v2, v1, v0

    const/16 v0, 0x17e

    const-string v2, "toolbargripper"

    aput-object v2, v1, v0

    const/16 v0, 0x17f

    const-string v2, "toolbox"

    aput-object v2, v1, v0

    const/16 v0, 0x180

    const-string v2, "tooltip"

    aput-object v2, v1, v0

    const/16 v0, 0x181

    const-string v2, "top"

    aput-object v2, v1, v0

    const/16 v0, 0x182

    const-string v2, "treeheader"

    aput-object v2, v1, v0

    const/16 v0, 0x183

    const-string v2, "treeheadercell"

    aput-object v2, v1, v0

    const/16 v0, 0x184

    const-string v2, "treeheadersortarrow"

    aput-object v2, v1, v0

    const/16 v0, 0x185

    const-string v2, "treeitem"

    aput-object v2, v1, v0

    const/16 v0, 0x186

    const-string v2, "treeline"

    aput-object v2, v1, v0

    const/16 v0, 0x187

    const-string v2, "treetwisty"

    aput-object v2, v1, v0

    const/16 v0, 0x188

    const-string v2, "treetwistyopen"

    aput-object v2, v1, v0

    const/16 v0, 0x189

    const-string v2, "treeview"

    aput-object v2, v1, v0

    const/16 v0, 0x18a

    const-string v2, "under"

    aput-object v2, v1, v0

    const/16 v0, 0x18b

    const-string v2, "unset"

    aput-object v2, v1, v0

    const/16 v0, 0x18c

    const-string v2, "upper-alpha"

    aput-object v2, v1, v0

    const/16 v0, 0x18d

    const-string v2, "upper-latin"

    aput-object v2, v1, v0

    const/16 v0, 0x18e

    const-string v2, "upper-roman"

    aput-object v2, v1, v0

    const/16 v0, 0x18f

    const-string v2, "uppercase"

    aput-object v2, v1, v0

    const/16 v0, 0x190

    const-string v2, "use-script"

    aput-object v2, v1, v0

    const/16 v0, 0x191

    const-string v2, "vertical"

    aput-object v2, v1, v0

    const/16 v0, 0x192

    const-string v2, "vertical-lr"

    aput-object v2, v1, v0

    const/16 v0, 0x193

    const-string v2, "vertical-rl"

    aput-object v2, v1, v0

    const/16 v0, 0x194

    const-string v2, "visible"

    aput-object v2, v1, v0

    const/16 v0, 0x195

    const-string v2, "visibleFill"

    aput-object v2, v1, v0

    const/16 v0, 0x196

    const-string v2, "visiblePainted"

    aput-object v2, v1, v0

    const/16 v0, 0x197

    const-string v2, "visibleStroke"

    aput-object v2, v1, v0

    const/16 v0, 0x198

    const-string v2, "window"

    aput-object v2, v1, v0

    const/16 v0, 0x199

    const-string v2, "workspace"

    aput-object v2, v1, v0

    const/16 v0, 0x19a

    const-string v2, "wrap"

    aput-object v2, v1, v0

    const/16 v0, 0x19b

    const-string v2, "wrap-reverse"

    aput-object v2, v1, v0

    const/16 v0, 0x19c

    const-string v2, "write-only"

    aput-object v2, v1, v0

    .line 536
    sput-object v1, Ltextwarrior/KeywordsBox;->cssValues:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
