.class public LExtensions/CRunparser;
.super LExtensions/CRunExtension;
.source "CRunparser.java"


# static fields
.field static final ACT_ADDDELIM:I = 0x6

.field static final ACT_APPENDFROMFILE:I = 0x4

.field static final ACT_APPENDTOFILE:I = 0x3

.field static final ACT_CASEINSENSITIVE:I = 0x12

.field static final ACT_CASESENSITIVE:I = 0x13

.field static final ACT_DELETEDELIM:I = 0x9

.field static final ACT_DELETEDELIMINDEX:I = 0x8

.field static final ACT_LOADFROMCSV:I = 0xd

.field static final ACT_LOADFROMDYNAMICARRAY:I = 0x11

.field static final ACT_LOADFROMFILE:I = 0x2

.field static final ACT_LOADFROMINI:I = 0x17

.field static final ACT_LOADFROMMMFARRAY:I = 0xf

.field static final ACT_RESETDELIMS:I = 0x5

.field static final ACT_SAVEASCSV:I = 0xc

.field static final ACT_SAVEASDYNAMICARRAY:I = 0x10

.field static final ACT_SAVEASINI:I = 0x16

.field static final ACT_SAVEASMMFARRAY:I = 0xe

.field static final ACT_SAVETOFILE:I = 0x1

.field static final ACT_SEARCHLITERAL:I = 0x14

.field static final ACT_SEARCHWILDCARDS:I = 0x15

.field static final ACT_SETDEFDELIM:I = 0xb

.field static final ACT_SETDEFDELIMINDEX:I = 0xa

.field static final ACT_SETDELIM:I = 0x7

.field static final ACT_SETSTRING:I = 0x0

.field public static final CASE_INSENSITIVE:I = 0x0

.field static final CND_ISURLSAFE:I = 0x0

.field static final EXP_ASC:I = 0x11

.field static final EXP_ASCLIST:I = 0x12

.field static final EXP_CHR:I = 0x10

.field static final EXP_GETDEFDELIM:I = 0x16

.field static final EXP_GETDEFDELIMINDEX:I = 0x17

.field static final EXP_GETDELIM:I = 0x14

.field static final EXP_GETDELIMINDEX:I = 0x15

.field static final EXP_GETLENGTH:I = 0x1

.field static final EXP_GETMD5:I = 0x29

.field static final EXP_GETSTRING:I = 0x0

.field static final EXP_INDEXOFFIRSTSUB:I = 0x7

.field static final EXP_INDEXOFLASTSUB:I = 0x8

.field static final EXP_INDEXOFSUB:I = 0x6

.field static final EXP_INSERT:I = 0xb

.field static final EXP_LEFT:I = 0x2

.field static final EXP_LISTAPPEND:I = 0x1b

.field static final EXP_LISTCHANGEDELIMS:I = 0x26

.field static final EXP_LISTCONTAINS:I = 0x21

.field static final EXP_LISTCOUNT:I = 0x18

.field static final EXP_LISTDELETEAT:I = 0x22

.field static final EXP_LISTFIND:I = 0x20

.field static final EXP_LISTFIRST:I = 0x1e

.field static final EXP_LISTGETAT:I = 0x1d

.field static final EXP_LISTINSERTAT:I = 0x1a

.field static final EXP_LISTLAST:I = 0x1f

.field static final EXP_LISTPREPEND:I = 0x1c

.field static final EXP_LISTSETAT:I = 0x19

.field static final EXP_LISTSORTASC:I = 0x24

.field static final EXP_LISTSORTDESC:I = 0x25

.field static final EXP_LISTSWAP:I = 0x23

.field static final EXP_LOWERCASE:I = 0xe

.field static final EXP_MIDDLE:I = 0x4

.field static final EXP_NUMBEROFDELIMS:I = 0x13

.field static final EXP_NUMBEROFSUBS:I = 0x5

.field static final EXP_REMOVE:I = 0x9

.field static final EXP_REPLACE:I = 0xa

.field static final EXP_REVERSE:I = 0xc

.field static final EXP_RIGHT:I = 0x3

.field static final EXP_SETSTRING:I = 0x27

.field static final EXP_SETVALUE:I = 0x28

.field static final EXP_UPPERCASE:I = 0xd

.field static final EXP_URLENCODE:I = 0xf

.field public static final SEARCH_LITERAL:I


# instance fields
.field caseSensitive:Z

.field defaultDelim:Ljava/lang/String;

.field delims:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private enabled_perms:Z

.field private expRet:LExpressions/CValue;

.field source:Ljava/lang/String;

.field sourceToWork:Ljava/lang/String;

.field tokensE:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LExtensions/CRunparserElement;",
            ">;"
        }
    .end annotation
.end field

.field wildcards:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 130
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    const-string v0, ""

    .line 119
    iput-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    .line 120
    iput-object v0, p0, LExtensions/CRunparser;->sourceToWork:Ljava/lang/String;

    .line 123
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    .line 125
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    .line 131
    new-instance v0, LExpressions/CValue;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LExpressions/CValue;-><init>(I)V

    iput-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-void
.end method

.method private SP_addDelim(Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "delim"
        }
    .end annotation

    const-string v0, ""

    .line 687
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 689
    :goto_0
    iget-object v3, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 690
    iget-object v3, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 691
    invoke-virtual {p0, v3, p1, v0}, LExtensions/CRunparser;->getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    if-ltz v3, :cond_0

    const/4 v2, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-nez v2, :cond_2

    .line 696
    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 697
    invoke-virtual {p0}, LExtensions/CRunparser;->redoTokens()V

    .line 698
    iput-object p1, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    :cond_2
    return-void
.end method

.method private SP_appendFromFile(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 655
    iget-object v0, p0, LExtensions/CRunparser;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 656
    iget-boolean v0, p0, LExtensions/CRunparser;->enabled_perms:Z

    .line 657
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    .line 660
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    if-eqz v0, :cond_2

    .line 665
    invoke-direct {p0, p1, v2}, LExtensions/CRunparser;->loadParserFromFile(Ljava/lang/String;Z)V

    goto :goto_0

    .line 669
    :cond_2
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, LExtensions/CRunparser$4;

    invoke-direct {v2, p0, p1}, LExtensions/CRunparser$4;-><init>(LExtensions/CRunparser;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    :goto_0
    return-void
.end method

.method private SP_appendToFile(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 626
    iget-object v0, p0, LExtensions/CRunparser;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 627
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 630
    :cond_0
    invoke-static {p1}, LServices/CServices;->allowWriteFileMode(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 632
    invoke-direct {p0, p1, v0}, LExtensions/CRunparser;->saveParserToFile(Ljava/lang/String;Z)V

    goto :goto_0

    .line 636
    :cond_1
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, LExtensions/CRunparser$3;

    invoke-direct {v2, p0, p1}, LExtensions/CRunparser$3;-><init>(LExtensions/CRunparser;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    :goto_0
    return-void
.end method

.method private SP_asc(Ljava/lang/String;)LExpressions/CValue;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 1019
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1020
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 1022
    :try_start_0
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    .line 1023
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    .line 1024
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 1027
    :catch_0
    :cond_0
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_ascList(Ljava/lang/String;)LExpressions/CValue;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "delim"
        }
    .end annotation

    .line 1030
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1033
    :goto_0
    :try_start_0
    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 1034
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1035
    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_0

    .line 1036
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1039
    :cond_1
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1041
    :catch_0
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_chr(I)LExpressions/CValue;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 1011
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1013
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [C

    const/4 v2, 0x0

    int-to-char p1, p1

    aput-char p1, v1, v2

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    .line 1014
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1016
    :catch_0
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_deleteDelim(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "delim"
        }
    .end annotation

    const/4 v0, 0x0

    .line 727
    :goto_0
    iget-object v1, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 728
    iget-object v1, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 729
    iget-object p1, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 730
    iget-object p1, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_0

    .line 731
    iget-object p1, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    .line 733
    iput-object p1, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    .line 735
    :goto_1
    invoke-virtual {p0}, LExtensions/CRunparser;->redoTokens()V

    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private SP_deleteDelimIndex(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 716
    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 717
    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 718
    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 719
    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 721
    iput-object p1, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    .line 723
    :goto_0
    invoke-virtual {p0}, LExtensions/CRunparser;->redoTokens()V

    :cond_1
    return-void
.end method

.method private SP_getDefDelim()LExpressions/CValue;
    .locals 2

    .line 1062
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1063
    iget-object v0, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1064
    iget-object v1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1066
    :cond_0
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private SP_getDefDelimIndex()LExpressions/CValue;
    .locals 4

    .line 1069
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1070
    iget-object v0, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1071
    :goto_0
    iget-object v2, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1072
    iget-object v2, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1073
    iget-object v3, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    invoke-virtual {p0, v2, v3, v0}, LExtensions/CRunparser;->getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    if-ltz v2, :cond_0

    .line 1074
    iget-object v2, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {v2, v1}, LExpressions/CValue;->forceInt(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1078
    :cond_1
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private SP_getDelim(I)LExpressions/CValue;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "i"
        }
    .end annotation

    .line 1044
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    if-ltz p1, :cond_0

    .line 1045
    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 1046
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1049
    :cond_0
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_getDelimIndex(Ljava/lang/String;)LExpressions/CValue;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "delim"
        }
    .end annotation

    .line 1052
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1053
    :goto_0
    iget-object v2, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1054
    iget-object v2, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1055
    invoke-virtual {p0, v2, p1, v0}, LExtensions/CRunparser;->getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    if-ltz v2, :cond_0

    .line 1056
    iget-object v2, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {v2, v1}, LExpressions/CValue;->forceInt(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1059
    :cond_1
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_getMD5()LExpressions/CValue;
    .locals 6

    :try_start_0
    const-string v0, "MD5"

    .line 1366
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, ""

    if-eqz v0, :cond_0

    .line 1370
    invoke-virtual {v0}, Ljava/security/MessageDigest;->reset()V

    .line 1371
    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/security/MessageDigest;->update([B)V

    .line 1372
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 1373
    :goto_1
    array-length v4, v0

    if-ge v3, v4, :cond_0

    .line 1374
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    aget-byte v5, v0, v3

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v2

    const-string v5, "%02x"

    invoke-static {v5, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1377
    :cond_0
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1378
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private SP_indexOfFirstSub(Ljava/lang/String;)LExpressions/CValue;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sub"
        }
    .end annotation

    .line 904
    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    .line 905
    iget-boolean v1, p0, LExtensions/CRunparser;->caseSensitive:Z

    if-nez v1, :cond_0

    .line 906
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 907
    :cond_0
    iget-object v1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const/4 v2, 0x0

    invoke-virtual {p0, v0, p1, v2}, LExtensions/CRunparser;->getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v1, p1}, LExpressions/CValue;->forceInt(I)V

    .line 908
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_indexOfLastSub(Ljava/lang/String;)LExpressions/CValue;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sub"
        }
    .end annotation

    .line 911
    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_numberOfSubs(Ljava/lang/String;)LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 912
    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    .line 913
    iget-boolean v3, p0, LExtensions/CRunparser;->caseSensitive:Z

    if-nez v3, :cond_0

    .line 914
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 915
    :cond_0
    iget-object v3, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    sub-int/2addr v0, v1

    invoke-virtual {p0, v2, p1, v0}, LExtensions/CRunparser;->getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v3, p1}, LExpressions/CValue;->forceInt(I)V

    .line 916
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_indexOfSub(Ljava/lang/String;I)LExpressions/CValue;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "sub",
            "occurance"
        }
    .end annotation

    const/4 v0, 0x1

    .line 896
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 897
    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    .line 898
    iget-boolean v2, p0, LExtensions/CRunparser;->caseSensitive:Z

    if-nez v2, :cond_0

    .line 899
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 900
    :cond_0
    iget-object v2, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    sub-int/2addr p2, v0

    invoke-virtual {p0, v1, p1, p2}, LExtensions/CRunparser;->getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v2, p1}, LExpressions/CValue;->forceInt(I)V

    .line 901
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_insert(Ljava/lang/String;I)LExpressions/CValue;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "insert",
            "index"
        }
    .end annotation

    .line 975
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    const/4 v0, 0x1

    if-lt p2, v0, :cond_0

    .line 976
    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-gt p2, v1, :cond_0

    .line 977
    iget-object v1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    const/4 v4, 0x0

    sub-int/2addr p2, v0

    invoke-virtual {v3, v4, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 979
    :cond_0
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_left(I)LExpressions/CValue;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "i"
        }
    .end annotation

    .line 863
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    if-ltz p1, :cond_0

    .line 864
    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt p1, v0, :cond_0

    .line 865
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 867
    :cond_0
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_listChangeDelims(Ljava/lang/String;)LExpressions/CValue;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "changeDelim"
        }
    .end annotation

    .line 1317
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1318
    iget-object v0, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 1320
    :goto_0
    iget-object v3, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 1321
    iget-object v3, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LExtensions/CRunparserElement;

    if-nez v3, :cond_0

    goto/16 :goto_2

    .line 1325
    :cond_0
    iget v4, v3, LExtensions/CRunparserElement;->index:I

    iget-object v5, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v4, v5

    if-ltz v4, :cond_1

    .line 1326
    iget-object v5, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v6, v3, LExtensions/CRunparserElement;->index:I

    invoke-virtual {v5, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1327
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    if-nez v2, :cond_2

    .line 1330
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v5, v3, LExtensions/CRunparserElement;->index:I

    invoke-virtual {v1, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 1332
    :cond_2
    iget-object v4, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    add-int/lit8 v5, v2, -0x1

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LExtensions/CRunparserElement;

    .line 1333
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v4, v4, LExtensions/CRunparserElement;->endIndex:I

    iget v6, v3, LExtensions/CRunparserElement;->index:I

    invoke-virtual {v1, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1336
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v5, v3, LExtensions/CRunparserElement;->index:I

    iget v6, v3, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {v1, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1337
    iget-object v4, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ne v2, v4, :cond_4

    .line 1338
    iget-object v4, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v5, v3, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1339
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 1341
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v3, v3, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_4
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 1345
    :cond_5
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1347
    :cond_6
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_listContains(Ljava/lang/String;I)LExpressions/CValue;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "find",
            "occurance"
        }
    .end annotation

    .line 1153
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    if-lez p2, :cond_3

    .line 1154
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 1156
    :goto_0
    iget-object v3, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_3

    .line 1157
    iget-object v3, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LExtensions/CRunparserElement;

    if-nez v3, :cond_0

    goto :goto_1

    .line 1160
    :cond_0
    iget-object v3, v3, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    .line 1161
    iget-boolean v4, p0, LExtensions/CRunparser;->caseSensitive:Z

    if-nez v4, :cond_1

    .line 1162
    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 1163
    :cond_1
    invoke-virtual {p0, v3, p1, v1}, LExtensions/CRunparser;->getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_2

    add-int/lit8 v2, v2, 0x1

    if-ne v2, p2, :cond_2

    .line 1166
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    goto :goto_2

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1173
    :cond_3
    :goto_2
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_listDeleteAt(I)LExpressions/CValue;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    .line 1176
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    .line 1177
    iget-object v1, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-gt p1, v1, :cond_1

    .line 1178
    iget-object v1, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    sub-int/2addr p1, v0

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExtensions/CRunparserElement;

    if-eqz p1, :cond_0

    .line 1180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    const/4 v2, 0x0

    iget v3, p1, LExtensions/CRunparserElement;->index:I

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget p1, p1, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {v1, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1181
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1183
    :cond_0
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    .line 1185
    :cond_1
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1186
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_listFind(Ljava/lang/String;I)LExpressions/CValue;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "find",
            "occurance"
        }
    .end annotation

    .line 1130
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    if-lez p2, :cond_3

    .line 1131
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    const/4 v0, 0x0

    .line 1133
    :goto_0
    iget-object v2, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 1134
    iget-object v2, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LExtensions/CRunparserElement;

    if-nez v2, :cond_0

    .line 1136
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    .line 1137
    :cond_0
    iget-object v2, v2, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    .line 1138
    iget-boolean v3, p0, LExtensions/CRunparser;->caseSensitive:Z

    if-nez v3, :cond_1

    .line 1139
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 1140
    :cond_1
    invoke-virtual {p0, v2, p1}, LExtensions/CRunparser;->substringMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    add-int/lit8 v0, v0, 0x1

    if-ne v0, p2, :cond_2

    .line 1143
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceInt(I)V

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1149
    :cond_3
    :goto_1
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_listFirst()LExpressions/CValue;
    .locals 2

    .line 1112
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1113
    iget-object v0, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 1114
    iget-object v0, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunparserElement;

    if-eqz v0, :cond_0

    .line 1116
    iget-object v1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object v0, v0, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1118
    :cond_0
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private SP_listGetAt(I)LExpressions/CValue;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    .line 1103
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    .line 1104
    iget-object v1, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-gt p1, v1, :cond_0

    .line 1105
    iget-object v1, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    sub-int/2addr p1, v0

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExtensions/CRunparserElement;

    if-eqz p1, :cond_0

    .line 1107
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object p1, p1, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1109
    :cond_0
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_listInsertAt(Ljava/lang/String;I)LExpressions/CValue;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "insert",
            "index"
        }
    .end annotation

    .line 1092
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    const/4 v0, 0x1

    if-lt p2, v0, :cond_0

    .line 1093
    iget-object v1, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-gt p2, v1, :cond_0

    .line 1094
    iget-object v1, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    sub-int/2addr p2, v0

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LExtensions/CRunparserElement;

    if-eqz p2, :cond_0

    .line 1096
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    const/4 v2, 0x0

    iget v3, p2, LExtensions/CRunparserElement;->index:I

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget p2, p2, LExtensions/CRunparserElement;->index:I

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1097
    iget-object p2, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {p2, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1100
    :cond_0
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_listLast()LExpressions/CValue;
    .locals 2

    .line 1121
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1122
    iget-object v0, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 1123
    iget-object v0, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunparserElement;

    if-eqz v0, :cond_0

    .line 1125
    iget-object v1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object v0, v0, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1127
    :cond_0
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private SP_listSetAt(Ljava/lang/String;I)LExpressions/CValue;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "replace",
            "index"
        }
    .end annotation

    .line 1081
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    const/4 v0, 0x1

    if-lt p2, v0, :cond_0

    .line 1082
    iget-object v1, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-gt p2, v1, :cond_0

    .line 1083
    iget-object v1, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    sub-int/2addr p2, v0

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LExtensions/CRunparserElement;

    if-eqz p2, :cond_0

    .line 1085
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    const/4 v2, 0x0

    iget v3, p2, LExtensions/CRunparserElement;->index:I

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget p2, p2, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1086
    iget-object p2, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {p2, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1089
    :cond_0
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_listSortAsc()LExpressions/CValue;
    .locals 9

    .line 1223
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1224
    :goto_0
    iget-object v3, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 1225
    iget-object v3, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LExtensions/CRunparserElement;

    if-nez v3, :cond_0

    goto :goto_3

    .line 1229
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-nez v4, :cond_1

    .line 1230
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_1
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 1233
    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_4

    .line 1234
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LExtensions/CRunparserElement;

    .line 1235
    iget-boolean v7, p0, LExtensions/CRunparser;->caseSensitive:Z

    if-eqz v7, :cond_2

    .line 1236
    iget-object v7, v3, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    iget-object v6, v6, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_3

    goto :goto_2

    .line 1240
    :cond_2
    iget-object v7, v3, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    iget-object v6, v6, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_3

    :goto_2
    add-int/lit8 v5, v4, 0x1

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1245
    :cond_4
    invoke-virtual {v0, v5, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    const-string v2, ""

    const/4 v3, 0x0

    .line 1249
    :goto_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_9

    .line 1250
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LExtensions/CRunparserElement;

    .line 1251
    iget-object v5, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LExtensions/CRunparserElement;

    if-eqz v4, :cond_8

    if-nez v5, :cond_6

    goto :goto_6

    :cond_6
    if-nez v3, :cond_7

    .line 1255
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v7, v5, LExtensions/CRunparserElement;->index:I

    invoke-virtual {v2, v1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    .line 1257
    :cond_7
    iget-object v6, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    add-int/lit8 v7, v3, -0x1

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LExtensions/CRunparserElement;

    .line 1258
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v6, v6, LExtensions/CRunparserElement;->endIndex:I

    iget v8, v5, LExtensions/CRunparserElement;->index:I

    invoke-virtual {v2, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1260
    :goto_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v7, v4, LExtensions/CRunparserElement;->index:I

    iget v4, v4, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {v2, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1261
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ne v3, v4, :cond_8

    .line 1262
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v5, v5, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_8
    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_4

    .line 1265
    :cond_9
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {v0, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1266
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private SP_listSortDesc()LExpressions/CValue;
    .locals 9

    .line 1269
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1270
    :goto_0
    iget-object v3, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 1271
    iget-object v3, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LExtensions/CRunparserElement;

    if-nez v3, :cond_0

    goto :goto_3

    .line 1275
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-nez v4, :cond_1

    .line 1276
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1278
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 1279
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    :goto_1
    if-ltz v5, :cond_4

    .line 1280
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LExtensions/CRunparserElement;

    .line 1281
    iget-boolean v7, p0, LExtensions/CRunparser;->caseSensitive:Z

    if-eqz v7, :cond_2

    .line 1282
    iget-object v7, v3, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    iget-object v6, v6, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_3

    goto :goto_2

    .line 1286
    :cond_2
    iget-object v7, v3, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    iget-object v6, v6, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_3

    :goto_2
    move v4, v5

    :cond_3
    add-int/lit8 v5, v5, -0x1

    goto :goto_1

    .line 1291
    :cond_4
    invoke-virtual {v0, v4, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    const-string v2, ""

    const/4 v3, 0x0

    .line 1295
    :goto_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_9

    .line 1296
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LExtensions/CRunparserElement;

    .line 1297
    iget-object v5, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LExtensions/CRunparserElement;

    if-eqz v4, :cond_8

    if-nez v5, :cond_6

    goto :goto_6

    :cond_6
    if-nez v3, :cond_7

    .line 1302
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v7, v5, LExtensions/CRunparserElement;->index:I

    invoke-virtual {v2, v1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    .line 1304
    :cond_7
    iget-object v6, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    add-int/lit8 v7, v3, -0x1

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LExtensions/CRunparserElement;

    .line 1305
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v6, v6, LExtensions/CRunparserElement;->endIndex:I

    iget v8, v5, LExtensions/CRunparserElement;->index:I

    invoke-virtual {v2, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1307
    :goto_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v7, v4, LExtensions/CRunparserElement;->index:I

    iget v4, v4, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {v2, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1308
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ne v3, v4, :cond_8

    .line 1309
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v5, v5, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_8
    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_4

    .line 1312
    :cond_9
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {v0, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1313
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private SP_listSwap(II)LExpressions/CValue;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "i1",
            "i2"
        }
    .end annotation

    .line 1189
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    const/4 v0, 0x1

    if-lt p1, v0, :cond_4

    if-lt p2, v0, :cond_4

    .line 1190
    iget-object v0, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gt p1, v0, :cond_4

    iget-object v0, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gt p2, v0, :cond_4

    if-ne p1, p2, :cond_0

    .line 1192
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object p2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {p1, p2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1193
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    .line 1195
    :cond_0
    iget-object v0, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    add-int/lit8 v2, p1, -0x1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunparserElement;

    .line 1196
    iget-object v2, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    add-int/lit8 v3, p2, -0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LExtensions/CRunparserElement;

    if-eqz v0, :cond_3

    if-nez v2, :cond_1

    goto/16 :goto_1

    :cond_1
    const/4 v3, 0x0

    if-le p1, p2, :cond_2

    .line 1205
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v1, v2, LExtensions/CRunparserElement;->index:I

    invoke-virtual {p2, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1206
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v1, v0, LExtensions/CRunparserElement;->index:I

    iget v3, v0, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1207
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v1, v2, LExtensions/CRunparserElement;->endIndex:I

    iget v3, v0, LExtensions/CRunparserElement;->index:I

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1208
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v1, v2, LExtensions/CRunparserElement;->index:I

    iget v2, v2, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1209
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v0, v0, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1212
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v1, v0, LExtensions/CRunparserElement;->index:I

    invoke-virtual {p2, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1213
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v1, v2, LExtensions/CRunparserElement;->index:I

    iget v3, v2, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1214
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v1, v0, LExtensions/CRunparserElement;->endIndex:I

    iget v3, v2, LExtensions/CRunparserElement;->index:I

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1215
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v1, v0, LExtensions/CRunparserElement;->index:I

    iget v0, v0, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1216
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iget v0, v2, LExtensions/CRunparserElement;->endIndex:I

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1218
    :goto_0
    iget-object p2, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {p2, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    goto :goto_2

    .line 1199
    :cond_3
    :goto_1
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1200
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    .line 1220
    :cond_4
    :goto_2
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_loadFromFile(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 597
    iget-object v0, p0, LExtensions/CRunparser;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 598
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 601
    :cond_0
    invoke-static {p1}, LServices/CServices;->canFusionRead(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 603
    invoke-direct {p0, p1, v1}, LExtensions/CRunparser;->loadParserFromFile(Ljava/lang/String;Z)V

    goto :goto_0

    .line 607
    :cond_1
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, LExtensions/CRunparser$2;

    invoke-direct {v2, p0, p1}, LExtensions/CRunparser$2;-><init>(LExtensions/CRunparser;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    :goto_0
    return-void
.end method

.method private SP_middle(II)LExpressions/CValue;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "i",
            "length"
        }
    .end annotation

    .line 877
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 878
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    if-ltz p1, :cond_0

    add-int/2addr p2, p1

    .line 879
    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt p2, v0, :cond_0

    .line 880
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v1, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 882
    :cond_0
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_numberOfSubs(Ljava/lang/String;)LExpressions/CValue;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sub"
        }
    .end annotation

    .line 886
    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    .line 887
    iget-boolean v1, p0, LExtensions/CRunparser;->caseSensitive:Z

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 888
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 889
    :cond_0
    :goto_0
    invoke-virtual {p0, v0, p1, v2}, LExtensions/CRunparser;->getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 892
    :cond_1
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v2}, LExpressions/CValue;->forceInt(I)V

    .line 893
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_remove(Ljava/lang/String;)LExpressions/CValue;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sub"
        }
    .end annotation

    .line 920
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 921
    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    .line 922
    iget-boolean v2, p0, LExtensions/CRunparser;->caseSensitive:Z

    if-nez v2, :cond_0

    .line 923
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    :cond_0
    const/4 v2, 0x0

    .line 924
    invoke-virtual {p0, v1, p1, v2}, LExtensions/CRunparser;->getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    const/4 v5, -0x1

    if-eq v3, v5, :cond_1

    .line 926
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    .line 928
    invoke-virtual {p0, v1, p1, v4}, LExtensions/CRunparser;->getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    goto :goto_0

    .line 930
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_2

    .line 931
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 932
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    :cond_2
    const-string v1, ""

    const/4 v3, 0x0

    .line 936
    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_4

    .line 937
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 938
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v3, v4

    .line 939
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ne v2, v4, :cond_3

    .line 940
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 943
    :cond_4
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 944
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_replace(Ljava/lang/String;Ljava/lang/String;)LExpressions/CValue;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "old",
            "newString"
        }
    .end annotation

    .line 948
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 949
    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    .line 950
    iget-boolean v2, p0, LExtensions/CRunparser;->caseSensitive:Z

    if-nez v2, :cond_0

    .line 951
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    :cond_0
    const/4 v2, 0x0

    .line 952
    invoke-virtual {p0, v1, p1, v2}, LExtensions/CRunparser;->getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    const/4 v5, -0x1

    if-eq v3, v5, :cond_1

    .line 954
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    .line 956
    invoke-virtual {p0, v1, p1, v4}, LExtensions/CRunparser;->getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    goto :goto_0

    .line 958
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_2

    .line 959
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object p2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {p1, p2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 960
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    :cond_2
    const-string v1, ""

    const/4 v3, 0x0

    .line 964
    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_4

    .line 965
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 966
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v3, v4

    .line 967
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ne v2, v4, :cond_3

    .line 968
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 971
    :cond_4
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 972
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_reverse()LExpressions/CValue;
    .locals 4

    .line 983
    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const-string v1, ""

    :goto_0
    if-ltz v0, :cond_0

    .line 984
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {v1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 986
    :cond_0
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 987
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private SP_right(I)LExpressions/CValue;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "i"
        }
    .end annotation

    .line 870
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    if-ltz p1, :cond_0

    .line 871
    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt p1, v0, :cond_0

    .line 872
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 874
    :cond_0
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_saveToFile(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 568
    iget-object v0, p0, LExtensions/CRunparser;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 569
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 572
    :cond_0
    invoke-static {p1}, LServices/CServices;->allowWriteFileMode(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 574
    invoke-direct {p0, p1, v1}, LExtensions/CRunparser;->saveParserToFile(Ljava/lang/String;Z)V

    goto :goto_0

    .line 578
    :cond_1
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, LExtensions/CRunparser$1;

    invoke-direct {v2, p0, p1}, LExtensions/CRunparser$1;-><init>(LExtensions/CRunparser;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    :goto_0
    return-void
.end method

.method private SP_setDefDelim(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "delim"
        }
    .end annotation

    const/4 v0, 0x0

    .line 746
    :goto_0
    iget-object v1, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 747
    iget-object v1, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 748
    iget-object p1, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 754
    :cond_1
    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 755
    iput-object p1, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    .line 756
    invoke-virtual {p0}, LExtensions/CRunparser;->redoTokens()V

    return-void
.end method

.method private SP_setDefDelimIndex(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    if-ltz p1, :cond_0

    .line 741
    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 742
    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method private SP_setDelim(Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "delim",
            "index"
        }
    .end annotation

    .line 703
    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne p2, v0, :cond_0

    .line 705
    iget-object p2, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 706
    iput-object p1, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    .line 707
    invoke-virtual {p0}, LExtensions/CRunparser;->redoTokens()V

    goto :goto_0

    :cond_0
    if-ltz p2, :cond_1

    .line 709
    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p2, v0, :cond_1

    .line 710
    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0, p2, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 711
    iput-object p1, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    .line 712
    invoke-virtual {p0}, LExtensions/CRunparser;->redoTokens()V

    :cond_1
    :goto_0
    return-void
.end method

.method private SP_setStringEXP(Ljava/lang/String;)LExpressions/CValue;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newSource"
        }
    .end annotation

    .line 1350
    iput-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    .line 1351
    invoke-virtual {p0}, LExtensions/CRunparser;->redoTokens()V

    .line 1352
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const-string v0, ""

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1353
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_setValueEXP(Ljava/lang/String;)LExpressions/CValue;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newSource"
        }
    .end annotation

    .line 1356
    iput-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    .line 1357
    invoke-virtual {p0}, LExtensions/CRunparser;->redoTokens()V

    .line 1358
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1359
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method private SP_urlEncode()LExpressions/CValue;
    .locals 5

    const-string v0, ""

    const/4 v1, 0x0

    .line 991
    :goto_0
    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 992
    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 993
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    .line 995
    :cond_0
    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isSpaceChar(I)Z

    move-result v2

    const-string v3, "+"

    if-eqz v2, :cond_1

    .line 996
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 997
    :cond_1
    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    const/16 v4, 0xd

    if-ne v2, v4, :cond_2

    .line 998
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1001
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "%"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1002
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    shr-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1003
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    rem-int/lit8 v0, v0, 0x10

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 1007
    :cond_3
    iget-object v1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1008
    iget-object v0, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method static synthetic access$000(LExtensions/CRunparser;Ljava/lang/String;Z)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, LExtensions/CRunparser;->saveParserToFile(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$100(LExtensions/CRunparser;Ljava/lang/String;Z)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, LExtensions/CRunparser;->loadParserFromFile(Ljava/lang/String;Z)V

    return-void
.end method

.method private fixString(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "input"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 139
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 140
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0xa

    if-ge v2, v3, :cond_0

    .line 141
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method private loadParserFromFile(Ljava/lang/String;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "filename",
            "append"
        }
    .end annotation

    .line 529
    :try_start_0
    iget-object v0, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {v0, p1}, LObjects/CExtension;->openHFile(Ljava/lang/String;)LApplication/CRunApp$HFile;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 531
    new-instance v0, LServices/UnicodeReader;

    iget-object v1, p1, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->charSet:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, LServices/UnicodeReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 532
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 536
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 537
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    :goto_0
    if-eqz v2, :cond_0

    .line 540
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 541
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 544
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    goto :goto_1

    .line 546
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    .line 547
    :goto_1
    iget-boolean p2, p0, LExtensions/CRunparser;->caseSensitive:Z

    if-nez p2, :cond_2

    .line 548
    iget-object p2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, LExtensions/CRunparser;->sourceToWork:Ljava/lang/String;

    goto :goto_2

    .line 550
    :cond_2
    iget-object p2, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iput-object p2, p0, LExtensions/CRunparser;->sourceToWork:Ljava/lang/String;

    .line 552
    :goto_2
    invoke-virtual {p0}, LExtensions/CRunparser;->redoTokens()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 555
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 557
    invoke-virtual {p1}, LApplication/CRunApp$HFile;->close()V

    goto :goto_3

    :catchall_0
    move-exception p1

    .line 555
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 556
    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :cond_3
    :goto_3
    return-void
.end method

.method private saveParserToFile(Ljava/lang/String;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "filename",
            "append"
        }
    .end annotation

    .line 515
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V

    .line 516
    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p2, p2, LRuntime/MMFRuntime;->charSet:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 517
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 518
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public action(ILActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "act"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    goto/16 :goto_1

    .line 505
    :pswitch_0
    iput-boolean v0, p0, LExtensions/CRunparser;->wildcards:Z

    .line 506
    invoke-virtual {p0}, LExtensions/CRunparser;->redoTokens()V

    goto/16 :goto_1

    .line 501
    :pswitch_1
    iput-boolean v1, p0, LExtensions/CRunparser;->wildcards:Z

    .line 502
    invoke-virtual {p0}, LExtensions/CRunparser;->redoTokens()V

    goto/16 :goto_1

    .line 496
    :pswitch_2
    iput-boolean v0, p0, LExtensions/CRunparser;->caseSensitive:Z

    .line 497
    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iput-object p1, p0, LExtensions/CRunparser;->sourceToWork:Ljava/lang/String;

    .line 498
    invoke-virtual {p0}, LExtensions/CRunparser;->redoTokens()V

    goto/16 :goto_1

    .line 491
    :pswitch_3
    iput-boolean v1, p0, LExtensions/CRunparser;->caseSensitive:Z

    .line 492
    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunparser;->sourceToWork:Ljava/lang/String;

    .line 493
    invoke-virtual {p0}, LExtensions/CRunparser;->redoTokens()V

    goto/16 :goto_1

    .line 488
    :pswitch_4
    iget-object p1, p0, LExtensions/CRunparser;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_setDefDelim(Ljava/lang/String;)V

    goto :goto_1

    .line 485
    :pswitch_5
    iget-object p1, p0, LExtensions/CRunparser;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_setDefDelimIndex(I)V

    goto :goto_1

    .line 480
    :pswitch_6
    iget-object p1, p0, LExtensions/CRunparser;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_deleteDelimIndex(I)V

    .line 482
    :pswitch_7
    iget-object p1, p0, LExtensions/CRunparser;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_deleteDelim(Ljava/lang/String;)V

    goto :goto_1

    .line 477
    :pswitch_8
    iget-object p1, p0, LExtensions/CRunparser;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, LExtensions/CRunparser;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    invoke-direct {p0, p1, p2}, LExtensions/CRunparser;->SP_setDelim(Ljava/lang/String;I)V

    goto :goto_1

    .line 474
    :pswitch_9
    iget-object p1, p0, LExtensions/CRunparser;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_addDelim(Ljava/lang/String;)V

    goto :goto_1

    .line 471
    :pswitch_a
    iget-object p1, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    goto :goto_1

    .line 468
    :pswitch_b
    invoke-direct {p0, p2}, LExtensions/CRunparser;->SP_appendFromFile(LActions/CActExtension;)V

    goto :goto_1

    .line 465
    :pswitch_c
    invoke-direct {p0, p2}, LExtensions/CRunparser;->SP_appendToFile(LActions/CActExtension;)V

    goto :goto_1

    .line 462
    :pswitch_d
    invoke-direct {p0, p2}, LExtensions/CRunparser;->SP_loadFromFile(LActions/CActExtension;)V

    goto :goto_1

    .line 459
    :pswitch_e
    invoke-direct {p0, p2}, LExtensions/CRunparser;->SP_saveToFile(LActions/CActExtension;)V

    goto :goto_1

    .line 450
    :pswitch_f
    iget-object p1, p0, LExtensions/CRunparser;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    .line 451
    iget-boolean p2, p0, LExtensions/CRunparser;->caseSensitive:Z

    if-nez p2, :cond_0

    .line 452
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunparser;->sourceToWork:Ljava/lang/String;

    goto :goto_0

    .line 454
    :cond_0
    iput-object p1, p0, LExtensions/CRunparser;->sourceToWork:Ljava/lang/String;

    .line 456
    :goto_0
    invoke-virtual {p0}, LExtensions/CRunparser;->redoTokens()V

    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_6
        :pswitch_7
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x12
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public condition(ILConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "cnd"
        }
    .end annotation

    const/4 p2, 0x0

    if-nez p1, :cond_4

    const/4 p1, 0x0

    .line 416
    :goto_0
    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ge p1, v0, :cond_3

    .line 417
    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v0

    if-nez v0, :cond_2

    .line 418
    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2b

    if-ne v0, v2, :cond_0

    goto :goto_1

    .line 420
    :cond_0
    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x25

    if-ne v0, v2, :cond_1

    .line 421
    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v2, p1, 0x2

    if-le v0, v2, :cond_1

    .line 422
    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    .line 423
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v2

    goto :goto_1

    :cond_1
    return p2

    :cond_2
    :goto_1
    add-int/2addr p1, v1

    goto :goto_0

    :cond_3
    return v1

    :cond_4
    return p2
.end method

.method public continueRunObject()V
    .locals 0

    return-void
.end method

.method public createRunObject(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "file",
            "cob",
            "version"
        }
    .end annotation

    const/4 p2, 0x0

    .line 149
    invoke-virtual {p1, p2}, LServices/CBinaryFile;->setUnicode(Z)V

    const/4 p3, 0x4

    .line 150
    invoke-virtual {p1, p3}, LServices/CBinaryFile;->skipBytes(I)V

    const/16 p3, 0x401

    .line 151
    invoke-virtual {p1, p3}, LServices/CBinaryFile;->readString(I)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, LExtensions/CRunparser;->fixString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    .line 152
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p3

    const/4 v0, 0x1

    if-nez p3, :cond_0

    .line 154
    iput-boolean p2, p0, LExtensions/CRunparser;->caseSensitive:Z

    .line 155
    iget-object p3, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, LExtensions/CRunparser;->sourceToWork:Ljava/lang/String;

    goto :goto_0

    .line 157
    :cond_0
    iput-boolean v0, p0, LExtensions/CRunparser;->caseSensitive:Z

    .line 158
    iget-object p3, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    iput-object p3, p0, LExtensions/CRunparser;->sourceToWork:Ljava/lang/String;

    .line 160
    :goto_0
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p1

    if-nez p1, :cond_1

    .line 162
    iput-boolean p2, p0, LExtensions/CRunparser;->wildcards:Z

    goto :goto_1

    .line 164
    :cond_1
    iput-boolean v0, p0, LExtensions/CRunparser;->wildcards:Z

    .line 166
    :goto_1
    iget-object p1, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    const-string p1, ""

    .line 167
    iput-object p1, p0, LExtensions/CRunparser;->defaultDelim:Ljava/lang/String;

    .line 169
    iput-boolean p2, p0, LExtensions/CRunparser;->enabled_perms:Z

    .line 171
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x16

    if-le p1, p2, :cond_2

    .line 172
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string p2, "android.permission.READ_EXTERNAL_STORAGE"

    const-string p3, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {p2, p3}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, LRuntime/MMFRuntime;->hasAllPermissionsGranted([Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, LExtensions/CRunparser;->enabled_perms:Z

    goto :goto_2

    .line 175
    :cond_2
    iput-boolean v0, p0, LExtensions/CRunparser;->enabled_perms:Z

    :goto_2
    return v0
.end method

.method public destroyRunObject(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    return-void
.end method

.method public expression(I)LExpressions/CValue;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    const-string v0, ""

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    .line 858
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceInt(I)V

    .line 859
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    .line 856
    :pswitch_0
    invoke-direct {p0}, LExtensions/CRunparser;->SP_getMD5()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 854
    :pswitch_1
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_setValueEXP(Ljava/lang/String;)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 852
    :pswitch_2
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_setStringEXP(Ljava/lang/String;)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 850
    :pswitch_3
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_listChangeDelims(Ljava/lang/String;)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 848
    :pswitch_4
    invoke-direct {p0}, LExtensions/CRunparser;->SP_listSortDesc()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 846
    :pswitch_5
    invoke-direct {p0}, LExtensions/CRunparser;->SP_listSortAsc()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 844
    :pswitch_6
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    iget-object v0, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    invoke-direct {p0, p1, v0}, LExtensions/CRunparser;->SP_listSwap(II)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 842
    :pswitch_7
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_listDeleteAt(I)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 840
    :pswitch_8
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    invoke-direct {p0, p1, v0}, LExtensions/CRunparser;->SP_listContains(Ljava/lang/String;I)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 838
    :pswitch_9
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    invoke-direct {p0, p1, v0}, LExtensions/CRunparser;->SP_listFind(Ljava/lang/String;I)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 836
    :pswitch_a
    invoke-direct {p0}, LExtensions/CRunparser;->SP_listLast()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 834
    :pswitch_b
    invoke-direct {p0}, LExtensions/CRunparser;->SP_listFirst()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 832
    :pswitch_c
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_listGetAt(I)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 829
    :pswitch_d
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {v3}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v3

    invoke-virtual {v3}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_0

    iget-object v3, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :cond_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 830
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    .line 826
    :pswitch_e
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_1

    iget-object v3, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :cond_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 827
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    .line 824
    :pswitch_f
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    invoke-direct {p0, p1, v0}, LExtensions/CRunparser;->SP_listInsertAt(Ljava/lang/String;I)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 822
    :pswitch_10
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    invoke-direct {p0, p1, v0}, LExtensions/CRunparser;->SP_listSetAt(Ljava/lang/String;I)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 819
    :pswitch_11
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 820
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    .line 817
    :pswitch_12
    invoke-direct {p0}, LExtensions/CRunparser;->SP_getDefDelimIndex()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 815
    :pswitch_13
    invoke-direct {p0}, LExtensions/CRunparser;->SP_getDefDelim()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 813
    :pswitch_14
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_getDelimIndex(Ljava/lang/String;)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 811
    :pswitch_15
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_getDelim(I)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 808
    :pswitch_16
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 809
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    .line 806
    :pswitch_17
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_ascList(Ljava/lang/String;)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 804
    :pswitch_18
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_asc(Ljava/lang/String;)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 802
    :pswitch_19
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_chr(I)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 800
    :pswitch_1a
    invoke-direct {p0}, LExtensions/CRunparser;->SP_urlEncode()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 797
    :pswitch_1b
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 798
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    .line 794
    :pswitch_1c
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 795
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    .line 792
    :pswitch_1d
    invoke-direct {p0}, LExtensions/CRunparser;->SP_reverse()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 790
    :pswitch_1e
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    invoke-direct {p0, p1, v0}, LExtensions/CRunparser;->SP_insert(Ljava/lang/String;I)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 788
    :pswitch_1f
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, LExtensions/CRunparser;->SP_replace(Ljava/lang/String;Ljava/lang/String;)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 786
    :pswitch_20
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_remove(Ljava/lang/String;)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 784
    :pswitch_21
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_indexOfLastSub(Ljava/lang/String;)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 782
    :pswitch_22
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_indexOfFirstSub(Ljava/lang/String;)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 780
    :pswitch_23
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    invoke-direct {p0, p1, v0}, LExtensions/CRunparser;->SP_indexOfSub(Ljava/lang/String;I)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 778
    :pswitch_24
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_numberOfSubs(Ljava/lang/String;)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 776
    :pswitch_25
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    iget-object v0, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    invoke-direct {p0, p1, v0}, LExtensions/CRunparser;->SP_middle(II)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 774
    :pswitch_26
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_right(I)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 772
    :pswitch_27
    iget-object p1, p0, LExtensions/CRunparser;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/CRunparser;->SP_left(I)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 769
    :pswitch_28
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 770
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    .line 766
    :pswitch_29
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 767
    iget-object p1, p0, LExtensions/CRunparser;->expRet:LExpressions/CValue;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getNumberOfConditions()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "source",
            "find",
            "occurance"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    if-eqz v1, :cond_12

    if-eqz p2, :cond_12

    .line 242
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_c

    .line 244
    :cond_0
    iget-boolean v4, v0, LExtensions/CRunparser;->caseSensitive:Z

    if-nez v4, :cond_1

    .line 245
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_1
    move-object/from16 v4, p2

    .line 247
    :goto_0
    iget-boolean v5, v0, LExtensions/CRunparser;->wildcards:Z

    const/4 v6, 0x0

    if-eqz v5, :cond_10

    .line 248
    new-instance v5, Ljava/util/StringTokenizer;

    const-string v7, "*"

    invoke-direct {v5, v4, v7}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->countTokens()I

    move-result v4

    .line 250
    new-array v7, v4, [Ljava/lang/String;

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v4, :cond_2

    .line 252
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    const/4 v8, -0x1

    :goto_2
    if-gt v5, v2, :cond_f

    .line 256
    new-array v9, v4, [I

    const/4 v10, 0x0

    :goto_3
    if-ge v10, v4, :cond_9

    const/4 v11, 0x0

    .line 258
    :goto_4
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v12

    if-ge v11, v12, :cond_8

    .line 259
    aget-object v12, v7, v10

    const/4 v13, 0x0

    .line 261
    :goto_5
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v14

    if-ge v13, v14, :cond_4

    add-int/lit8 v14, v13, 0x1

    .line 262
    invoke-virtual {v12, v13, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v15

    const-string v3, "?"

    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    add-int v3, v11, v13

    .line 263
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v15

    if-ge v3, v15, :cond_3

    .line 264
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v6, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v13, v3, 0x1

    .line 265
    invoke-virtual {v1, v3, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    invoke-virtual {v12, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v12, v3

    :cond_3
    move v13, v14

    goto :goto_5

    :cond_4
    if-eqz v10, :cond_6

    add-int/lit8 v3, v10, -0x1

    .line 270
    aget v13, v9, v3

    const/4 v14, -0x1

    if-ne v13, v14, :cond_5

    goto :goto_6

    .line 273
    :cond_5
    aget v3, v9, v3

    invoke-virtual {v1, v12, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    aput v3, v9, v10

    goto :goto_7

    :cond_6
    :goto_6
    add-int/lit8 v3, v8, 0x1

    .line 271
    invoke-virtual {v1, v12, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    aput v3, v9, v10

    .line 275
    :goto_7
    aget v3, v9, v10

    const/4 v12, -0x1

    if-eq v3, v12, :cond_7

    .line 276
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v11

    :cond_7
    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    :cond_8
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_9
    const/4 v3, -0x1

    const/4 v10, 0x0

    :goto_8
    if-ge v10, v4, :cond_b

    .line 284
    aget v11, v9, v10

    if-le v11, v3, :cond_a

    .line 285
    aget v3, v9, v10

    goto :goto_9

    :cond_a
    move v10, v4

    const/4 v8, -0x1

    :goto_9
    add-int/lit8 v10, v10, 0x1

    goto :goto_8

    :cond_b
    if-eqz v5, :cond_c

    const/4 v3, -0x1

    if-eq v8, v3, :cond_e

    :cond_c
    if-lez v4, :cond_d

    .line 293
    aget v3, v9, v6

    move v8, v3

    goto :goto_a

    :cond_d
    const/4 v8, -0x1

    :cond_e
    :goto_a
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2

    :cond_f
    return v8

    .line 301
    :cond_10
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    neg-int v3, v3

    :goto_b
    if-gt v6, v2, :cond_11

    .line 303
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v3, v5

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    add-int/lit8 v6, v6, 0x1

    goto :goto_b

    :cond_11
    return v3

    :cond_12
    :goto_c
    const/4 v1, -0x1

    return v1
.end method

.method public handleRunObject()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public pauseRunObject()V
    .locals 0

    return-void
.end method

.method public redoTokens()V
    .locals 14

    .line 180
    iget-object v0, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 181
    iget-object v0, p0, LExtensions/CRunparser;->sourceToWork:Ljava/lang/String;

    .line 182
    iget-object v1, p0, LExtensions/CRunparser;->source:Ljava/lang/String;

    const-string v2, ""

    .line 185
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    :goto_0
    if-eqz v5, :cond_5

    .line 190
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 191
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x0

    .line 192
    :goto_1
    iget-object v10, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v11, -0x1

    if-ge v9, v10, :cond_1

    .line 193
    iget-object v10, p0, LExtensions/CRunparser;->delims:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 195
    invoke-virtual {p0, v0, v10, v4}, LExtensions/CRunparser;->getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v12

    if-eq v12, v11, :cond_0

    .line 199
    new-instance v11, LExtensions/CRunparserElement;

    invoke-virtual {v1, v4, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12, v6}, LExtensions/CRunparserElement;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 200
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    const v9, 0x7fffffff

    const/4 v10, 0x0

    const/4 v12, -0x1

    .line 206
    :goto_2
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-ge v10, v13, :cond_3

    .line 207
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, LExtensions/CRunparserElement;

    iget-object v13, v13, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v13, v9, :cond_2

    .line 209
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LExtensions/CRunparserElement;

    iget-object v9, v9, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    move v12, v10

    :cond_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_3
    if-eq v12, v11, :cond_4

    .line 213
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_4

    .line 214
    iget-object v9, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LExtensions/CRunparserElement;

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 216
    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LExtensions/CRunparserElement;

    iget-object v9, v9, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    .line 217
    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    add-int/2addr v9, v10

    .line 215
    invoke-virtual {v0, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 219
    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LExtensions/CRunparserElement;

    iget-object v9, v9, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    .line 220
    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    add-int/2addr v9, v10

    .line 218
    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 222
    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LExtensions/CRunparserElement;

    iget-object v7, v7, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    .line 223
    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v7, v8

    add-int/2addr v6, v7

    goto/16 :goto_0

    .line 226
    :cond_4
    iget-object v5, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    new-instance v7, LExtensions/CRunparserElement;

    invoke-direct {v7, v1, v6}, LExtensions/CRunparserElement;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v5, 0x0

    goto/16 :goto_0

    .line 230
    :cond_5
    :goto_3
    iget-object v0, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v4, v0, :cond_7

    .line 232
    iget-object v0, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunparserElement;

    .line 233
    iget-object v0, v0, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 234
    iget-object v0, p0, LExtensions/CRunparser;->tokensE:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v4, v4, -0x1

    :cond_6
    add-int/2addr v4, v3

    goto :goto_3

    :cond_7
    return-void
.end method

.method public substringMatches(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "source",
            "find"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 310
    iget-boolean v2, v0, LExtensions/CRunparser;->caseSensitive:Z

    if-nez v2, :cond_0

    .line 311
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object/from16 v2, p2

    .line 313
    :goto_0
    iget-boolean v3, v0, LExtensions/CRunparser;->wildcards:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_e

    .line 314
    new-instance v3, Ljava/util/StringTokenizer;

    const-string v6, "*"

    invoke-direct {v3, v2, v6}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->countTokens()I

    move-result v7

    .line 316
    new-array v8, v7, [Ljava/lang/String;

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v7, :cond_1

    .line 318
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 320
    :cond_1
    new-array v3, v7, [I

    const/4 v9, 0x0

    :goto_2
    const/4 v10, -0x1

    if-ge v9, v7, :cond_8

    const/4 v11, 0x0

    .line 322
    :goto_3
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v12

    if-ge v11, v12, :cond_7

    .line 323
    aget-object v12, v8, v9

    const/4 v13, 0x0

    .line 325
    :goto_4
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v14

    if-ge v13, v14, :cond_3

    add-int/lit8 v14, v13, 0x1

    .line 326
    invoke-virtual {v12, v13, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v15

    const-string v5, "?"

    invoke-virtual {v15, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    add-int v5, v11, v13

    .line 327
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v15

    if-ge v5, v15, :cond_2

    .line 328
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v4, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v13, v5, 0x1

    .line 329
    invoke-virtual {v1, v5, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 330
    invoke-virtual {v12, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v12, v5

    :cond_2
    move v13, v14

    goto :goto_4

    :cond_3
    if-eqz v9, :cond_5

    add-int/lit8 v5, v9, -0x1

    .line 334
    aget v13, v3, v5

    if-ne v13, v10, :cond_4

    goto :goto_5

    .line 337
    :cond_4
    aget v5, v3, v5

    invoke-virtual {v1, v12, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    aput v5, v3, v9

    goto :goto_6

    .line 335
    :cond_5
    :goto_5
    invoke-virtual {v1, v12}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    aput v5, v3, v9

    .line 339
    :goto_6
    aget v5, v3, v9

    if-eq v5, v10, :cond_6

    .line 340
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v11

    :cond_6
    const/4 v5, 0x1

    add-int/2addr v11, v5

    goto :goto_3

    :cond_7
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_8
    const/4 v5, 0x1

    const/4 v9, 0x0

    const/4 v11, -0x1

    :goto_7
    if-ge v9, v7, :cond_a

    .line 349
    aget v12, v3, v9

    if-le v12, v11, :cond_9

    .line 350
    aget v11, v3, v9

    goto :goto_8

    :cond_9
    move v9, v7

    const/4 v5, 0x0

    :goto_8
    const/4 v12, 0x1

    add-int/2addr v9, v12

    goto :goto_7

    :cond_a
    const/4 v12, 0x1

    if-eqz v5, :cond_f

    .line 356
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_f

    if-lez v7, :cond_f

    .line 357
    invoke-virtual {v0, v1, v2, v12}, LExtensions/CRunparser;->getSubstringIndex(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v5

    if-ne v5, v10, :cond_f

    .line 358
    invoke-virtual {v2, v4, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 359
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v12

    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    return v12

    :cond_b
    sub-int/2addr v7, v12

    .line 364
    aget v2, v3, v7

    aget-object v3, v8, v7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v2, v1, :cond_f

    return v12

    .line 369
    :cond_c
    aget v5, v3, v4

    if-nez v5, :cond_f

    .line 370
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v12

    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    return v12

    :cond_d
    sub-int/2addr v7, v12

    .line 375
    aget v2, v3, v7

    aget-object v3, v8, v7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v2, v1, :cond_f

    return v12

    .line 384
    :cond_e
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-ne v3, v5, :cond_f

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_f

    const/4 v1, 0x1

    return v1

    :cond_f
    return v4
.end method
