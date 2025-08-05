.class public LServices/FontUtils;
.super Ljava/lang/Object;
.source "FontUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LServices/FontUtils$IgnoreCaseMap;
    }
.end annotation


# instance fields
.field private InternalFonts:LServices/FontUtils$IgnoreCaseMap;

.field private PackedFonts:LServices/FontUtils$IgnoreCaseMap;

.field private final mCacheFonts:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field

.field public packed:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 41
    iput-boolean v0, p0, LServices/FontUtils;->packed:Z

    const/4 v0, 0x0

    .line 42
    iput-object v0, p0, LServices/FontUtils;->PackedFonts:LServices/FontUtils$IgnoreCaseMap;

    .line 43
    iput-object v0, p0, LServices/FontUtils;->InternalFonts:LServices/FontUtils$IgnoreCaseMap;

    .line 46
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, LServices/FontUtils;->mCacheFonts:Ljava/util/Hashtable;

    .line 49
    invoke-static {}, LServices/FontUtils;->enumInternalFonts()LServices/FontUtils$IgnoreCaseMap;

    move-result-object v0

    iput-object v0, p0, LServices/FontUtils;->InternalFonts:LServices/FontUtils$IgnoreCaseMap;

    .line 50
    sget-boolean v0, LRuntime/MMFRuntime;->FONTPACK:Z

    if-eqz v0, :cond_0

    .line 51
    invoke-static {}, LServices/FontUtils;->enumPackedFonts()LServices/FontUtils$IgnoreCaseMap;

    move-result-object v0

    iput-object v0, p0, LServices/FontUtils;->PackedFonts:LServices/FontUtils$IgnoreCaseMap;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 53
    iput-boolean v0, p0, LServices/FontUtils;->packed:Z

    :cond_0
    return-void
.end method

.method public static enumInternalFonts()LServices/FontUtils$IgnoreCaseMap;
    .locals 11

    const-string v0, "/system/fonts"

    const-string v1, "/system/font"

    const-string v2, "/data/fonts"

    .line 124
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 125
    new-instance v1, LServices/FontUtils$IgnoreCaseMap;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, LServices/FontUtils$IgnoreCaseMap;-><init>(LServices/FontUtils$1;)V

    .line 127
    new-instance v3, LServices/TTFReader;

    invoke-direct {v3}, LServices/TTFReader;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x3

    if-ge v5, v6, :cond_4

    .line 129
    aget-object v6, v0, v5

    .line 131
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 133
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_0

    goto :goto_2

    .line 136
    :cond_0
    invoke-virtual {v7}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v6

    if-nez v6, :cond_1

    goto :goto_2

    .line 141
    :cond_1
    array-length v7, v6

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v7, :cond_3

    aget-object v9, v6, v8

    .line 143
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, LServices/TTFReader;->getTTFname(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_2

    .line 146
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v10, v9}, LServices/FontUtils$IgnoreCaseMap;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 150
    :cond_4
    invoke-virtual {v1}, LServices/FontUtils$IgnoreCaseMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    move-object v1, v2

    :cond_5
    return-object v1
.end method

.method public static enumPackedFonts()LServices/FontUtils$IgnoreCaseMap;
    .locals 8

    .line 156
    new-instance v0, LServices/FontUtils$IgnoreCaseMap;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LServices/FontUtils$IgnoreCaseMap;-><init>(LServices/FontUtils$1;)V

    .line 159
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 160
    invoke-virtual {v2}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    :try_start_0
    const-string v3, "fonts"

    .line 163
    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 166
    :goto_0
    array-length v5, v2

    if-ge v4, v5, :cond_1

    .line 168
    aget-object v5, v2, v4

    aget-object v6, v2, v4

    const/16 v7, 0x2e

    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    invoke-virtual {v5, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 171
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    aget-object v6, v2, v4

    invoke-virtual {v0, v5, v6}, LServices/FontUtils$IgnoreCaseMap;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catch_0
    move-exception v2

    .line 177
    sget-boolean v3, LRuntime/MMFRuntime;->isDebuggable:Z

    if-eqz v3, :cond_1

    .line 178
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 182
    :cond_1
    invoke-virtual {v0}, LServices/FontUtils$IgnoreCaseMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    move-object v0, v1

    :cond_2
    return-object v0
.end method


# virtual methods
.method public InternalFontPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 210
    iget-object v0, p0, LServices/FontUtils;->InternalFonts:LServices/FontUtils$IgnoreCaseMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, LServices/FontUtils$IgnoreCaseMap;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 211
    iget-object v0, p0, LServices/FontUtils;->InternalFonts:LServices/FontUtils$IgnoreCaseMap;

    invoke-virtual {v0, p1}, LServices/FontUtils$IgnoreCaseMap;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public isFontInternal(Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 187
    iget-object v0, p0, LServices/FontUtils;->InternalFonts:LServices/FontUtils$IgnoreCaseMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, LServices/FontUtils$IgnoreCaseMap;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isFontPacked(Ljava/lang/String;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 195
    iget-object v0, p0, LServices/FontUtils;->PackedFonts:LServices/FontUtils$IgnoreCaseMap;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, LServices/FontUtils$IgnoreCaseMap;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 198
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 200
    iget-object v0, p0, LServices/FontUtils;->PackedFonts:LServices/FontUtils$IgnoreCaseMap;

    invoke-virtual {v0}, LServices/FontUtils$IgnoreCaseMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 201
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public loadFontFromAssets(Ljava/lang/String;III)Landroid/graphics/Typeface;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "fontName",
            "italic",
            "weight",
            "style"
        }
    .end annotation

    const/16 v0, 0x1f4

    if-lt p3, v0, :cond_0

    .line 65
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " Bold"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    :cond_0
    move-object p3, p1

    :goto_0
    if-eqz p2, :cond_1

    .line 68
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " Italic"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 72
    :cond_1
    iget-object p2, p0, LServices/FontUtils;->mCacheFonts:Ljava/util/Hashtable;

    monitor-enter p2

    .line 74
    :try_start_0
    iget-object v0, p0, LServices/FontUtils;->mCacheFonts:Ljava/util/Hashtable;

    invoke-virtual {v0, p3}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 76
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 77
    iget-object v0, p0, LServices/FontUtils;->PackedFonts:LServices/FontUtils$IgnoreCaseMap;

    if-eqz v0, :cond_7

    .line 79
    invoke-virtual {v0, p3}, LServices/FontUtils$IgnoreCaseMap;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 81
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "fonts/"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LServices/FontUtils;->PackedFonts:LServices/FontUtils$IgnoreCaseMap;

    invoke-virtual {v0, p3}, LServices/FontUtils$IgnoreCaseMap;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p1, p4}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    goto/16 :goto_2

    .line 86
    :cond_2
    iget-object v0, p0, LServices/FontUtils;->PackedFonts:LServices/FontUtils$IgnoreCaseMap;

    invoke-virtual {v0, p1}, LServices/FontUtils$IgnoreCaseMap;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " Regular"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 89
    :cond_3
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 90
    iget-object v1, p0, LServices/FontUtils;->PackedFonts:LServices/FontUtils$IgnoreCaseMap;

    invoke-virtual {v1, p1}, LServices/FontUtils$IgnoreCaseMap;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 92
    iget-object v1, p0, LServices/FontUtils;->PackedFonts:LServices/FontUtils$IgnoreCaseMap;

    invoke-virtual {v1}, LServices/FontUtils$IgnoreCaseMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 94
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 95
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 97
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fonts/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LServices/FontUtils;->PackedFonts:LServices/FontUtils$IgnoreCaseMap;

    invoke-virtual {v1, v2}, LServices/FontUtils$IgnoreCaseMap;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    goto :goto_1

    .line 104
    :cond_5
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fonts/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LServices/FontUtils;->PackedFonts:LServices/FontUtils$IgnoreCaseMap;

    invoke-virtual {v2, p1}, LServices/FontUtils$IgnoreCaseMap;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    .line 106
    :cond_6
    :goto_1
    invoke-static {v0, p4}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_2

    .line 110
    :cond_7
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 112
    :goto_2
    iget-object p4, p0, LServices/FontUtils;->mCacheFonts:Ljava/util/Hashtable;

    invoke-virtual {p4, p3, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    :cond_8
    iget-object p1, p0, LServices/FontUtils;->mCacheFonts:Ljava/util/Hashtable;

    invoke-virtual {p1, p3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Typeface;

    monitor-exit p2

    return-object p1

    :catchall_0
    move-exception p1

    .line 117
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method
