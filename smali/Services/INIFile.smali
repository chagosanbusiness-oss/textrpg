.class public LServices/INIFile;
.super Ljava/lang/Object;
.source "INIFile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LServices/INIFile$GroupInsensitiveMap;,
        LServices/INIFile$IniFile;
    }
.end annotation


# static fields
.field private static final INI_DONTWRITECHANGES:I = 0x40

.field private static final INI_UTF8:I = 0x8


# instance fields
.field private IniGroups:LServices/INIFile$GroupInsensitiveMap;

.field private currentFile:Ljava/lang/String;

.field private enabled_perms:Z

.field private flags:I

.field private ho:LObjects/CExtension;

.field private iniExt:Ljava/lang/String;

.field private iniType:Ljava/lang/String;

.field private modified:Z

.field private saved:Z

.field private saving:Z


# direct methods
.method public constructor <init>(LObjects/CExtension;Ljava/lang/String;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "oho",
            "FullName",
            "oflag"
        }
    .end annotation

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, LServices/INIFile$GroupInsensitiveMap;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, LServices/INIFile$GroupInsensitiveMap;-><init>(LServices/INIFile;LServices/INIFile$1;)V

    iput-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    .line 83
    iput-object p2, p0, LServices/INIFile;->currentFile:Ljava/lang/String;

    .line 85
    iput p3, p0, LServices/INIFile;->flags:I

    .line 86
    iput-object p1, p0, LServices/INIFile;->ho:LObjects/CExtension;

    const/4 p1, 0x0

    .line 87
    iput-boolean p1, p0, LServices/INIFile;->modified:Z

    .line 88
    iput-boolean p1, p0, LServices/INIFile;->enabled_perms:Z

    .line 89
    invoke-direct {p0}, LServices/INIFile;->loadFromPermission()V

    return-void
.end method

.method static synthetic access$102(LServices/INIFile;Z)Z
    .locals 0

    .line 59
    iput-boolean p1, p0, LServices/INIFile;->enabled_perms:Z

    return p1
.end method

.method static synthetic access$202(LServices/INIFile;Z)Z
    .locals 0

    .line 59
    iput-boolean p1, p0, LServices/INIFile;->saved:Z

    return p1
.end method

.method static synthetic access$300(LServices/INIFile;)V
    .locals 0

    .line 59
    invoke-direct {p0}, LServices/INIFile;->loadFile()V

    return-void
.end method

.method private checkFile(Ljava/lang/String;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "filename"
        }
    .end annotation

    .line 699
    invoke-static {p1}, Landroid/webkit/URLUtil;->isHttpUrl(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_2

    .line 700
    invoke-static {p1}, Landroid/webkit/URLUtil;->isHttpsUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    :cond_0
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 705
    :try_start_0
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 706
    :try_start_1
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    move v0, v1

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v2, v3

    goto :goto_1

    :catch_0
    move-object v2, v3

    goto :goto_2

    :catchall_1
    move-exception p1

    .line 716
    :goto_1
    throw p1

    :catch_1
    nop

    :goto_2
    return v0

    :cond_2
    :goto_3
    return v1
.end method

.method private closeReader(Ljava/io/Reader;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "reader"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 635
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/io/Reader;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "Error closing INI when reading..."

    .line 638
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private closeWriter(Ljava/io/Writer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "writer"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 648
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/io/Writer;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "Error closing INI when writing..."

    .line 651
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private loadFile()V
    .locals 10

    const-string v0, "]"

    .line 543
    iget-object v1, p0, LServices/INIFile;->currentFile:Ljava/lang/String;

    .line 546
    iget-object v2, p0, LServices/INIFile;->ho:LObjects/CExtension;

    if-eqz v2, :cond_9

    iget-boolean v2, p0, LServices/INIFile;->saving:Z

    if-nez v2, :cond_9

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 550
    :try_start_0
    invoke-virtual {p0, v1}, LServices/INIFile;->openINIFile(Ljava/lang/String;)LServices/INIFile$IniFile;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 554
    new-instance v4, LServices/UnicodeReader;

    iget-object v5, v1, LServices/INIFile$IniFile;->stream:Ljava/io/InputStream;

    iget v6, p0, LServices/INIFile;->flags:I

    and-int/lit8 v6, v6, 0x8

    if-eqz v6, :cond_0

    const-string v6, "UTF-8"

    goto :goto_0

    :cond_0
    const-string v6, "iso-8859-1"

    :goto_0
    invoke-direct {v4, v5, v6}, LServices/UnicodeReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 555
    new-instance v5, Ljava/io/BufferedReader;

    const/16 v6, 0x2000

    invoke-direct {v5, v4, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 559
    iget-object v4, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v4}, LServices/INIFile$GroupInsensitiveMap;->size()I

    move-result v4

    if-lez v4, :cond_1

    .line 560
    iget-object v4, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v4}, LServices/INIFile$GroupInsensitiveMap;->clear()V

    .line 562
    :cond_1
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v6, v2

    :goto_1
    if-eqz v4, :cond_6

    .line 566
    :try_start_1
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_5

    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x3b

    if-ne v7, v8, :cond_2

    goto/16 :goto_4

    .line 569
    :cond_2
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x5b

    if-ne v7, v8, :cond_4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v7, :cond_4

    :try_start_2
    const-string v6, "[]"

    .line 573
    invoke-virtual {v4, v6}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v4, ""

    goto :goto_2

    :cond_3
    const-string v6, "\\["

    .line 576
    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x1

    aget-object v4, v4, v6

    invoke-virtual {v4, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    aget-object v4, v4, v3

    .line 579
    :goto_2
    new-instance v6, LServices/INIgroups;

    invoke-direct {v6, v4}, LServices/INIgroups;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 581
    :try_start_3
    iget-object v7, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v7, v4, v6}, LServices/INIFile$GroupInsensitiveMap;->put(Ljava/lang/String;LServices/INIgroups;)LServices/INIgroups;

    goto :goto_4

    :catch_0
    move-exception v4

    move-object v6, v2

    goto :goto_3

    :cond_4
    const-string v7, "="

    .line 585
    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_5

    .line 589
    invoke-virtual {v4, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    .line 590
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    invoke-virtual {v4, v7, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 592
    invoke-virtual {v6, v8, v4}, LServices/INIgroups;->setItem(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v2, v6

    goto :goto_7

    :catch_1
    move-exception v4

    .line 598
    :goto_3
    :try_start_4
    invoke-virtual {v4}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 599
    iget-object v4, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v4}, LServices/INIFile$GroupInsensitiveMap;->clear()V

    .line 562
    :cond_5
    :goto_4
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_1

    .line 604
    :cond_6
    invoke-direct {p0, v5}, LServices/INIFile;->closeReader(Ljava/io/Reader;)V

    if-eqz v1, :cond_7

    .line 610
    invoke-virtual {v1}, LServices/INIFile$IniFile;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_7
    move-object v2, v6

    goto :goto_5

    :catch_2
    move-exception v0

    move-object v2, v6

    goto :goto_6

    .line 624
    :cond_8
    :goto_5
    iput-boolean v3, p0, LServices/INIFile;->modified:Z

    goto :goto_8

    :catchall_1
    move-exception v0

    goto :goto_7

    :catch_3
    move-exception v0

    .line 617
    :goto_6
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 618
    iget-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v0}, LServices/INIFile$GroupInsensitiveMap;->clear()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_5

    .line 624
    :goto_7
    iput-boolean v3, p0, LServices/INIFile;->modified:Z

    .line 625
    throw v0

    :cond_9
    :goto_8
    return-void
.end method

.method private loadFromPermission()V
    .locals 3

    .line 509
    iget-object v0, p0, LServices/INIFile;->currentFile:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 511
    :cond_0
    iget-object v0, p0, LServices/INIFile;->currentFile:Ljava/lang/String;

    invoke-direct {p0, v0}, LServices/INIFile;->makeFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 512
    iget-boolean v1, p0, LServices/INIFile;->enabled_perms:Z

    if-nez v1, :cond_2

    if-eqz v0, :cond_2

    sget-object v1, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 514
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->hasPermissionGranted(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 515
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, LServices/INIFile$2;

    invoke-direct {v2, p0}, LServices/INIFile$2;-><init>(LServices/INIFile;)V

    invoke-virtual {v0, v1, v2}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    goto :goto_0

    .line 532
    :cond_1
    invoke-direct {p0}, LServices/INIFile;->loadFile()V

    goto :goto_0

    .line 536
    :cond_2
    invoke-direct {p0}, LServices/INIFile;->loadFile()V

    :goto_0
    return-void
.end method

.method private makeFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cFile"
        }
    .end annotation

    const-string v0, "external"

    .line 657
    iput-object v0, p0, LServices/INIFile;->iniType:Ljava/lang/String;

    .line 658
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_4

    const-string v0, "/"

    .line 659
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "\\"

    .line 667
    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 668
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LServices/INIFile;->currentFile:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 669
    :cond_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    iget v2, p0, LServices/INIFile;->flags:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    move-object p1, v1

    goto :goto_1

    :cond_2
    :goto_0
    const/16 v2, 0x5c

    const/16 v3, 0x2f

    .line 672
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 674
    invoke-virtual {p1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3

    add-int/lit8 v2, v2, 0x1

    .line 677
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 679
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2}, LRuntime/MMFRuntime;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    const-string v0, "internal"

    .line 681
    iput-object v0, p0, LServices/INIFile;->iniType:Ljava/lang/String;

    goto :goto_2

    :cond_4
    move-object p1, v1

    :cond_5
    :goto_2
    return-object p1
.end method


# virtual methods
.method public addSection(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "Group"
        }
    .end annotation

    .line 174
    iget-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v0, p1}, LServices/INIFile$GroupInsensitiveMap;->get(Ljava/lang/String;)LServices/INIgroups;

    move-result-object v0

    if-nez v0, :cond_0

    .line 177
    new-instance v0, LServices/INIgroups;

    invoke-direct {v0, p1}, LServices/INIgroups;-><init>(Ljava/lang/String;)V

    .line 178
    iget-object v1, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v1, p1, v0}, LServices/INIFile$GroupInsensitiveMap;->put(Ljava/lang/String;LServices/INIgroups;)LServices/INIgroups;

    :cond_0
    const/4 p1, 0x1

    .line 181
    iput-boolean p1, p0, LServices/INIFile;->modified:Z

    return-void
.end method

.method public clear()V
    .locals 1

    .line 721
    iget-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v0}, LServices/INIFile$GroupInsensitiveMap;->clear()V

    return-void
.end method

.method public getAllSectionNames()[Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    .line 222
    :try_start_0
    iget-object v1, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v1}, LServices/INIFile$GroupInsensitiveMap;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 224
    iget-object v1, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v1}, LServices/INIFile$GroupInsensitiveMap;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;
    :try_end_0
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 225
    :try_start_1
    iget-object v2, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v2}, LServices/INIFile$GroupInsensitiveMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    .line 227
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    .line 225
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    :try_end_1
    .catch Ljava/util/NoSuchElementException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    nop

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 239
    throw v1

    :catch_1
    move-object v1, v0

    :goto_1
    move-object v0, v1

    :cond_0
    return-object v0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, LServices/INIFile;->currentFile:Ljava/lang/String;

    return-object v0
.end method

.method public getIntegerItem(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "Group",
            "Item"
        }
    .end annotation

    .line 143
    iget-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v0, p1}, LServices/INIFile$GroupInsensitiveMap;->get(Ljava/lang/String;)LServices/INIgroups;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 146
    invoke-virtual {p1, p2}, LServices/INIgroups;->getItem(Ljava/lang/String;)LServices/INIitems;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 151
    :try_start_0
    invoke-virtual {p1}, LServices/INIitems;->getItemValue()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 154
    invoke-static {p2}, LServices/CServices;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p2

    goto :goto_0

    :catch_0
    :try_start_1
    const-string p2, "Number incorrectly formated ..."

    .line 158
    invoke-static {p2}, LRuntime/Log;->Log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 164
    :goto_0
    throw p2

    .line 167
    :cond_0
    :goto_1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getItemNames(Ljava/lang/String;)[Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "Group"
        }
    .end annotation

    .line 248
    iget-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v0, p1}, LServices/INIFile$GroupInsensitiveMap;->get(Ljava/lang/String;)LServices/INIgroups;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 251
    invoke-virtual {p1}, LServices/INIgroups;->getItemNames()[Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getItems(Ljava/lang/String;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "Group"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "LServices/INIitems;",
            ">;"
        }
    .end annotation

    .line 262
    iget-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v0, p1}, LServices/INIFile$GroupInsensitiveMap;->get(Ljava/lang/String;)LServices/INIgroups;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 265
    invoke-virtual {p1}, LServices/INIgroups;->getItems()Ljava/util/Map;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getStringItem(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "Group",
            "Item"
        }
    .end annotation

    .line 121
    iget-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v0, p1}, LServices/INIFile$GroupInsensitiveMap;->get(Ljava/lang/String;)LServices/INIgroups;

    move-result-object p1

    const-string v0, ""

    if-eqz p1, :cond_0

    .line 124
    invoke-virtual {p1, p2}, LServices/INIgroups;->getItem(Ljava/lang/String;)LServices/INIitems;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 127
    invoke-virtual {p1}, LServices/INIitems;->getItemValue()Ljava/lang/String;

    move-result-object p1

    move-object v0, p1

    :cond_0
    return-object v0
.end method

.method public openINIFile(Ljava/lang/String;)LServices/INIFile$IniFile;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "filename"
        }
    .end annotation

    .line 759
    new-instance v0, LServices/INIFile$IniFile;

    invoke-direct {v0, p0}, LServices/INIFile$IniFile;-><init>(LServices/INIFile;)V

    const/4 v1, 0x0

    if-eqz p1, :cond_9

    .line 761
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_9

    .line 763
    invoke-direct {p0, p1}, LServices/INIFile;->makeFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, LServices/INIFile;->checkFile(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 765
    iget-object v2, p0, LServices/INIFile;->ho:LObjects/CExtension;

    iget-object v2, v2, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v2, p1}, LApplication/CRunApp;->getEmbeddedFile(Ljava/lang/String;)LApplication/CEmbeddedFile;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 768
    invoke-virtual {p1}, LApplication/CEmbeddedFile;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, v0, LServices/INIFile$IniFile;->stream:Ljava/io/InputStream;

    return-object v0

    .line 774
    :cond_0
    invoke-direct {p0, p1}, LServices/INIFile;->makeFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 775
    invoke-static {p1}, Landroid/webkit/URLUtil;->isHttpUrl(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 776
    invoke-static {p1}, Landroid/webkit/URLUtil;->isHttpsUrl(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_1

    .line 804
    :cond_1
    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 805
    iput-object v1, v0, LServices/INIFile$IniFile;->connection:Ljava/net/HttpURLConnection;

    .line 806
    invoke-static {p1}, LServices/CServices;->canFusionRead(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, ".provider"

    if-eqz v3, :cond_4

    .line 807
    :try_start_1
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 808
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, LServices/INIFile$IniFile;->stream:Ljava/io/InputStream;

    goto :goto_0

    .line 810
    :cond_2
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {p1, v2}, LServices/CServices;->getUriFromFile(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_3

    .line 812
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    .line 813
    invoke-virtual {v5}, LRuntime/MMFRuntime;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 812
    invoke-static {p1, v3, v2}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 815
    :cond_3
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v2, LRuntime/MMFRuntime;->resolver:Landroid/content/ContentResolver;

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, v0, LServices/INIFile$IniFile;->stream:Ljava/io/InputStream;

    goto :goto_0

    .line 818
    :cond_4
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {p1, v2}, LServices/CServices;->getUriFromFile(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_5

    .line 820
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3, v2}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 824
    :cond_5
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v2, LRuntime/MMFRuntime;->resolver:Landroid/content/ContentResolver;

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, v0, LServices/INIFile$IniFile;->stream:Ljava/io/InputStream;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    return-object v0

    :catch_0
    move-exception p1

    .line 830
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_3

    .line 780
    :cond_6
    :goto_1
    :try_start_2
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 781
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    iput-object v2, v0, LServices/INIFile$IniFile;->connection:Ljava/net/HttpURLConnection;

    .line 782
    iget-object v2, v0, LServices/INIFile$IniFile;->connection:Ljava/net/HttpURLConnection;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 783
    iget-object v2, v0, LServices/INIFile$IniFile;->connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 784
    iget-object v2, v0, LServices/INIFile$IniFile;->connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_7

    .line 787
    new-instance v2, Ljava/io/BufferedInputStream;

    iget-object v3, v0, LServices/INIFile$IniFile;->connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v2, v0, LServices/INIFile$IniFile;->stream:Ljava/io/InputStream;

    goto :goto_2

    .line 785
    :cond_7
    new-instance v2, Ljava/io/IOException;

    invoke-direct {v2}, Ljava/io/IOException;-><init>()V

    throw v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-exception v2

    .line 790
    instance-of v2, v2, Landroid/os/NetworkOnMainThreadException;

    if-eqz v2, :cond_8

    .line 791
    new-instance v2, Landroid/os/StrictMode$ThreadPolicy$Builder;

    invoke-direct {v2}, Landroid/os/StrictMode$ThreadPolicy$Builder;-><init>()V

    .line 792
    invoke-virtual {v2}, Landroid/os/StrictMode$ThreadPolicy$Builder;->permitAll()Landroid/os/StrictMode$ThreadPolicy$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/StrictMode$ThreadPolicy$Builder;->build()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v2

    .line 793
    invoke-static {v2}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    goto :goto_1

    :cond_8
    move-object v0, v1

    :goto_2
    return-object v0

    :cond_9
    :goto_3
    return-object v1
.end method

.method public removeGroup(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "Group"
        }
    .end annotation

    .line 288
    iget-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v0, p1}, LServices/INIFile$GroupInsensitiveMap;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 289
    iget-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v0, p1}, LServices/INIFile$GroupInsensitiveMap;->get(Ljava/lang/String;)LServices/INIgroups;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 292
    invoke-virtual {v0}, LServices/INIgroups;->delItemsGroup()V

    const/4 v1, 0x0

    .line 293
    invoke-virtual {v0, v1}, LServices/INIgroups;->setGroup(Ljava/lang/String;)V

    .line 296
    :cond_0
    iget-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v0, p1}, LServices/INIFile$GroupInsensitiveMap;->remove(Ljava/lang/String;)LServices/INIgroups;

    :cond_1
    const/4 p1, 0x1

    .line 298
    iput-boolean p1, p0, LServices/INIFile;->modified:Z

    return-void
.end method

.method public removeItem(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "Group",
            "Item"
        }
    .end annotation

    .line 275
    iget-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v0, p1}, LServices/INIFile$GroupInsensitiveMap;->get(Ljava/lang/String;)LServices/INIgroups;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 278
    invoke-virtual {p1, p2}, LServices/INIgroups;->removeItem(Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x1

    .line 281
    iput-boolean p1, p0, LServices/INIFile;->modified:Z

    return-void
.end method

.method public save()Z
    .locals 12

    .line 345
    iget-boolean v0, p0, LServices/INIFile;->modified:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 358
    :cond_0
    sget-object v0, LRuntime/MMFRuntime;->resolver:Landroid/content/ContentResolver;

    .line 359
    sget-object v0, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    .line 361
    iget-object v0, p0, LServices/INIFile;->currentFile:Ljava/lang/String;

    invoke-direct {p0, v0}, LServices/INIFile;->makeFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 362
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v0, :cond_1

    return v3

    :cond_1
    const/4 v4, 0x0

    .line 369
    :try_start_0
    iget-object v5, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    const/16 v6, 0x2000

    if-eqz v5, :cond_c

    invoke-virtual {v5}, LServices/INIFile$GroupInsensitiveMap;->size()I

    move-result v5

    if-lez v5, :cond_c

    .line 372
    iget-object v5, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    monitor-enter v5
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 374
    :try_start_1
    iput-boolean v1, p0, LServices/INIFile;->saving:Z

    .line 376
    iget-object v7, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v7}, LServices/INIFile$GroupInsensitiveMap;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    .line 378
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_2

    .line 379
    iput-boolean v3, p0, LServices/INIFile;->saving:Z

    .line 380
    monitor-exit v5

    return v3

    .line 384
    :cond_2
    invoke-static {v2}, LServices/CServices;->allowWriteFileMode(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 386
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 388
    :try_start_2
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_3

    .line 389
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 390
    :cond_3
    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v9

    if-nez v9, :cond_4

    .line 391
    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    .line 393
    :cond_4
    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v6

    move-object v9, v4

    goto :goto_3

    .line 397
    :cond_5
    :try_start_3
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 398
    sget-object v9, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {v9, v8}, LServices/CServices;->saveFile(Landroid/content/Context;Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    move-object v8, v4

    :goto_0
    if-eqz v9, :cond_b

    .line 404
    :try_start_4
    new-instance v10, Ljava/io/OutputStreamWriter;

    iget v11, p0, LServices/INIFile;->flags:I

    and-int/lit8 v11, v11, 0x8

    if-eqz v11, :cond_6

    const-string v11, "UTF-8"

    goto :goto_1

    :cond_6
    const-string v11, "iso-8859-1"

    :goto_1
    invoke-direct {v10, v9, v11}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 405
    new-instance v9, Ljava/io/BufferedWriter;

    invoke-direct {v9, v10, v6}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_7
    const/4 v6, 0x0

    .line 407
    :cond_8
    :goto_2
    :try_start_5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_a

    .line 408
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 410
    iget-object v11, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v11, v10}, LServices/INIFile$GroupInsensitiveMap;->get(Ljava/lang/String;)LServices/INIgroups;

    move-result-object v10

    if-eqz v10, :cond_8

    .line 414
    invoke-virtual {v10}, LServices/INIgroups;->toString()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_7

    .line 415
    invoke-virtual {v10}, LServices/INIgroups;->getItems()Ljava/util/Map;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Map;->size()I

    move-result v10

    if-lez v10, :cond_7

    if-eqz v6, :cond_9

    const-string v6, "\r\n"

    .line 417
    invoke-virtual {v9, v6}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 419
    :cond_9
    invoke-virtual {v9, v11}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    const/4 v6, 0x1

    goto :goto_2

    .line 431
    :cond_a
    :try_start_6
    monitor-exit v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto/16 :goto_7

    :catchall_1
    move-exception v6

    const/4 v7, 0x1

    goto :goto_4

    :catchall_2
    move-exception v6

    goto :goto_3

    .line 402
    :cond_b
    :try_start_7
    new-instance v6, Ljava/io/IOException;

    invoke-direct {v6}, Ljava/io/IOException;-><init>()V

    throw v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :catchall_3
    move-exception v6

    move-object v8, v4

    move-object v9, v8

    :goto_3
    const/4 v7, 0x0

    .line 431
    :goto_4
    :try_start_8
    monitor-exit v5
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :try_start_9
    throw v6
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    :catchall_4
    move-exception v6

    goto :goto_4

    .line 435
    :cond_c
    :try_start_a
    invoke-static {v2}, LServices/CServices;->allowWriteFileMode(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_f

    .line 437
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 439
    :try_start_b
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_d

    .line 440
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 441
    :cond_d
    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_e

    .line 442
    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    .line 444
    :cond_e
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_5

    :catch_0
    move-object v9, v4

    goto :goto_8

    .line 448
    :cond_f
    :try_start_c
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 449
    sget-object v7, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {v7, v5}, LServices/CServices;->saveFile(Landroid/content/Context;Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object v5
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_1
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    move-object v8, v4

    :goto_5
    if-eqz v5, :cond_12

    .line 454
    :try_start_d
    new-instance v7, Ljava/io/OutputStreamWriter;

    iget v9, p0, LServices/INIFile;->flags:I

    and-int/lit8 v9, v9, 0x8

    if-eqz v9, :cond_10

    const-string v9, "UTF-8"

    goto :goto_6

    :cond_10
    const-string v9, "iso-8859-1"

    :goto_6
    invoke-direct {v7, v5, v9}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 455
    new-instance v9, Ljava/io/BufferedWriter;

    invoke-direct {v9, v7, v6}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    :try_start_e
    const-string v5, "\r\n"

    .line 456
    invoke-virtual {v9, v5}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_2
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    :goto_7
    if-eqz v9, :cond_11

    .line 467
    invoke-direct {p0, v9}, LServices/INIFile;->closeWriter(Ljava/io/Writer;)V

    :cond_11
    const/4 v7, 0x1

    goto :goto_9

    .line 453
    :cond_12
    :try_start_f
    new-instance v5, Ljava/io/IOException;

    invoke-direct {v5}, Ljava/io/IOException;-><init>()V

    throw v5
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_0
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    :catchall_5
    move-exception v0

    goto :goto_b

    :catch_1
    move-object v8, v4

    move-object v9, v8

    :catch_2
    :goto_8
    const/4 v7, 0x0

    :catch_3
    :try_start_10
    const-string v5, "Writer error: IO exception"

    .line 461
    invoke-static {v5}, LRuntime/Log;->Log(Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    if-eqz v9, :cond_13

    .line 467
    invoke-direct {p0, v9}, LServices/INIFile;->closeWriter(Ljava/io/Writer;)V

    :cond_13
    :goto_9
    if-eqz v8, :cond_16

    .line 475
    :try_start_11
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_16

    .line 477
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 479
    invoke-static {v2}, LServices/CServices;->allowWriteFileMode(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 482
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 483
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 486
    :cond_14
    invoke-virtual {v8, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 489
    :cond_15
    iput-boolean v3, p0, LServices/INIFile;->modified:Z

    .line 491
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-array v1, v1, [Ljava/lang/String;

    .line 492
    invoke-virtual {v5}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    .line 491
    invoke-static {v0, v1, v4, v4}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_4

    goto :goto_a

    :catch_4
    const-string v0, "Replace INI tmp error: other exception"

    .line 498
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 502
    :cond_16
    :goto_a
    iput-boolean v3, p0, LServices/INIFile;->saving:Z

    return v7

    :catchall_6
    move-exception v0

    move-object v4, v9

    :goto_b
    if-eqz v4, :cond_17

    .line 467
    invoke-direct {p0, v4}, LServices/INIFile;->closeWriter(Ljava/io/Writer;)V

    .line 470
    :cond_17
    goto :goto_d

    :goto_c
    throw v0

    :goto_d
    goto :goto_c
.end method

.method public saveFromPermision()Z
    .locals 3

    .line 303
    iget-object v0, p0, LServices/INIFile;->currentFile:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 306
    :cond_0
    iget-object v0, p0, LServices/INIFile;->currentFile:Ljava/lang/String;

    invoke-direct {p0, v0}, LServices/INIFile;->makeFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 308
    iget v2, p0, LServices/INIFile;->flags:I

    and-int/lit8 v2, v2, 0x40

    if-eqz v2, :cond_1

    return v1

    .line 311
    :cond_1
    iget-boolean v1, p0, LServices/INIFile;->enabled_perms:Z

    if-nez v1, :cond_3

    if-eqz v0, :cond_3

    sget-object v1, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    .line 312
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 314
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->hasPermissionGranted(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 316
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v2, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, LServices/INIFile$1;

    invoke-direct {v2, p0}, LServices/INIFile$1;-><init>(LServices/INIFile;)V

    invoke-virtual {v0, v1, v2}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    goto :goto_0

    .line 335
    :cond_2
    invoke-virtual {p0}, LServices/INIFile;->save()Z

    move-result v0

    iput-boolean v0, p0, LServices/INIFile;->saved:Z

    goto :goto_0

    .line 338
    :cond_3
    invoke-virtual {p0}, LServices/INIFile;->save()Z

    move-result v0

    iput-boolean v0, p0, LServices/INIFile;->saved:Z

    .line 340
    :goto_0
    iget-boolean v0, p0, LServices/INIFile;->saved:Z

    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method public setFileName(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "filename"
        }
    .end annotation

    .line 100
    iget-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v0}, LServices/INIFile$GroupInsensitiveMap;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 101
    invoke-virtual {p0}, LServices/INIFile;->saveFromPermision()Z

    .line 104
    :cond_0
    invoke-virtual {p0}, LServices/INIFile;->clear()V

    const/4 v0, 0x0

    .line 105
    iput-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    .line 107
    iput-object p1, p0, LServices/INIFile;->currentFile:Ljava/lang/String;

    .line 108
    new-instance p1, LServices/INIFile$GroupInsensitiveMap;

    invoke-direct {p1, p0, v0}, LServices/INIFile$GroupInsensitiveMap;-><init>(LServices/INIFile;LServices/INIFile$1;)V

    iput-object p1, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    .line 110
    invoke-direct {p0}, LServices/INIFile;->loadFromPermission()V

    return-void
.end method

.method public setIntegerItem(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "Group",
            "Item",
            "Value"
        }
    .end annotation

    .line 202
    iget-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v0, p1}, LServices/INIFile$GroupInsensitiveMap;->get(Ljava/lang/String;)LServices/INIgroups;

    move-result-object v0

    if-nez v0, :cond_0

    .line 205
    new-instance v0, LServices/INIgroups;

    invoke-direct {v0, p1}, LServices/INIgroups;-><init>(Ljava/lang/String;)V

    .line 206
    iget-object v1, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v1, p1, v0}, LServices/INIFile$GroupInsensitiveMap;->put(Ljava/lang/String;LServices/INIgroups;)LServices/INIgroups;

    .line 208
    :cond_0
    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, LServices/INIgroups;->setItem(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 209
    iput-boolean p1, p0, LServices/INIFile;->modified:Z

    return-void
.end method

.method public setStringItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "Group",
            "Item",
            "Value"
        }
    .end annotation

    .line 188
    iget-object v0, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v0, p1}, LServices/INIFile$GroupInsensitiveMap;->get(Ljava/lang/String;)LServices/INIgroups;

    move-result-object v0

    if-nez v0, :cond_0

    .line 191
    new-instance v0, LServices/INIgroups;

    invoke-direct {v0, p1}, LServices/INIgroups;-><init>(Ljava/lang/String;)V

    .line 192
    iget-object v1, p0, LServices/INIFile;->IniGroups:LServices/INIFile$GroupInsensitiveMap;

    invoke-virtual {v1, p1, v0}, LServices/INIFile$GroupInsensitiveMap;->put(Ljava/lang/String;LServices/INIgroups;)LServices/INIgroups;

    .line 194
    :cond_0
    invoke-virtual {v0, p2, p3}, LServices/INIgroups;->setItem(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 195
    iput-boolean p1, p0, LServices/INIFile;->modified:Z

    return-void
.end method
