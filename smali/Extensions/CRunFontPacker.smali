.class public LExtensions/CRunFontPacker;
.super LExtensions/CRunExtension;
.source "CRunFontPacker.java"


# static fields
.field public static final ACTREADINTERNALFONTS:I = 0x0

.field public static final ACTREADPACKEDFONTS:I = 0x1

.field public static final CNDONERROR:I = 0x4

.field public static final CNDONINTERNALFONT:I = 0x0

.field public static final CNDONINTERNALFONTAVAILABLE:I = 0x2

.field public static final CNDONPACKEDFONT:I = 0x1

.field public static final CNDONPACKEDFONTAVAILABLE:I = 0x3

.field public static final CND_LAST:I = 0x5

.field public static final EXPDEFAULTFONTSIZE:I = 0x4

.field public static final EXPDEFAULTFONTSTYLE:I = 0x5

.field public static final EXPINTERNALQTY:I = 0x0

.field public static final EXPINTFONTNAME:I = 0x1

.field public static final EXPLASTERROR:I = 0x6

.field public static final EXPPACKEDQTY:I = 0x2

.field public static final EXPPACKFONTNAME:I = 0x3


# instance fields
.field private InternalFonts:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private PackedFonts:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private listInternal:[[Ljava/lang/String;

.field private listPacked:[[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 61
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput-object v0, p0, LExtensions/CRunFontPacker;->PackedFonts:Ljava/util/HashMap;

    .line 55
    iput-object v0, p0, LExtensions/CRunFontPacker;->InternalFonts:Ljava/util/HashMap;

    .line 56
    iput-object v0, p0, LExtensions/CRunFontPacker;->listInternal:[[Ljava/lang/String;

    .line 57
    iput-object v0, p0, LExtensions/CRunFontPacker;->listPacked:[[Ljava/lang/String;

    const/4 v0, 0x1

    .line 62
    sput-boolean v0, LRuntime/MMFRuntime;->FONTPACK:Z

    return-void
.end method

.method private HashToArray(Ljava/util/HashMap;)[[Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "map"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "**>;)[[",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 278
    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    aput v1, v2, v3

    const/4 v1, 0x0

    aput v0, v2, v1

    const-class v0, Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/String;

    .line 280
    invoke-virtual {p1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v2

    .line 281
    invoke-virtual {p1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p1

    const/4 v4, 0x0

    .line 283
    :goto_0
    array-length v5, v0

    if-ge v4, v5, :cond_1

    .line 284
    aget-object v5, v2, v4

    if-eqz v5, :cond_0

    .line 285
    aget-object v5, v0, v4

    aget-object v6, v2, v4

    aput-object v6, v5, v1

    .line 286
    aget-object v5, v0, v4

    aget-object v6, p1, v4

    aput-object v6, v5, v3

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private actReadInternalFonts(LActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 191
    invoke-static {}, LServices/FontUtils;->enumInternalFonts()LServices/FontUtils$IgnoreCaseMap;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunFontPacker;->InternalFonts:Ljava/util/HashMap;

    if-eqz p1, :cond_0

    .line 193
    invoke-direct {p0, p1}, LExtensions/CRunFontPacker;->HashToArray(Ljava/util/HashMap;)[[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[Ljava/lang/String;

    iput-object p1, p0, LExtensions/CRunFontPacker;->listInternal:[[Ljava/lang/String;

    .line 194
    iget-object p1, p0, LExtensions/CRunFontPacker;->ho:LObjects/CExtension;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, LObjects/CExtension;->pushEvent(II)V

    :cond_0
    return-void
.end method

.method private actReadPackedFonts(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 200
    invoke-static {}, LServices/FontUtils;->enumPackedFonts()LServices/FontUtils$IgnoreCaseMap;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunFontPacker;->PackedFonts:Ljava/util/HashMap;

    if-eqz p1, :cond_0

    .line 202
    invoke-direct {p0, p1}, LExtensions/CRunFontPacker;->HashToArray(Ljava/util/HashMap;)[[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[Ljava/lang/String;

    iput-object p1, p0, LExtensions/CRunFontPacker;->listPacked:[[Ljava/lang/String;

    .line 203
    iget-object p1, p0, LExtensions/CRunFontPacker;->ho:LObjects/CExtension;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    :cond_0
    return-void
.end method

.method private cndOnError(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method private cndOnInternalFont(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private cndOnInternalFontAvailable(LConditions/CCndExtension;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 164
    iget-object v0, p0, LExtensions/CRunFontPacker;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 165
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 166
    iget-object v0, p0, LExtensions/CRunFontPacker;->InternalFonts:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndOnPackedFont(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private cndOnPackedFontAvailable(LConditions/CCndExtension;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 174
    iget-object v0, p0, LExtensions/CRunFontPacker;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 175
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 176
    iget-object v0, p0, LExtensions/CRunFontPacker;->PackedFonts:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private expDefaultFontSize()LExpressions/CValue;
    .locals 2

    .line 246
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, LExtensions/CRunFontPacker;->ho:LObjects/CExtension;

    invoke-virtual {v1}, LObjects/CExtension;->getControlsContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 249
    invoke-virtual {v0}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    float-to-int v0, v0

    .line 250
    new-instance v1, LExpressions/CValue;

    mul-int/lit8 v0, v0, 0x48

    div-int/lit8 v0, v0, 0x60

    invoke-direct {v1, v0}, LExpressions/CValue;-><init>(I)V

    return-object v1
.end method

.method private expDefaultFontStyle()LExpressions/CValue;
    .locals 2

    .line 256
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, LExtensions/CRunFontPacker;->ho:LObjects/CExtension;

    invoke-virtual {v1}, LObjects/CExtension;->getControlsContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 258
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 259
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Typeface;->getStyle()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 261
    :goto_0
    new-instance v1, LExpressions/CValue;

    invoke-direct {v1, v0}, LExpressions/CValue;-><init>(I)V

    return-object v1
.end method

.method private expIntFontName()LExpressions/CValue;
    .locals 2

    .line 218
    iget-object v0, p0, LExtensions/CRunFontPacker;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 219
    iget-object v1, p0, LExtensions/CRunFontPacker;->listInternal:[[Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 220
    aget-object v0, v1, v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 222
    :goto_0
    new-instance v1, LExpressions/CValue;

    invoke-direct {v1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object v1
.end method

.method private expInternalQty()LExpressions/CValue;
    .locals 2

    .line 209
    iget-object v0, p0, LExtensions/CRunFontPacker;->InternalFonts:Ljava/util/HashMap;

    if-nez v0, :cond_0

    .line 210
    new-instance v0, LExpressions/CValue;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LExpressions/CValue;-><init>(I)V

    return-object v0

    .line 212
    :cond_0
    new-instance v1, LExpressions/CValue;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    invoke-direct {v1, v0}, LExpressions/CValue;-><init>(I)V

    return-object v1
.end method

.method private expLastError()LExpressions/CValue;
    .locals 2

    .line 266
    new-instance v0, LExpressions/CValue;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LExpressions/CValue;-><init>(I)V

    return-object v0
.end method

.method private expPackFontName()LExpressions/CValue;
    .locals 2

    .line 236
    iget-object v0, p0, LExtensions/CRunFontPacker;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 237
    iget-object v1, p0, LExtensions/CRunFontPacker;->listPacked:[[Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 238
    aget-object v0, v1, v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 240
    :goto_0
    new-instance v1, LExpressions/CValue;

    invoke-direct {v1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object v1
.end method

.method private expPackedQty()LExpressions/CValue;
    .locals 2

    .line 227
    iget-object v0, p0, LExtensions/CRunFontPacker;->PackedFonts:Ljava/util/HashMap;

    if-nez v0, :cond_0

    .line 228
    new-instance v0, LExpressions/CValue;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LExpressions/CValue;-><init>(I)V

    return-object v0

    .line 230
    :cond_0
    new-instance v1, LExpressions/CValue;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    invoke-direct {v1, v0}, LExpressions/CValue;-><init>(I)V

    return-object v1
.end method


# virtual methods
.method public action(ILActions/CActExtension;)V
    .locals 1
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

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 123
    :cond_0
    invoke-direct {p0, p2}, LExtensions/CRunFontPacker;->actReadPackedFonts(LActions/CActExtension;)V

    goto :goto_0

    .line 120
    :cond_1
    invoke-direct {p0, p2}, LExtensions/CRunFontPacker;->actReadInternalFonts(LActions/CActExtension;)V

    :goto_0
    return-void
.end method

.method public condition(ILConditions/CCndExtension;)Z
    .locals 1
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

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 108
    :cond_0
    invoke-direct {p0, p2}, LExtensions/CRunFontPacker;->cndOnError(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 106
    :cond_1
    invoke-direct {p0, p2}, LExtensions/CRunFontPacker;->cndOnPackedFontAvailable(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 104
    :cond_2
    invoke-direct {p0, p2}, LExtensions/CRunFontPacker;->cndOnInternalFontAvailable(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 102
    :cond_3
    invoke-direct {p0, p2}, LExtensions/CRunFontPacker;->cndOnPackedFont(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 100
    :cond_4
    invoke-direct {p0, p2}, LExtensions/CRunFontPacker;->cndOnInternalFont(LConditions/CCndExtension;)Z

    move-result p1

    return p1
.end method

.method public continueRunObject()V
    .locals 0

    return-void
.end method

.method public createRunObject(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)Z
    .locals 0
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

    const/4 p1, 0x0

    return p1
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
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    return-object p1

    .line 147
    :pswitch_0
    invoke-direct {p0}, LExtensions/CRunFontPacker;->expLastError()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 145
    :pswitch_1
    invoke-direct {p0}, LExtensions/CRunFontPacker;->expDefaultFontStyle()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 143
    :pswitch_2
    invoke-direct {p0}, LExtensions/CRunFontPacker;->expDefaultFontSize()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 141
    :pswitch_3
    invoke-direct {p0}, LExtensions/CRunFontPacker;->expPackFontName()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 139
    :pswitch_4
    invoke-direct {p0}, LExtensions/CRunFontPacker;->expPackedQty()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 137
    :pswitch_5
    invoke-direct {p0}, LExtensions/CRunFontPacker;->expIntFontName()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 135
    :pswitch_6
    invoke-direct {p0}, LExtensions/CRunFontPacker;->expInternalQty()LExpressions/CValue;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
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

    const/4 v0, 0x5

    return v0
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
