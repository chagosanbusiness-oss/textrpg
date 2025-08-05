.class public LRunLoop/CObjInfo;
.super Ljava/lang/Object;
.source "CObjInfo.java"


# static fields
.field public static final OIEFFECT_ANTIALIASED:I = 0x20000000

.field public static final OILIMITFLAGS_ALL:S = -0x1s

.field public static final OILIMITFLAGS_BACKDROPS:S = 0x10s

.field public static final OILIMITFLAGS_BORDERS:S = 0xfs

.field public static final OILIMITFLAGS_ONCOLLIDE:S = 0x80s

.field public static final OILIMITFLAGS_QUICKBACK:S = 0x200s

.field public static final OILIMITFLAGS_QUICKBORDER:S = 0x400s

.field public static final OILIMITFLAGS_QUICKCOL:S = 0x100s

.field public static final OILIMITFLAGS_QUICKEXT:S = 0x1000s

.field public static final OILIMITFLAGS_QUICKSPR:S = 0x800s


# instance fields
.field public oilActionCount:I

.field public oilActionLoopCount:I

.field public oilAntialias:Z

.field public oilBackColor:I

.field public oilColList:[S

.field public oilCurrentOi:I

.field public oilCurrentRoutine:I

.field public oilEffectParam:I

.field public oilEventCount:I

.field public oilEventCountOR:I

.field public oilEvents:I

.field public oilHFII:S

.field public oilIndex:S

.field public oilIndexEffect:I

.field public oilInkEffect:I

.field public oilLimitFlags:S

.field public oilLimitList:I

.field public oilListSelected:S

.field public oilNObjects:I

.field public oilName:Ljava/lang/String;

.field public oilNext:I

.field public oilNextFlag:Z

.field public oilNumOfSelected:I

.field public oilOCFlags2:S

.field public oilOEFlags:I

.field public oilOIFlags:S

.field public oilObject:S

.field public oilOi:S

.field public oilQualifiers:[S

.field public oilType:S

.field public oilWrap:B


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, LRunLoop/CObjInfo;->oilNextFlag:Z

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, LRunLoop/CObjInfo;->oilName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public copyData(LOI/COI;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "oiPtr"
        }
    .end annotation

    .line 80
    iget-short v0, p1, LOI/COI;->oiHandle:S

    iput-short v0, p0, LRunLoop/CObjInfo;->oilOi:S

    .line 81
    iget-short v0, p1, LOI/COI;->oiType:S

    iput-short v0, p0, LRunLoop/CObjInfo;->oilType:S

    .line 83
    iget-short v0, p1, LOI/COI;->oiFlags:S

    iput-short v0, p0, LRunLoop/CObjInfo;->oilOIFlags:S

    .line 84
    iget-object v0, p1, LOI/COI;->oiOC:LOI/COC;

    check-cast v0, LOI/CObjectCommon;

    .line 85
    iget-short v1, v0, LOI/CObjectCommon;->ocFlags2:S

    iput-short v1, p0, LRunLoop/CObjInfo;->oilOCFlags2:S

    .line 86
    iget v1, p1, LOI/COI;->oiInkEffect:I

    iput v1, p0, LRunLoop/CObjInfo;->oilInkEffect:I

    .line 87
    iget v1, p1, LOI/COI;->oiInkEffectParam:I

    iput v1, p0, LRunLoop/CObjInfo;->oilEffectParam:I

    .line 88
    iget v1, p1, LOI/COI;->oiIndexEffect:I

    iput v1, p0, LRunLoop/CObjInfo;->oilIndexEffect:I

    .line 89
    iget v1, v0, LOI/CObjectCommon;->ocOEFlags:I

    iput v1, p0, LRunLoop/CObjInfo;->oilOEFlags:I

    .line 90
    iget v1, v0, LOI/CObjectCommon;->ocBackColor:I

    iput v1, p0, LRunLoop/CObjInfo;->oilBackColor:I

    const/4 v1, 0x0

    .line 91
    iput v1, p0, LRunLoop/CObjInfo;->oilEventCount:I

    const/4 v2, -0x1

    .line 92
    iput-short v2, p0, LRunLoop/CObjInfo;->oilObject:S

    .line 93
    iput-short v1, p0, LRunLoop/CObjInfo;->oilIndex:S

    .line 94
    iput-short v2, p0, LRunLoop/CObjInfo;->oilLimitFlags:S

    .line 95
    iget-object v3, p1, LOI/COI;->oiName:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 97
    new-instance v3, Ljava/lang/String;

    iget-object p1, p1, LOI/COI;->oiName:Ljava/lang/String;

    invoke-direct {v3, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v3, p0, LRunLoop/CObjInfo;->oilName:Ljava/lang/String;

    :cond_0
    const/16 p1, 0x8

    new-array v3, p1, [S

    .line 100
    iput-object v3, p0, LRunLoop/CObjInfo;->oilQualifiers:[S

    :goto_0
    if-ge v1, p1, :cond_1

    .line 101
    iget-object v3, v0, LOI/CObjectCommon;->ocQualifiers:[S

    aget-short v3, v3, v1

    const v4, 0x8000

    and-int/2addr v3, v4

    if-nez v3, :cond_1

    .line 103
    iget-object v3, p0, LRunLoop/CObjInfo;->oilQualifiers:[S

    iget-object v4, v0, LOI/CObjectCommon;->ocQualifiers:[S

    aget-short v4, v4, v1

    aput-short v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-ge v1, p1, :cond_2

    .line 107
    iget-object v0, p0, LRunLoop/CObjInfo;->oilQualifiers:[S

    aput-short v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 109
    iput-object p1, p0, LRunLoop/CObjInfo;->oilColList:[S

    return-void
.end method
