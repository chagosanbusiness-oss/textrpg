.class public LEvents/CEventProgram;
.super Ljava/lang/Object;
.source "CEventProgram.java"


# static fields
.field public static final EVENTOPTION_BREAKCHILD:I = 0x1

.field public static final EVENTS_EXTBASE:S = 0x50s

.field public static final PARAMCLICK_DOUBLE:I = 0x100


# instance fields
.field public bReady:Z

.field public callEndForEach:Z

.field public childEventParam:LParams/PARAM_CHILDEVENT;

.field public childEventSelectionStack:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/ArrayList<",
            "LEvents/SaveSelection;",
            ">;>;"
        }
    .end annotation
.end field

.field colBuffer:[S

.field public complexOnLoop:Z

.field public defaultEvgFlagsMask:I

.field public eventPointersCnd:[S

.field public eventPointersGroup:[LEvents/CEventGroup;

.field public events:[LEvents/CEventGroup;

.field public evtNSelectedObjects:I

.field public limitBuffer:[S

.field public listPointers:[I

.field public maxObjects:S

.field public maxOi:S

.field public nConditions:[S

.field public nEvents:I

.field public nPlayers:S

.field public nQualifiers:S

.field qualOilPos:I

.field qualOilPos2:I

.field qualOilPtr:I

.field qualOilPtr2:I

.field public qualToOiList:[LEvents/CQualToOiList;

.field public qualifiers:[LEvents/CLoadQualifiers;

.field public repeatFlag:Z

.field public rh1stObjectNumber:S

.field public rh2ActionCount:I

.field public rh2ActionEndRoutine:Z

.field public rh2ActionLoop:Z

.field public rh2ActionLoopCount:I

.field public rh2ActionOn:Z

.field public rh2CurrentClick:S

.field public rh2EnablePick:Z

.field public rh2EventCount:I

.field public rh2EventPos:LObjects/CObject;

.field public rh2EventPosOiList:I

.field public rh2EventPrev:LObjects/CObject;

.field public rh2EventPrevOiList:LRunLoop/CObjInfo;

.field public rh2EventQualPos:LEvents/CQualToOiList;

.field public rh2EventQualPosNum:I

.field public rh2EventType:S

.field public rh2PushedEvents:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LEvents/CPushedEvent;",
            ">;"
        }
    .end annotation
.end field

.field public rh2ShuffleBuffer:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LObjects/CObject;",
            ">;"
        }
    .end annotation
.end field

.field public rh3CurrentMenu:I

.field public rh3DoStop:Z

.field public rh4CheckDoneInstart:Z

.field public rh4ConditionsFalse:Z

.field public rh4EventCountOR:I

.field public rh4PickFlags:[I

.field public rh4TimerEventsBase:I

.field public rh4_2ndObject:LObjects/CObject;

.field public rhCurCode:I

.field public rhCurObjectNumber:S

.field public rhCurOi:S

.field public rhCurParam0:I

.field public rhCurParam1:I

.field public rhCurParamString:Ljava/lang/String;

.field public rhEventAlways:Z

.field public rhEventGroup:LEvents/CEventGroup;

.field public rhEvents:[I

.field public rhPtr:LRunLoop/CRun;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    const/4 v1, 0x0

    .line 68
    iput-short v1, p0, LEvents/CEventProgram;->maxObjects:S

    .line 69
    iput-short v1, p0, LEvents/CEventProgram;->maxOi:S

    .line 70
    iput-short v1, p0, LEvents/CEventProgram;->nPlayers:S

    const/16 v2, 0x11

    new-array v2, v2, [S

    .line 71
    iput-object v2, p0, LEvents/CEventProgram;->nConditions:[S

    .line 72
    iput-short v1, p0, LEvents/CEventProgram;->nQualifiers:S

    .line 73
    iput v1, p0, LEvents/CEventProgram;->nEvents:I

    .line 74
    iput-object v0, p0, LEvents/CEventProgram;->qualifiers:[LEvents/CLoadQualifiers;

    .line 76
    iput-object v0, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    .line 77
    iput-object v0, p0, LEvents/CEventProgram;->listPointers:[I

    .line 78
    iput-object v0, p0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    .line 79
    iput-object v0, p0, LEvents/CEventProgram;->eventPointersCnd:[S

    .line 80
    iput-object v0, p0, LEvents/CEventProgram;->limitBuffer:[S

    const/16 v2, 0x8

    new-array v2, v2, [I

    .line 81
    iput-object v2, p0, LEvents/CEventProgram;->rhEvents:[I

    .line 82
    iput-boolean v1, p0, LEvents/CEventProgram;->rhEventAlways:Z

    .line 84
    iput-object v0, p0, LEvents/CEventProgram;->colBuffer:[S

    .line 89
    iput-boolean v1, p0, LEvents/CEventProgram;->rh4CheckDoneInstart:Z

    const/4 v2, 0x4

    new-array v2, v2, [I

    .line 92
    iput-object v2, p0, LEvents/CEventProgram;->rh4PickFlags:[I

    .line 93
    iput-boolean v1, p0, LEvents/CEventProgram;->rh2ActionLoop:Z

    .line 94
    iput-boolean v1, p0, LEvents/CEventProgram;->rh2ActionOn:Z

    .line 95
    iput-boolean v1, p0, LEvents/CEventProgram;->rh2EnablePick:Z

    .line 96
    iput v1, p0, LEvents/CEventProgram;->rh2EventCount:I

    .line 97
    iput v1, p0, LEvents/CEventProgram;->rh2ActionCount:I

    .line 98
    iput v1, p0, LEvents/CEventProgram;->rh2ActionLoopCount:I

    .line 100
    iput-boolean v1, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    .line 101
    iput-boolean v1, p0, LEvents/CEventProgram;->rh3DoStop:Z

    .line 102
    iput-object v0, p0, LEvents/CEventProgram;->rh2EventQualPos:LEvents/CQualToOiList;

    .line 108
    iput v1, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    .line 109
    iput-boolean v1, p0, LEvents/CEventProgram;->repeatFlag:Z

    const/4 v2, -0x1

    .line 116
    iput-short v2, p0, LEvents/CEventProgram;->rh2CurrentClick:S

    .line 118
    iput-boolean v1, p0, LEvents/CEventProgram;->bReady:Z

    .line 119
    iput-object v0, p0, LEvents/CEventProgram;->rh2ShuffleBuffer:Ljava/util/ArrayList;

    .line 122
    iput-object v0, p0, LEvents/CEventProgram;->rh2PushedEvents:Ljava/util/ArrayList;

    .line 123
    iput-boolean v1, p0, LEvents/CEventProgram;->rh2ActionEndRoutine:Z

    .line 124
    iput-boolean v1, p0, LEvents/CEventProgram;->callEndForEach:Z

    .line 125
    iput-boolean v1, p0, LEvents/CEventProgram;->complexOnLoop:Z

    .line 126
    iput-object v0, p0, LEvents/CEventProgram;->childEventParam:LParams/PARAM_CHILDEVENT;

    .line 127
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LEvents/CEventProgram;->childEventSelectionStack:Ljava/util/ArrayList;

    const/16 v0, -0x5ec0

    .line 128
    iput v0, p0, LEvents/CEventProgram;->defaultEvgFlagsMask:I

    return-void
.end method


# virtual methods
.method public AddColList(SSSS)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "oiList",
            "oiNum",
            "oiList2",
            "oiNum2"
        }
    .end annotation

    .line 4350
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-short v0, v0, LRunLoop/CRun;->rhGameFlags:S

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    if-gez p2, :cond_2

    .line 4356
    iget-object p2, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    if-eqz p2, :cond_1

    and-int/lit16 p1, p1, 0x7fff

    .line 4358
    aget-object p1, p2, p1

    .line 4360
    :goto_0
    iget-object p2, p1, LEvents/CQualToOiList;->qoiList:[S

    array-length p2, p2

    if-ge v0, p2, :cond_1

    .line 4361
    iget-object p2, p1, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v1, v0, 0x1

    aget-short p2, p2, v1

    iget-object v1, p1, LEvents/CQualToOiList;->qoiList:[S

    aget-short v1, v1, v0

    invoke-virtual {p0, p2, v1, p3, p4}, LEvents/CEventProgram;->AddColList(SSSS)V

    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    if-gez p4, :cond_4

    .line 4369
    iget-object p4, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    if-eqz p4, :cond_3

    and-int/lit16 p3, p3, 0x7fff

    .line 4371
    aget-object p3, p4, p3

    .line 4373
    :goto_1
    iget-object p4, p3, LEvents/CQualToOiList;->qoiList:[S

    array-length p4, p4

    if-ge v0, p4, :cond_3

    .line 4374
    iget-object p4, p3, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v1, v0, 0x1

    aget-short p4, p4, v1

    iget-object v1, p3, LEvents/CQualToOiList;->qoiList:[S

    aget-short v1, v1, v0

    invoke-virtual {p0, p1, p2, p4, v1}, LEvents/CEventProgram;->AddColList(SSSS)V

    add-int/lit8 v0, v0, 0x2

    goto :goto_1

    :cond_3
    return-void

    .line 4380
    :cond_4
    iget-object p2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object p1, p2, p1

    .line 4382
    iget-object p2, p1, LRunLoop/CObjInfo;->oilColList:[S

    if-nez p2, :cond_5

    const/4 p2, 0x2

    new-array p2, p2, [S

    .line 4384
    iput-object p2, p1, LRunLoop/CObjInfo;->oilColList:[S

    goto :goto_3

    .line 4390
    :cond_5
    iget-object p2, p1, LRunLoop/CObjInfo;->oilColList:[S

    array-length p2, p2

    const/4 v1, 0x0

    :goto_2
    if-ge v1, p2, :cond_7

    .line 4393
    iget-object v2, p1, LRunLoop/CObjInfo;->oilColList:[S

    aget-short v2, v2, v1

    if-ne p4, v2, :cond_6

    return-void

    :cond_6
    add-int/lit8 v1, v1, 0x2

    goto :goto_2

    .line 4399
    :cond_7
    iget-object v1, p1, LRunLoop/CObjInfo;->oilColList:[S

    add-int/lit8 v2, p2, 0x2

    invoke-static {v1, v0, v2}, Ljava/util/Arrays;->copyOfRange([SII)[S

    move-result-object v0

    .line 4400
    iput-object v0, p1, LRunLoop/CObjInfo;->oilColList:[S

    move v0, p2

    .line 4403
    :goto_3
    iget-object p2, p1, LRunLoop/CObjInfo;->oilColList:[S

    aput-short p4, p2, v0

    .line 4404
    iget-object p1, p1, LRunLoop/CObjInfo;->oilColList:[S

    add-int/lit8 v0, v0, 0x1

    aput-short p3, p1, v0

    return-void
.end method

.method public EVTNUM(I)S
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "code"
        }
    .end annotation

    ushr-int/lit8 p1, p1, 0x10

    const v0, 0xffff

    and-int/2addr p1, v0

    int-to-short p1, p1

    return p1
.end method

.method public EVTTYPE(I)S
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "code"
        }
    .end annotation

    const v0, 0xffff

    and-int/2addr p1, v0

    int-to-short p1, p1

    return p1
.end method

.method public addForEach(Ljava/lang/String;LObjects/CObject;S)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pName",
            "pHo",
            "oi"
        }
    .end annotation

    .line 4822
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rh4ForEachs:LEvents/CForEach;

    const/4 v1, 0x0

    move-object v2, v1

    :goto_0
    if-eqz v0, :cond_1

    .line 4826
    iget-object v2, v0, LEvents/CForEach;->name:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget v2, v0, LEvents/CForEach;->oi:I

    if-ne v2, p3, :cond_0

    .line 4828
    invoke-virtual {v0, p2}, LEvents/CForEach;->addObject(LObjects/CObject;)V

    return-void

    .line 4832
    :cond_0
    iget-object v2, v0, LEvents/CForEach;->next:LEvents/CForEach;

    move-object v3, v2

    move-object v2, v0

    move-object v0, v3

    goto :goto_0

    .line 4835
    :cond_1
    new-instance v0, LEvents/CForEach;

    invoke-direct {v0}, LEvents/CForEach;-><init>()V

    if-eqz v2, :cond_2

    .line 4837
    iput-object v0, v2, LEvents/CForEach;->next:LEvents/CForEach;

    goto :goto_1

    .line 4839
    :cond_2
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iput-object v0, v2, LRunLoop/CRun;->rh4ForEachs:LEvents/CForEach;

    .line 4841
    :goto_1
    iput-object v1, v0, LEvents/CForEach;->next:LEvents/CForEach;

    .line 4842
    iput p3, v0, LEvents/CForEach;->oi:I

    .line 4843
    invoke-virtual {v0, p2}, LEvents/CForEach;->addObject(LObjects/CObject;)V

    const/4 p2, -0x1

    .line 4844
    iput p2, v0, LEvents/CForEach;->index:I

    .line 4845
    iput-object p1, v0, LEvents/CForEach;->name:Ljava/lang/String;

    return-void
.end method

.method public assemblePrograms(LRunLoop/CRun;)V
    .locals 34
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "run"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 3420
    iput-object v1, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    const/4 v1, 0x0

    .line 3422
    iput v1, v0, LEvents/CEventProgram;->rh2ActionCount:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 3426
    :goto_0
    iget-object v4, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v4, v4, LRunLoop/CRun;->rhMaxOI:I

    const/4 v5, -0x1

    const/4 v6, 0x1

    if-ge v2, v4, :cond_1

    .line 3428
    iget-object v4, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v4, v4, v2

    iget-short v4, v4, LRunLoop/CObjInfo;->oilOi:S

    if-eq v4, v5, :cond_0

    .line 3430
    iget-object v4, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v4, v4, v2

    iput v5, v4, LRunLoop/CObjInfo;->oilActionCount:I

    .line 3431
    iget-object v4, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v4, v4, v2

    iput-short v1, v4, LRunLoop/CObjInfo;->oilLimitFlags:S

    .line 3432
    iget-object v4, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v4, v4, v2

    iput v5, v4, LRunLoop/CObjInfo;->oilLimitList:I

    .line 3434
    iget-object v4, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v4, v4, v2

    iget-short v4, v4, LRunLoop/CObjInfo;->oilOi:S

    add-int/2addr v4, v6

    if-le v4, v3, :cond_0

    .line 3436
    iget-object v3, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v3, v3, v2

    iget-short v3, v3, LRunLoop/CObjInfo;->oilOi:S

    add-int/2addr v3, v6

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 3442
    iput-object v2, v0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    .line 3444
    iget-short v4, v0, LEvents/CEventProgram;->nQualifiers:S

    const/4 v7, 0x2

    if-lez v4, :cond_a

    .line 3446
    new-array v4, v4, [S

    const/4 v8, 0x0

    .line 3447
    :goto_1
    iget-short v9, v0, LEvents/CEventProgram;->nQualifiers:S

    const/16 v10, 0x8

    if-ge v8, v9, :cond_5

    .line 3449
    iget-object v9, v0, LEvents/CEventProgram;->qualifiers:[LEvents/CLoadQualifiers;

    aget-object v9, v9, v8

    iget-short v9, v9, LEvents/CLoadQualifiers;->qOi:S

    and-int/lit16 v9, v9, 0x7fff

    int-to-short v9, v9

    .line 3450
    aput-short v1, v4, v8

    const/4 v11, 0x0

    .line 3451
    :goto_2
    iget-object v12, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v12, v12, LRunLoop/CRun;->rhMaxOI:I

    if-ge v11, v12, :cond_4

    .line 3453
    iget-object v12, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v12, v12, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v12, v12, v11

    iget-short v12, v12, LRunLoop/CObjInfo;->oilType:S

    iget-object v13, v0, LEvents/CEventProgram;->qualifiers:[LEvents/CLoadQualifiers;

    aget-object v13, v13, v8

    iget-short v13, v13, LEvents/CLoadQualifiers;->qType:S

    if-ne v12, v13, :cond_3

    const/4 v12, 0x0

    :goto_3
    if-ge v12, v10, :cond_3

    .line 3455
    iget-object v13, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v13, v13, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v13, v13, v11

    iget-object v13, v13, LRunLoop/CObjInfo;->oilQualifiers:[S

    aget-short v13, v13, v12

    if-eq v13, v5, :cond_3

    .line 3457
    iget-object v13, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v13, v13, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v13, v13, v11

    iget-object v13, v13, LRunLoop/CObjInfo;->oilQualifiers:[S

    aget-short v13, v13, v12

    if-ne v9, v13, :cond_2

    .line 3459
    aget-short v13, v4, v8

    add-int/2addr v13, v6

    int-to-short v13, v13

    aput-short v13, v4, v8

    :cond_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_3
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 v8, v8, 0x1

    int-to-short v8, v8

    goto :goto_1

    .line 3466
    :cond_5
    new-array v8, v9, [LEvents/CQualToOiList;

    iput-object v8, v0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    const/4 v8, 0x0

    .line 3467
    :goto_4
    iget-short v9, v0, LEvents/CEventProgram;->nQualifiers:S

    if-ge v8, v9, :cond_a

    .line 3469
    iget-object v9, v0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    new-instance v11, LEvents/CQualToOiList;

    invoke-direct {v11}, LEvents/CQualToOiList;-><init>()V

    aput-object v11, v9, v8

    .line 3471
    aget-short v9, v4, v8

    if-eqz v9, :cond_6

    .line 3473
    iget-object v9, v0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    aget-object v9, v9, v8

    aget-short v11, v4, v8

    mul-int/lit8 v11, v11, 0x2

    new-array v11, v11, [S

    iput-object v11, v9, LEvents/CQualToOiList;->qoiList:[S

    .line 3477
    :cond_6
    iget-object v9, v0, LEvents/CEventProgram;->qualifiers:[LEvents/CLoadQualifiers;

    aget-object v9, v9, v8

    iget-short v9, v9, LEvents/CLoadQualifiers;->qOi:S

    and-int/lit16 v9, v9, 0x7fff

    int-to-short v9, v9

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 3478
    :goto_5
    iget-object v13, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v13, v13, LRunLoop/CRun;->rhMaxOI:I

    if-ge v11, v13, :cond_9

    .line 3480
    iget-object v13, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v13, v13, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v13, v13, v11

    iget-short v13, v13, LRunLoop/CObjInfo;->oilType:S

    iget-object v14, v0, LEvents/CEventProgram;->qualifiers:[LEvents/CLoadQualifiers;

    aget-object v14, v14, v8

    iget-short v14, v14, LEvents/CLoadQualifiers;->qType:S

    if-ne v13, v14, :cond_8

    const/4 v13, 0x0

    :goto_6
    if-ge v13, v10, :cond_8

    .line 3482
    iget-object v14, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v14, v14, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v14, v14, v11

    iget-object v14, v14, LRunLoop/CObjInfo;->oilQualifiers:[S

    aget-short v14, v14, v13

    if-eq v14, v5, :cond_8

    .line 3484
    iget-object v14, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v14, v14, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v14, v14, v11

    iget-object v14, v14, LRunLoop/CObjInfo;->oilQualifiers:[S

    aget-short v14, v14, v13

    if-ne v9, v14, :cond_7

    .line 3486
    iget-object v14, v0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    aget-object v14, v14, v8

    iget-object v14, v14, LEvents/CQualToOiList;->qoiList:[S

    mul-int/lit8 v15, v12, 0x2

    iget-object v10, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v10, v10, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v10, v10, v11

    iget-short v10, v10, LRunLoop/CObjInfo;->oilOi:S

    aput-short v10, v14, v15

    .line 3487
    iget-object v10, v0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    aget-object v10, v10, v8

    iget-object v10, v10, LEvents/CQualToOiList;->qoiList:[S

    add-int/2addr v15, v6

    int-to-short v14, v11

    aput-short v14, v10, v15

    add-int/lit8 v12, v12, 0x1

    :cond_7
    add-int/lit8 v13, v13, 0x1

    const/16 v10, 0x8

    goto :goto_6

    :cond_8
    add-int/lit8 v11, v11, 0x1

    const/16 v10, 0x8

    goto :goto_5

    .line 3493
    :cond_9
    iget-object v9, v0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    aget-object v9, v9, v8

    iput v5, v9, LEvents/CQualToOiList;->qoiActionCount:I

    add-int/lit8 v8, v8, 0x1

    int-to-short v8, v8

    const/16 v10, 0x8

    goto/16 :goto_4

    :cond_a
    mul-int/lit8 v4, v3, 0x64

    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v6

    .line 3502
    new-array v4, v4, [S

    iput-object v4, v0, LEvents/CEventProgram;->colBuffer:[S

    .line 3504
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 3509
    :goto_7
    iget-object v10, v0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    array-length v11, v10

    const v15, 0x3ffff

    const/16 v13, 0x10

    if-ge v8, v11, :cond_2d

    .line 3511
    aget-object v10, v10, v8

    if-nez v10, :cond_b

    goto/16 :goto_20

    .line 3517
    :cond_b
    iget-short v11, v10, LEvents/CEventGroup;->evgNAct:S

    iget-short v12, v10, LEvents/CEventGroup;->evgNCond:S

    add-int/2addr v11, v12

    const/4 v12, 0x0

    :goto_8
    if-ge v12, v11, :cond_1b

    .line 3520
    iget-object v14, v10, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v14, v14, v12

    if-nez v14, :cond_c

    goto/16 :goto_f

    .line 3526
    :cond_c
    iget-byte v7, v14, LEvents/CEvent;->evtFlags:B

    and-int/lit8 v7, v7, 0x7f

    int-to-byte v7, v7

    iput-byte v7, v14, LEvents/CEvent;->evtFlags:B

    .line 3530
    iget v7, v14, LEvents/CEvent;->evtCode:I

    invoke-virtual {v0, v7}, LEvents/CEventProgram;->EVTTYPE(I)S

    move-result v7

    if-ltz v7, :cond_d

    .line 3532
    iget-short v7, v14, LEvents/CEvent;->evtOi:S

    iget v2, v14, LEvents/CEvent;->evtCode:I

    invoke-virtual {v0, v2}, LEvents/CEventProgram;->EVTTYPE(I)S

    move-result v2

    invoke-virtual {v0, v7, v2}, LEvents/CEventProgram;->get_OiListOffset(SS)S

    move-result v2

    iput-short v2, v14, LEvents/CEvent;->evtOiList:S

    .line 3535
    :cond_d
    iget v2, v14, LEvents/CEvent;->evtCode:I

    const v7, 0xeffff

    if-ne v2, v7, :cond_e

    .line 3537
    iget-object v2, v14, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v2, v2, v1

    check-cast v2, LParams/CParamExpression;

    .line 3538
    iput-short v1, v2, LParams/CParamExpression;->comparaison:S

    .line 3539
    iget-object v7, v2, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v7, v7, v1

    iget v7, v7, LExpressions/CExp;->code:I

    if-ne v7, v15, :cond_e

    iget-object v7, v2, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v7, v7, v6

    iget v7, v7, LExpressions/CExp;->code:I

    if-nez v7, :cond_e

    .line 3541
    new-instance v7, LEvents/CPosStartLoop;

    iget-object v15, v2, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v15, v15, v1

    check-cast v15, LExpressions/EXP_STRING;

    iget-object v15, v15, LExpressions/EXP_STRING;->string:Ljava/lang/String;

    invoke-direct {v7, v15, v2}, LEvents/CPosStartLoop;-><init>(Ljava/lang/String;LParams/CParamExpression;)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3547
    :cond_e
    iget-byte v2, v14, LEvents/CEvent;->evtNParams:B

    if-lez v2, :cond_1a

    const/4 v2, 0x0

    .line 3549
    :goto_9
    iget-byte v7, v14, LEvents/CEvent;->evtNParams:B

    if-ge v2, v7, :cond_1a

    .line 3551
    iget-object v7, v14, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v7, v7, v2

    .line 3552
    iget-short v15, v7, LParams/CParam;->code:S

    if-eq v15, v6, :cond_18

    const/16 v6, 0x9

    if-eq v15, v6, :cond_17

    const/16 v6, 0x12

    if-eq v15, v6, :cond_17

    const/16 v6, 0x19

    if-eq v15, v6, :cond_16

    const/16 v6, 0x3b

    if-eq v15, v6, :cond_12

    const/16 v6, 0x3e

    if-eq v15, v6, :cond_12

    const/16 v6, 0x45

    if-eq v15, v6, :cond_11

    const/16 v6, 0xf

    if-eq v15, v6, :cond_12

    if-eq v15, v13, :cond_17

    const/16 v6, 0x1b

    if-eq v15, v6, :cond_12

    const/16 v6, 0x1c

    if-eq v15, v6, :cond_12

    const/16 v6, 0x2d

    if-eq v15, v6, :cond_12

    const/16 v6, 0x2e

    if-eq v15, v6, :cond_12

    packed-switch v15, :pswitch_data_0

    packed-switch v15, :pswitch_data_1

    goto/16 :goto_e

    .line 3561
    :pswitch_0
    iget-short v6, v14, LEvents/CEvent;->evtOi:S

    and-int/lit16 v6, v6, -0x8000

    if-nez v6, :cond_10

    .line 3564
    iget-object v6, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v6, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v6, v6, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    invoke-virtual {v6}, LFrame/CLOList;->first_LevObj()LFrame/CLO;

    move-result-object v6

    :goto_a
    if-eqz v6, :cond_17

    .line 3566
    iget-short v15, v14, LEvents/CEvent;->evtOi:S

    iget-short v13, v6, LFrame/CLO;->loOiHandle:S

    if-ne v15, v13, :cond_f

    .line 3568
    move-object v13, v7

    check-cast v13, LParams/CCreate;

    iget-short v6, v6, LFrame/CLO;->loHandle:S

    iput-short v6, v13, LParams/CCreate;->cdpHFII:S

    goto/16 :goto_d

    .line 3564
    :cond_f
    iget-object v6, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v6, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v6, v6, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    invoke-virtual {v6}, LFrame/CLOList;->next_LevObj()LFrame/CLO;

    move-result-object v6

    const/16 v13, 0x10

    goto :goto_a

    .line 3575
    :cond_10
    move-object v6, v7

    check-cast v6, LParams/CCreate;

    iput-short v5, v6, LParams/CCreate;->cdpHFII:S

    goto/16 :goto_d

    :cond_11
    const/4 v6, 0x0

    .line 3594
    :goto_b
    move-object v13, v7

    check-cast v13, LParams/PARAM_CHILDEVENT;

    iget-object v15, v13, LParams/PARAM_CHILDEVENT;->ois:[S

    array-length v15, v15

    if-ge v6, v15, :cond_19

    .line 3596
    iget-object v15, v13, LParams/PARAM_CHILDEVENT;->ois:[S

    add-int/lit8 v19, v6, 0x1

    iget-object v13, v13, LParams/PARAM_CHILDEVENT;->ois:[S

    aget-short v13, v13, v6

    invoke-virtual {v0, v13, v1}, LEvents/CEventProgram;->get_OiListOffset(SS)S

    move-result v13

    aput-short v13, v15, v19

    add-int/lit8 v6, v6, 0x2

    goto :goto_b

    .line 3613
    :cond_12
    :pswitch_1
    check-cast v7, LParams/CParamExpression;

    const/4 v6, 0x0

    .line 3614
    :goto_c
    iget-object v13, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    array-length v13, v13

    if-ge v6, v13, :cond_19

    .line 3617
    iget-object v13, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v13, v13, v6

    iget v13, v13, LExpressions/CExp;->code:I

    invoke-virtual {v0, v13}, LEvents/CEventProgram;->EVTTYPE(I)S

    move-result v13

    if-lez v13, :cond_13

    .line 3619
    iget-object v13, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v13, v13, v6

    check-cast v13, LExpressions/CExpOi;

    .line 3620
    iget-short v15, v13, LExpressions/CExpOi;->oi:S

    iget v5, v13, LExpressions/CExpOi;->code:I

    invoke-virtual {v0, v5}, LEvents/CEventProgram;->EVTTYPE(I)S

    move-result v5

    invoke-virtual {v0, v15, v5}, LEvents/CEventProgram;->get_OiListOffset(SS)S

    move-result v5

    iput-short v5, v13, LExpressions/CExpOi;->oiList:S

    .line 3624
    :cond_13
    iget-object v5, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v5, v5, v6

    iget v5, v5, LExpressions/CExp;->code:I

    const v13, 0x2effff

    if-ne v5, v13, :cond_15

    .line 3626
    iget-object v5, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v5, v5, v6

    check-cast v5, LExpressions/EXP_LOOPINDEXOPT;

    const/4 v13, 0x0

    iput-object v13, v5, LExpressions/EXP_LOOPINDEXOPT;->pLoop:LActions/CLoop;

    add-int/lit8 v5, v6, 0x2

    .line 3627
    iget-object v13, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    array-length v13, v13

    if-ge v5, v13, :cond_15

    iget-object v13, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v13, v13, v5

    iget v13, v13, LExpressions/CExp;->code:I

    if-lez v13, :cond_14

    iget-object v13, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v5, v13, v5

    iget v5, v5, LExpressions/CExp;->code:I

    const/high16 v13, 0x140000

    if-lt v5, v13, :cond_15

    :cond_14
    iget-object v5, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    add-int/lit8 v13, v6, 0x1

    aget-object v5, v5, v13

    iget v5, v5, LExpressions/CExp;->code:I

    const v15, 0x3ffff

    if-ne v5, v15, :cond_15

    .line 3629
    iget-object v5, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v5, v5, v13

    check-cast v5, LExpressions/EXP_STRING;

    invoke-virtual {v5}, LExpressions/EXP_STRING;->getLowercase()Ljava/lang/String;

    move-result-object v5

    .line 3630
    iget-object v13, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v13, v13, v6

    check-cast v13, LExpressions/EXP_LOOPINDEXOPT;

    iget-object v15, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v15, v5}, LRunLoop/CRun;->addFastLoop(Ljava/lang/String;)LActions/CLoop;

    move-result-object v5

    iput-object v5, v13, LExpressions/EXP_LOOPINDEXOPT;->pLoop:LActions/CLoop;

    :cond_15
    add-int/lit8 v6, v6, 0x1

    const/4 v5, -0x1

    goto :goto_c

    .line 3556
    :cond_16
    check-cast v7, LParams/PARAM_INT;

    iput v1, v7, LParams/PARAM_INT;->value:I

    goto :goto_e

    .line 3581
    :cond_17
    :goto_d
    check-cast v7, LParams/CPosition;

    iget-short v5, v7, LParams/CPosition;->posOINUMParent:S

    const/4 v6, -0x1

    if-eq v5, v6, :cond_19

    .line 3584
    iget-short v6, v7, LParams/CPosition;->posTypeParent:S

    invoke-virtual {v0, v5, v6}, LEvents/CEventProgram;->get_OiListOffset(SS)S

    move-result v5

    iput-short v5, v7, LParams/CPosition;->posOiList:S

    goto :goto_e

    .line 3590
    :cond_18
    check-cast v7, LParams/PARAM_OBJECT;

    iget-short v5, v7, LParams/PARAM_OBJECT;->oi:S

    iget-short v6, v7, LParams/PARAM_OBJECT;->type:S

    invoke-virtual {v0, v5, v6}, LEvents/CEventProgram;->get_OiListOffset(SS)S

    move-result v5

    iput-short v5, v7, LParams/PARAM_OBJECT;->oiList:S

    :cond_19
    :goto_e
    add-int/lit8 v2, v2, 0x1

    const/4 v5, -0x1

    const/4 v6, 0x1

    const/16 v13, 0x10

    goto/16 :goto_9

    :cond_1a
    :goto_f
    add-int/lit8 v12, v12, 0x1

    const/4 v2, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x1

    const/4 v7, 0x2

    const/16 v13, 0x10

    const v15, 0x3ffff

    goto/16 :goto_8

    :cond_1b
    const/16 v2, 0x81f

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 3646
    :goto_10
    iget-short v7, v10, LEvents/CEventGroup;->evgNCond:S

    iget-short v11, v10, LEvents/CEventGroup;->evgNAct:S

    add-int/2addr v7, v11

    if-ge v5, v7, :cond_2c

    .line 3648
    iget-object v7, v10, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v7, v7, v5

    if-nez v7, :cond_1c

    goto/16 :goto_1f

    .line 3653
    :cond_1c
    iget v11, v7, LEvents/CEvent;->evtCode:I

    invoke-virtual {v0, v11}, LEvents/CEventProgram;->EVTTYPE(I)S

    move-result v11

    .line 3654
    iget v12, v7, LEvents/CEvent;->evtCode:I

    const/4 v13, 0x2

    if-lt v11, v13, :cond_29

    .line 3661
    invoke-virtual {v0, v12}, LEvents/CEventProgram;->getEventCode(I)I

    move-result v11

    const/high16 v12, -0xe0000

    if-eq v11, v12, :cond_26

    const/high16 v12, -0xd0000

    if-eq v11, v12, :cond_25

    const/high16 v12, -0xc0000

    if-eq v11, v12, :cond_24

    const/high16 v12, -0xb0000

    if-eq v11, v12, :cond_24

    const/high16 v12, -0x40000

    if-eq v11, v12, :cond_21

    const/high16 v12, 0x40000

    if-eq v11, v12, :cond_1f

    const/high16 v12, 0x90000

    if-eq v11, v12, :cond_1f

    const/high16 v12, 0x190000

    if-eq v11, v12, :cond_1e

    :cond_1d
    :goto_11
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    goto/16 :goto_18

    :cond_1e
    or-int/lit8 v6, v6, 0x10

    int-to-short v6, v6

    goto :goto_11

    :cond_1f
    or-int/lit16 v6, v6, 0x800

    int-to-short v6, v6

    .line 3670
    iget-short v11, v7, LEvents/CEvent;->evtOi:S

    and-int/lit16 v12, v11, -0x8000

    if-eqz v12, :cond_20

    .line 3673
    iget-short v11, v7, LEvents/CEvent;->evtOiList:S

    invoke-virtual {v0, v11}, LEvents/CEventProgram;->qual_GetFirstOiList2(S)S

    move-result v11

    :goto_12
    const/4 v12, -0x1

    if-eq v11, v12, :cond_1d

    .line 3675
    iget-object v12, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v12, v12, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v11, v12, v11

    iget-short v11, v11, LRunLoop/CObjInfo;->oilOi:S

    invoke-virtual {v0, v10, v9, v11}, LEvents/CEventProgram;->make_ColList1(LEvents/CEventGroup;IS)I

    move-result v9

    .line 3673
    invoke-virtual/range {p0 .. p0}, LEvents/CEventProgram;->qual_GetNextOiList2()S

    move-result v11

    goto :goto_12

    .line 3680
    :cond_20
    invoke-virtual {v0, v10, v9, v11}, LEvents/CEventProgram;->make_ColList1(LEvents/CEventGroup;IS)I

    move-result v9

    goto :goto_11

    .line 3717
    :cond_21
    iget v11, v7, LEvents/CEvent;->evtCode:I

    invoke-virtual {v0, v11}, LEvents/CEventProgram;->EVTTYPE(I)S

    move-result v11

    .line 3718
    invoke-virtual {v0, v11}, LEvents/CEventProgram;->isTypeRealSprite(S)Z

    move-result v11

    if-eqz v11, :cond_22

    const/16 v11, 0x100

    goto :goto_13

    :cond_22
    const/16 v11, 0x1100

    .line 3728
    :goto_13
    iget-object v12, v7, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v12, v12, v1

    .line 3729
    iget-object v13, v7, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v13, v13, v1

    check-cast v13, LParams/PARAM_OBJECT;

    iget-short v13, v13, LParams/PARAM_OBJECT;->type:S

    .line 3730
    invoke-virtual {v0, v13}, LEvents/CEventProgram;->isTypeRealSprite(S)Z

    move-result v13

    if-eqz v13, :cond_23

    const/16 v13, 0x100

    goto :goto_14

    :cond_23
    const/16 v13, 0x1100

    :goto_14
    move v1, v13

    const/4 v13, 0x3

    goto :goto_18

    :cond_24
    const/16 v11, 0x400

    const/16 v1, 0x400

    goto :goto_15

    :cond_25
    const/16 v1, 0x200

    :goto_15
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    goto :goto_18

    .line 3688
    :cond_26
    iget-object v11, v7, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v11, v11, v1

    .line 3689
    iget-short v12, v7, LEvents/CEvent;->evtOiList:S

    iget-short v13, v7, LEvents/CEvent;->evtOi:S

    move-object v14, v11

    check-cast v14, LParams/PARAM_OBJECT;

    iget-short v15, v14, LParams/PARAM_OBJECT;->oiList:S

    iget-short v1, v14, LParams/PARAM_OBJECT;->oi:S

    invoke-virtual {v0, v12, v13, v15, v1}, LEvents/CEventProgram;->AddColList(SSSS)V

    .line 3690
    iget-short v1, v14, LParams/PARAM_OBJECT;->oiList:S

    iget-short v12, v14, LParams/PARAM_OBJECT;->oi:S

    iget-short v13, v7, LEvents/CEvent;->evtOiList:S

    iget-short v15, v7, LEvents/CEvent;->evtOi:S

    invoke-virtual {v0, v1, v12, v13, v15}, LEvents/CEventProgram;->AddColList(SSSS)V

    .line 3693
    iget v1, v7, LEvents/CEvent;->evtCode:I

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->EVTTYPE(I)S

    move-result v1

    .line 3694
    invoke-virtual {v0, v1}, LEvents/CEventProgram;->isTypeRealSprite(S)Z

    move-result v1

    if-eqz v1, :cond_27

    const/16 v1, 0x180

    goto :goto_16

    :cond_27
    const/16 v1, 0x1180

    .line 3704
    :goto_16
    iget-short v12, v14, LParams/PARAM_OBJECT;->type:S

    .line 3705
    invoke-virtual {v0, v12}, LEvents/CEventProgram;->isTypeRealSprite(S)Z

    move-result v12

    if-eqz v12, :cond_28

    const/16 v12, 0x180

    goto :goto_17

    :cond_28
    const/16 v12, 0x1180

    :goto_17
    const/4 v13, 0x3

    move-object/from16 v33, v11

    move v11, v1

    move v1, v12

    move-object/from16 v12, v33

    :goto_18
    move/from16 v33, v11

    move v11, v1

    move-object v1, v12

    move/from16 v12, v33

    goto :goto_1c

    :cond_29
    sparse-switch v12, :sswitch_data_0

    :goto_19
    const/4 v1, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    goto :goto_1c

    :sswitch_0
    or-int/lit8 v1, v2, 0x6

    goto :goto_1a

    .line 3769
    :sswitch_1
    iget-object v1, v7, LEvents/CEvent;->evtParams:[LParams/CParam;

    const/4 v11, 0x0

    aget-object v1, v1, v11

    goto :goto_1b

    :sswitch_2
    and-int/lit8 v1, v2, -0x2

    goto :goto_1a

    :sswitch_3
    or-int/lit8 v1, v2, 0x8

    :goto_1a
    int-to-short v2, v1

    goto :goto_19

    .line 3774
    :sswitch_4
    iget-object v1, v7, LEvents/CEvent;->evtParams:[LParams/CParam;

    const/4 v11, 0x1

    aget-object v1, v1, v11

    :goto_1b
    const/4 v11, 0x0

    const/16 v12, 0x100

    const/4 v13, 0x2

    :goto_1c
    and-int/lit8 v14, v13, 0x1

    if-eqz v14, :cond_2a

    .line 3782
    iget-short v7, v7, LEvents/CEvent;->evtOiList:S

    invoke-virtual {v0, v7}, LEvents/CEventProgram;->qual_GetFirstOiList(S)S

    move-result v7

    :goto_1d
    const/4 v14, -0x1

    if-eq v7, v14, :cond_2a

    .line 3784
    iget-object v14, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v14, v14, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v7, v14, v7

    iget-short v14, v7, LRunLoop/CObjInfo;->oilLimitFlags:S

    or-int/2addr v14, v11

    int-to-short v14, v14

    iput-short v14, v7, LRunLoop/CObjInfo;->oilLimitFlags:S

    .line 3782
    invoke-virtual/range {p0 .. p0}, LEvents/CEventProgram;->qual_GetNextOiList()S

    move-result v7

    goto :goto_1d

    :cond_2a
    and-int/lit8 v7, v13, 0x2

    if-eqz v7, :cond_2b

    .line 3789
    check-cast v1, LParams/PARAM_OBJECT;

    iget-short v1, v1, LParams/PARAM_OBJECT;->oiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->qual_GetFirstOiList(S)S

    move-result v1

    :goto_1e
    const/4 v7, -0x1

    if-eq v1, v7, :cond_2b

    .line 3791
    iget-object v7, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v7, v7, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v1, v7, v1

    iget-short v7, v1, LRunLoop/CObjInfo;->oilLimitFlags:S

    or-int/2addr v7, v12

    int-to-short v7, v7

    iput-short v7, v1, LRunLoop/CObjInfo;->oilLimitFlags:S

    .line 3789
    invoke-virtual/range {p0 .. p0}, LEvents/CEventProgram;->qual_GetNextOiList()S

    move-result v1

    goto :goto_1e

    :cond_2b
    :goto_1f
    add-int/lit8 v5, v5, 0x1

    const/4 v1, 0x0

    goto/16 :goto_10

    .line 3796
    :cond_2c
    iget-short v1, v10, LEvents/CEventGroup;->evgFlags:S

    xor-int/lit8 v2, v2, -0x1

    and-int/2addr v1, v2

    int-to-short v1, v1

    iput-short v1, v10, LEvents/CEventGroup;->evgFlags:S

    .line 3797
    iget-short v1, v10, LEvents/CEventGroup;->evgFlags:S

    or-int/2addr v1, v6

    int-to-short v1, v1

    iput-short v1, v10, LEvents/CEventGroup;->evgFlags:S

    :goto_20
    add-int/lit8 v8, v8, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x1

    const/4 v7, 0x2

    goto/16 :goto_7

    .line 3799
    :cond_2d
    iget-object v1, v0, LEvents/CEventProgram;->colBuffer:[S

    const/4 v2, -0x1

    aput-short v2, v1, v9

    add-int/lit8 v1, v3, 0x7

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 3803
    new-array v1, v1, [I

    const/4 v2, -0x7

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_21
    if-gez v2, :cond_2e

    .line 3810
    aput v6, v1, v5

    .line 3811
    iget-object v7, v0, LEvents/CEventProgram;->nConditions:[S

    add-int/lit8 v8, v2, 0x7

    aget-short v7, v7, v8

    add-int/2addr v6, v7

    add-int/lit8 v2, v2, 0x1

    int-to-short v2, v2

    add-int/lit8 v5, v5, 0x1

    goto :goto_21

    :cond_2e
    const/4 v2, 0x0

    .line 3814
    :goto_22
    iget-object v7, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v7, v7, LRunLoop/CRun;->rhMaxOI:I

    const/16 v8, 0x20

    const/4 v10, 0x7

    if-ge v2, v7, :cond_30

    .line 3816
    aput v6, v1, v5

    .line 3817
    iget-object v7, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v7, v7, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v7, v7, v2

    iget-short v7, v7, LRunLoop/CObjInfo;->oilType:S

    if-ge v7, v8, :cond_2f

    .line 3819
    iget-object v7, v0, LEvents/CEventProgram;->nConditions:[S

    iget-object v8, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v8, v8, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v8, v8, v2

    iget-short v8, v8, LRunLoop/CObjInfo;->oilType:S

    add-int/2addr v8, v10

    aget-short v7, v7, v8

    goto :goto_23

    .line 3823
    :cond_2f
    iget-object v7, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v7, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v7, v7, LApplication/CRunApp;->extLoader:LExtensions/CExtLoader;

    iget-object v8, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v8, v8, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v8, v8, v2

    iget-short v8, v8, LRunLoop/CObjInfo;->oilType:S

    invoke-virtual {v7, v8}, LExtensions/CExtLoader;->getNumberOfConditions(I)I

    move-result v7

    :goto_23
    add-int/lit8 v7, v7, 0x50

    const/4 v8, 0x1

    add-int/2addr v7, v8

    add-int/2addr v6, v7

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_22

    .line 3829
    :cond_30
    new-array v2, v6, [I

    iput-object v2, v0, LEvents/CEventProgram;->listPointers:[I

    const/4 v2, 0x0

    :goto_24
    if-ge v2, v6, :cond_31

    .line 3832
    iget-object v5, v0, LEvents/CEventProgram;->listPointers:[I

    const/4 v7, 0x0

    aput v7, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_24

    .line 3838
    :cond_31
    iget-object v2, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v2, v2, LApplication/CRunFrame;->maxObjects:S

    new-array v2, v2, [S

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v11, 0x0

    .line 3840
    :goto_25
    iget v12, v0, LEvents/CEventProgram;->nEvents:I

    if-ge v5, v12, :cond_41

    .line 3842
    iget-object v12, v0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    aget-object v12, v12, v5

    if-nez v12, :cond_33

    :cond_32
    move/from16 v23, v3

    move/from16 v22, v9

    goto/16 :goto_2f

    .line 3847
    :cond_33
    iget-short v10, v12, LEvents/CEventGroup;->evgFlags:S

    and-int/lit16 v10, v10, -0x401

    int-to-short v10, v10

    iput-short v10, v12, LEvents/CEventGroup;->evgFlags:S

    const/4 v10, 0x1

    const/4 v14, 0x0

    const/16 v21, 0x0

    .line 3850
    :goto_26
    iget-short v13, v12, LEvents/CEventGroup;->evgNCond:S

    if-ge v14, v13, :cond_32

    .line 3852
    iget-object v13, v12, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v13, v13, v14

    if-nez v13, :cond_34

    move/from16 v23, v3

    move/from16 v22, v9

    goto/16 :goto_2e

    .line 3856
    :cond_34
    iget v8, v13, LEvents/CEvent;->evtCode:I

    invoke-virtual {v0, v8}, LEvents/CEventProgram;->EVTTYPE(I)S

    move-result v8

    .line 3857
    iget v15, v13, LEvents/CEvent;->evtCode:I

    move/from16 v22, v9

    .line 3858
    invoke-virtual {v0, v15}, LEvents/CEventProgram;->EVTNUM(I)S

    move-result v9

    neg-int v9, v9

    if-eqz v10, :cond_3a

    .line 3860
    iget v10, v13, LEvents/CEvent;->evtCode:I

    move/from16 v23, v3

    const v3, -0x290001

    if-eq v10, v3, :cond_3b

    .line 3863
    iget-byte v3, v13, LEvents/CEvent;->evtFlags:B

    const/16 v10, 0x20

    and-int/2addr v3, v10

    if-eqz v3, :cond_35

    add-int/lit8 v7, v7, 0x1

    .line 3866
    iget-short v3, v12, LEvents/CEventGroup;->evgFlags:S

    and-int/lit16 v3, v3, -0x8000

    if-nez v3, :cond_35

    add-int/lit8 v11, v11, 0x1

    :cond_35
    if-gez v8, :cond_36

    .line 3873
    iget-object v3, v0, LEvents/CEventProgram;->listPointers:[I

    add-int/lit8 v8, v8, 0x7

    aget v8, v1, v8

    add-int/2addr v8, v9

    aget v9, v3, v8

    const/4 v10, 0x1

    add-int/2addr v9, v10

    aput v9, v3, v8

    goto :goto_2a

    .line 3879
    :cond_36
    iget-short v3, v13, LEvents/CEvent;->evtOiList:S

    invoke-virtual {v0, v3}, LEvents/CEventProgram;->qual_GetFirstOiList(S)S

    move-result v3

    const/4 v8, 0x0

    :goto_27
    const/4 v10, -0x1

    if-eq v3, v10, :cond_37

    .line 3881
    iget-object v10, v0, LEvents/CEventProgram;->listPointers:[I

    add-int/lit8 v24, v3, 0x7

    aget v24, v1, v24

    add-int v24, v24, v9

    aget v25, v10, v24

    const/16 v18, 0x1

    add-int/lit8 v25, v25, 0x1

    aput v25, v10, v24

    add-int/lit8 v10, v8, 0x1

    .line 3882
    aput-short v3, v2, v8

    .line 3879
    invoke-virtual/range {p0 .. p0}, LEvents/CEventProgram;->qual_GetNextOiList()S

    move-result v3

    move v8, v10

    goto :goto_27

    :cond_37
    const/4 v3, -0x1

    .line 3884
    aput-short v3, v2, v8

    .line 3886
    invoke-virtual {v0, v15}, LEvents/CEventProgram;->getEventCode(I)I

    move-result v8

    const/high16 v10, -0xe0000

    if-ne v8, v10, :cond_3b

    .line 3888
    iget-object v8, v13, LEvents/CEvent;->evtParams:[LParams/CParam;

    const/4 v10, 0x0

    aget-object v8, v8, v10

    .line 3889
    check-cast v8, LParams/PARAM_OBJECT;

    iget-short v8, v8, LParams/PARAM_OBJECT;->oiList:S

    invoke-virtual {v0, v8}, LEvents/CEventProgram;->qual_GetFirstOiList(S)S

    move-result v8

    :goto_28
    if-eq v8, v3, :cond_3b

    const/4 v10, 0x0

    .line 3891
    :goto_29
    aget-short v15, v2, v10

    if-eq v15, v8, :cond_38

    aget-short v15, v2, v10

    if-eq v15, v3, :cond_38

    add-int/lit8 v10, v10, 0x1

    goto :goto_29

    .line 3892
    :cond_38
    aget-short v10, v2, v10

    if-ne v10, v3, :cond_39

    .line 3894
    iget-object v3, v0, LEvents/CEventProgram;->listPointers:[I

    add-int/lit8 v8, v8, 0x7

    aget v8, v1, v8

    add-int/2addr v8, v9

    aget v10, v3, v8

    const/4 v15, 0x1

    add-int/2addr v10, v15

    aput v10, v3, v8

    .line 3889
    :cond_39
    invoke-virtual/range {p0 .. p0}, LEvents/CEventProgram;->qual_GetNextOiList()S

    move-result v8

    const/4 v3, -0x1

    goto :goto_28

    :cond_3a
    move/from16 v23, v3

    .line 3901
    :cond_3b
    :goto_2a
    iget v3, v13, LEvents/CEvent;->evtCode:I

    const v8, -0x170001

    if-eq v3, v8, :cond_3d

    iget v3, v13, LEvents/CEvent;->evtCode:I

    const v8, -0x180001

    if-ne v3, v8, :cond_3c

    goto :goto_2b

    :cond_3c
    const/4 v3, 0x0

    goto :goto_2d

    .line 3904
    :cond_3d
    :goto_2b
    iget-short v3, v12, LEvents/CEventGroup;->evgFlags:S

    or-int/lit16 v3, v3, 0x400

    int-to-short v3, v3

    iput-short v3, v12, LEvents/CEventGroup;->evgFlags:S

    move/from16 v3, v21

    if-nez v3, :cond_3e

    .line 3908
    iget v3, v13, LEvents/CEvent;->evtCode:I

    goto :goto_2c

    .line 3912
    :cond_3e
    iput v3, v13, LEvents/CEvent;->evtCode:I

    :goto_2c
    const v8, -0x180001

    if-ne v3, v8, :cond_3f

    .line 3917
    iget-short v8, v12, LEvents/CEventGroup;->evgFlags:S

    or-int/lit16 v8, v8, 0x1000

    int-to-short v8, v8

    iput-short v8, v12, LEvents/CEventGroup;->evgFlags:S

    :cond_3f
    move/from16 v21, v3

    const/4 v3, 0x1

    .line 3920
    :goto_2d
    iget v8, v13, LEvents/CEvent;->evtCode:I

    const v9, -0x290001

    if-ne v8, v9, :cond_40

    add-int/lit8 v7, v7, 0x1

    .line 3923
    iget-short v8, v12, LEvents/CEventGroup;->evgFlags:S

    or-int/lit16 v8, v8, 0x4000

    int-to-short v8, v8

    iput-short v8, v12, LEvents/CEventGroup;->evgFlags:S

    :cond_40
    move v10, v3

    :goto_2e
    add-int/lit8 v14, v14, 0x1

    move/from16 v9, v22

    move/from16 v3, v23

    const/16 v8, 0x20

    goto/16 :goto_26

    :goto_2f
    add-int/lit8 v5, v5, 0x1

    move/from16 v9, v22

    move/from16 v3, v23

    const/16 v8, 0x20

    const/4 v10, 0x7

    goto/16 :goto_25

    :cond_41
    move/from16 v23, v3

    move/from16 v22, v9

    const/4 v3, 0x1

    add-int/2addr v7, v3

    const/4 v5, 0x0

    :goto_30
    if-ge v5, v6, :cond_43

    .line 3934
    iget-object v8, v0, LEvents/CEventProgram;->listPointers:[I

    aget v9, v8, v5

    if-eqz v9, :cond_42

    .line 3936
    aget v9, v8, v5

    .line 3937
    aput v7, v8, v5

    add-int/2addr v9, v3

    add-int/2addr v7, v9

    :cond_42
    add-int/lit8 v5, v5, 0x1

    const/4 v3, 0x1

    goto :goto_30

    .line 3941
    :cond_43
    new-array v3, v7, [LEvents/CEventGroup;

    iput-object v3, v0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    .line 3942
    new-array v3, v7, [S

    iput-object v3, v0, LEvents/CEventProgram;->eventPointersCnd:[S

    const/4 v3, 0x0

    :goto_31
    if-ge v3, v7, :cond_44

    .line 3945
    iget-object v5, v0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    const/4 v8, 0x0

    aput-object v8, v5, v3

    .line 3946
    iget-object v5, v0, LEvents/CEventProgram;->eventPointersCnd:[S

    const/4 v8, 0x0

    aput-short v8, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_31

    .line 3949
    :cond_44
    new-array v3, v6, [I

    const/4 v5, 0x0

    :goto_32
    if-ge v5, v6, :cond_45

    .line 3952
    iget-object v7, v0, LEvents/CEventProgram;->listPointers:[I

    aget v7, v7, v5

    aput v7, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_32

    .line 3957
    :cond_45
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 3958
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 3959
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    add-int/lit8 v8, v11, 0x1

    const/4 v9, 0x0

    .line 3961
    iput-boolean v9, v0, LEvents/CEventProgram;->complexOnLoop:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 3962
    :goto_33
    iget v12, v0, LEvents/CEventProgram;->nEvents:I

    if-ge v9, v12, :cond_69

    .line 3964
    iget-object v12, v0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    aget-object v12, v12, v9

    if-nez v12, :cond_46

    move-object/from16 v25, v2

    move-object/from16 v27, v3

    move-object/from16 v29, v4

    move-object v13, v7

    move/from16 v24, v9

    move/from16 v21, v11

    move-object v11, v5

    goto/16 :goto_50

    :cond_46
    const/4 v13, 0x1

    const/4 v14, 0x0

    .line 3970
    :goto_34
    iget-short v15, v12, LEvents/CEventGroup;->evgNCond:S

    if-ge v14, v15, :cond_66

    .line 3972
    iget-object v15, v12, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v15, v15, v14

    if-nez v15, :cond_47

    move-object/from16 v25, v2

    move-object/from16 v27, v3

    move-object/from16 v29, v4

    move/from16 v24, v9

    move/from16 v21, v11

    move v4, v13

    move-object v11, v5

    move-object v13, v7

    goto/16 :goto_4d

    :cond_47
    move/from16 v21, v11

    .line 3977
    iget v11, v15, LEvents/CEvent;->evtCode:I

    invoke-virtual {v0, v11}, LEvents/CEventProgram;->EVTTYPE(I)S

    move-result v11

    move/from16 v24, v9

    .line 3978
    iget v9, v15, LEvents/CEvent;->evtCode:I

    move/from16 v25, v8

    .line 3979
    invoke-virtual {v0, v9}, LEvents/CEventProgram;->EVTNUM(I)S

    move-result v8

    neg-int v8, v8

    if-eqz v13, :cond_61

    .line 3981
    iget v13, v15, LEvents/CEvent;->evtCode:I

    move-object/from16 v26, v7

    const v7, -0x290001

    if-eq v13, v7, :cond_60

    .line 3984
    iget-byte v7, v15, LEvents/CEvent;->evtFlags:B

    const/16 v13, 0x20

    and-int/2addr v7, v13

    if-eqz v7, :cond_49

    .line 3986
    iget-short v7, v12, LEvents/CEventGroup;->evgFlags:S

    and-int/lit16 v7, v7, -0x8000

    if-eqz v7, :cond_48

    .line 3988
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-lez v7, :cond_49

    .line 3990
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v13, 0x1

    sub-int/2addr v7, v13

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/ArrayList;

    .line 3991
    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3992
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    sub-int/2addr v7, v13

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/ArrayList;

    .line 3993
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_35

    .line 3998
    :cond_48
    iget-object v7, v0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aput-object v12, v7, v10

    .line 3999
    iget-object v7, v0, LEvents/CEventProgram;->eventPointersCnd:[S

    int-to-short v13, v14

    aput-short v13, v7, v10

    add-int/lit8 v10, v10, 0x1

    :cond_49
    :goto_35
    if-gez v11, :cond_5b

    add-int/lit8 v11, v11, 0x7

    .line 4007
    aget v7, v1, v11

    add-int/2addr v7, v8

    .line 4008
    iget-object v8, v0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget v9, v3, v7

    aput-object v12, v8, v9

    .line 4009
    iget-object v8, v0, LEvents/CEventProgram;->eventPointersCnd:[S

    aget v9, v3, v7

    int-to-short v11, v14

    aput-short v11, v8, v9

    .line 4010
    aget v8, v3, v7

    const/4 v9, 0x1

    add-int/2addr v8, v9

    aput v8, v3, v7

    .line 4012
    iget v7, v15, LEvents/CEvent;->evtCode:I

    const v8, -0xf0001

    if-ne v7, v8, :cond_59

    .line 4016
    iget-object v7, v12, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    const/4 v8, 0x0

    aget-object v7, v7, v8

    const/4 v8, 0x0

    :goto_36
    iget-short v9, v12, LEvents/CEventGroup;->evgNCond:S

    if-ge v8, v9, :cond_4b

    .line 4018
    iget v9, v7, LEvents/CEvent;->evtCode:I

    const v11, -0x170001

    if-eq v9, v11, :cond_4b

    iget v7, v7, LEvents/CEvent;->evtCode:I

    const v9, -0x180001

    if-ne v7, v9, :cond_4a

    goto :goto_37

    :cond_4a
    add-int/lit8 v8, v8, 0x1

    .line 4016
    iget-object v7, v12, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v7, v7, v8

    goto :goto_36

    .line 4021
    :cond_4b
    :goto_37
    iget-short v7, v12, LEvents/CEventGroup;->evgNCond:S

    if-ge v8, v7, :cond_4c

    const/4 v7, 0x1

    goto :goto_38

    :cond_4c
    const/4 v7, 0x0

    .line 4024
    :goto_38
    iget-object v8, v15, LEvents/CEvent;->evtParams:[LParams/CParam;

    const/4 v9, 0x0

    aget-object v8, v8, v9

    check-cast v8, LParams/CParamExpression;

    .line 4025
    iget-object v11, v8, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v11, v11, v9

    iget v11, v11, LExpressions/CExp;->code:I

    const v13, 0x3ffff

    if-ne v11, v13, :cond_58

    iget-object v11, v8, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    const/16 v17, 0x1

    aget-object v11, v11, v17

    iget v11, v11, LExpressions/CExp;->code:I

    if-nez v11, :cond_58

    .line 4030
    iget-object v8, v8, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v8, v8, v9

    check-cast v8, LExpressions/EXP_STRING;

    iget-object v8, v8, LExpressions/EXP_STRING;->string:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 4031
    iget-object v9, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v9, v8}, LRunLoop/CRun;->addFastLoop(Ljava/lang/String;)LActions/CLoop;

    .line 4032
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/16 v27, 0x0

    :goto_39
    if-ge v13, v9, :cond_53

    .line 4035
    invoke-virtual {v4, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v28

    move-object/from16 v29, v4

    move-object/from16 v4, v28

    check-cast v4, LEvents/CPosStartLoop;

    move/from16 v28, v9

    .line 4036
    iget-object v9, v4, LEvents/CPosStartLoop;->m_name:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_52

    .line 4038
    iget-object v9, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v9, v9, LRunLoop/CRun;->rh4PosOnLoop:Ljava/util/ArrayList;

    if-nez v9, :cond_4d

    .line 4040
    iget-object v9, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    move/from16 v30, v10

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    iput-object v10, v9, LRunLoop/CRun;->rh4PosOnLoop:Ljava/util/ArrayList;

    move-object v9, v10

    goto :goto_3a

    :cond_4d
    move/from16 v30, v10

    :goto_3a
    if-nez v11, :cond_51

    .line 4044
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    move-object/from16 v27, v11

    const/4 v11, 0x0

    :goto_3b
    if-ge v11, v10, :cond_4f

    .line 4047
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v27

    move-object/from16 v31, v6

    move-object/from16 v6, v27

    check-cast v6, LEvents/CPosOnLoop;

    move-object/from16 v32, v5

    .line 4048
    iget-object v5, v6, LEvents/CPosOnLoop;->m_name:Ljava/lang/String;

    invoke-virtual {v8, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4e

    move-object/from16 v27, v6

    goto :goto_3c

    :cond_4e
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v27, v6

    move-object/from16 v6, v31

    move-object/from16 v5, v32

    goto :goto_3b

    :cond_4f
    move-object/from16 v32, v5

    move-object/from16 v31, v6

    :goto_3c
    if-ne v11, v10, :cond_50

    .line 4053
    new-instance v5, LEvents/CPosOnLoop;

    invoke-direct {v5, v8}, LEvents/CPosOnLoop;-><init>(Ljava/lang/String;)V

    .line 4054
    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    :cond_50
    move-object/from16 v5, v27

    .line 4056
    :goto_3d
    invoke-virtual {v5, v12}, LEvents/CPosOnLoop;->addOnLoop(LEvents/CEventGroup;)V

    .line 4057
    iget-boolean v6, v5, LEvents/CPosOnLoop;->m_bOR:Z

    or-int/2addr v6, v7

    iput-boolean v6, v5, LEvents/CPosOnLoop;->m_bOR:Z

    move/from16 v27, v11

    move-object v11, v5

    goto :goto_3e

    :cond_51
    move-object/from16 v32, v5

    move-object/from16 v31, v6

    .line 4059
    :goto_3e
    iget-object v4, v4, LEvents/CPosStartLoop;->m_expPtr:LParams/CParamExpression;

    add-int/lit8 v5, v27, 0x1

    int-to-short v5, v5

    iput-short v5, v4, LParams/CParamExpression;->comparaison:S

    goto :goto_3f

    :cond_52
    move-object/from16 v32, v5

    move-object/from16 v31, v6

    move/from16 v30, v10

    :goto_3f
    add-int/lit8 v13, v13, 0x1

    move/from16 v9, v28

    move-object/from16 v4, v29

    move/from16 v10, v30

    move-object/from16 v6, v31

    move-object/from16 v5, v32

    goto/16 :goto_39

    :cond_53
    move-object/from16 v29, v4

    move-object/from16 v32, v5

    move-object/from16 v31, v6

    move/from16 v30, v10

    if-nez v11, :cond_5a

    .line 4064
    iget-object v4, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rh4PosOnLoop:Ljava/util/ArrayList;

    if-nez v4, :cond_54

    .line 4066
    iget-object v4, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, v4, LRunLoop/CRun;->rh4PosOnLoop:Ljava/util/ArrayList;

    move-object v4, v5

    .line 4068
    :cond_54
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_40
    if-ge v6, v5, :cond_56

    .line 4071
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, LEvents/CPosOnLoop;

    .line 4072
    iget-object v9, v11, LEvents/CPosOnLoop;->m_name:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_55

    goto :goto_41

    :cond_55
    add-int/lit8 v6, v6, 0x1

    goto :goto_40

    :cond_56
    :goto_41
    if-ne v6, v5, :cond_57

    .line 4077
    new-instance v11, LEvents/CPosOnLoop;

    invoke-direct {v11, v8}, LEvents/CPosOnLoop;-><init>(Ljava/lang/String;)V

    .line 4078
    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4080
    :cond_57
    invoke-virtual {v11, v12}, LEvents/CPosOnLoop;->addOnLoop(LEvents/CEventGroup;)V

    .line 4081
    iget-boolean v4, v11, LEvents/CPosOnLoop;->m_bOR:Z

    or-int/2addr v4, v7

    iput-boolean v4, v11, LEvents/CPosOnLoop;->m_bOR:Z

    goto :goto_42

    :cond_58
    move-object/from16 v29, v4

    move-object/from16 v32, v5

    move-object/from16 v31, v6

    move/from16 v30, v10

    const/4 v4, 0x1

    .line 4086
    iput-boolean v4, v0, LEvents/CEventProgram;->complexOnLoop:Z

    goto :goto_42

    :cond_59
    move-object/from16 v29, v4

    move-object/from16 v32, v5

    move-object/from16 v31, v6

    move/from16 v30, v10

    :cond_5a
    :goto_42
    const/high16 v6, -0xe0000

    goto/16 :goto_46

    :cond_5b
    move-object/from16 v29, v4

    move-object/from16 v32, v5

    move-object/from16 v31, v6

    move/from16 v30, v10

    .line 4094
    iget-short v4, v15, LEvents/CEvent;->evtOiList:S

    invoke-virtual {v0, v4}, LEvents/CEventProgram;->qual_GetFirstOiList(S)S

    move-result v4

    const/4 v5, 0x0

    :goto_43
    const/4 v6, -0x1

    if-eq v4, v6, :cond_5c

    add-int/lit8 v6, v4, 0x7

    .line 4096
    aget v6, v1, v6

    add-int/2addr v6, v8

    .line 4097
    iget-object v7, v0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget v10, v3, v6

    aput-object v12, v7, v10

    .line 4098
    iget-object v7, v0, LEvents/CEventProgram;->eventPointersCnd:[S

    aget v10, v3, v6

    int-to-short v11, v14

    aput-short v11, v7, v10

    .line 4099
    aget v7, v3, v6

    const/4 v10, 0x1

    add-int/2addr v7, v10

    aput v7, v3, v6

    add-int/lit8 v6, v5, 0x1

    .line 4100
    aput-short v4, v2, v5

    .line 4094
    invoke-virtual/range {p0 .. p0}, LEvents/CEventProgram;->qual_GetNextOiList()S

    move-result v4

    move v5, v6

    goto :goto_43

    :cond_5c
    const/4 v4, -0x1

    .line 4102
    aput-short v4, v2, v5

    .line 4104
    invoke-virtual {v0, v9}, LEvents/CEventProgram;->getEventCode(I)I

    move-result v5

    const/high16 v6, -0xe0000

    if-ne v5, v6, :cond_5f

    .line 4106
    iget-object v5, v15, LEvents/CEvent;->evtParams:[LParams/CParam;

    const/4 v7, 0x0

    aget-object v5, v5, v7

    .line 4107
    check-cast v5, LParams/PARAM_OBJECT;

    iget-short v5, v5, LParams/PARAM_OBJECT;->oiList:S

    invoke-virtual {v0, v5}, LEvents/CEventProgram;->qual_GetFirstOiList(S)S

    move-result v5

    :goto_44
    if-eq v5, v4, :cond_5f

    const/4 v7, 0x0

    .line 4109
    :goto_45
    aget-short v9, v2, v7

    if-eq v9, v5, :cond_5d

    aget-short v9, v2, v7

    if-eq v9, v4, :cond_5d

    add-int/lit8 v7, v7, 0x1

    goto :goto_45

    .line 4110
    :cond_5d
    aget-short v7, v2, v7

    if-ne v7, v4, :cond_5e

    add-int/lit8 v5, v5, 0x7

    .line 4112
    aget v4, v1, v5

    add-int/2addr v4, v8

    .line 4113
    iget-object v5, v0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget v7, v3, v4

    aput-object v12, v5, v7

    .line 4114
    iget-object v5, v0, LEvents/CEventProgram;->eventPointersCnd:[S

    aget v7, v3, v4

    int-to-short v9, v14

    aput-short v9, v5, v7

    .line 4115
    aget v5, v3, v4

    const/4 v7, 0x1

    add-int/2addr v5, v7

    aput v5, v3, v4

    .line 4107
    :cond_5e
    invoke-virtual/range {p0 .. p0}, LEvents/CEventProgram;->qual_GetNextOiList()S

    move-result v5

    const/4 v4, -0x1

    goto :goto_44

    :cond_5f
    :goto_46
    move/from16 v10, v30

    goto :goto_48

    :cond_60
    move-object/from16 v29, v4

    move-object/from16 v32, v5

    move-object/from16 v31, v6

    goto :goto_47

    :cond_61
    move-object/from16 v29, v4

    move-object/from16 v32, v5

    move-object/from16 v31, v6

    move-object/from16 v26, v7

    :goto_47
    const/high16 v6, -0xe0000

    .line 4122
    :goto_48
    iget v4, v15, LEvents/CEvent;->evtCode:I

    const v5, -0x170001

    if-eq v4, v5, :cond_63

    iget v4, v15, LEvents/CEvent;->evtCode:I

    const v7, -0x180001

    if-ne v4, v7, :cond_62

    goto :goto_49

    :cond_62
    const/4 v4, 0x0

    goto :goto_4a

    :cond_63
    const v7, -0x180001

    :goto_49
    const/4 v4, 0x1

    .line 4127
    :goto_4a
    iget v8, v15, LEvents/CEvent;->evtCode:I

    const v9, -0x290001

    if-ne v8, v9, :cond_65

    .line 4130
    invoke-virtual/range {v32 .. v32}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-lez v8, :cond_65

    .line 4132
    invoke-virtual/range {v26 .. v26}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v11, 0x1

    sub-int/2addr v8, v11

    move-object/from16 v13, v26

    .line 4133
    invoke-virtual {v13, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, LParams/PARAM_CHILDEVENT;

    move/from16 v5, v25

    .line 4134
    iput v5, v15, LParams/PARAM_CHILDEVENT;->evgOffsetList:I

    .line 4135
    invoke-virtual {v13, v8}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 4137
    invoke-virtual/range {v32 .. v32}, Ljava/util/ArrayList;->size()I

    move-result v8

    sub-int/2addr v8, v11

    move-object/from16 v11, v32

    .line 4138
    invoke-virtual {v11, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/ArrayList;

    move-object/from16 v6, v31

    .line 4139
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v7, v20

    check-cast v7, Ljava/util/ArrayList;

    move-object/from16 v25, v2

    const/4 v9, 0x0

    .line 4141
    :goto_4b
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v9, v2, :cond_64

    .line 4142
    iget-object v2, v0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    invoke-virtual {v15, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v26

    check-cast v26, LEvents/CEventGroup;

    aput-object v26, v2, v5

    .line 4143
    iget-object v2, v0, LEvents/CEventProgram;->eventPointersCnd:[S

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v26

    check-cast v26, Ljava/lang/Integer;

    move-object/from16 v27, v3

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-short v3, v3

    aput-short v3, v2, v5

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v3, v27

    goto :goto_4b

    :cond_64
    move-object/from16 v27, v3

    .line 4147
    invoke-virtual {v11, v8}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 4148
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 4150
    iget-object v2, v0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    const/4 v3, 0x0

    aput-object v3, v2, v5

    .line 4151
    iget-object v2, v0, LEvents/CEventProgram;->eventPointersCnd:[S

    const/4 v3, 0x0

    aput-short v3, v2, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_4c

    :cond_65
    move-object/from16 v27, v3

    move/from16 v5, v25

    move-object/from16 v13, v26

    move-object/from16 v6, v31

    move-object/from16 v11, v32

    move-object/from16 v25, v2

    :goto_4c
    move v8, v5

    :goto_4d
    add-int/lit8 v14, v14, 0x1

    move-object v5, v11

    move-object v7, v13

    move/from16 v11, v21

    move/from16 v9, v24

    move-object/from16 v2, v25

    move-object/from16 v3, v27

    move v13, v4

    move-object/from16 v4, v29

    goto/16 :goto_34

    :cond_66
    move-object/from16 v25, v2

    move-object/from16 v27, v3

    move-object/from16 v29, v4

    move-object v13, v7

    move/from16 v24, v9

    move/from16 v21, v11

    move-object v11, v5

    move v5, v8

    .line 4157
    iget-short v2, v12, LEvents/CEventGroup;->evgFlags:S

    and-int/lit8 v2, v2, 0x40

    if-eqz v2, :cond_68

    .line 4160
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 4161
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 4162
    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4163
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    .line 4166
    :goto_4e
    iget-short v3, v12, LEvents/CEventGroup;->evgNAct:S

    if-ge v2, v3, :cond_68

    .line 4168
    iget-object v3, v12, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    iget-short v4, v12, LEvents/CEventGroup;->evgNCond:S

    add-int/2addr v4, v2

    aget-object v3, v3, v4

    .line 4169
    iget v4, v3, LEvents/CEvent;->evtCode:I

    const v7, 0x2bffff

    if-ne v4, v7, :cond_67

    .line 4171
    iget-byte v2, v3, LEvents/CEvent;->evtNParams:B

    if-lez v2, :cond_68

    .line 4173
    iget-object v2, v3, LEvents/CEvent;->evtParams:[LParams/CParam;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    check-cast v2, LParams/PARAM_CHILDEVENT;

    .line 4174
    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4f

    :cond_67
    add-int/lit8 v2, v2, 0x1

    goto :goto_4e

    :cond_68
    :goto_4f
    move v8, v5

    :goto_50
    add-int/lit8 v9, v24, 0x1

    move-object v5, v11

    move-object v7, v13

    move/from16 v11, v21

    move-object/from16 v2, v25

    move-object/from16 v3, v27

    move-object/from16 v4, v29

    goto/16 :goto_33

    :cond_69
    move/from16 v21, v11

    const/4 v2, 0x3

    .line 4184
    aget v2, v1, v2

    .line 4185
    iget-object v3, v0, LEvents/CEventProgram;->listPointers:[I

    const v4, -0x20004

    invoke-virtual {v0, v4}, LEvents/CEventProgram;->EVTNUM(I)S

    move-result v4

    sub-int/2addr v2, v4

    aget v2, v3, v2

    const/4 v3, 0x1

    add-int/lit8 v4, v23, 0x1

    const/4 v3, 0x2

    .line 4189
    div-int/lit8 v9, v22, 0x2

    add-int/2addr v4, v9

    new-array v3, v4, [S

    iput-object v3, v0, LEvents/CEventProgram;->limitBuffer:[S

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 4192
    :goto_51
    iget-object v5, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v5, v5, LRunLoop/CRun;->rhMaxOI:I

    const v6, 0x8000

    if-ge v3, v5, :cond_72

    .line 4194
    iget-object v5, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v5, v5, v3

    add-int/lit8 v7, v3, 0x7

    .line 4198
    aget v7, v1, v7

    .line 4199
    iput v7, v5, LRunLoop/CObjInfo;->oilEvents:I

    .line 4204
    iget v8, v5, LRunLoop/CObjInfo;->oilOEFlags:I

    const/16 v9, 0x10

    and-int/2addr v8, v9

    if-eqz v8, :cond_71

    .line 4208
    iget-object v8, v0, LEvents/CEventProgram;->listPointers:[I

    const/high16 v9, -0xc0000

    invoke-virtual {v0, v9}, LEvents/CEventProgram;->EVTNUM(I)S

    move-result v9

    sub-int/2addr v7, v9

    aget v7, v8, v7

    const/4 v8, 0x0

    if-eqz v7, :cond_6c

    .line 4211
    :goto_52
    iget-object v9, v0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget-object v10, v9, v7

    if-eqz v10, :cond_6c

    .line 4213
    aget-object v9, v9, v7

    .line 4214
    iget-object v10, v9, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    iget-object v11, v0, LEvents/CEventProgram;->eventPointersCnd:[S

    aget-short v11, v11, v7

    aget-object v10, v10, v11

    .line 4215
    iget-object v10, v10, LEvents/CEvent;->evtParams:[LParams/CParam;

    const/4 v11, 0x0

    aget-object v10, v10, v11

    check-cast v10, LParams/PARAM_SHORT;

    iget-short v10, v10, LParams/PARAM_SHORT;->value:S

    .line 4216
    invoke-virtual {v0, v9, v11}, LEvents/CEventProgram;->evg_FindAction(LEvents/CEventGroup;I)I

    move-result v12

    iget-short v11, v9, LEvents/CEventGroup;->evgNAct:S

    :goto_53
    if-lez v11, :cond_6b

    .line 4218
    iget-object v13, v9, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v13, v13, v12

    .line 4219
    iget v13, v13, LEvents/CEvent;->evtCode:I

    const/high16 v14, 0x80000

    iget-short v15, v5, LRunLoop/CObjInfo;->oilType:S

    const v16, 0xffff

    and-int v15, v15, v16

    or-int/2addr v14, v15

    if-ne v13, v14, :cond_6a

    or-int/2addr v8, v10

    int-to-short v8, v8

    :cond_6a
    add-int/lit8 v11, v11, -0x1

    add-int/lit8 v12, v12, 0x1

    goto :goto_53

    :cond_6b
    add-int/lit8 v7, v7, 0x1

    goto :goto_52

    :cond_6c
    int-to-byte v7, v8

    .line 4227
    iput-byte v7, v5, LRunLoop/CObjInfo;->oilWrap:B

    .line 4231
    iget-short v7, v5, LRunLoop/CObjInfo;->oilOi:S

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 4232
    :goto_54
    iget-object v10, v0, LEvents/CEventProgram;->colBuffer:[S

    aget-short v11, v10, v8

    const/4 v12, -0x1

    if-eq v11, v12, :cond_70

    .line 4234
    aget-short v11, v10, v8

    if-ne v11, v7, :cond_6f

    add-int/lit8 v11, v8, 0x1

    .line 4236
    aget-short v10, v10, v11

    and-int v11, v10, v6

    if-eqz v11, :cond_6d

    .line 4239
    iget-short v11, v5, LRunLoop/CObjInfo;->oilLimitFlags:S

    or-int/2addr v10, v11

    int-to-short v10, v10

    iput-short v10, v5, LRunLoop/CObjInfo;->oilLimitFlags:S

    goto :goto_56

    :cond_6d
    const/4 v11, 0x0

    :goto_55
    if-ge v11, v9, :cond_6e

    .line 4242
    iget-object v12, v0, LEvents/CEventProgram;->limitBuffer:[S

    add-int v13, v4, v11

    aget-short v12, v12, v13

    if-eq v12, v10, :cond_6e

    add-int/lit8 v11, v11, 0x1

    goto :goto_55

    :cond_6e
    if-ne v11, v9, :cond_6f

    .line 4245
    iget-object v11, v0, LEvents/CEventProgram;->limitBuffer:[S

    add-int/lit8 v12, v9, 0x1

    add-int/2addr v9, v4

    aput-short v10, v11, v9

    move v9, v12

    :cond_6f
    :goto_56
    add-int/lit8 v8, v8, 0x2

    goto :goto_54

    :cond_70
    if-lez v9, :cond_71

    .line 4252
    iput v4, v5, LRunLoop/CObjInfo;->oilLimitList:I

    .line 4253
    iget-object v5, v0, LEvents/CEventProgram;->limitBuffer:[S

    add-int/lit8 v6, v9, 0x1

    add-int/2addr v9, v4

    const/4 v7, -0x1

    aput-short v7, v5, v9

    add-int/2addr v4, v6

    goto :goto_57

    :cond_71
    const/4 v7, -0x1

    :goto_57
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_51

    .line 4261
    :cond_72
    iget-object v3, v0, LEvents/CEventProgram;->rhEvents:[I

    const/4 v4, 0x0

    aput v4, v3, v4

    const/4 v3, 0x7

    const/4 v11, 0x1

    :goto_58
    if-gt v11, v3, :cond_73

    .line 4264
    iget-object v4, v0, LEvents/CEventProgram;->rhEvents:[I

    rsub-int/lit8 v5, v11, 0x7

    aget v5, v1, v5

    aput v5, v4, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_58

    :cond_73
    const/4 v11, 0x0

    .line 4269
    :goto_59
    iget-object v1, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhMaxOI:I

    if-ge v11, v1, :cond_7d

    .line 4271
    iget-object v1, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v1, v1, v11

    .line 4274
    iget-short v3, v1, LRunLoop/CObjInfo;->oilObject:S

    and-int v4, v3, v6

    if-nez v4, :cond_7c

    .line 4280
    :cond_74
    iget-object v4, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v3, v4, v3

    .line 4281
    iget v4, v1, LRunLoop/CObjInfo;->oilEvents:I

    iput v4, v3, LObjects/CObject;->hoEvents:I

    .line 4282
    iput-object v1, v3, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    .line 4283
    iget-short v4, v1, LRunLoop/CObjInfo;->oilLimitFlags:S

    iput-short v4, v3, LObjects/CObject;->hoLimitFlags:S

    .line 4285
    iget v4, v3, LObjects/CObject;->hoOEFlags:I

    const/16 v5, 0x10

    and-int/2addr v4, v5

    if-eqz v4, :cond_75

    .line 4287
    iget-object v4, v3, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-byte v7, v1, LRunLoop/CObjInfo;->oilWrap:B

    iput-byte v7, v4, LMovements/CRMvt;->rmWrapping:B

    .line 4290
    :cond_75
    iget v4, v3, LObjects/CObject;->hoOEFlags:I

    const/16 v7, 0x200

    and-int/2addr v4, v7

    if-eqz v4, :cond_76

    iget-short v4, v3, LObjects/CObject;->hoLimitFlags:S

    const/16 v7, 0x100

    and-int/2addr v4, v7

    if-nez v4, :cond_77

    .line 4292
    iget-object v4, v3, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v4, v4, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v4, :cond_77

    .line 4294
    iget-object v4, v3, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v4, v4, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    const/4 v8, 0x0

    invoke-virtual {v4, v8}, LSprites/CSprite;->setSpriteColFlag(I)I

    goto :goto_5a

    :cond_76
    const/16 v7, 0x100

    .line 4298
    :cond_77
    :goto_5a
    iget v4, v3, LObjects/CObject;->hoOEFlags:I

    and-int/2addr v4, v6

    if-nez v4, :cond_7a

    .line 4301
    iget v4, v3, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v4, v4, -0x4001

    iput v4, v3, LObjects/CObject;->hoOEFlags:I

    .line 4304
    iget-short v4, v3, LObjects/CObject;->hoLimitFlags:S

    const/16 v8, 0x200

    and-int/2addr v4, v8

    if-eqz v4, :cond_78

    .line 4307
    iget-object v4, v0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v4, v4, LApplication/CRunFrame;->leFlags:I

    const/16 v9, 0x20

    and-int/2addr v4, v9

    if-eqz v4, :cond_79

    .line 4309
    iget v4, v3, LObjects/CObject;->hoOEFlags:I

    or-int/lit16 v4, v4, 0x4000

    iput v4, v3, LObjects/CObject;->hoOEFlags:I

    goto :goto_5b

    :cond_78
    const/16 v9, 0x20

    .line 4313
    :cond_79
    :goto_5b
    iget-short v4, v3, LObjects/CObject;->hoLimitFlags:S

    and-int/lit16 v4, v4, 0x500

    if-eqz v4, :cond_7b

    .line 4315
    iget v4, v3, LObjects/CObject;->hoOEFlags:I

    or-int/lit16 v4, v4, 0x4000

    iput v4, v3, LObjects/CObject;->hoOEFlags:I

    goto :goto_5c

    :cond_7a
    const/16 v8, 0x200

    const/16 v9, 0x20

    .line 4318
    :cond_7b
    :goto_5c
    iget-short v3, v3, LObjects/CObject;->hoNumNext:S

    and-int v4, v3, v6

    if-eqz v4, :cond_74

    goto :goto_5d

    :cond_7c
    const/16 v5, 0x10

    const/16 v7, 0x100

    const/16 v8, 0x200

    const/16 v9, 0x20

    :goto_5d
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_59

    :cond_7d
    if-eqz v21, :cond_7e

    const/4 v1, 0x1

    .line 4326
    iput-boolean v1, v0, LEvents/CEventProgram;->rhEventAlways:Z

    const/4 v3, 0x0

    goto :goto_5e

    :cond_7e
    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 4330
    iput-boolean v3, v0, LEvents/CEventProgram;->rhEventAlways:Z

    :goto_5e
    if-eqz v2, :cond_7f

    .line 4335
    iput v2, v0, LEvents/CEventProgram;->rh4TimerEventsBase:I

    goto :goto_5f

    .line 4339
    :cond_7f
    iput v3, v0, LEvents/CEventProgram;->rh4TimerEventsBase:I

    :goto_5f
    const/4 v2, 0x0

    .line 4343
    iput-object v2, v0, LEvents/CEventProgram;->colBuffer:[S

    .line 4344
    iput-boolean v1, v0, LEvents/CEventProgram;->bReady:Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x15
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x34
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        -0x60006 -> :sswitch_4
        -0x60001 -> :sswitch_3
        -0x50001 -> :sswitch_2
        -0x40001 -> :sswitch_3
        -0x30006 -> :sswitch_1
        -0x30001 -> :sswitch_0
    .end sparse-switch
.end method

.method bts([II)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "array",
            "index"
        }
    .end annotation

    .line 139
    div-int/lit8 v0, p2, 0x20

    and-int/lit8 p2, p2, 0x1f

    const/4 v1, 0x1

    shl-int p2, v1, p2

    .line 141
    aget v2, p1, v0

    and-int/2addr v2, p2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 142
    :goto_0
    aget v2, p1, v0

    or-int/2addr p2, v2

    aput p2, p1, v0

    return v1
.end method

.method call_Actions(LEvents/CEventGroup;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pEvg"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1993
    iput-object v0, p0, LEvents/CEventProgram;->childEventParam:LParams/PARAM_CHILDEVENT;

    .line 1997
    iget-short v1, p1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit8 v1, v1, 0x1e

    const/4 v2, 0x1

    if-eqz v1, :cond_6

    .line 2000
    iget-short v1, p1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_0

    .line 2002
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, LEvents/CEventProgram;->rh2ShuffleBuffer:Ljava/util/ArrayList;

    .line 2006
    :cond_0
    iget-short v1, p1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_2

    .line 2008
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhLoopCount:I

    .line 2009
    iget v3, p1, LEvents/CEventGroup;->evgInhibit:I

    .line 2010
    iput v1, p1, LEvents/CEventGroup;->evgInhibit:I

    if-ne v1, v3, :cond_1

    return-void

    :cond_1
    add-int/lit8 v1, v1, -0x1

    if-ne v1, v3, :cond_2

    return-void

    .line 2023
    :cond_2
    iget-short v1, p1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_4

    .line 2025
    iget v1, p1, LEvents/CEventGroup;->evgInhibitCpt:I

    if-eqz v1, :cond_3

    .line 2027
    iget v1, p1, LEvents/CEventGroup;->evgInhibitCpt:I

    sub-int/2addr v1, v2

    iput v1, p1, LEvents/CEventGroup;->evgInhibitCpt:I

    goto :goto_0

    :cond_3
    return-void

    .line 2036
    :cond_4
    :goto_0
    iget-short v1, p1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_6

    .line 2038
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-wide v3, v1, LRunLoop/CRun;->rhTimer:J

    long-to-int v1, v3

    div-int/lit8 v1, v1, 0xa

    .line 2039
    iget v3, p1, LEvents/CEventGroup;->evgInhibitCpt:I

    if-eqz v3, :cond_5

    if-ge v1, v3, :cond_5

    return-void

    .line 2044
    :cond_5
    iget v3, p1, LEvents/CEventGroup;->evgInhibit:I

    add-int/2addr v1, v3

    iput v1, p1, LEvents/CEventGroup;->evgInhibitCpt:I

    .line 2051
    :cond_6
    iget v1, p0, LEvents/CEventProgram;->rh2ActionCount:I

    add-int/2addr v1, v2

    iput v1, p0, LEvents/CEventProgram;->rh2ActionCount:I

    const/4 v1, 0x0

    .line 2052
    iput-boolean v1, p0, LEvents/CEventProgram;->rh2ActionLoop:Z

    .line 2053
    iput v1, p0, LEvents/CEventProgram;->rh2ActionLoopCount:I

    .line 2054
    iput-boolean v2, p0, LEvents/CEventProgram;->rh2ActionOn:Z

    const/4 v3, 0x0

    .line 2059
    :cond_7
    iget-object v4, p1, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    iget-short v5, p1, LEvents/CEventGroup;->evgNCond:S

    add-int/2addr v5, v3

    aget-object v4, v4, v5

    check-cast v4, LActions/CAct;

    .line 2060
    iget-byte v5, v4, LActions/CAct;->evtFlags:B

    and-int/lit8 v5, v5, -0x78

    if-nez v5, :cond_8

    .line 2062
    iget-byte v5, v4, LActions/CAct;->evtFlags:B

    and-int/lit8 v5, v5, -0x2

    int-to-byte v5, v5

    iput-byte v5, v4, LActions/CAct;->evtFlags:B

    .line 2063
    iget-object v5, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v4, v5}, LActions/CAct;->execute(LRunLoop/CRun;)V

    :cond_8
    add-int/lit8 v3, v3, 0x1

    .line 2066
    iget-short v4, p1, LEvents/CEventGroup;->evgNAct:S

    if-lt v3, v4, :cond_7

    .line 2068
    iget-boolean v3, p0, LEvents/CEventProgram;->rh2ActionLoop:Z

    if-eqz v3, :cond_c

    .line 2074
    :cond_9
    iput-boolean v1, p0, LEvents/CEventProgram;->rh2ActionLoop:Z

    .line 2075
    iget v3, p0, LEvents/CEventProgram;->rh2ActionLoopCount:I

    add-int/2addr v3, v2

    iput v3, p0, LEvents/CEventProgram;->rh2ActionLoopCount:I

    const/4 v3, 0x0

    .line 2079
    :cond_a
    iget-object v4, p1, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    iget-short v5, p1, LEvents/CEventGroup;->evgNCond:S

    add-int/2addr v5, v3

    aget-object v4, v4, v5

    check-cast v4, LActions/CAct;

    .line 2080
    iget-byte v5, v4, LActions/CAct;->evtFlags:B

    and-int/2addr v5, v2

    if-eqz v5, :cond_b

    .line 2082
    iget-byte v5, v4, LActions/CAct;->evtFlags:B

    and-int/lit8 v5, v5, -0x2

    int-to-byte v5, v5

    iput-byte v5, v4, LActions/CAct;->evtFlags:B

    .line 2083
    iget-object v5, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v4, v5}, LActions/CAct;->execute(LRunLoop/CRun;)V

    :cond_b
    add-int/lit8 v3, v3, 0x1

    .line 2086
    iget-short v4, p1, LEvents/CEventGroup;->evgNAct:S

    if-lt v3, v4, :cond_a

    .line 2087
    iget-boolean v3, p0, LEvents/CEventProgram;->rh2ActionLoop:Z

    if-nez v3, :cond_9

    .line 2092
    :cond_c
    iget-object v3, p0, LEvents/CEventProgram;->childEventParam:LParams/PARAM_CHILDEVENT;

    .line 2093
    iget-short v4, p1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit16 v4, v4, 0x80

    if-eqz v4, :cond_d

    iget-short p1, p1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit16 p1, p1, -0x8000

    if-eqz p1, :cond_d

    move-object v3, v0

    .line 2095
    :cond_d
    iput-object v0, p0, LEvents/CEventProgram;->childEventParam:LParams/PARAM_CHILDEVENT;

    .line 2096
    iput-boolean v1, p0, LEvents/CEventProgram;->rh2ActionOn:Z

    .line 2097
    iget-object p1, p0, LEvents/CEventProgram;->rh2ShuffleBuffer:Ljava/util/ArrayList;

    if-eqz p1, :cond_e

    .line 2098
    invoke-virtual {p0}, LEvents/CEventProgram;->endShuffle()V

    .line 2099
    :cond_e
    iget-boolean p1, p0, LEvents/CEventProgram;->callEndForEach:Z

    if-ne p1, v2, :cond_f

    .line 2100
    invoke-virtual {p0}, LEvents/CEventProgram;->endForEach()V

    :cond_f
    if-eqz v3, :cond_10

    .line 2102
    invoke-virtual {p0, v3}, LEvents/CEventProgram;->executeChildEvents(LParams/PARAM_CHILDEVENT;)V

    :cond_10
    return-void
.end method

.method call_Stops(LObjects/CObject;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pHo"
        }
    .end annotation

    .line 2114
    iget-short v0, p1, LObjects/CObject;->hoOi:S

    .line 2115
    iget v1, p0, LEvents/CEventProgram;->rh2EventCount:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, LEvents/CEventProgram;->rh2EventCount:I

    .line 2116
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->evt_AddCurrentObject(LObjects/CObject;)V

    .line 2120
    iget p1, p0, LEvents/CEventProgram;->rh2ActionCount:I

    add-int/2addr p1, v2

    iput p1, p0, LEvents/CEventProgram;->rh2ActionCount:I

    const/4 p1, 0x0

    .line 2121
    iput-boolean p1, p0, LEvents/CEventProgram;->rh2ActionLoop:Z

    .line 2122
    iput p1, p0, LEvents/CEventProgram;->rh2ActionLoopCount:I

    .line 2123
    iput-boolean v2, p0, LEvents/CEventProgram;->rh2ActionOn:Z

    const/4 v1, 0x0

    .line 2129
    :cond_0
    iget-object v2, p0, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    iget-object v2, v2, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    iget-object v3, p0, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    iget-short v3, v3, LEvents/CEventGroup;->evgNCond:S

    add-int/2addr v3, v1

    aget-object v2, v2, v3

    check-cast v2, LActions/CAct;

    .line 2130
    iget v3, v2, LActions/CAct;->evtCode:I

    const/high16 v4, -0x10000

    and-int/2addr v3, v4

    const/high16 v4, 0x40000

    if-eq v3, v4, :cond_1

    const/high16 v4, 0x90000

    if-ne v3, v4, :cond_4

    .line 2133
    :cond_1
    iget-short v3, v2, LActions/CAct;->evtOi:S

    if-ne v0, v3, :cond_2

    .line 2135
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v2, v3}, LActions/CAct;->execute(LRunLoop/CRun;)V

    goto :goto_1

    .line 2139
    :cond_2
    iget-short v3, v2, LActions/CAct;->evtOiList:S

    const v4, 0x8000

    and-int/2addr v4, v3

    if-eqz v4, :cond_4

    .line 2142
    iget-object v4, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    and-int/lit16 v3, v3, 0x7fff

    aget-object v3, v4, v3

    const/4 v4, 0x0

    .line 2144
    :goto_0
    iget-object v5, v3, LEvents/CQualToOiList;->qoiList:[S

    array-length v5, v5

    if-ge v4, v5, :cond_4

    .line 2146
    iget-object v5, v3, LEvents/CQualToOiList;->qoiList:[S

    aget-short v5, v5, v4

    if-ne v5, v0, :cond_3

    .line 2148
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v2, v3}, LActions/CAct;->execute(LRunLoop/CRun;)V

    goto :goto_1

    :cond_3
    add-int/lit8 v4, v4, 0x2

    goto :goto_0

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 2158
    iget-object v2, p0, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    iget-short v2, v2, LEvents/CEventGroup;->evgNAct:S

    if-lt v1, v2, :cond_0

    .line 2159
    iput-boolean p1, p0, LEvents/CEventProgram;->rh2ActionOn:Z

    return-void
.end method

.method public computeEventFastLoopList([LEvents/CEventGroup;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pointers"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1756
    :cond_0
    aget-object v2, p1, v1

    if-nez v2, :cond_1

    goto :goto_2

    .line 1761
    :cond_1
    iget-short v3, v2, LEvents/CEventGroup;->evgFlags:S

    and-int/lit16 v3, v3, 0x4000

    if-nez v3, :cond_4

    .line 1763
    iput-object v2, p0, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    .line 1764
    iget-object v3, p0, LEvents/CEventProgram;->rh4PickFlags:[I

    aput v0, v3, v0

    const/4 v4, 0x1

    .line 1765
    aput v0, v3, v4

    const/4 v5, 0x2

    .line 1766
    aput v0, v3, v5

    const/4 v5, 0x3

    .line 1767
    aput v0, v3, v5

    .line 1769
    iget v3, p0, LEvents/CEventProgram;->rh2EventCount:I

    add-int/2addr v3, v4

    iput v3, p0, LEvents/CEventProgram;->rh2EventCount:I

    .line 1771
    :goto_0
    iget-short v3, v2, LEvents/CEventGroup;->evgNCond:S

    if-ge v4, v3, :cond_3

    .line 1773
    iget-object v3, v2, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v3, v3, v4

    check-cast v3, LConditions/CCnd;

    iget-object v5, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v3, v5}, LConditions/CCnd;->eva2(LRunLoop/CRun;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1778
    :cond_3
    :goto_1
    iget-short v3, v2, LEvents/CEventGroup;->evgNCond:S

    if-ne v4, v3, :cond_4

    .line 1780
    invoke-virtual {p0, v2}, LEvents/CEventProgram;->call_Actions(LEvents/CEventGroup;)V

    :cond_4
    add-int/lit8 v1, v1, 0x1

    .line 1784
    :goto_2
    aget-object v2, p1, v1

    if-nez v2, :cond_0

    return-void
.end method

.method public computeEventList(ILObjects/CObject;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "pHo"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1796
    iput-boolean v0, p0, LEvents/CEventProgram;->rh3DoStop:Z

    .line 1799
    :cond_0
    iget-object v1, p0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget-object v1, v1, p1

    if-nez v1, :cond_1

    goto/16 :goto_b

    .line 1804
    :cond_1
    iget-short v2, v1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit16 v2, v2, 0x4000

    if-nez v2, :cond_16

    .line 1806
    iput-object v1, p0, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    .line 1807
    iget-object v2, p0, LEvents/CEventProgram;->rh4PickFlags:[I

    aput v0, v2, v0

    const/4 v3, 0x1

    .line 1808
    aput v0, v2, v3

    const/4 v4, 0x2

    .line 1809
    aput v0, v2, v4

    const/4 v4, 0x3

    .line 1810
    aput v0, v2, v4

    .line 1813
    iget-short v2, v1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit16 v2, v2, 0x400

    if-nez v2, :cond_7

    .line 1815
    iget v2, p0, LEvents/CEventProgram;->rh2EventCount:I

    add-int/2addr v2, v3

    iput v2, p0, LEvents/CEventProgram;->rh2EventCount:I

    .line 1816
    iput-boolean v0, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    .line 1820
    iget-object v2, v1, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v2, v2, v0

    check-cast v2, LConditions/CCnd;

    iget-object v4, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v2, v4, p2}, LConditions/CCnd;->eva1(LRunLoop/CRun;LObjects/CObject;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1822
    :goto_0
    iget-short v2, v1, LEvents/CEventGroup;->evgNCond:S

    if-ge v3, v2, :cond_4

    .line 1824
    iget-object v2, v1, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v2, v2, v3

    check-cast v2, LConditions/CCnd;

    iget-object v4, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v2, v4}, LConditions/CCnd;->eva2(LRunLoop/CRun;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    const/4 v3, 0x0

    .line 1833
    :cond_4
    :goto_1
    iget-short v2, v1, LEvents/CEventGroup;->evgNCond:S

    if-ne v3, v2, :cond_6

    .line 1835
    iget-boolean v2, p0, LEvents/CEventProgram;->rh3DoStop:Z

    if-eqz v2, :cond_5

    if-eqz p2, :cond_6

    .line 1841
    invoke-virtual {p0, p2}, LEvents/CEventProgram;->call_Stops(LObjects/CObject;)V

    goto :goto_2

    .line 1846
    :cond_5
    invoke-virtual {p0, v1}, LEvents/CEventProgram;->call_Actions(LEvents/CEventGroup;)V

    .line 1847
    iget-short v1, v1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_6

    goto/16 :goto_c

    :cond_6
    :goto_2
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_b

    .line 1857
    :cond_7
    iget v2, p0, LEvents/CEventProgram;->rh4EventCountOR:I

    add-int/2addr v2, v3

    iput v2, p0, LEvents/CEventProgram;->rh4EventCountOR:I

    .line 1858
    iget-short v2, v1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit16 v2, v2, 0x1000

    if-nez v2, :cond_e

    const/4 v2, 0x0

    .line 1863
    :cond_8
    iget v4, p0, LEvents/CEventProgram;->rh2EventCount:I

    add-int/2addr v4, v3

    iput v4, p0, LEvents/CEventProgram;->rh2EventCount:I

    .line 1864
    iput-boolean v0, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    .line 1865
    iget-object v4, p0, LEvents/CEventProgram;->eventPointersCnd:[S

    aget-short v4, v4, p1

    .line 1867
    iget-object v5, v1, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v5, v5, v4

    check-cast v5, LConditions/CCnd;

    iget-object v6, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v5, v6, p2}, LConditions/CCnd;->eva1(LRunLoop/CRun;LObjects/CObject;)Z

    move-result v5

    if-nez v5, :cond_9

    .line 1869
    iput-boolean v3, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    :cond_9
    :goto_3
    add-int/lit8 v4, v4, 0x1

    .line 1873
    iget-short v5, v1, LEvents/CEventGroup;->evgNCond:S

    if-ge v4, v5, :cond_a

    iget-object v5, v1, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v5, v5, v4

    iget v5, v5, LEvents/CEvent;->evtCode:I

    const v6, -0x170001

    if-eq v5, v6, :cond_a

    .line 1875
    iget-object v5, v1, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v5, v5, v4

    check-cast v5, LConditions/CCnd;

    iget-object v6, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v5, v6}, LConditions/CCnd;->eva2(LRunLoop/CRun;)Z

    move-result v5

    if-nez v5, :cond_9

    .line 1877
    iput-boolean v3, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    goto :goto_3

    .line 1882
    :cond_a
    invoke-virtual {p0}, LEvents/CEventProgram;->evt_MarkSelectedObjects()V

    .line 1883
    iget-boolean v1, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    if-nez v1, :cond_b

    const/4 v2, 0x1

    :cond_b
    add-int/lit8 p1, p1, 0x1

    .line 1889
    iget-object v1, p0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget-object v1, v1, p1

    if-nez v1, :cond_c

    goto :goto_4

    .line 1894
    :cond_c
    iget-object v4, p0, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    if-eq v1, v4, :cond_8

    :goto_4
    if-eqz v2, :cond_18

    .line 1898
    iget v1, p0, LEvents/CEventProgram;->rh2EventCount:I

    add-int/2addr v1, v3

    iput v1, p0, LEvents/CEventProgram;->rh2EventCount:I

    .line 1899
    invoke-virtual {p0}, LEvents/CEventProgram;->evt_BranchSelectedObjects()V

    .line 1900
    iget-object v1, p0, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    iget-short v1, v1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_d

    goto :goto_5

    :cond_d
    const/4 v3, 0x0

    .line 1901
    :goto_5
    iget-object v1, p0, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    invoke-virtual {p0, v1}, LEvents/CEventProgram;->call_Actions(LEvents/CEventGroup;)V

    if-eqz v3, :cond_18

    goto/16 :goto_c

    .line 1911
    :cond_e
    iput-boolean v0, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    const/4 v2, 0x0

    .line 1916
    :cond_f
    iget v4, p0, LEvents/CEventProgram;->rh2EventCount:I

    add-int/2addr v4, v3

    iput v4, p0, LEvents/CEventProgram;->rh2EventCount:I

    .line 1918
    iget-object v4, p0, LEvents/CEventProgram;->eventPointersCnd:[S

    aget-short v4, v4, p1

    .line 1920
    iget-object v5, v1, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v5, v5, v4

    check-cast v5, LConditions/CCnd;

    iget-object v6, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v5, v6, p2}, LConditions/CCnd;->eva1(LRunLoop/CRun;LObjects/CObject;)Z

    move-result v5

    if-eqz v5, :cond_12

    :cond_10
    add-int/lit8 v4, v4, 0x1

    .line 1923
    iget-short v5, v1, LEvents/CEventGroup;->evgNCond:S

    if-ge v4, v5, :cond_11

    iget-object v5, v1, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v5, v5, v4

    iget v5, v5, LEvents/CEvent;->evtCode:I

    const v6, -0x180001

    if-eq v5, v6, :cond_11

    .line 1925
    iget-object v5, v1, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v5, v5, v4

    check-cast v5, LConditions/CCnd;

    iget-object v6, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v5, v6}, LConditions/CCnd;->eva2(LRunLoop/CRun;)Z

    move-result v5

    if-nez v5, :cond_10

    goto :goto_6

    :cond_11
    const/4 v1, 0x0

    goto :goto_7

    :cond_12
    :goto_6
    const/4 v1, 0x1

    :goto_7
    if-nez v1, :cond_13

    .line 1940
    invoke-virtual {p0}, LEvents/CEventProgram;->evt_MarkSelectedObjects()V

    const/4 v2, 0x1

    :cond_13
    add-int/lit8 p1, p1, 0x1

    .line 1945
    iget-object v1, p0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget-object v1, v1, p1

    if-nez v1, :cond_14

    goto :goto_8

    .line 1951
    :cond_14
    iget-object v4, p0, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    if-eq v1, v4, :cond_f

    :goto_8
    if-eqz v2, :cond_18

    .line 1955
    iget v1, p0, LEvents/CEventProgram;->rh2EventCount:I

    add-int/2addr v1, v3

    iput v1, p0, LEvents/CEventProgram;->rh2EventCount:I

    .line 1956
    invoke-virtual {p0}, LEvents/CEventProgram;->evt_BranchSelectedObjects()V

    .line 1957
    iget-object v1, p0, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    iget-short v1, v1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_15

    goto :goto_9

    :cond_15
    const/4 v3, 0x0

    .line 1958
    :goto_9
    iget-object v1, p0, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    invoke-virtual {p0, v1}, LEvents/CEventProgram;->call_Actions(LEvents/CEventGroup;)V

    if-eqz v3, :cond_18

    goto :goto_c

    :cond_16
    add-int/lit8 p1, p1, 0x1

    .line 1971
    iget-object v2, p0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget-object v3, v2, p1

    if-eqz v3, :cond_18

    .line 1973
    aget-object v2, v2, p1

    :goto_a
    if-ne v2, v1, :cond_18

    add-int/lit8 p1, p1, 0x1

    .line 1977
    iget-object v2, p0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget-object v3, v2, p1

    if-nez v3, :cond_17

    goto :goto_b

    .line 1981
    :cond_17
    aget-object v2, v2, p1

    goto :goto_a

    .line 1985
    :cond_18
    :goto_b
    iget-object v1, p0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget-object v1, v1, p1

    if-nez v1, :cond_0

    :goto_c
    return-void
.end method

.method public compute_TimerEvents()V
    .locals 11

    .line 1616
    iget-object v0, p0, LEvents/CEventProgram;->listPointers:[I

    if-eqz v0, :cond_e

    iget-object v0, p0, LEvents/CEventProgram;->rhEvents:[I

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 1621
    :cond_0
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-short v0, v0, LRunLoop/CRun;->rhGameFlags:S

    and-int/lit8 v0, v0, 0x10

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 1623
    iget-object v0, p0, LEvents/CEventProgram;->listPointers:[I

    iget-object v4, p0, LEvents/CEventProgram;->rhEvents:[I

    aget v5, v4, v1

    add-int/2addr v5, v3

    aget v5, v0, v5

    if-eqz v5, :cond_1

    .line 1626
    aget v1, v4, v1

    add-int/2addr v1, v3

    const/4 v4, -0x1

    aput v4, v0, v1

    .line 1627
    invoke-virtual {p0, v5, v2}, LEvents/CEventProgram;->computeEventList(ILObjects/CObject;)V

    .line 1628
    iput-boolean v3, p0, LEvents/CEventProgram;->rh4CheckDoneInstart:Z

    :cond_1
    return-void

    .line 1635
    :cond_2
    iget-object v0, p0, LEvents/CEventProgram;->listPointers:[I

    iget-object v4, p0, LEvents/CEventProgram;->rhEvents:[I

    const/4 v5, 0x4

    aget v4, v4, v5

    add-int/2addr v4, v1

    aget v0, v0, v4

    if-eqz v0, :cond_3

    .line 1638
    invoke-virtual {p0, v0, v2}, LEvents/CEventProgram;->computeEventList(ILObjects/CObject;)V

    .line 1643
    :cond_3
    iget-object v0, p0, LEvents/CEventProgram;->listPointers:[I

    iget-object v4, p0, LEvents/CEventProgram;->rhEvents:[I

    aget v4, v4, v1

    add-int/2addr v4, v3

    aget v0, v0, v4

    if-eqz v0, :cond_c

    .line 1649
    iget-boolean v4, p0, LEvents/CEventProgram;->rh4CheckDoneInstart:Z

    if-eqz v4, :cond_8

    move v4, v0

    move-object v6, v2

    .line 1656
    :cond_4
    iget-object v7, p0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget-object v7, v7, v4

    if-eq v7, v6, :cond_7

    .line 1662
    iget-short v6, v7, LEvents/CEventGroup;->evgNCond:S

    iget-short v8, v7, LEvents/CEventGroup;->evgNAct:S

    add-int/2addr v6, v8

    .line 1663
    iget-short v8, v7, LEvents/CEventGroup;->evgNCond:S

    :goto_0
    if-ge v8, v6, :cond_6

    .line 1665
    iget-object v9, v7, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v9, v9, v8

    .line 1666
    iget-byte v10, v9, LEvents/CEvent;->evtFlags:B

    and-int/lit8 v10, v10, 0x10

    if-nez v10, :cond_5

    .line 1668
    iget-byte v10, v9, LEvents/CEvent;->evtFlags:B

    or-int/lit8 v10, v10, 0x8

    int-to-byte v10, v10

    iput-byte v10, v9, LEvents/CEvent;->evtFlags:B

    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_6
    move-object v6, v7

    :cond_7
    add-int/lit8 v4, v4, 0x1

    .line 1673
    iget-object v7, p0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget-object v7, v7, v4

    if-nez v7, :cond_4

    .line 1675
    :cond_8
    invoke-virtual {p0, v0, v2}, LEvents/CEventProgram;->computeEventList(ILObjects/CObject;)V

    .line 1676
    iget-object v4, p0, LEvents/CEventProgram;->listPointers:[I

    iget-object v6, p0, LEvents/CEventProgram;->rhEvents:[I

    aget v1, v6, v1

    add-int/2addr v1, v3

    const/4 v6, 0x0

    aput v6, v4, v1

    .line 1677
    iget-boolean v1, p0, LEvents/CEventProgram;->rh4CheckDoneInstart:Z

    if-eqz v1, :cond_c

    move-object v1, v2

    .line 1684
    :cond_9
    iget-object v4, p0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget-object v4, v4, v0

    if-eq v4, v1, :cond_b

    .line 1689
    iget-short v1, v4, LEvents/CEventGroup;->evgNCond:S

    iget-short v7, v4, LEvents/CEventGroup;->evgNAct:S

    add-int/2addr v1, v7

    .line 1690
    iget-short v7, v4, LEvents/CEventGroup;->evgNCond:S

    :goto_1
    if-ge v7, v1, :cond_a

    .line 1692
    iget-object v8, v4, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v8, v8, v7

    .line 1693
    iget-byte v9, v8, LEvents/CEvent;->evtFlags:B

    and-int/lit8 v9, v9, -0x9

    int-to-byte v9, v9

    iput-byte v9, v8, LEvents/CEvent;->evtFlags:B

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_a
    move-object v1, v4

    :cond_b
    add-int/lit8 v0, v0, 0x1

    .line 1697
    iget-object v4, p0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget-object v4, v4, v0

    if-nez v4, :cond_9

    .line 1698
    iput-boolean v6, p0, LEvents/CEventProgram;->rh4CheckDoneInstart:Z

    .line 1704
    :cond_c
    iget-object v0, p0, LEvents/CEventProgram;->listPointers:[I

    iget-object v1, p0, LEvents/CEventProgram;->rhEvents:[I

    aget v1, v1, v5

    add-int/lit8 v1, v1, 0x2

    aget v0, v0, v1

    if-eqz v0, :cond_d

    .line 1707
    invoke-virtual {p0, v0, v2}, LEvents/CEventProgram;->computeEventList(ILObjects/CObject;)V

    .line 1712
    :cond_d
    iget-object v0, p0, LEvents/CEventProgram;->listPointers:[I

    iget-object v1, p0, LEvents/CEventProgram;->rhEvents:[I

    aget v1, v1, v5

    add-int/2addr v1, v3

    aget v0, v0, v1

    if-eqz v0, :cond_e

    .line 1715
    invoke-virtual {p0, v0, v2}, LEvents/CEventProgram;->computeEventList(ILObjects/CObject;)V

    :cond_e
    :goto_2
    return-void
.end method

.method countThem(SI)LObjects/CObject;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "oil",
            "stop"
        }
    .end annotation

    .line 2938
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 2939
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object p1, v1, p1

    .line 2941
    iget v1, p1, LRunLoop/CObjInfo;->oilEventCount:I

    iget v2, p0, LEvents/CEventProgram;->rh2EventCount:I

    const/4 v3, 0x0

    if-eq v1, v2, :cond_4

    .line 2944
    iget-boolean v1, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    if-eqz v1, :cond_0

    const/4 p1, 0x0

    .line 2946
    iput p1, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    return-object v3

    .line 2951
    :cond_0
    iget-short p1, p1, LRunLoop/CObjInfo;->oilObject:S

    :goto_0
    if-ltz p1, :cond_3

    .line 2954
    aget-object p1, v0, p1

    if-nez p1, :cond_1

    return-object v3

    .line 2959
    :cond_1
    iget-short v1, p1, LObjects/CObject;->hoFlags:S

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_2

    .line 2961
    iget v1, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    if-ne v1, p2, :cond_2

    return-object p1

    .line 2967
    :cond_2
    iget-short p1, p1, LObjects/CObject;->hoNumNext:S

    goto :goto_0

    :cond_3
    return-object v3

    .line 2973
    :cond_4
    iget-short p1, p1, LRunLoop/CObjInfo;->oilListSelected:S

    :goto_1
    if-ltz p1, :cond_7

    .line 2976
    aget-object p1, v0, p1

    if-nez p1, :cond_5

    return-object v3

    .line 2981
    :cond_5
    iget-short v1, p1, LObjects/CObject;->hoFlags:S

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_6

    .line 2983
    iget v1, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    if-ne v1, p2, :cond_6

    return-object p1

    .line 2989
    :cond_6
    iget-short p1, p1, LObjects/CObject;->hoNextSelected:S

    goto :goto_1

    :cond_7
    return-object v3
.end method

.method public count_ObjectsFromOiList(SI)LObjects/CObject;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "oil",
            "stop"
        }
    .end annotation

    add-int/lit8 p2, p2, 0x1

    const/4 v0, 0x0

    .line 2997
    iput v0, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    if-ltz p1, :cond_0

    .line 3001
    invoke-virtual {p0, p1, p2}, LEvents/CEventProgram;->countThem(SI)LObjects/CObject;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne p1, v1, :cond_1

    return-object v2

    .line 3009
    :cond_1
    iget-object v1, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    and-int/lit16 p1, p1, 0x7fff

    aget-object p1, v1, p1

    .line 3011
    iget-object v1, p1, LEvents/CQualToOiList;->qoiList:[S

    array-length v1, v1

    :goto_0
    if-ge v0, v1, :cond_3

    .line 3014
    iget-object v3, p1, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v4, v0, 0x1

    aget-short v3, v3, v4

    invoke-virtual {p0, v3, p2}, LEvents/CEventProgram;->countThem(SI)LObjects/CObject;

    move-result-object v3

    if-eqz v3, :cond_2

    return-object v3

    :cond_2
    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_3
    return-object v2
.end method

.method public count_ObjectsFromType(SI)LObjects/CObject;
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "type",
            "stop"
        }
    .end annotation

    add-int/lit8 p2, p2, 0x1

    const/4 v0, 0x0

    .line 2476
    iput v0, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    .line 2481
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    .line 2482
    array-length v2, v1

    const/4 v3, 0x0

    move-object v4, v3

    :cond_0
    :goto_0
    if-ge v0, v2, :cond_2

    .line 2487
    aget-object v4, v1, v0

    if-eqz p1, :cond_2

    if-eqz p1, :cond_1

    .line 2488
    iget-short v5, v4, LRunLoop/CObjInfo;->oilType:S

    if-ne p1, v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-ne v0, v2, :cond_3

    return-object v3

    .line 2498
    :cond_3
    iget-object v5, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    add-int/lit8 v0, v0, 0x1

    .line 2502
    iget v6, v4, LRunLoop/CObjInfo;->oilEventCount:I

    iget v7, p0, LEvents/CEventProgram;->rh2EventCount:I

    if-eq v6, v7, :cond_6

    .line 2504
    iget-boolean v6, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    if-nez v6, :cond_0

    .line 2507
    iget-short v6, v4, LRunLoop/CObjInfo;->oilObject:S

    :goto_2
    if-ltz v6, :cond_0

    .line 2510
    aget-object v6, v5, v6

    if-nez v6, :cond_4

    return-object v3

    .line 2515
    :cond_4
    iget-short v7, v6, LObjects/CObject;->hoFlags:S

    and-int/lit8 v7, v7, 0x1

    if-nez v7, :cond_5

    .line 2517
    iget v7, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    if-ne v7, p2, :cond_5

    return-object v6

    .line 2523
    :cond_5
    iget-short v6, v6, LObjects/CObject;->hoNumNext:S

    goto :goto_2

    .line 2530
    :cond_6
    iget-short v6, v4, LRunLoop/CObjInfo;->oilListSelected:S

    :goto_3
    if-ltz v6, :cond_0

    .line 2533
    aget-object v6, v5, v6

    if-nez v6, :cond_7

    return-object v3

    .line 2538
    :cond_7
    iget-short v7, v6, LObjects/CObject;->hoFlags:S

    and-int/lit8 v7, v7, 0x1

    if-nez v7, :cond_8

    .line 2540
    iget v7, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    if-ne v7, p2, :cond_8

    return-object v6

    .line 2546
    :cond_8
    iget-short v6, v6, LObjects/CObject;->hoNextSelected:S

    goto :goto_3
.end method

.method public count_ZoneOneObject(SLParams/PARAM_ZONE;)I
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "oil",
            "pZone"
        }
    .end annotation

    if-ltz p1, :cond_0

    .line 2912
    invoke-virtual {p0, p1, p2}, LEvents/CEventProgram;->czoCountThem(SLParams/PARAM_ZONE;)I

    move-result p1

    return p1

    :cond_0
    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_1

    return v1

    .line 2920
    :cond_1
    iget-object v0, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    and-int/lit16 p1, p1, 0x7fff

    aget-object p1, v0, p1

    .line 2923
    iget-object v0, p1, LEvents/CQualToOiList;->qoiList:[S

    array-length v0, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 2926
    iget-object v3, p1, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v4, v1, 0x1

    aget-short v3, v3, v4

    invoke-virtual {p0, v3, p2}, LEvents/CEventProgram;->czoCountThem(SLParams/PARAM_ZONE;)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_2
    return v2
.end method

.method public count_ZoneTypeObjects(LParams/PARAM_ZONE;IS)LObjects/CObject;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pZone",
            "stop",
            "type"
        }
    .end annotation

    add-int/lit8 p2, p2, 0x1

    const/4 v0, 0x0

    .line 2390
    iput v0, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    .line 2395
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    array-length v1, v1

    const/4 v2, 0x0

    move-object v3, v2

    :cond_0
    :goto_0
    if-ge v0, v1, :cond_2

    .line 2400
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v3, v3, v0

    if-eqz p3, :cond_2

    if-eqz p3, :cond_1

    .line 2401
    iget-short v4, v3, LRunLoop/CObjInfo;->oilType:S

    if-ne p3, v4, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-ne v0, v1, :cond_3

    return-object v2

    :cond_3
    add-int/lit8 v0, v0, 0x1

    .line 2414
    iget v4, v3, LRunLoop/CObjInfo;->oilEventCount:I

    iget v5, p0, LEvents/CEventProgram;->rh2EventCount:I

    if-eq v4, v5, :cond_6

    .line 2416
    iget-boolean v4, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    if-nez v4, :cond_0

    .line 2419
    iget-short v4, v3, LRunLoop/CObjInfo;->oilObject:S

    :goto_2
    if-ltz v4, :cond_0

    .line 2422
    iget-object v5, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v4, v5, v4

    if-nez v4, :cond_4

    return-object v2

    .line 2427
    :cond_4
    iget-short v5, v4, LObjects/CObject;->hoFlags:S

    and-int/lit8 v5, v5, 0x1

    if-nez v5, :cond_5

    .line 2429
    invoke-virtual {p0, p1, v4}, LEvents/CEventProgram;->ctoCompare(LParams/PARAM_ZONE;LObjects/CObject;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 2431
    iget v5, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    if-ne v5, p2, :cond_5

    return-object v4

    .line 2438
    :cond_5
    iget-short v4, v4, LObjects/CObject;->hoNumNext:S

    goto :goto_2

    .line 2445
    :cond_6
    iget-short v4, v3, LRunLoop/CObjInfo;->oilListSelected:S

    :goto_3
    if-ltz v4, :cond_0

    .line 2448
    iget-object v5, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v4, v5, v4

    if-nez v4, :cond_7

    return-object v2

    .line 2453
    :cond_7
    iget-short v5, v4, LObjects/CObject;->hoFlags:S

    and-int/lit8 v5, v5, 0x1

    if-nez v5, :cond_8

    .line 2455
    invoke-virtual {p0, p1, v4}, LEvents/CEventProgram;->ctoCompare(LParams/PARAM_ZONE;LObjects/CObject;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 2457
    iget v5, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    if-ne v5, p2, :cond_8

    return-object v4

    .line 2464
    :cond_8
    iget-short v4, v4, LObjects/CObject;->hoNextSelected:S

    goto :goto_3
.end method

.method ctoCompare(LParams/PARAM_ZONE;LObjects/CObject;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pZone",
            "pHo"
        }
    .end annotation

    .line 2372
    iget v0, p2, LObjects/CObject;->hoImgWidth:I

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget v0, p2, LObjects/CObject;->hoImgHeight:I

    if-nez v0, :cond_0

    goto :goto_0

    .line 2376
    :cond_0
    iget v0, p2, LObjects/CObject;->hoX:I

    iget-short v2, p1, LParams/PARAM_ZONE;->x1:S

    if-lt v0, v2, :cond_3

    iget v0, p2, LObjects/CObject;->hoX:I

    iget-short v2, p1, LParams/PARAM_ZONE;->x2:S

    if-lt v0, v2, :cond_1

    goto :goto_0

    .line 2380
    :cond_1
    iget v0, p2, LObjects/CObject;->hoY:I

    iget-short v2, p1, LParams/PARAM_ZONE;->y1:S

    if-lt v0, v2, :cond_3

    iget p2, p2, LObjects/CObject;->hoY:I

    iget-short p1, p1, LParams/PARAM_ZONE;->y2:S

    if-lt p2, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    return p1

    :cond_3
    :goto_0
    return v1
.end method

.method czaCompare(LParams/PARAM_ZONE;LObjects/CObject;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pZone",
            "pHo"
        }
    .end annotation

    .line 2556
    iget v0, p2, LObjects/CObject;->hoX:I

    iget-short v1, p1, LParams/PARAM_ZONE;->x1:S

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2

    iget v0, p2, LObjects/CObject;->hoX:I

    iget-short v1, p1, LParams/PARAM_ZONE;->x2:S

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 2560
    :cond_0
    iget v0, p2, LObjects/CObject;->hoY:I

    iget-short v1, p1, LParams/PARAM_ZONE;->y1:S

    if-lt v0, v1, :cond_2

    iget p2, p2, LObjects/CObject;->hoY:I

    iget-short p1, p1, LParams/PARAM_ZONE;->y2:S

    if-lt p2, p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    return v2
.end method

.method public czoCountThem(SLParams/PARAM_ZONE;)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "oil",
            "pZone"
        }
    .end annotation

    .line 2855
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 2856
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object p1, v1, p1

    .line 2858
    iget v1, p1, LRunLoop/CObjInfo;->oilEventCount:I

    iget v2, p0, LEvents/CEventProgram;->rh2EventCount:I

    const/4 v3, 0x0

    if-eq v1, v2, :cond_4

    .line 2860
    iget-boolean v1, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    if-nez v1, :cond_3

    .line 2863
    iget-short p1, p1, LRunLoop/CObjInfo;->oilObject:S

    const/4 v1, 0x0

    :goto_0
    if-ltz p1, :cond_2

    .line 2866
    aget-object p1, v0, p1

    if-nez p1, :cond_0

    return v3

    .line 2871
    :cond_0
    iget-short v2, p1, LObjects/CObject;->hoFlags:S

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_1

    .line 2873
    invoke-virtual {p0, p2, p1}, LEvents/CEventProgram;->czaCompare(LParams/PARAM_ZONE;LObjects/CObject;)Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    .line 2878
    :cond_1
    iget-short p1, p1, LObjects/CObject;->hoNumNext:S

    goto :goto_0

    :cond_2
    move v3, v1

    :cond_3
    return v3

    .line 2886
    :cond_4
    iget-short p1, p1, LRunLoop/CObjInfo;->oilListSelected:S

    const/4 v1, 0x0

    :goto_1
    if-ltz p1, :cond_7

    .line 2889
    aget-object p1, v0, p1

    if-nez p1, :cond_5

    return v3

    .line 2894
    :cond_5
    iget-short v2, p1, LObjects/CObject;->hoFlags:S

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_6

    .line 2896
    invoke-virtual {p0, p2, p1}, LEvents/CEventProgram;->czaCompare(LParams/PARAM_ZONE;LObjects/CObject;)Z

    move-result v2

    if-eqz v2, :cond_6

    add-int/lit8 v1, v1, 0x1

    .line 2901
    :cond_6
    iget-short p1, p1, LObjects/CObject;->hoNextSelected:S

    goto :goto_1

    :cond_7
    return v1
.end method

.method public deselectThem(S)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "oil"
        }
    .end annotation

    .line 660
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object p1, v0, p1

    .line 661
    iget v0, p0, LEvents/CEventProgram;->rh2EventCount:I

    iput v0, p1, LRunLoop/CObjInfo;->oilEventCount:I

    const/4 v0, -0x1

    .line 662
    iput-short v0, p1, LRunLoop/CObjInfo;->oilListSelected:S

    const/4 v0, 0x0

    .line 663
    iput v0, p1, LRunLoop/CObjInfo;->oilNumOfSelected:I

    return-void
.end method

.method public endForEach()V
    .locals 11

    const/4 v0, 0x0

    .line 4782
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 4754
    iput-boolean v0, p0, LEvents/CEventProgram;->callEndForEach:Z

    .line 4756
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rh4CurrentForEach:LEvents/CForEach;

    .line 4757
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rh4CurrentForEach2:LEvents/CForEach;

    .line 4760
    :goto_0
    iget-object v4, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rh4ForEachs:LEvents/CForEach;

    const/4 v5, 0x0

    move-object v6, v5

    :goto_1
    if-eqz v4, :cond_2

    .line 4765
    iget v7, v4, LEvents/CForEach;->index:I

    if-gez v7, :cond_1

    .line 4767
    iget-object v7, v4, LEvents/CForEach;->next:LEvents/CForEach;

    if-eqz v7, :cond_0

    .line 4770
    iget-object v8, v4, LEvents/CForEach;->name:Ljava/lang/String;

    iget-object v9, v7, LEvents/CForEach;->name:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    goto :goto_2

    :cond_0
    move-object v5, v7

    goto :goto_2

    .line 4776
    :cond_1
    iget-object v6, v4, LEvents/CForEach;->next:LEvents/CForEach;

    move-object v10, v6

    move-object v6, v4

    move-object v4, v10

    goto :goto_1

    :cond_2
    :goto_2
    if-nez v4, :cond_3

    .line 4816
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iput-object v2, v0, LRunLoop/CRun;->rh4CurrentForEach:LEvents/CForEach;

    .line 4817
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iput-object v3, v0, LRunLoop/CRun;->rh4CurrentForEach2:LEvents/CForEach;

    return-void

    .line 4782
    :cond_3
    iput-object v1, v4, LEvents/CForEach;->stop:Ljava/lang/Boolean;

    .line 4783
    iput v0, v4, LEvents/CForEach;->index:I

    :goto_3
    iget v7, v4, LEvents/CForEach;->index:I

    iget v8, v4, LEvents/CForEach;->number:I

    const/high16 v9, -0x290000

    if-ge v7, v8, :cond_6

    .line 4785
    iget-object v7, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iput-object v4, v7, LRunLoop/CRun;->rh4CurrentForEach:LEvents/CForEach;

    .line 4786
    iget-object v7, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iput-object v5, v7, LRunLoop/CRun;->rh4CurrentForEach2:LEvents/CForEach;

    if-eqz v5, :cond_4

    .line 4788
    iget v7, v4, LEvents/CForEach;->index:I

    iput v7, v5, LEvents/CForEach;->index:I

    .line 4789
    :cond_4
    iput-boolean v0, p0, LEvents/CEventProgram;->rh2ActionOn:Z

    .line 4790
    iget-object v7, v4, LEvents/CForEach;->objects:[LObjects/CObject;

    iget v8, v4, LEvents/CForEach;->index:I

    aget-object v7, v7, v8

    invoke-virtual {p0, v7, v9}, LEvents/CEventProgram;->handle_Event(LObjects/CObject;I)Z

    .line 4791
    iget-object v7, v4, LEvents/CForEach;->stop:Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_4

    .line 4783
    :cond_5
    iget v7, v4, LEvents/CForEach;->index:I

    add-int/lit8 v7, v7, 0x1

    iput v7, v4, LEvents/CForEach;->index:I

    goto :goto_3

    :cond_6
    :goto_4
    if-eqz v5, :cond_9

    .line 4796
    iput-object v1, v5, LEvents/CForEach;->stop:Ljava/lang/Boolean;

    .line 4797
    iput v0, v5, LEvents/CForEach;->index:I

    :goto_5
    iget v7, v5, LEvents/CForEach;->index:I

    iget v8, v5, LEvents/CForEach;->number:I

    if-ge v7, v8, :cond_9

    .line 4799
    iget-object v7, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iput-object v5, v7, LRunLoop/CRun;->rh4CurrentForEach:LEvents/CForEach;

    .line 4800
    iget-object v7, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iput-object v4, v7, LRunLoop/CRun;->rh4CurrentForEach2:LEvents/CForEach;

    if-eqz v4, :cond_7

    .line 4802
    iget v7, v5, LEvents/CForEach;->index:I

    iput v7, v4, LEvents/CForEach;->index:I

    .line 4803
    :cond_7
    iput-boolean v0, p0, LEvents/CEventProgram;->rh2ActionOn:Z

    .line 4804
    iget-object v7, v5, LEvents/CForEach;->objects:[LObjects/CObject;

    iget v8, v5, LEvents/CForEach;->index:I

    aget-object v7, v7, v8

    invoke-virtual {p0, v7, v9}, LEvents/CEventProgram;->handle_Event(LObjects/CObject;I)Z

    .line 4805
    iget-object v7, v5, LEvents/CForEach;->stop:Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_8

    goto :goto_6

    .line 4797
    :cond_8
    iget v7, v5, LEvents/CForEach;->index:I

    add-int/lit8 v7, v7, 0x1

    iput v7, v5, LEvents/CForEach;->index:I

    goto :goto_5

    :cond_9
    :goto_6
    if-eqz v5, :cond_a

    .line 4810
    iget-object v5, v5, LEvents/CForEach;->next:LEvents/CForEach;

    iput-object v5, v4, LEvents/CForEach;->next:LEvents/CForEach;

    :cond_a
    if-nez v6, :cond_b

    .line 4812
    iget-object v5, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LEvents/CForEach;->next:LEvents/CForEach;

    iput-object v4, v5, LRunLoop/CRun;->rh4ForEachs:LEvents/CForEach;

    goto/16 :goto_0

    .line 4814
    :cond_b
    iget-object v4, v4, LEvents/CForEach;->next:LEvents/CForEach;

    iput-object v4, v6, LEvents/CForEach;->next:LEvents/CForEach;

    goto/16 :goto_0
.end method

.method endShuffle()V
    .locals 6

    .line 2167
    iget-object v0, p0, LEvents/CEventProgram;->rh2ShuffleBuffer:Ljava/util/ArrayList;

    .line 2168
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_0

    return-void

    .line 2174
    :cond_0
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    int-to-short v1, v1

    invoke-virtual {v2, v1}, LRunLoop/CRun;->random(S)I

    move-result v2

    .line 2178
    :cond_1
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v3, v1}, LRunLoop/CRun;->random(S)I

    move-result v3

    if-eq v2, v3, :cond_1

    .line 2181
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LObjects/CObject;

    .line 2182
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LObjects/CObject;

    .line 2185
    iget v2, v1, LObjects/CObject;->hoX:I

    .line 2186
    iget v3, v1, LObjects/CObject;->hoY:I

    .line 2187
    iget v4, v0, LObjects/CObject;->hoX:I

    .line 2188
    iget v5, v0, LObjects/CObject;->hoY:I

    .line 2189
    invoke-static {v1, v4}, LRunLoop/CRun;->setXPosition(LObjects/CObject;I)V

    .line 2190
    invoke-static {v1, v5}, LRunLoop/CRun;->setYPosition(LObjects/CObject;I)V

    .line 2191
    invoke-static {v0, v2}, LRunLoop/CRun;->setXPosition(LObjects/CObject;I)V

    .line 2192
    invoke-static {v0, v3}, LRunLoop/CRun;->setYPosition(LObjects/CObject;I)V

    .line 2193
    iget-object v0, p0, LEvents/CEventProgram;->rh2ShuffleBuffer:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 2194
    iput-object v0, p0, LEvents/CEventProgram;->rh2ShuffleBuffer:Ljava/util/ArrayList;

    return-void
.end method

.method public enumSounds(LBanks/IEnum;LBanks/IEnum;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "musics",
            "sounds"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 4692
    :goto_0
    iget v2, p0, LEvents/CEventProgram;->nEvents:I

    if-ge v1, v2, :cond_5

    .line 4694
    iget-object v2, p0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    aget-object v2, v2, v1

    .line 4695
    iget-short v3, v2, LEvents/CEventGroup;->evgNCond:S

    iget-short v4, v2, LEvents/CEventGroup;->evgNAct:S

    add-int/2addr v3, v4

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_4

    .line 4698
    iget-object v5, v2, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v5, v5, v4

    if-nez v5, :cond_0

    goto :goto_4

    :cond_0
    const/4 v6, 0x0

    .line 4703
    :goto_2
    iget-byte v7, v5, LEvents/CEvent;->evtNParams:B

    if-ge v6, v7, :cond_3

    .line 4705
    iget-object v7, v5, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v7, v7, v6

    iget-short v7, v7, LParams/CParam;->code:S

    const/4 v8, 0x6

    if-eq v7, v8, :cond_2

    const/4 v8, 0x7

    if-eq v7, v8, :cond_1

    const/16 v8, 0x23

    if-eq v7, v8, :cond_2

    const/16 v8, 0x24

    if-eq v7, v8, :cond_1

    goto :goto_3

    .line 4721
    :cond_1
    iget-object v7, v5, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v7, v7, v6

    check-cast v7, LParams/PARAM_SAMPLE;

    .line 4722
    iget-short v7, v7, LParams/PARAM_SAMPLE;->sndHandle:S

    invoke-interface {p1, v7}, LBanks/IEnum;->enumerate(S)S

    goto :goto_3

    .line 4712
    :cond_2
    iget-object v7, v5, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v7, v7, v6

    check-cast v7, LParams/PARAM_SAMPLE;

    .line 4713
    iget-short v7, v7, LParams/PARAM_SAMPLE;->sndHandle:S

    invoke-interface {p2, v7}, LBanks/IEnum;->enumerate(S)S

    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_3
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method evg_FindAction(LEvents/CEventGroup;I)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "evgPtr",
            "n"
        }
    .end annotation

    .line 4732
    iget-short p1, p1, LEvents/CEventGroup;->evgNCond:S

    add-int/2addr p1, p2

    return p1
.end method

.method public evt_AddCurrentObject(LObjects/CObject;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pHo"
        }
    .end annotation

    .line 616
    iget-object v0, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    .line 617
    iget v1, v0, LRunLoop/CObjInfo;->oilEventCount:I

    iget v2, p0, LEvents/CEventProgram;->rh2EventCount:I

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-eq v1, v2, :cond_0

    .line 620
    iput v2, v0, LRunLoop/CObjInfo;->oilEventCount:I

    .line 621
    iget-short v1, p1, LObjects/CObject;->hoNumber:S

    iput-short v1, v0, LRunLoop/CObjInfo;->oilListSelected:S

    .line 622
    iput v4, v0, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 623
    iput-short v3, p1, LObjects/CObject;->hoNextSelected:S

    goto :goto_0

    .line 628
    :cond_0
    iget-short v1, v0, LRunLoop/CObjInfo;->oilListSelected:S

    if-gez v1, :cond_1

    .line 631
    iget-short v1, p1, LObjects/CObject;->hoNumber:S

    iput-short v1, v0, LRunLoop/CObjInfo;->oilListSelected:S

    .line 632
    iget v1, v0, LRunLoop/CObjInfo;->oilNumOfSelected:I

    add-int/2addr v1, v4

    iput v1, v0, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 633
    iput-short v3, p1, LObjects/CObject;->hoNextSelected:S

    goto :goto_0

    .line 640
    :cond_1
    iget-short v0, p1, LObjects/CObject;->hoNumber:S

    if-ne v0, v1, :cond_2

    return-void

    .line 644
    :cond_2
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v0, v0, v1

    .line 645
    iget-short v1, v0, LObjects/CObject;->hoNextSelected:S

    if-gez v1, :cond_1

    .line 648
    iget-short v1, p1, LObjects/CObject;->hoNumber:S

    iput-short v1, v0, LObjects/CObject;->hoNextSelected:S

    .line 649
    iput-short v3, p1, LObjects/CObject;->hoNextSelected:S

    .line 650
    iget-object p1, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget v0, p1, LRunLoop/CObjInfo;->oilNumOfSelected:I

    add-int/2addr v0, v4

    iput v0, p1, LRunLoop/CObjInfo;->oilNumOfSelected:I

    :goto_0
    return-void
.end method

.method public evt_AddCurrentQualifier(S)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "qual"
        }
    .end annotation

    .line 555
    iget-object v0, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    and-int/lit16 p1, p1, 0x7fff

    aget-object p1, v0, p1

    .line 558
    iget-object v0, p1, LEvents/CQualToOiList;->qoiList:[S

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 561
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    iget-object v4, p1, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v5, v2, 0x1

    aget-short v4, v4, v5

    aget-object v3, v3, v4

    .line 562
    iget v4, v3, LRunLoop/CObjInfo;->oilEventCount:I

    iget v5, p0, LEvents/CEventProgram;->rh2EventCount:I

    if-eq v4, v5, :cond_0

    .line 564
    iput v5, v3, LRunLoop/CObjInfo;->oilEventCount:I

    .line 565
    iput v1, v3, LRunLoop/CObjInfo;->oilNumOfSelected:I

    const/4 v4, -0x1

    .line 566
    iput-short v4, v3, LRunLoop/CObjInfo;->oilListSelected:S

    :cond_0
    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_1
    return-void
.end method

.method evt_BranchSelectedObjects()V
    .locals 6

    const/4 v0, 0x0

    .line 843
    :goto_0
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhMaxOI:I

    if-ge v0, v1, :cond_3

    .line 845
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v1, v1, v0

    .line 846
    iget v2, v1, LRunLoop/CObjInfo;->oilEventCountOR:I

    iget v3, p0, LEvents/CEventProgram;->rh4EventCountOR:I

    if-ne v2, v3, :cond_2

    .line 848
    iget v2, p0, LEvents/CEventProgram;->rh2EventCount:I

    iput v2, v1, LRunLoop/CObjInfo;->oilEventCount:I

    .line 850
    iget-short v2, v1, LRunLoop/CObjInfo;->oilObject:S

    const/4 v3, 0x0

    :goto_1
    if-ltz v2, :cond_2

    .line 854
    iget-object v4, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v4, v4, v2

    .line 855
    iget-byte v5, v4, LObjects/CObject;->hoSelectedInOR:B

    if-eqz v5, :cond_1

    if-eqz v3, :cond_0

    .line 859
    iput-short v2, v3, LObjects/CObject;->hoNextSelected:S

    goto :goto_2

    .line 863
    :cond_0
    iput-short v2, v1, LRunLoop/CObjInfo;->oilListSelected:S

    :goto_2
    const/4 v2, -0x1

    .line 865
    iput-short v2, v4, LObjects/CObject;->hoNextSelected:S

    move-object v3, v4

    .line 868
    :cond_1
    iget-short v2, v4, LObjects/CObject;->hoNumNext:S

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public evt_DeleteCurrent()V
    .locals 5

    .line 782
    iget-object v0, p0, LEvents/CEventProgram;->rh4PickFlags:[I

    const/4 v1, 0x0

    const/4 v2, -0x1

    aput v2, v0, v1

    const/4 v3, 0x1

    .line 783
    aput v2, v0, v3

    const/4 v3, 0x2

    .line 784
    aput v2, v0, v3

    const/4 v3, 0x3

    .line 785
    aput v2, v0, v3

    const/4 v0, 0x0

    .line 789
    :goto_0
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhMaxOI:I

    if-ge v0, v3, :cond_0

    .line 791
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v3, v3, v0

    .line 792
    iget v4, p0, LEvents/CEventProgram;->rh2EventCount:I

    iput v4, v3, LRunLoop/CObjInfo;->oilEventCount:I

    .line 793
    iput-short v2, v3, LRunLoop/CObjInfo;->oilListSelected:S

    .line 794
    iput v1, v3, LRunLoop/CObjInfo;->oilNumOfSelected:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public evt_DeleteCurrentObject()V
    .locals 2

    .line 597
    iget-object v0, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget v1, v0, LRunLoop/CObjInfo;->oilNumOfSelected:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 598
    iget-object v0, p0, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    if-eqz v0, :cond_0

    .line 600
    iget-object v1, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    iget-short v1, v1, LObjects/CObject;->hoNextSelected:S

    iput-short v1, v0, LObjects/CObject;->hoNextSelected:S

    .line 601
    iget-object v0, p0, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    iput-object v0, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    goto :goto_0

    .line 606
    :cond_0
    iget-object v0, p0, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    iget-object v1, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    iget-short v1, v1, LObjects/CObject;->hoNextSelected:S

    iput-short v1, v0, LRunLoop/CObjInfo;->oilListSelected:S

    const/4 v0, 0x0

    .line 607
    iput-object v0, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    :goto_0
    return-void
.end method

.method public evt_DeleteCurrentQualifier(S)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "qual"
        }
    .end annotation

    .line 578
    iget-object v0, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    and-int/lit16 p1, p1, 0x7fff

    aget-object p1, v0, p1

    .line 581
    iget-object v0, p1, LEvents/CQualToOiList;->qoiList:[S

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 584
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    iget-object v4, p1, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v5, v2, 0x1

    aget-short v4, v4, v5

    aget-object v3, v3, v4

    .line 585
    iget v4, p0, LEvents/CEventProgram;->rh2EventCount:I

    iput v4, v3, LRunLoop/CObjInfo;->oilEventCount:I

    .line 586
    iput v1, v3, LRunLoop/CObjInfo;->oilNumOfSelected:I

    const/4 v4, -0x1

    .line 587
    iput-short v4, v3, LRunLoop/CObjInfo;->oilListSelected:S

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_0
    return-void
.end method

.method public evt_DeleteCurrentType(S)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "nType"
        }
    .end annotation

    .line 763
    iget-object v0, p0, LEvents/CEventProgram;->rh4PickFlags:[I

    invoke-virtual {p0, v0, p1}, LEvents/CEventProgram;->bts([II)Z

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 767
    :goto_0
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhMaxOI:I

    if-ge v1, v2, :cond_1

    .line 769
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v2, v2, v1

    .line 770
    iget-short v3, v2, LRunLoop/CObjInfo;->oilType:S

    if-ne v3, p1, :cond_0

    .line 772
    iget v3, p0, LEvents/CEventProgram;->rh2EventCount:I

    iput v3, v2, LRunLoop/CObjInfo;->oilEventCount:I

    const/4 v3, -0x1

    .line 773
    iput-short v3, v2, LRunLoop/CObjInfo;->oilListSelected:S

    .line 774
    iput v0, v2, LRunLoop/CObjInfo;->oilNumOfSelected:I

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public evt_DeselectObject(S)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "oil"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-ltz p1, :cond_0

    .line 702
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object p1, v2, p1

    .line 703
    iget v2, p0, LEvents/CEventProgram;->rh2EventCount:I

    iput v2, p1, LRunLoop/CObjInfo;->oilEventCount:I

    .line 704
    iput-short v1, p1, LRunLoop/CObjInfo;->oilListSelected:S

    .line 705
    iput v0, p1, LRunLoop/CObjInfo;->oilNumOfSelected:I

    goto :goto_1

    :cond_0
    if-ne p1, v1, :cond_1

    return-void

    .line 711
    :cond_1
    iget-object v2, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    and-int/lit16 p1, p1, 0x7fff

    aget-object p1, v2, p1

    .line 713
    iget-object v2, p1, LEvents/CQualToOiList;->qoiList:[S

    array-length v2, v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    .line 715
    iget-object v4, p1, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v5, v3, 0x1

    aget-short v4, v4, v5

    .line 716
    iget-object v5, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v4, v5, v4

    .line 717
    iget v5, p0, LEvents/CEventProgram;->rh2EventCount:I

    iput v5, v4, LRunLoop/CObjInfo;->oilEventCount:I

    .line 718
    iput-short v1, v4, LRunLoop/CObjInfo;->oilListSelected:S

    .line 719
    iput v0, v4, LRunLoop/CObjInfo;->oilNumOfSelected:I

    add-int/lit8 v3, v3, 0x2

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public evt_FirstObject(S)LObjects/CObject;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sEvtOiList"
        }
    .end annotation

    const/4 v0, 0x0

    .line 334
    iput v0, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    const/4 v1, 0x0

    .line 335
    iput-object v1, p0, LEvents/CEventProgram;->rh2EventQualPos:LEvents/CQualToOiList;

    const/4 v2, -0x1

    .line 336
    iput v2, p0, LEvents/CEventProgram;->rh2EventQualPosNum:I

    if-gez p1, :cond_1

    if-ne p1, v2, :cond_0

    return-object v1

    .line 347
    :cond_0
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->qualProc(S)LObjects/CObject;

    move-result-object p1

    return-object p1

    .line 350
    :cond_1
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v3, v3, p1

    .line 351
    iget v4, v3, LRunLoop/CObjInfo;->oilEventCount:I

    iget v5, p0, LEvents/CEventProgram;->rh2EventCount:I

    if-ne v4, v5, :cond_3

    .line 355
    iget-short v0, v3, LRunLoop/CObjInfo;->oilListSelected:S

    if-gez v0, :cond_2

    return-object v1

    .line 359
    :cond_2
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v2, v3, LRunLoop/CObjInfo;->oilListSelected:S

    aget-object v0, v0, v2

    .line 360
    iput-object v1, p0, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 361
    iput-object v3, p0, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 362
    iput-object v0, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    .line 363
    iput p1, p0, LEvents/CEventProgram;->rh2EventPosOiList:I

    .line 364
    iget p1, v3, LRunLoop/CObjInfo;->oilNumOfSelected:I

    iput p1, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    return-object v0

    .line 371
    :cond_3
    iput v5, v3, LRunLoop/CObjInfo;->oilEventCount:I

    .line 374
    iget-boolean v4, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    if-eqz v4, :cond_4

    .line 376
    iput-short v2, v3, LRunLoop/CObjInfo;->oilListSelected:S

    .line 377
    iput v0, v3, LRunLoop/CObjInfo;->oilNumOfSelected:I

    return-object v1

    .line 382
    :cond_4
    iget-short v2, v3, LRunLoop/CObjInfo;->oilObject:S

    iput-short v2, v3, LRunLoop/CObjInfo;->oilListSelected:S

    .line 383
    iget-short v2, v3, LRunLoop/CObjInfo;->oilObject:S

    if-gez v2, :cond_5

    .line 385
    iput v0, v3, LRunLoop/CObjInfo;->oilNumOfSelected:I

    return-object v1

    .line 388
    :cond_5
    iget-short v0, v3, LRunLoop/CObjInfo;->oilObject:S

    .line 391
    :goto_0
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v0, v2, v0

    .line 392
    iget-short v2, v0, LObjects/CObject;->hoNumNext:S

    .line 393
    iput-short v2, v0, LObjects/CObject;->hoNextSelected:S

    if-gez v2, :cond_6

    .line 396
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v2, v3, LRunLoop/CObjInfo;->oilObject:S

    aget-object v0, v0, v2

    .line 397
    iput-object v1, p0, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 398
    iput-object v3, p0, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 399
    iput-object v0, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    .line 400
    iput p1, p0, LEvents/CEventProgram;->rh2EventPosOiList:I

    .line 401
    iget p1, v3, LRunLoop/CObjInfo;->oilNObjects:I

    iput p1, v3, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 402
    iget p1, v3, LRunLoop/CObjInfo;->oilNumOfSelected:I

    iput p1, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    return-object v0

    :cond_6
    move v0, v2

    goto :goto_0
.end method

.method public evt_FirstObjectFromType(S)LObjects/CObject;
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "nType"
        }
    .end annotation

    .line 151
    iput-short p1, p0, LEvents/CEventProgram;->rh2EventType:S

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne p1, v2, :cond_2

    .line 159
    iget-object v4, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    array-length v4, v4

    move-object v6, v1

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_1

    .line 162
    iget-object v7, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v7, v7, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v7, v7, v5

    .line 163
    iget-object v8, p0, LEvents/CEventProgram;->rh4PickFlags:[I

    iget-short v9, v7, LRunLoop/CObjInfo;->oilType:S

    invoke-virtual {p0, v8, v9}, LEvents/CEventProgram;->bts([II)Z

    move-result v8

    if-nez v8, :cond_0

    .line 165
    iget-short v7, v7, LRunLoop/CObjInfo;->oilType:S

    invoke-virtual {p0, v7, v3}, LEvents/CEventProgram;->evt_SelectAllFromType(SZ)LObjects/CObject;

    move-result-object v7

    if-eqz v7, :cond_0

    move-object v6, v7

    const/4 v3, 0x0

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    if-eqz v6, :cond_3

    return-object v6

    .line 180
    :cond_2
    iget-object v4, p0, LEvents/CEventProgram;->rh4PickFlags:[I

    invoke-virtual {p0, v4, p1}, LEvents/CEventProgram;->bts([II)Z

    move-result v4

    if-nez v4, :cond_3

    .line 182
    invoke-virtual {p0, p1, v3}, LEvents/CEventProgram;->evt_SelectAllFromType(SZ)LObjects/CObject;

    move-result-object p1

    return-object p1

    .line 190
    :cond_3
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v3, v3, v0

    if-eq p1, v2, :cond_4

    .line 191
    iget-short v4, v3, LRunLoop/CObjInfo;->oilType:S

    if-eq v4, p1, :cond_5

    :cond_4
    if-ne p1, v2, :cond_6

    .line 193
    :cond_5
    iget-short v4, v3, LRunLoop/CObjInfo;->oilListSelected:S

    if-ltz v4, :cond_6

    .line 195
    iget-object p1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v2, v3, LRunLoop/CObjInfo;->oilListSelected:S

    aget-object p1, p1, v2

    .line 196
    iput-object v1, p0, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 197
    iput-object v3, p0, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 198
    iput-object p1, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    .line 199
    iput v0, p0, LEvents/CEventProgram;->rh2EventPosOiList:I

    return-object p1

    :cond_6
    add-int/lit8 v0, v0, 0x1

    .line 204
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhMaxOI:I

    if-lt v0, v3, :cond_3

    return-object v1
.end method

.method public evt_ForceOneObject(SLObjects/CObject;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "oil",
            "pHo"
        }
    .end annotation

    const/4 v0, -0x1

    if-ltz p1, :cond_0

    .line 672
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->deselectThem(S)V

    goto :goto_1

    :cond_0
    if-ne p1, v0, :cond_1

    return-void

    .line 681
    :cond_1
    iget-object v1, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    and-int/lit16 p1, p1, 0x7fff

    aget-object p1, v1, p1

    .line 683
    iget-object v1, p1, LEvents/CQualToOiList;->qoiList:[S

    array-length v1, v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 686
    iget-object v3, p1, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v4, v2, 0x1

    aget-short v3, v3, v4

    invoke-virtual {p0, v3}, LEvents/CEventProgram;->deselectThem(S)V

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    .line 691
    :cond_2
    :goto_1
    iput-short v0, p2, LObjects/CObject;->hoNextSelected:S

    .line 692
    iget-object p1, p2, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget-short v0, p2, LObjects/CObject;->hoNumber:S

    iput-short v0, p1, LRunLoop/CObjInfo;->oilListSelected:S

    .line 693
    iget-object p1, p2, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    const/4 v0, 0x1

    iput v0, p1, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 694
    iget-object p1, p2, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget p2, p0, LEvents/CEventProgram;->rh2EventCount:I

    iput p2, p1, LRunLoop/CObjInfo;->oilEventCount:I

    return-void
.end method

.method evt_MarkSelectedObjects()V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 808
    :goto_0
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhMaxOI:I

    if-ge v1, v2, :cond_2

    .line 810
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v2, v2, v1

    .line 811
    iget v3, v2, LRunLoop/CObjInfo;->oilEventCount:I

    iget v4, p0, LEvents/CEventProgram;->rh2EventCount:I

    if-ne v3, v4, :cond_1

    .line 813
    iget v3, v2, LRunLoop/CObjInfo;->oilEventCountOR:I

    iget v4, p0, LEvents/CEventProgram;->rh4EventCountOR:I

    if-eq v3, v4, :cond_0

    .line 815
    iput v4, v2, LRunLoop/CObjInfo;->oilEventCountOR:I

    .line 816
    iget-short v3, v2, LRunLoop/CObjInfo;->oilObject:S

    :goto_1
    if-ltz v3, :cond_0

    .line 819
    iget-object v4, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v3, v4, v3

    .line 820
    iput-byte v0, v3, LObjects/CObject;->hoSelectedInOR:B

    .line 821
    iget-short v3, v3, LObjects/CObject;->hoNumNext:S

    goto :goto_1

    .line 824
    :cond_0
    iget-short v2, v2, LRunLoop/CObjInfo;->oilListSelected:S

    :goto_2
    if-ltz v2, :cond_1

    .line 827
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v2, v3, v2

    const/4 v3, 0x1

    .line 828
    iput-byte v3, v2, LObjects/CObject;->hoSelectedInOR:B

    .line 829
    iget-short v2, v2, LObjects/CObject;->hoNextSelected:S

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public evt_NextObject()LObjects/CObject;
    .locals 4

    .line 500
    iget-object v0, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 504
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    iget v3, p0, LEvents/CEventProgram;->rh2EventPosOiList:I

    aget-object v2, v2, v3

    .line 505
    iget-short v3, v2, LRunLoop/CObjInfo;->oilListSelected:S

    if-ltz v3, :cond_0

    .line 507
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v3, v2, LRunLoop/CObjInfo;->oilListSelected:S

    aget-object v0, v0, v3

    .line 508
    iput-object v1, p0, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 509
    iput-object v2, p0, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 510
    iput-object v0, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    return-object v0

    :cond_0
    if-eqz v0, :cond_1

    .line 516
    iget-short v2, v0, LObjects/CObject;->hoNextSelected:S

    if-ltz v2, :cond_1

    .line 518
    iput-object v0, p0, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 519
    iput-object v1, p0, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 520
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v0, v0, LObjects/CObject;->hoNextSelected:S

    aget-object v0, v1, v0

    .line 521
    iput-object v0, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    return-object v0

    .line 525
    :cond_1
    iget-object v0, p0, LEvents/CEventProgram;->rh2EventQualPos:LEvents/CQualToOiList;

    if-nez v0, :cond_2

    return-object v1

    .line 534
    :cond_2
    iget v0, p0, LEvents/CEventProgram;->rh2EventQualPosNum:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, LEvents/CEventProgram;->rh2EventQualPosNum:I

    .line 535
    iget-object v2, p0, LEvents/CEventProgram;->rh2EventQualPos:LEvents/CQualToOiList;

    iget-object v2, v2, LEvents/CQualToOiList;->qoiList:[S

    array-length v2, v2

    if-lt v0, v2, :cond_3

    return-object v1

    .line 539
    :cond_3
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    iget-object v2, p0, LEvents/CEventProgram;->rh2EventQualPos:LEvents/CQualToOiList;

    iget-object v2, v2, LEvents/CQualToOiList;->qoiList:[S

    iget v3, p0, LEvents/CEventProgram;->rh2EventQualPosNum:I

    add-int/lit8 v3, v3, 0x1

    aget-short v2, v2, v3

    aget-object v0, v0, v2

    .line 540
    iget-short v2, v0, LRunLoop/CObjInfo;->oilListSelected:S

    if-ltz v2, :cond_2

    .line 542
    iput-object v1, p0, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 543
    iput-object v0, p0, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 544
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v0, v0, LRunLoop/CObjInfo;->oilListSelected:S

    aget-object v0, v1, v0

    .line 545
    iput-object v0, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    .line 546
    iget-object v1, p0, LEvents/CEventProgram;->rh2EventQualPos:LEvents/CQualToOiList;

    iget-object v1, v1, LEvents/CQualToOiList;->qoiList:[S

    iget v2, p0, LEvents/CEventProgram;->rh2EventQualPosNum:I

    add-int/lit8 v2, v2, 0x1

    aget-short v1, v1, v2

    iput v1, p0, LEvents/CEventProgram;->rh2EventPosOiList:I

    return-object v0
.end method

.method public evt_NextObjectFromType()LObjects/CObject;
    .locals 6

    .line 212
    iget-object v0, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 216
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    iget v3, p0, LEvents/CEventProgram;->rh2EventPosOiList:I

    aget-object v2, v2, v3

    .line 217
    iget-short v3, v2, LRunLoop/CObjInfo;->oilListSelected:S

    if-ltz v3, :cond_0

    .line 219
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v3, v2, LRunLoop/CObjInfo;->oilListSelected:S

    aget-object v0, v0, v3

    .line 220
    iput-object v1, p0, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 221
    iput-object v2, p0, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 222
    iput-object v0, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    return-object v0

    :cond_0
    if-eqz v0, :cond_1

    .line 228
    iget-short v2, v0, LObjects/CObject;->hoNextSelected:S

    if-ltz v2, :cond_1

    .line 230
    iput-object v0, p0, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 231
    iput-object v1, p0, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 232
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v0, v0, LObjects/CObject;->hoNextSelected:S

    aget-object v0, v1, v0

    .line 233
    iput-object v0, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    return-object v0

    .line 238
    :cond_1
    iget v0, p0, LEvents/CEventProgram;->rh2EventPosOiList:I

    :cond_2
    add-int/lit8 v0, v0, 0x1

    .line 240
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhMaxOI:I

    if-ge v0, v2, :cond_5

    .line 242
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v2, v2, v0

    .line 243
    iget-short v3, p0, LEvents/CEventProgram;->rh2EventType:S

    const/4 v4, -0x1

    if-eq v3, v4, :cond_3

    iget-short v3, v2, LRunLoop/CObjInfo;->oilType:S

    iget-short v5, p0, LEvents/CEventProgram;->rh2EventType:S

    if-eq v3, v5, :cond_4

    :cond_3
    iget-short v3, p0, LEvents/CEventProgram;->rh2EventType:S

    if-ne v3, v4, :cond_2

    .line 245
    :cond_4
    iget-short v3, v2, LRunLoop/CObjInfo;->oilListSelected:S

    if-ltz v3, :cond_2

    .line 247
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v4, v2, LRunLoop/CObjInfo;->oilListSelected:S

    aget-object v3, v3, v4

    .line 248
    iput-object v1, p0, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 249
    iput-object v2, p0, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 250
    iput-object v3, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    .line 251
    iput v0, p0, LEvents/CEventProgram;->rh2EventPosOiList:I

    return-object v3

    :cond_5
    return-object v1
.end method

.method public evt_RestoreSelectedObjects([SLjava/util/ArrayList;)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "oiOilList",
            "selectedObjects"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([S",
            "Ljava/util/ArrayList<",
            "LEvents/SaveSelection;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1434
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_5

    add-int/lit8 v2, v1, 0x1

    .line 1436
    aget-short v2, p1, v2

    .line 1437
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v2, v3, v2

    const/4 v3, 0x0

    .line 1439
    :goto_1
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 1441
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LEvents/SaveSelection;

    .line 1442
    iget-object v5, v4, LEvents/SaveSelection;->poil:LRunLoop/CObjInfo;

    if-ne v5, v2, :cond_3

    .line 1444
    iget v5, p0, LEvents/CEventProgram;->rh2EventCount:I

    iput v5, v2, LRunLoop/CObjInfo;->oilEventCount:I

    const/4 v5, -0x1

    .line 1445
    iput-short v5, v2, LRunLoop/CObjInfo;->oilListSelected:S

    .line 1446
    iput v0, v2, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 1447
    iget-object v6, v4, LEvents/SaveSelection;->selectedInstances:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-lez v6, :cond_3

    .line 1449
    iget-object v6, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v6, v6, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-object v7, v4, LEvents/SaveSelection;->selectedInstances:Ljava/util/ArrayList;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aget-object v6, v6, v7

    if-eqz v6, :cond_3

    .line 1452
    iget-object v7, v4, LEvents/SaveSelection;->selectedInstances:Ljava/util/ArrayList;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->shortValue()S

    move-result v7

    iput-short v7, v2, LRunLoop/CObjInfo;->oilListSelected:S

    .line 1453
    iget v7, v2, LRunLoop/CObjInfo;->oilNumOfSelected:I

    const/4 v8, 0x1

    add-int/2addr v7, v8

    iput v7, v2, LRunLoop/CObjInfo;->oilNumOfSelected:I

    const/4 v7, 0x1

    .line 1454
    :goto_2
    iget-object v9, v4, LEvents/SaveSelection;->selectedInstances:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v7, v9, :cond_2

    .line 1456
    iget-object v9, v4, LEvents/SaveSelection;->selectedInstances:Ljava/util/ArrayList;

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->shortValue()S

    move-result v9

    .line 1457
    iget-object v10, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v10, v10, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v10, v10, v9

    if-nez v10, :cond_0

    goto :goto_3

    .line 1460
    :cond_0
    iget-short v11, v10, LObjects/CObject;->hoFlags:S

    and-int/2addr v11, v8

    if-nez v11, :cond_1

    .line 1462
    iput-short v9, v6, LObjects/CObject;->hoNextSelected:S

    .line 1463
    iget v6, v2, LRunLoop/CObjInfo;->oilNumOfSelected:I

    add-int/2addr v6, v8

    iput v6, v2, LRunLoop/CObjInfo;->oilNumOfSelected:I

    :cond_1
    add-int/lit8 v7, v7, 0x1

    move-object v6, v10

    goto :goto_2

    .line 1467
    :cond_2
    :goto_3
    iput-short v5, v6, LObjects/CObject;->hoNextSelected:S

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v1, v1, 0x2

    goto/16 :goto_0

    :cond_5
    return-void
.end method

.method public evt_SaveSelectedObjects([SLjava/util/ArrayList;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "oiOilList",
            "selectedObjects"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([S",
            "Ljava/util/ArrayList<",
            "LEvents/SaveSelection;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1388
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_6

    add-int/lit8 v2, v1, 0x1

    .line 1390
    aget-short v2, p1, v2

    .line 1391
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v2, v3, v2

    .line 1394
    iget v3, v2, LRunLoop/CObjInfo;->oilEventCount:I

    iget v4, p0, LEvents/CEventProgram;->rh2EventCount:I

    if-ne v3, v4, :cond_5

    const/4 v3, 0x0

    .line 1398
    :goto_1
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 1399
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LEvents/SaveSelection;

    iget-object v4, v4, LEvents/SaveSelection;->poil:LRunLoop/CObjInfo;

    if-ne v4, v2, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1404
    :cond_1
    :goto_2
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 1407
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LEvents/SaveSelection;

    .line 1408
    iget-object v4, v3, LEvents/SaveSelection;->selectedInstances:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    goto :goto_3

    .line 1413
    :cond_2
    new-instance v3, LEvents/SaveSelection;

    invoke-direct {v3, v2}, LEvents/SaveSelection;-><init>(LRunLoop/CObjInfo;)V

    .line 1414
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1418
    :goto_3
    iget-short v2, v2, LRunLoop/CObjInfo;->oilListSelected:S

    :goto_4
    if-ltz v2, :cond_5

    .line 1421
    iget-object v4, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v4, v4, v2

    if-nez v4, :cond_3

    goto :goto_5

    .line 1424
    :cond_3
    iget-short v5, v4, LObjects/CObject;->hoFlags:S

    and-int/lit8 v5, v5, 0x1

    if-nez v5, :cond_4

    .line 1425
    iget-object v5, v3, LEvents/SaveSelection;->selectedInstances:Ljava/util/ArrayList;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1426
    :cond_4
    iget-short v2, v4, LObjects/CObject;->hoNextSelected:S

    goto :goto_4

    :cond_5
    :goto_5
    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_6
    return-void
.end method

.method public evt_SelectAllFromType(SZ)LObjects/CObject;
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "nType",
            "bStore"
        }
    .end annotation

    .line 265
    iget v0, p0, LEvents/CEventProgram;->rh2EventCount:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    .line 272
    :cond_0
    iget-object v5, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v5, v5, v3

    .line 273
    iget-short v6, v5, LRunLoop/CObjInfo;->oilType:S

    const/4 v7, 0x0

    if-ne v6, p1, :cond_5

    iget v6, v5, LRunLoop/CObjInfo;->oilEventCount:I

    if-eq v6, v0, :cond_5

    .line 275
    iput v0, v5, LRunLoop/CObjInfo;->oilEventCount:I

    .line 276
    iget-boolean v6, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    if-eqz v6, :cond_1

    .line 278
    iput-short v2, v5, LRunLoop/CObjInfo;->oilListSelected:S

    .line 279
    iput v1, v5, LRunLoop/CObjInfo;->oilNumOfSelected:I

    goto :goto_0

    .line 283
    :cond_1
    iget v6, v5, LRunLoop/CObjInfo;->oilNObjects:I

    iput v6, v5, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 284
    iget-short v6, v5, LRunLoop/CObjInfo;->oilObject:S

    if-ltz v6, :cond_4

    if-ne v4, v2, :cond_2

    const/4 v8, 0x1

    if-ne p2, v8, :cond_2

    .line 290
    iput-object v7, p0, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 291
    iput-object v5, p0, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 292
    iput v3, p0, LEvents/CEventProgram;->rh2EventPosOiList:I

    move v4, v6

    .line 296
    :cond_2
    iget-object v8, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v8, v8, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v6, v8, v6

    if-nez v6, :cond_3

    return-object v7

    .line 299
    :cond_3
    iget-short v8, v6, LObjects/CObject;->hoNumNext:S

    iput-short v8, v6, LObjects/CObject;->hoNextSelected:S

    .line 300
    iget-short v6, v6, LObjects/CObject;->hoNumNext:S

    if-gez v6, :cond_2

    .line 303
    iget-short v6, v5, LRunLoop/CObjInfo;->oilObject:S

    .line 305
    :cond_4
    iput-short v6, v5, LRunLoop/CObjInfo;->oilListSelected:S

    :cond_5
    :goto_0
    add-int/lit8 v3, v3, 0x1

    .line 309
    iget-object v5, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v5, v5, LRunLoop/CRun;->rhMaxOI:I

    if-lt v3, v5, :cond_0

    if-nez p2, :cond_6

    return-object v7

    :cond_6
    if-gez v4, :cond_7

    return-object v7

    .line 320
    :cond_7
    iget-object p1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object p1, p1, v4

    if-nez p1, :cond_8

    return-object v7

    .line 323
    :cond_8
    iput-object p1, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    return-object p1
.end method

.method public evt_SelectObjects(SLjava/util/ArrayList;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "commonOil",
            "hOList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(S",
            "Ljava/util/ArrayList<",
            "LObjects/CObject;",
            ">;)V"
        }
    .end annotation

    if-gez p1, :cond_0

    .line 730
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->evt_DeselectObject(S)V

    :cond_0
    const/4 p1, 0x0

    const/4 v0, 0x0

    const/4 v1, -0x1

    const/4 v2, -0x1

    .line 737
    :goto_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 738
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LObjects/CObject;

    .line 739
    iget-object v4, v3, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    .line 740
    iget-short v5, v4, LRunLoop/CObjInfo;->oilIndex:S

    const/4 v6, 0x1

    if-eq v5, v2, :cond_1

    .line 743
    iget p1, p0, LEvents/CEventProgram;->rh2EventCount:I

    iput p1, v4, LRunLoop/CObjInfo;->oilEventCount:I

    .line 744
    iget-short p1, v3, LObjects/CObject;->hoNumber:S

    iput-short p1, v4, LRunLoop/CObjInfo;->oilListSelected:S

    .line 745
    iput v6, v4, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 746
    iput-short v1, v3, LObjects/CObject;->hoNextSelected:S

    move v2, v5

    goto :goto_1

    .line 750
    :cond_1
    iget v5, v4, LRunLoop/CObjInfo;->oilNumOfSelected:I

    add-int/2addr v5, v6

    iput v5, v4, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 751
    iget-short v4, v3, LObjects/CObject;->hoNumber:S

    iput-short v4, p1, LObjects/CObject;->hoNextSelected:S

    .line 752
    iput-short v1, v3, LObjects/CObject;->hoNextSelected:S

    :goto_1
    add-int/lit8 v0, v0, 0x1

    move-object p1, v3

    goto :goto_0

    :cond_2
    return-void
.end method

.method public executeChildEvents(LParams/PARAM_CHILDEVENT;)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "eventParam"
        }
    .end annotation

    .line 1478
    iget-object v0, p0, LEvents/CEventProgram;->childEventSelectionStack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 1479
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-lez v0, :cond_1

    .line 1483
    iget-object v2, p0, LEvents/CEventProgram;->childEventSelectionStack:Ljava/util/ArrayList;

    add-int/lit8 v3, v0, -0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 1484
    :goto_0
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 1486
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LEvents/SaveSelection;

    .line 1487
    new-instance v6, LEvents/SaveSelection;

    iget-object v7, v5, LEvents/SaveSelection;->poil:LRunLoop/CObjInfo;

    invoke-direct {v6, v7}, LEvents/SaveSelection;-><init>(LRunLoop/CObjInfo;)V

    const/4 v7, 0x0

    .line 1488
    :goto_1
    iget-object v8, v5, LEvents/SaveSelection;->selectedInstances:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_0

    .line 1489
    iget-object v8, v6, LEvents/SaveSelection;->selectedInstances:Ljava/util/ArrayList;

    iget-object v9, v5, LEvents/SaveSelection;->selectedInstances:Ljava/util/ArrayList;

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 1491
    :cond_0
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1494
    :cond_1
    iget-object v2, p1, LParams/PARAM_CHILDEVENT;->ois:[S

    invoke-virtual {p0, v2, v1}, LEvents/CEventProgram;->evt_SaveSelectedObjects([SLjava/util/ArrayList;)V

    .line 1495
    iget-object v2, p0, LEvents/CEventProgram;->childEventSelectionStack:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1498
    iget p1, p1, LParams/PARAM_CHILDEVENT;->evgOffsetList:I

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, LEvents/CEventProgram;->computeEventList(ILObjects/CObject;)V

    .line 1501
    iget-object p1, p0, LEvents/CEventProgram;->childEventSelectionStack:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    return-void
.end method

.method public getCollisionFlags()I
    .locals 12

    .line 4644
    iget-object v0, p0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_7

    .line 4647
    iget-object v4, p0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    aget-object v4, v4, v2

    if-nez v4, :cond_0

    goto :goto_5

    .line 4651
    :cond_0
    iget-short v5, v4, LEvents/CEventGroup;->evgNAct:S

    iget-short v6, v4, LEvents/CEventGroup;->evgNCond:S

    add-int/2addr v5, v6

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_6

    .line 4654
    iget-object v7, v4, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v7, v7, v6

    if-nez v7, :cond_1

    goto :goto_4

    .line 4659
    :cond_1
    iget-byte v8, v7, LEvents/CEvent;->evtNParams:B

    if-lez v8, :cond_5

    const/4 v8, 0x0

    .line 4661
    :goto_2
    iget-byte v9, v7, LEvents/CEvent;->evtNParams:B

    if-ge v8, v9, :cond_5

    .line 4663
    iget-object v9, v7, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v9, v9, v8

    if-eqz v9, :cond_4

    .line 4664
    iget-short v10, v9, LParams/CParam;->code:S

    const/16 v11, 0x2b

    if-ne v10, v11, :cond_4

    .line 4666
    check-cast v9, LParams/PARAM_SHORT;

    .line 4667
    iget-short v9, v9, LParams/PARAM_SHORT;->value:S

    const/4 v10, 0x1

    if-eq v9, v10, :cond_3

    const/4 v10, 0x2

    if-eq v9, v10, :cond_2

    goto :goto_3

    :cond_2
    or-int/lit8 v3, v3, 0x2

    goto :goto_3

    :cond_3
    or-int/lit8 v3, v3, 0x1

    :cond_4
    :goto_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_5
    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_6
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_7
    return v3
.end method

.method public getEventCode(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "code"
        }
    .end annotation

    const/high16 v0, -0x10000

    and-int/2addr p1, v0

    return p1
.end method

.method public get_ActionObjects(LActions/CAct;)LObjects/CObject;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pAction"
        }
    .end annotation

    .line 989
    iget-byte v0, p1, LActions/CAct;->evtFlags:B

    and-int/lit8 v0, v0, -0x11

    int-to-byte v0, v0

    iput-byte v0, p1, LActions/CAct;->evtFlags:B

    const/4 v0, 0x1

    .line 990
    iput-boolean v0, p0, LEvents/CEventProgram;->rh2EnablePick:Z

    .line 991
    iget-short v1, p1, LActions/CAct;->evtOiList:S

    .line 992
    invoke-virtual {p0, v1}, LEvents/CEventProgram;->get_CurrentObjects(S)LObjects/CObject;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 995
    iget-boolean v2, p0, LEvents/CEventProgram;->repeatFlag:Z

    if-nez v2, :cond_0

    return-object v1

    .line 1003
    :cond_0
    iget-byte v2, p1, LActions/CAct;->evtFlags:B

    or-int/2addr v2, v0

    int-to-byte v2, v2

    iput-byte v2, p1, LActions/CAct;->evtFlags:B

    .line 1004
    iput-boolean v0, p0, LEvents/CEventProgram;->rh2ActionLoop:Z

    return-object v1

    .line 1008
    :cond_1
    iget-byte v0, p1, LActions/CAct;->evtFlags:B

    or-int/lit8 v0, v0, 0x10

    int-to-byte v0, v0

    iput-byte v0, p1, LActions/CAct;->evtFlags:B

    return-object v1
.end method

.method public get_CurrentObject(S)LObjects/CObject;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "qoil"
        }
    .end annotation

    .line 1030
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object p1, v0, p1

    .line 1032
    iget v0, p1, LRunLoop/CObjInfo;->oilActionCount:I

    iget v1, p0, LEvents/CEventProgram;->rh2ActionCount:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eq v0, v1, :cond_6

    .line 1034
    iput v1, p1, LRunLoop/CObjInfo;->oilActionCount:I

    .line 1035
    iget v0, p0, LEvents/CEventProgram;->rh2ActionLoopCount:I

    iput v0, p1, LRunLoop/CObjInfo;->oilActionLoopCount:I

    .line 1039
    iget v0, p1, LRunLoop/CObjInfo;->oilEventCount:I

    iget v1, p0, LEvents/CEventProgram;->rh2EventCount:I

    if-ne v0, v1, :cond_1

    .line 1041
    iget-short v0, p1, LRunLoop/CObjInfo;->oilListSelected:S

    if-ltz v0, :cond_1

    .line 1043
    iget-short v0, p1, LRunLoop/CObjInfo;->oilListSelected:S

    iput v0, p1, LRunLoop/CObjInfo;->oilCurrentOi:I

    .line 1044
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v1, p1, LRunLoop/CObjInfo;->oilListSelected:S

    aget-object v0, v0, v1

    .line 1045
    iget-short v1, v0, LObjects/CObject;->hoNextSelected:S

    iput v1, p1, LRunLoop/CObjInfo;->oilNext:I

    .line 1046
    iget-short v1, v0, LObjects/CObject;->hoNextSelected:S

    if-gez v1, :cond_0

    .line 1048
    iput-boolean v6, p1, LRunLoop/CObjInfo;->oilNextFlag:Z

    .line 1049
    iput v5, p1, LRunLoop/CObjInfo;->oilCurrentRoutine:I

    .line 1050
    iput-boolean v6, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0

    .line 1053
    :cond_0
    iput-boolean v5, p1, LRunLoop/CObjInfo;->oilNextFlag:Z

    .line 1054
    iput v3, p1, LRunLoop/CObjInfo;->oilCurrentRoutine:I

    .line 1055
    iput-boolean v5, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0

    .line 1062
    :cond_1
    iget-boolean v0, p0, LEvents/CEventProgram;->rh2EnablePick:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    .line 1064
    iget v0, p1, LRunLoop/CObjInfo;->oilEventCount:I

    iget v3, p0, LEvents/CEventProgram;->rh2EventCount:I

    if-ne v0, v3, :cond_2

    .line 1066
    iput v6, p1, LRunLoop/CObjInfo;->oilCurrentRoutine:I

    .line 1067
    iput v1, p1, LRunLoop/CObjInfo;->oilCurrentOi:I

    return-object v4

    .line 1071
    :cond_2
    iget-short v0, p1, LRunLoop/CObjInfo;->oilObject:S

    if-ltz v0, :cond_5

    .line 1073
    iget-short v0, p1, LRunLoop/CObjInfo;->oilObject:S

    iput v0, p1, LRunLoop/CObjInfo;->oilCurrentOi:I

    .line 1074
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v3, p1, LRunLoop/CObjInfo;->oilObject:S

    aget-object v0, v0, v3

    if-nez v0, :cond_3

    .line 1077
    iput v6, p1, LRunLoop/CObjInfo;->oilCurrentRoutine:I

    .line 1078
    iput v1, p1, LRunLoop/CObjInfo;->oilCurrentOi:I

    return-object v4

    .line 1081
    :cond_3
    iget-short v1, v0, LObjects/CObject;->hoNumNext:S

    if-ltz v1, :cond_4

    .line 1084
    iget-short v1, v0, LObjects/CObject;->hoNumNext:S

    iput v1, p1, LRunLoop/CObjInfo;->oilNext:I

    .line 1085
    iput-boolean v5, p1, LRunLoop/CObjInfo;->oilNextFlag:Z

    .line 1086
    iput v2, p1, LRunLoop/CObjInfo;->oilCurrentRoutine:I

    .line 1087
    iput-boolean v5, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0

    .line 1091
    :cond_4
    iput-boolean v6, p1, LRunLoop/CObjInfo;->oilNextFlag:Z

    .line 1092
    iput v5, p1, LRunLoop/CObjInfo;->oilCurrentRoutine:I

    .line 1093
    iput-boolean v6, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0

    .line 1098
    :cond_5
    iput v6, p1, LRunLoop/CObjInfo;->oilCurrentRoutine:I

    .line 1099
    iput v1, p1, LRunLoop/CObjInfo;->oilCurrentOi:I

    return-object v4

    .line 1104
    :cond_6
    iget v0, p1, LRunLoop/CObjInfo;->oilActionLoopCount:I

    iget v1, p0, LEvents/CEventProgram;->rh2ActionLoopCount:I

    if-eq v0, v1, :cond_f

    .line 1107
    iput v1, p1, LRunLoop/CObjInfo;->oilActionLoopCount:I

    .line 1108
    iget v0, p1, LRunLoop/CObjInfo;->oilCurrentRoutine:I

    if-eqz v0, :cond_e

    if-eq v0, v5, :cond_d

    if-eq v0, v3, :cond_a

    if-eq v0, v2, :cond_7

    goto :goto_0

    .line 1138
    :cond_7
    iget v0, p1, LRunLoop/CObjInfo;->oilNext:I

    iput v0, p1, LRunLoop/CObjInfo;->oilCurrentOi:I

    .line 1139
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget v1, p1, LRunLoop/CObjInfo;->oilNext:I

    aget-object v0, v0, v1

    if-nez v0, :cond_8

    return-object v4

    .line 1144
    :cond_8
    iget-short v1, v0, LObjects/CObject;->hoNumNext:S

    if-gez v1, :cond_9

    .line 1147
    iput-boolean v6, p1, LRunLoop/CObjInfo;->oilNextFlag:Z

    .line 1148
    iget-short v1, p1, LRunLoop/CObjInfo;->oilObject:S

    .line 1150
    :cond_9
    iput v1, p1, LRunLoop/CObjInfo;->oilNext:I

    .line 1151
    iget-boolean p1, p1, LRunLoop/CObjInfo;->oilNextFlag:Z

    iput-boolean p1, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0

    .line 1121
    :cond_a
    iget v0, p1, LRunLoop/CObjInfo;->oilNext:I

    iput v0, p1, LRunLoop/CObjInfo;->oilCurrentOi:I

    .line 1122
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget v1, p1, LRunLoop/CObjInfo;->oilNext:I

    aget-object v0, v0, v1

    if-nez v0, :cond_b

    return-object v4

    .line 1127
    :cond_b
    iget-short v1, v0, LObjects/CObject;->hoNextSelected:S

    if-gez v1, :cond_c

    .line 1130
    iput-boolean v6, p1, LRunLoop/CObjInfo;->oilNextFlag:Z

    .line 1131
    iget-short v1, p1, LRunLoop/CObjInfo;->oilListSelected:S

    .line 1133
    :cond_c
    iput v1, p1, LRunLoop/CObjInfo;->oilNext:I

    .line 1134
    iget-boolean p1, p1, LRunLoop/CObjInfo;->oilNextFlag:Z

    iput-boolean p1, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0

    .line 1116
    :cond_d
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget v1, p1, LRunLoop/CObjInfo;->oilCurrentOi:I

    aget-object v0, v0, v1

    .line 1117
    iget-boolean p1, p1, LRunLoop/CObjInfo;->oilNextFlag:Z

    iput-boolean p1, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0

    .line 1112
    :cond_e
    iget-boolean p1, p1, LRunLoop/CObjInfo;->oilNextFlag:Z

    iput-boolean p1, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v4

    .line 1155
    :cond_f
    :goto_0
    iget v0, p1, LRunLoop/CObjInfo;->oilCurrentOi:I

    if-gez v0, :cond_10

    return-object v4

    .line 1159
    :cond_10
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget v1, p1, LRunLoop/CObjInfo;->oilCurrentOi:I

    aget-object v0, v0, v1

    .line 1160
    iget-boolean p1, p1, LRunLoop/CObjInfo;->oilNextFlag:Z

    iput-boolean p1, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0
.end method

.method public get_CurrentObjectQualifier(S)LObjects/CObject;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "qoil"
        }
    .end annotation

    .line 1171
    iget-object v0, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    and-int/lit16 p1, p1, 0x7fff

    aget-object p1, v0, p1

    .line 1172
    iget v0, p1, LEvents/CQualToOiList;->qoiActionCount:I

    iget v1, p0, LEvents/CEventProgram;->rh2ActionCount:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eq v0, v1, :cond_6

    .line 1176
    iput v1, p1, LEvents/CQualToOiList;->qoiActionCount:I

    .line 1177
    iget v0, p0, LEvents/CEventProgram;->rh2ActionLoopCount:I

    iput v0, p1, LEvents/CQualToOiList;->qoiActionLoopCount:I

    .line 1181
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->qoi_GetFirstListSelected(LEvents/CQualToOiList;)S

    move-result v0

    const/4 v1, -0x1

    if-ltz v0, :cond_2

    .line 1184
    iput-short v0, p1, LEvents/CQualToOiList;->qoiCurrentOi:S

    .line 1185
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v0, v2, v0

    if-nez v0, :cond_0

    .line 1188
    iput v6, p1, LEvents/CQualToOiList;->qoiCurrentRoutine:I

    .line 1189
    iput-short v1, p1, LEvents/CQualToOiList;->qoiCurrentOi:S

    return-object v4

    .line 1192
    :cond_0
    iget-short v1, v0, LObjects/CObject;->hoNextSelected:S

    if-gez v1, :cond_1

    .line 1195
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->qoi_GetNextListSelected(LEvents/CQualToOiList;)S

    move-result v1

    if-gez v1, :cond_1

    .line 1198
    iput v5, p1, LEvents/CQualToOiList;->qoiCurrentRoutine:I

    .line 1199
    iput-boolean v6, p1, LEvents/CQualToOiList;->qoiNextFlag:Z

    .line 1200
    iput-boolean v6, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0

    .line 1204
    :cond_1
    iput-short v1, p1, LEvents/CQualToOiList;->qoiNext:S

    .line 1205
    iput v3, p1, LEvents/CQualToOiList;->qoiCurrentRoutine:I

    .line 1206
    iput-boolean v5, p1, LEvents/CQualToOiList;->qoiNextFlag:Z

    .line 1207
    iput-boolean v5, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0

    .line 1213
    :cond_2
    iget-boolean v0, p0, LEvents/CEventProgram;->rh2EnablePick:Z

    if-eqz v0, :cond_3

    .line 1215
    iget-boolean v0, p1, LEvents/CQualToOiList;->qoiSelectedFlag:Z

    if-eqz v0, :cond_3

    .line 1217
    iput v6, p1, LEvents/CQualToOiList;->qoiCurrentRoutine:I

    .line 1218
    iput-short v1, p1, LEvents/CQualToOiList;->qoiCurrentOi:S

    return-object v4

    .line 1222
    :cond_3
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->qoi_GetFirstList(LEvents/CQualToOiList;)S

    move-result v0

    if-ltz v0, :cond_5

    .line 1225
    iput-short v0, p1, LEvents/CQualToOiList;->qoiCurrentOi:S

    .line 1226
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v0, v3, v0

    if-eqz v0, :cond_5

    .line 1229
    iget-short v1, v0, LObjects/CObject;->hoNumNext:S

    if-gez v1, :cond_4

    .line 1232
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->qoi_GetNextList(LEvents/CQualToOiList;)S

    move-result v1

    if-gez v1, :cond_4

    .line 1235
    iput v5, p1, LEvents/CQualToOiList;->qoiCurrentRoutine:I

    .line 1236
    iput-boolean v6, p1, LEvents/CQualToOiList;->qoiNextFlag:Z

    .line 1237
    iput-boolean v6, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0

    .line 1241
    :cond_4
    iput-short v1, p1, LEvents/CQualToOiList;->qoiNext:S

    .line 1242
    iput v2, p1, LEvents/CQualToOiList;->qoiCurrentRoutine:I

    .line 1243
    iput-boolean v5, p1, LEvents/CQualToOiList;->qoiNextFlag:Z

    .line 1244
    iput-boolean v5, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0

    .line 1248
    :cond_5
    iput v6, p1, LEvents/CQualToOiList;->qoiCurrentRoutine:I

    .line 1249
    iput-short v1, p1, LEvents/CQualToOiList;->qoiCurrentOi:S

    return-object v4

    .line 1253
    :cond_6
    iget v0, p1, LEvents/CQualToOiList;->qoiActionLoopCount:I

    iget v1, p0, LEvents/CEventProgram;->rh2ActionLoopCount:I

    if-eq v0, v1, :cond_f

    .line 1255
    iput v1, p1, LEvents/CQualToOiList;->qoiActionLoopCount:I

    .line 1256
    iget v0, p1, LEvents/CQualToOiList;->qoiCurrentRoutine:I

    if-eqz v0, :cond_e

    if-eq v0, v5, :cond_d

    if-eq v0, v3, :cond_a

    if-eq v0, v2, :cond_7

    goto :goto_0

    .line 1289
    :cond_7
    iget-short v0, p1, LEvents/CQualToOiList;->qoiNext:S

    iput-short v0, p1, LEvents/CQualToOiList;->qoiCurrentOi:S

    .line 1290
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v1, p1, LEvents/CQualToOiList;->qoiNext:S

    aget-object v0, v0, v1

    if-eqz v0, :cond_9

    .line 1293
    iget-short v1, v0, LObjects/CObject;->hoNumNext:S

    if-gez v1, :cond_8

    .line 1296
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->qoi_GetNextList(LEvents/CQualToOiList;)S

    move-result v1

    if-gez v1, :cond_8

    .line 1299
    iput-boolean v6, p1, LEvents/CQualToOiList;->qoiNextFlag:Z

    .line 1300
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->qoi_GetFirstList(LEvents/CQualToOiList;)S

    move-result v1

    .line 1303
    :cond_8
    iput-short v1, p1, LEvents/CQualToOiList;->qoiNext:S

    .line 1305
    :cond_9
    iget-boolean p1, p1, LEvents/CQualToOiList;->qoiNextFlag:Z

    iput-boolean p1, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0

    .line 1269
    :cond_a
    iget-short v0, p1, LEvents/CQualToOiList;->qoiNext:S

    iput-short v0, p1, LEvents/CQualToOiList;->qoiCurrentOi:S

    .line 1270
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v1, p1, LEvents/CQualToOiList;->qoiNext:S

    aget-object v0, v0, v1

    if-eqz v0, :cond_c

    .line 1273
    iget-short v1, v0, LObjects/CObject;->hoNextSelected:S

    if-gez v1, :cond_b

    .line 1276
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->qoi_GetNextListSelected(LEvents/CQualToOiList;)S

    move-result v1

    if-gez v1, :cond_b

    .line 1279
    iput-boolean v6, p1, LEvents/CQualToOiList;->qoiNextFlag:Z

    .line 1280
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->qoi_GetFirstListSelected(LEvents/CQualToOiList;)S

    move-result v1

    .line 1283
    :cond_b
    iput-short v1, p1, LEvents/CQualToOiList;->qoiNext:S

    .line 1285
    :cond_c
    iget-boolean p1, p1, LEvents/CQualToOiList;->qoiNextFlag:Z

    iput-boolean p1, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0

    .line 1264
    :cond_d
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v1, p1, LEvents/CQualToOiList;->qoiCurrentOi:S

    aget-object v0, v0, v1

    .line 1265
    iget-boolean p1, p1, LEvents/CQualToOiList;->qoiNextFlag:Z

    iput-boolean p1, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0

    .line 1260
    :cond_e
    iget-boolean p1, p1, LEvents/CQualToOiList;->qoiNextFlag:Z

    iput-boolean p1, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v4

    .line 1310
    :cond_f
    :goto_0
    iget-short v0, p1, LEvents/CQualToOiList;->qoiCurrentOi:S

    if-gez v0, :cond_10

    return-object v4

    .line 1314
    :cond_10
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v1, p1, LEvents/CQualToOiList;->qoiCurrentOi:S

    aget-object v0, v0, v1

    .line 1315
    iget-boolean p1, p1, LEvents/CQualToOiList;->qoiNextFlag:Z

    iput-boolean p1, p0, LEvents/CEventProgram;->repeatFlag:Z

    return-object v0
.end method

.method public get_CurrentObjects(S)LObjects/CObject;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "qoil"
        }
    .end annotation

    if-ltz p1, :cond_0

    .line 1019
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->get_CurrentObject(S)LObjects/CObject;

    move-result-object p1

    return-object p1

    .line 1021
    :cond_0
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->get_CurrentObjectQualifier(S)LObjects/CObject;

    move-result-object p1

    return-object p1
.end method

.method public get_ExpressionObjects(S)LObjects/CObject;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "expoi"
        }
    .end annotation

    .line 879
    iget-boolean v0, p0, LEvents/CEventProgram;->rh2ActionOn:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 882
    iput-boolean v1, p0, LEvents/CEventProgram;->rh2EnablePick:Z

    .line 883
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->get_CurrentObjects(S)LObjects/CObject;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x0

    if-ltz p1, :cond_5

    .line 891
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object p1, v1, p1

    .line 892
    iget v1, p1, LRunLoop/CObjInfo;->oilEventCount:I

    iget v2, p0, LEvents/CEventProgram;->rh2EventCount:I

    if-ne v1, v2, :cond_3

    .line 894
    iget-short v1, p1, LRunLoop/CObjInfo;->oilListSelected:S

    if-ltz v1, :cond_1

    .line 896
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short p1, p1, LRunLoop/CObjInfo;->oilListSelected:S

    aget-object p1, v0, p1

    return-object p1

    .line 898
    :cond_1
    iget-short v1, p1, LRunLoop/CObjInfo;->oilObject:S

    if-ltz v1, :cond_2

    .line 900
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short p1, p1, LRunLoop/CObjInfo;->oilObject:S

    aget-object p1, v0, p1

    return-object p1

    :cond_2
    return-object v0

    .line 909
    :cond_3
    iget-short v1, p1, LRunLoop/CObjInfo;->oilObject:S

    if-ltz v1, :cond_4

    .line 911
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short p1, p1, LRunLoop/CObjInfo;->oilObject:S

    aget-object p1, v0, p1

    return-object p1

    :cond_4
    return-object v0

    .line 922
    :cond_5
    iget-object v2, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    and-int/lit16 p1, p1, 0x7fff

    aget-object p1, v2, p1

    .line 924
    iget-object v2, p1, LEvents/CQualToOiList;->qoiList:[S

    array-length v2, v2

    if-gtz v2, :cond_6

    return-object v0

    :cond_6
    const/4 v3, 0x0

    .line 932
    :cond_7
    iget-object v4, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    iget-object v5, p1, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v6, v3, 0x1

    aget-short v5, v5, v6

    aget-object v4, v4, v5

    .line 933
    iget v5, v4, LRunLoop/CObjInfo;->oilEventCount:I

    iget v6, p0, LEvents/CEventProgram;->rh2EventCount:I

    if-ne v5, v6, :cond_8

    .line 935
    iget-short v5, v4, LRunLoop/CObjInfo;->oilListSelected:S

    if-ltz v5, :cond_8

    .line 937
    iget-object p1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v0, v4, LRunLoop/CObjInfo;->oilListSelected:S

    aget-object p1, p1, v0

    return-object p1

    :cond_8
    add-int/lit8 v3, v3, 0x2

    if-lt v3, v2, :cond_7

    .line 947
    :cond_9
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    iget-object v4, p1, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v5, v1, 0x1

    aget-short v4, v4, v5

    aget-object v3, v3, v4

    .line 948
    iget-short v4, v3, LRunLoop/CObjInfo;->oilObject:S

    if-ltz v4, :cond_a

    .line 950
    iget-object p1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v0, v3, LRunLoop/CObjInfo;->oilObject:S

    aget-object p1, p1, v0

    return-object p1

    :cond_a
    add-int/lit8 v1, v1, 0x2

    if-lt v1, v2, :cond_9

    return-object v0
.end method

.method get_OiListOffset(SS)S
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "oi",
            "type"
        }
    .end annotation

    and-int/lit16 v0, p1, -0x8000

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 4425
    :goto_0
    iget-object v0, p0, LEvents/CEventProgram;->qualifiers:[LEvents/CLoadQualifiers;

    aget-object v0, v0, v1

    iget-short v0, v0, LEvents/CLoadQualifiers;->qOi:S

    if-ne p1, v0, :cond_1

    iget-object v0, p0, LEvents/CEventProgram;->qualifiers:[LEvents/CLoadQualifiers;

    aget-object v0, v0, v1

    iget-short v0, v0, LEvents/CLoadQualifiers;->qType:S

    if-eq p2, v0, :cond_0

    goto :goto_1

    :cond_0
    const p1, 0x8000

    or-int/2addr p1, v1

    int-to-short p1, p1

    return p1

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 4432
    :cond_2
    :goto_2
    iget-object p2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget p2, p2, LRunLoop/CRun;->rhMaxOI:I

    if-ge v1, p2, :cond_3

    iget-object p2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object p2, p2, v1

    iget-short p2, p2, LRunLoop/CObjInfo;->oilOi:S

    if-eq p2, p1, :cond_3

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    int-to-short p1, v1

    return p1
.end method

.method public get_ParamActionObjects(SLActions/CAct;)LObjects/CObject;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "qoil",
            "pAction"
        }
    .end annotation

    const/4 v0, 0x1

    .line 963
    iput-boolean v0, p0, LEvents/CEventProgram;->rh2EnablePick:Z

    .line 964
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->get_CurrentObjects(S)LObjects/CObject;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 967
    iget-boolean v1, p0, LEvents/CEventProgram;->repeatFlag:Z

    if-nez v1, :cond_0

    return-object p1

    .line 975
    :cond_0
    iget-byte v1, p2, LActions/CAct;->evtFlags:B

    or-int/2addr v1, v0

    int-to-byte v1, v1

    iput-byte v1, p2, LActions/CAct;->evtFlags:B

    .line 976
    iput-boolean v0, p0, LEvents/CEventProgram;->rh2ActionLoop:Z

    return-object p1

    .line 980
    :cond_1
    iget-byte v0, p2, LActions/CAct;->evtFlags:B

    or-int/lit8 v0, v0, 0x10

    int-to-byte v0, v0

    iput-byte v0, p2, LActions/CAct;->evtFlags:B

    return-object p1
.end method

.method public handle_Event(LObjects/CObject;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pHo",
            "code"
        }
    .end annotation

    .line 1523
    iput p2, p0, LEvents/CEventProgram;->rhCurCode:I

    ushr-int/lit8 p2, p2, 0x10

    int-to-short p2, p2

    neg-int p2, p2

    .line 1528
    iget-object v0, p0, LEvents/CEventProgram;->listPointers:[I

    iget v1, p1, LObjects/CObject;->hoEvents:I

    add-int/2addr v1, p2

    aget p2, v0, v1

    if-eqz p2, :cond_0

    .line 1531
    invoke-virtual {p0, p2, p1}, LEvents/CEventProgram;->computeEventList(ILObjects/CObject;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public handle_GlobalEvents(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "code"
        }
    .end annotation

    const v0, 0xffff

    and-int/2addr v0, p1

    int-to-short v0, v0

    neg-int v0, v0

    ushr-int/lit8 p1, p1, 0x10

    int-to-short p1, p1

    neg-int p1, p1

    .line 1511
    iget-object v1, p0, LEvents/CEventProgram;->listPointers:[I

    iget-object v2, p0, LEvents/CEventProgram;->rhEvents:[I

    aget v0, v2, v0

    add-int/2addr v0, p1

    aget p1, v1, v0

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 1514
    invoke-virtual {p0, p1, v0}, LEvents/CEventProgram;->computeEventList(ILObjects/CObject;)V

    :cond_0
    return-void
.end method

.method public handle_PushedEvents()V
    .locals 4

    .line 3092
    iget-object v0, p0, LEvents/CEventProgram;->rh2PushedEvents:Ljava/util/ArrayList;

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    .line 3095
    :goto_0
    iget-object v1, p0, LEvents/CEventProgram;->rh2PushedEvents:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 3097
    iget-object v1, p0, LEvents/CEventProgram;->rh2PushedEvents:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LEvents/CPushedEvent;

    if-eqz v1, :cond_2

    .line 3100
    iget v2, v1, LEvents/CPushedEvent;->code:I

    if-eqz v2, :cond_2

    .line 3104
    iget v2, v1, LEvents/CPushedEvent;->param:I

    iput v2, p0, LEvents/CEventProgram;->rhCurParam0:I

    .line 3105
    iget-short v2, v1, LEvents/CPushedEvent;->oi:S

    iput-short v2, p0, LEvents/CEventProgram;->rhCurOi:S

    .line 3106
    iget v2, v1, LEvents/CPushedEvent;->routine:I

    if-eqz v2, :cond_1

    const/4 v3, 0x1

    if-eq v2, v3, :cond_0

    goto :goto_1

    .line 3112
    :cond_0
    iget-object v2, v1, LEvents/CPushedEvent;->pHo:LObjects/CObject;

    iget v1, v1, LEvents/CPushedEvent;->code:I

    invoke-virtual {p0, v2, v1}, LEvents/CEventProgram;->handle_Event(LObjects/CObject;I)Z

    goto :goto_1

    .line 3109
    :cond_1
    iget v1, v1, LEvents/CPushedEvent;->code:I

    invoke-virtual {p0, v1}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 3118
    :cond_3
    iget-object v0, p0, LEvents/CEventProgram;->rh2PushedEvents:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_4
    return-void
.end method

.method public handle_TimerEvents()V
    .locals 10

    .line 1543
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rh4TimerEvents:LRunLoop/TimerEvents;

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x0

    if-eqz v0, :cond_6

    .line 1546
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-wide v3, v3, LRunLoop/CRun;->rhTimer:J

    iget-wide v5, v0, LRunLoop/TimerEvents;->timer:J

    const/4 v7, 0x1

    cmp-long v8, v3, v5

    if-ltz v8, :cond_5

    .line 1548
    iget v3, v0, LRunLoop/TimerEvents;->type:I

    const/4 v4, 0x4

    if-nez v3, :cond_1

    .line 1550
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v3, v0, LRunLoop/TimerEvents;->name:Ljava/lang/String;

    iput-object v3, v1, LEvents/CEventProgram;->rhCurParamString:Ljava/lang/String;

    .line 1551
    iget-object v1, p0, LEvents/CEventProgram;->listPointers:[I

    iget-object v3, p0, LEvents/CEventProgram;->rhEvents:[I

    aget v3, v3, v4

    add-int/lit8 v3, v3, 0x6

    aget v1, v1, v3

    if-eqz v1, :cond_0

    .line 1554
    invoke-virtual {p0, v1, v2}, LEvents/CEventProgram;->computeEventList(ILObjects/CObject;)V

    .line 1556
    :cond_0
    iput-boolean v7, v0, LRunLoop/TimerEvents;->bDelete:Z

    :goto_1
    const/4 v1, 0x1

    goto :goto_3

    .line 1561
    :cond_1
    iget-wide v5, v0, LRunLoop/TimerEvents;->timerPosition:J

    const-wide/16 v8, 0x0

    cmp-long v3, v5, v8

    if-nez v3, :cond_2

    .line 1563
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-wide v5, v3, LRunLoop/CRun;->rhTimer:J

    iput-wide v5, v0, LRunLoop/TimerEvents;->timerPosition:J

    .line 1565
    :cond_2
    :goto_2
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-wide v5, v3, LRunLoop/CRun;->rhTimer:J

    iget-wide v8, v0, LRunLoop/TimerEvents;->timerPosition:J

    cmp-long v3, v5, v8

    if-ltz v3, :cond_5

    .line 1567
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v5, v0, LRunLoop/TimerEvents;->name:Ljava/lang/String;

    iput-object v5, v3, LEvents/CEventProgram;->rhCurParamString:Ljava/lang/String;

    .line 1568
    iget-object v3, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v5, v0, LRunLoop/TimerEvents;->index:I

    iput v5, v3, LEvents/CEventProgram;->rhCurParam0:I

    .line 1569
    iget-object v3, p0, LEvents/CEventProgram;->listPointers:[I

    iget-object v5, p0, LEvents/CEventProgram;->rhEvents:[I

    aget v5, v5, v4

    add-int/lit8 v5, v5, 0x6

    aget v3, v3, v5

    if-eqz v3, :cond_3

    .line 1572
    invoke-virtual {p0, v3, v2}, LEvents/CEventProgram;->computeEventList(ILObjects/CObject;)V

    .line 1574
    :cond_3
    iget v3, v0, LRunLoop/TimerEvents;->index:I

    add-int/2addr v3, v7

    iput v3, v0, LRunLoop/TimerEvents;->index:I

    .line 1575
    iget v3, v0, LRunLoop/TimerEvents;->loops:I

    sub-int/2addr v3, v7

    iput v3, v0, LRunLoop/TimerEvents;->loops:I

    .line 1576
    iget v3, v0, LRunLoop/TimerEvents;->loops:I

    if-nez v3, :cond_4

    .line 1578
    iput-boolean v7, v0, LRunLoop/TimerEvents;->bDelete:Z

    goto :goto_1

    .line 1582
    :cond_4
    iget-wide v5, v0, LRunLoop/TimerEvents;->timerPosition:J

    iget-wide v8, v0, LRunLoop/TimerEvents;->timerNext:J

    add-long/2addr v5, v8

    iput-wide v5, v0, LRunLoop/TimerEvents;->timerPosition:J

    goto :goto_2

    .line 1586
    :cond_5
    :goto_3
    iget-object v0, v0, LRunLoop/TimerEvents;->next:LRunLoop/TimerEvents;

    goto/16 :goto_0

    :cond_6
    if-eqz v1, :cond_9

    .line 1590
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rh4TimerEvents:LRunLoop/TimerEvents;

    :goto_4
    if-eqz v0, :cond_9

    .line 1595
    iget-object v1, v0, LRunLoop/TimerEvents;->next:LRunLoop/TimerEvents;

    .line 1596
    iget-boolean v3, v0, LRunLoop/TimerEvents;->bDelete:Z

    if-eqz v3, :cond_8

    if-nez v2, :cond_7

    .line 1599
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iput-object v1, v0, LRunLoop/CRun;->rh4TimerEvents:LRunLoop/TimerEvents;

    goto :goto_5

    .line 1601
    :cond_7
    iput-object v1, v2, LRunLoop/TimerEvents;->next:LRunLoop/TimerEvents;

    goto :goto_5

    :cond_8
    move-object v2, v0

    :goto_5
    move-object v0, v1

    goto :goto_4

    :cond_9
    return-void
.end method

.method inactiveGroup(I)I
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "evg"
        }
    .end annotation

    .line 3242
    iget-object v0, p0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    aget-object v0, v0, p1

    .line 3243
    iget-short v1, v0, LEvents/CEventGroup;->evgFlags:S

    iget v2, p0, LEvents/CEventProgram;->defaultEvgFlagsMask:I

    and-int/2addr v1, v2

    int-to-short v1, v1

    iput-short v1, v0, LEvents/CEventGroup;->evgFlags:S

    .line 3244
    iget-short v1, v0, LEvents/CEventGroup;->evgFlags:S

    or-int/lit16 v1, v1, 0x4000

    int-to-short v1, v1

    iput-short v1, v0, LEvents/CEventGroup;->evgFlags:S

    const/4 v0, 0x1

    add-int/2addr p1, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 3248
    :goto_0
    iget-object v3, p0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    aget-object v3, v3, p1

    .line 3249
    iget-short v4, v3, LEvents/CEventGroup;->evgFlags:S

    iget v5, p0, LEvents/CEventProgram;->defaultEvgFlagsMask:I

    and-int/2addr v4, v5

    int-to-short v4, v4

    iput-short v4, v3, LEvents/CEventGroup;->evgFlags:S

    .line 3250
    iget-short v4, v3, LEvents/CEventGroup;->evgFlags:S

    or-int/lit16 v4, v4, 0x4000

    int-to-short v4, v4

    iput-short v4, v3, LEvents/CEventGroup;->evgFlags:S

    .line 3252
    iget-object v3, v3, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v3, v3, v1

    .line 3253
    iget v4, v3, LEvents/CEvent;->evtCode:I

    const v5, -0xa0001

    if-eq v4, v5, :cond_1

    const v5, -0x90001

    if-eq v4, v5, :cond_0

    goto :goto_1

    .line 3256
    :cond_0
    iget-object v3, v3, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v3, v3, v1

    check-cast v3, LParams/PARAM_GROUP;

    .line 3257
    iget-short v4, v3, LParams/PARAM_GROUP;->grpFlags:S

    or-int/lit8 v4, v4, 0x4

    int-to-short v4, v4

    iput-short v4, v3, LParams/PARAM_GROUP;->grpFlags:S

    .line 3258
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->inactiveGroup(I)I

    move-result p1

    goto :goto_0

    :cond_1
    add-int/lit8 p1, p1, 0x1

    const/4 v2, 0x1

    :goto_1
    if-eqz v2, :cond_2

    return p1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0
.end method

.method isTypeRealSprite(S)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "type"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 4441
    :goto_0
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhMaxOI:I

    const/4 v3, 0x1

    if-ge v1, v2, :cond_2

    .line 4443
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v2, v2, v1

    iget-short v2, v2, LRunLoop/CObjInfo;->oilOi:S

    const/4 v4, -0x1

    if-eq v2, v4, :cond_1

    .line 4445
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v2, v2, v1

    iget-short v2, v2, LRunLoop/CObjInfo;->oilType:S

    if-ne v2, p1, :cond_1

    .line 4447
    iget-object p1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object p1, p1, v1

    iget p1, p1, LRunLoop/CObjInfo;->oilOEFlags:I

    and-int/lit16 p1, p1, 0x200

    if-eqz p1, :cond_0

    iget-object p1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object p1, p1, v1

    iget p1, p1, LRunLoop/CObjInfo;->oilOEFlags:I

    and-int/lit16 p1, p1, 0x1000

    if-nez p1, :cond_0

    return v3

    :cond_0
    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v3
.end method

.method public load(LApplication/CRunApp;)V
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    const/4 v0, 0x4

    new-array v0, v0, [B

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x0

    .line 3133
    :cond_0
    :goto_1
    iget-object v3, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3, v0}, LServices/CFile;->read([B)I

    .line 3136
    aget-byte v3, v0, v1

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/16 v6, 0x52

    const/16 v7, 0x45

    const/4 v8, 0x1

    if-ne v3, v7, :cond_3

    aget-byte v3, v0, v8

    if-ne v3, v6, :cond_3

    aget-byte v3, v0, v5

    const/16 v9, 0x3e

    if-ne v3, v9, :cond_3

    aget-byte v3, v0, v4

    if-ne v3, v9, :cond_3

    .line 3138
    iget-object v3, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAShort()S

    move-result v3

    iput-short v3, p0, LEvents/CEventProgram;->maxObjects:S

    const/16 v4, 0x12c

    if-ge v3, v4, :cond_1

    .line 3141
    iput-short v4, p0, LEvents/CEventProgram;->maxObjects:S

    .line 3143
    :cond_1
    iget-object v3, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAShort()S

    move-result v3

    iput-short v3, p0, LEvents/CEventProgram;->maxOi:S

    .line 3144
    iget-object v3, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAShort()S

    move-result v3

    iput-short v3, p0, LEvents/CEventProgram;->nPlayers:S

    const/4 v3, 0x0

    :goto_2
    const/16 v4, 0x11

    if-ge v3, v4, :cond_2

    .line 3147
    iget-object v4, p0, LEvents/CEventProgram;->nConditions:[S

    iget-object v5, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAShort()S

    move-result v5

    aput-short v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 3149
    :cond_2
    iget-object v3, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAShort()S

    move-result v3

    iput-short v3, p0, LEvents/CEventProgram;->nQualifiers:S

    if-lez v3, :cond_0

    .line 3152
    new-array v3, v3, [LEvents/CLoadQualifiers;

    iput-object v3, p0, LEvents/CEventProgram;->qualifiers:[LEvents/CLoadQualifiers;

    const/4 v3, 0x0

    .line 3153
    :goto_3
    iget-short v4, p0, LEvents/CEventProgram;->nQualifiers:S

    if-ge v3, v4, :cond_0

    .line 3155
    iget-object v4, p0, LEvents/CEventProgram;->qualifiers:[LEvents/CLoadQualifiers;

    new-instance v5, LEvents/CLoadQualifiers;

    invoke-direct {v5}, LEvents/CLoadQualifiers;-><init>()V

    aput-object v5, v4, v3

    .line 3156
    iget-object v4, p0, LEvents/CEventProgram;->qualifiers:[LEvents/CLoadQualifiers;

    aget-object v4, v4, v3

    iget-object v5, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAShort()S

    move-result v5

    iput-short v5, v4, LEvents/CLoadQualifiers;->qOi:S

    .line 3157
    iget-object v4, p0, LEvents/CEventProgram;->qualifiers:[LEvents/CLoadQualifiers;

    aget-object v4, v4, v3

    iget-object v5, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAShort()S

    move-result v5

    iput-short v5, v4, LEvents/CLoadQualifiers;->qType:S

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 3162
    :cond_3
    aget-byte v3, v0, v1

    const/16 v9, 0x65

    if-ne v3, v7, :cond_4

    aget-byte v3, v0, v8

    if-ne v3, v6, :cond_4

    aget-byte v3, v0, v5

    if-ne v3, v9, :cond_4

    aget-byte v3, v0, v4

    const/16 v10, 0x73

    if-ne v3, v10, :cond_4

    .line 3164
    iget-object v2, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v2}, LServices/CFile;->readAInt()I

    .line 3165
    iget-object v2, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v2}, LServices/CFile;->readAInt()I

    move-result v2

    iput v2, p0, LEvents/CEventProgram;->nEvents:I

    .line 3166
    new-array v2, v2, [LEvents/CEventGroup;

    iput-object v2, p0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    goto/16 :goto_0

    .line 3170
    :cond_4
    aget-byte v3, v0, v1

    if-ne v3, v7, :cond_5

    aget-byte v3, v0, v8

    if-ne v3, v6, :cond_5

    aget-byte v3, v0, v5

    if-ne v3, v9, :cond_5

    aget-byte v3, v0, v4

    const/16 v9, 0x76

    if-ne v3, v9, :cond_5

    .line 3172
    iget-object v3, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAInt()I

    .line 3173
    iget-object v3, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAInt()I

    move-result v3

    const/4 v4, 0x0

    :goto_4
    if-ge v4, v3, :cond_0

    .line 3176
    iget-object v5, p0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    invoke-static {p1}, LEvents/CEventGroup;->create(LApplication/CRunApp;)LEvents/CEventGroup;

    move-result-object v6

    aput-object v6, v5, v2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 3180
    :cond_5
    aget-byte v3, v0, v1

    if-ne v3, v7, :cond_6

    aget-byte v3, v0, v8

    if-ne v3, v6, :cond_6

    aget-byte v3, v0, v5

    const/16 v9, 0x6f

    if-ne v3, v9, :cond_6

    aget-byte v3, v0, v4

    const/16 v9, 0x70

    if-ne v3, v9, :cond_6

    .line 3183
    iget-object v3, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAInt()I

    move-result v3

    and-int/2addr v3, v8

    if-eqz v3, :cond_0

    .line 3186
    iget v3, p0, LEvents/CEventProgram;->defaultEvgFlagsMask:I

    or-int/lit16 v3, v3, 0x80

    iput v3, p0, LEvents/CEventProgram;->defaultEvgFlagsMask:I

    goto/16 :goto_1

    .line 3190
    :cond_6
    aget-byte v3, v0, v1

    const/16 v9, 0x3c

    if-ne v3, v9, :cond_0

    aget-byte v3, v0, v8

    if-ne v3, v9, :cond_0

    aget-byte v3, v0, v5

    if-ne v3, v7, :cond_0

    aget-byte v3, v0, v4

    if-ne v3, v6, :cond_0

    return-void
.end method

.method losCompare(DDDDLObjects/CObject;)Z
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x1",
            "y1",
            "x2",
            "y2",
            "pHo"
        }
    .end annotation

    move-object/from16 v0, p9

    .line 2683
    iget v1, v0, LObjects/CObject;->hoX:I

    iget v2, v0, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v1, v2

    .line 2684
    iget v2, v0, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v2, v1

    .line 2685
    iget v3, v0, LObjects/CObject;->hoY:I

    iget v4, v0, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v3, v4

    .line 2686
    iget v0, v0, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v0, v3

    sub-double v4, p5, p1

    sub-double v6, p7, p3

    const/4 v8, 0x1

    const/4 v9, 0x0

    cmpl-double v10, v4, v6

    if-lez v10, :cond_5

    div-double/2addr v6, v4

    cmpl-double v4, p5, p1

    if-lez v4, :cond_1

    int-to-double v4, v2

    cmpg-double v10, v4, p1

    if-ltz v10, :cond_0

    int-to-double v4, v1

    cmpl-double v10, v4, p5

    if-ltz v10, :cond_2

    :cond_0
    return v9

    :cond_1
    int-to-double v4, v2

    cmpg-double v10, v4, p5

    if-ltz v10, :cond_4

    int-to-double v4, v1

    cmpl-double v10, v4, p1

    if-ltz v10, :cond_2

    goto :goto_0

    :cond_2
    int-to-double v4, v1

    .line 2705
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v4, p1

    mul-double v4, v4, v6

    add-double/2addr v4, p3

    double-to-int v1, v4

    if-lt v1, v3, :cond_3

    if-ge v1, v0, :cond_3

    return v8

    :cond_3
    int-to-double v1, v2

    .line 2711
    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v1, p1

    mul-double v6, v6, v1

    add-double/2addr v6, p3

    double-to-int v1, v6

    if-lt v1, v3, :cond_4

    if-ge v1, v0, :cond_4

    return v8

    :cond_4
    :goto_0
    return v9

    :cond_5
    div-double/2addr v4, v6

    cmpl-double v6, p7, p3

    if-lez v6, :cond_7

    int-to-double v6, v0

    cmpg-double v0, v6, p3

    if-ltz v0, :cond_6

    int-to-double v6, v3

    cmpl-double v0, v6, p7

    if-ltz v0, :cond_8

    :cond_6
    return v9

    :cond_7
    int-to-double v6, v0

    cmpg-double v0, v6, p7

    if-ltz v0, :cond_a

    int-to-double v6, v3

    cmpl-double v0, v6, p3

    if-ltz v0, :cond_8

    goto :goto_1

    :cond_8
    int-to-double v6, v3

    .line 2736
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v6, p3

    mul-double v4, v4, v6

    add-double/2addr v4, p1

    double-to-int v0, v4

    if-lt v0, v1, :cond_9

    if-ge v0, v2, :cond_9

    return v8

    :cond_9
    if-lt v0, v1, :cond_a

    if-ge v0, v2, :cond_a

    return v8

    :cond_a
    :goto_1
    return v9
.end method

.method make_ColList1(LEvents/CEventGroup;IS)I
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "evgPtr",
            "colList",
            "oi1"
        }
    .end annotation

    .line 4555
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 4556
    :goto_0
    iget-short v3, p1, LEvents/CEventGroup;->evgNCond:S

    if-ge v2, v3, :cond_9

    .line 4558
    iget-object v3, p1, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v3, v3, v2

    .line 4559
    iget v4, v3, LEvents/CEvent;->evtCode:I

    invoke-virtual {p0, v4}, LEvents/CEventProgram;->EVTTYPE(I)S

    move-result v4

    const/4 v5, 0x2

    if-lt v4, v5, :cond_8

    const/16 v4, -0x7ff0

    .line 4562
    iget v5, v3, LEvents/CEvent;->evtCode:I

    invoke-virtual {p0, v5}, LEvents/CEventProgram;->getEventCode(I)I

    move-result v5

    const/high16 v6, -0xe0000

    const/4 v7, -0x1

    if-eq v5, v6, :cond_3

    const/high16 v6, -0xd0000

    if-eq v5, v6, :cond_1

    const/high16 v4, -0xc0000

    if-eq v5, v4, :cond_0

    goto :goto_4

    .line 4590
    :cond_0
    iget-object v4, v3, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v4, v4, v1

    const v5, 0x8000

    .line 4591
    check-cast v4, LParams/PARAM_SHORT;

    iget-short v4, v4, LParams/PARAM_SHORT;->value:S

    add-int/2addr v4, v5

    int-to-short v4, v4

    .line 4593
    :cond_1
    iget-short v3, v3, LEvents/CEvent;->evtOiList:S

    invoke-virtual {p0, v3}, LEvents/CEventProgram;->qual_GetFirstOiList(S)S

    move-result v3

    :goto_1
    if-eq v3, v7, :cond_8

    .line 4595
    aget-object v3, v0, v3

    iget-short v3, v3, LRunLoop/CObjInfo;->oilOi:S

    if-ne p3, v3, :cond_2

    .line 4598
    iget-object v3, p0, LEvents/CEventProgram;->colBuffer:[S

    add-int/lit8 v5, p2, 0x1

    aput-short p3, v3, p2

    add-int/lit8 p2, v5, 0x1

    .line 4599
    aput-short v4, v3, v5

    .line 4593
    :cond_2
    invoke-virtual {p0}, LEvents/CEventProgram;->qual_GetNextOiList()S

    move-result v3

    goto :goto_1

    .line 4566
    :cond_3
    iget-object v5, v3, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v5, v5, v1

    .line 4567
    iget-short v6, v3, LEvents/CEvent;->evtOiList:S

    invoke-virtual {p0, v6}, LEvents/CEventProgram;->qual_GetFirstOiList(S)S

    move-result v6

    :goto_2
    if-eq v6, v7, :cond_5

    .line 4569
    aget-object v6, v0, v6

    iget-short v6, v6, LRunLoop/CObjInfo;->oilOi:S

    if-ne p3, v6, :cond_4

    .line 4573
    move-object v4, v5

    check-cast v4, LParams/PARAM_OBJECT;

    iget-short v4, v4, LParams/PARAM_OBJECT;->oiList:S

    invoke-virtual {p0, p2, p3, v4}, LEvents/CEventProgram;->make_ColList2(ISS)I

    move-result p2

    const/4 v4, 0x0

    .line 4567
    :cond_4
    invoke-virtual {p0}, LEvents/CEventProgram;->qual_GetNextOiList()S

    move-result v6

    goto :goto_2

    :cond_5
    if-nez v4, :cond_6

    goto :goto_4

    .line 4580
    :cond_6
    check-cast v5, LParams/PARAM_OBJECT;

    iget-short v4, v5, LParams/PARAM_OBJECT;->oiList:S

    invoke-virtual {p0, v4}, LEvents/CEventProgram;->qual_GetFirstOiList(S)S

    move-result v4

    :goto_3
    if-eq v4, v7, :cond_8

    .line 4582
    aget-object v4, v0, v4

    iget-short v4, v4, LRunLoop/CObjInfo;->oilOi:S

    if-ne p3, v4, :cond_7

    .line 4585
    iget-short v4, v3, LEvents/CEvent;->evtOiList:S

    invoke-virtual {p0, p2, p3, v4}, LEvents/CEventProgram;->make_ColList2(ISS)I

    move-result p2

    .line 4580
    :cond_7
    invoke-virtual {p0}, LEvents/CEventProgram;->qual_GetNextOiList()S

    move-result v4

    goto :goto_3

    :cond_8
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_9
    return p2
.end method

.method make_ColList2(ISS)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "colList",
            "oi1",
            "ol"
        }
    .end annotation

    .line 4613
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    .line 4614
    invoke-virtual {p0, p3}, LEvents/CEventProgram;->qual_GetFirstOiList(S)S

    move-result p3

    :goto_0
    const/4 v1, -0x1

    if-eq p3, v1, :cond_3

    .line 4616
    aget-object p3, v0, p3

    iget-short p3, p3, LRunLoop/CObjInfo;->oilOi:S

    const/4 v1, 0x0

    :goto_1
    if-ge v1, p1, :cond_1

    .line 4621
    iget-object v2, p0, LEvents/CEventProgram;->colBuffer:[S

    aget-short v3, v2, v1

    if-ne v3, p2, :cond_0

    add-int/lit8 v3, v1, 0x1

    aget-short v2, v2, v3

    if-ne v2, p3, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v1, v1, 0x2

    goto :goto_1

    :cond_1
    :goto_2
    if-ne v1, p1, :cond_2

    .line 4628
    iget-object v1, p0, LEvents/CEventProgram;->colBuffer:[S

    add-int/lit8 v2, p1, 0x1

    aput-short p2, v1, p1

    add-int/lit8 p1, v2, 0x1

    .line 4629
    aput-short p3, v1, v2

    .line 4614
    :cond_2
    invoke-virtual {p0}, LEvents/CEventProgram;->qual_GetNextOiList()S

    move-result p3

    goto :goto_0

    :cond_3
    return p1
.end method

.method public onCommand(S)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation

    .line 2203
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2207
    :cond_0
    iget v0, v0, LRunLoop/CRun;->rh2PauseCompteur:I

    if-eqz v0, :cond_1

    return v1

    .line 2211
    :cond_1
    iget-boolean v0, p0, LEvents/CEventProgram;->bReady:Z

    if-nez v0, :cond_2

    return v1

    .line 2216
    :cond_2
    iput p1, p0, LEvents/CEventProgram;->rhCurParam0:I

    .line 2217
    iput p1, p0, LEvents/CEventProgram;->rh3CurrentMenu:I

    .line 2218
    iget-object p1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iput-boolean v1, p1, LRunLoop/CRun;->rh4MenuEaten:Z

    const p1, -0xd0001

    .line 2219
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    .line 2221
    iget-object p1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-boolean p1, p1, LRunLoop/CRun;->rh4MenuEaten:Z

    return p1
.end method

.method public onKeyDown(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "vk"
        }
    .end annotation

    .line 2345
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    if-eqz v0, :cond_0

    .line 2347
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->wakeup(I)V

    const p1, -0x80006

    .line 2349
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    :cond_0
    return-void
.end method

.method public onMouseButton(II)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "b",
            "nClicks"
        }
    .end annotation

    .line 2226
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    if-nez v0, :cond_0

    return-void

    .line 2229
    :cond_0
    iget v0, v0, LRunLoop/CRun;->rh2PauseCompteur:I

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 2230
    invoke-virtual {p0, v1}, LEvents/CEventProgram;->wakeup(I)V

    .line 2232
    :cond_1
    iget-boolean v0, p0, LEvents/CEventProgram;->bReady:Z

    if-nez v0, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x2

    if-ne p2, v0, :cond_3

    add-int/lit16 p1, p1, 0x100

    .line 2243
    :cond_3
    iget-object p2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iput v1, p2, LRunLoop/CRun;->rh4TimeOut:I

    .line 2247
    iput p1, p0, LEvents/CEventProgram;->rhCurParam0:I

    int-to-short p1, p1

    .line 2248
    iput-short p1, p0, LEvents/CEventProgram;->rh2CurrentClick:S

    const p1, -0x40006

    .line 2249
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    const p1, -0x50006

    .line 2251
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    .line 2257
    iget-object p1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->mouseX:I

    .line 2258
    iget-object p2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget p2, p2, LApplication/CRunApp;->mouseY:I

    const/4 v0, 0x0

    .line 2261
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    move-object v3, v0

    .line 2263
    :goto_0
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v2, v0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    const/4 v4, -0x1

    const/4 v7, 0x0

    move v5, p1

    move v6, p2

    invoke-virtual/range {v2 .. v7}, LSprites/CSpriteGen;->spriteCol_TestPoint(LSprites/CSprite;SIII)LSprites/CSprite;

    move-result-object v3

    if-nez v3, :cond_9

    .line 2273
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_1
    const v3, -0x60006

    if-ge v2, v0, :cond_5

    .line 2275
    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LSprites/CSprite;

    .line 2276
    iget-object v4, v4, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    .line 2277
    iget-short v5, v4, LObjects/CObject;->hoFlags:S

    and-int/lit8 v5, v5, 0x1

    if-nez v5, :cond_4

    .line 2278
    iget-short v5, v4, LObjects/CObject;->hoOi:S

    iput v5, p0, LEvents/CEventProgram;->rhCurParam1:I

    .line 2279
    iput-object v4, p0, LEvents/CEventProgram;->rh4_2ndObject:LObjects/CObject;

    .line 2280
    invoke-virtual {p0, v3}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2287
    :cond_5
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhNObjects:I

    .line 2288
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 2289
    array-length v4, v2

    :goto_2
    if-ge v1, v4, :cond_8

    aget-object v5, v2, v1

    if-eqz v5, :cond_7

    add-int/lit8 v0, v0, -0x1

    .line 2293
    iget-short v6, v5, LObjects/CObject;->hoFlags:S

    and-int/lit8 v6, v6, 0x24

    if-nez v6, :cond_6

    .line 2294
    iget v6, v5, LObjects/CObject;->hoX:I

    iget v7, v5, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v6, v7

    if-gt v6, p1, :cond_6

    .line 2295
    iget v7, v5, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v6, v7

    if-le v6, p1, :cond_6

    .line 2297
    iget v6, v5, LObjects/CObject;->hoY:I

    iget v7, v5, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v6, v7

    if-gt v6, p2, :cond_6

    .line 2298
    iget v7, v5, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v6, v7

    if-le v6, p2, :cond_6

    .line 2300
    iget-short v6, v5, LObjects/CObject;->hoFlags:S

    and-int/lit8 v6, v6, 0x1

    if-nez v6, :cond_6

    .line 2301
    iget-short v6, v5, LObjects/CObject;->hoOi:S

    iput v6, p0, LEvents/CEventProgram;->rhCurParam1:I

    .line 2302
    iput-object v5, p0, LEvents/CEventProgram;->rh4_2ndObject:LObjects/CObject;

    .line 2303
    invoke-virtual {p0, v3}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    :cond_6
    if-nez v0, :cond_7

    goto :goto_3

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_8
    :goto_3
    return-void

    .line 2268
    :cond_9
    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public onMouseMove()V
    .locals 2

    .line 2356
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    if-eqz v0, :cond_2

    .line 2358
    iget-boolean v1, p0, LEvents/CEventProgram;->bReady:Z

    if-nez v1, :cond_0

    return-void

    .line 2362
    :cond_0
    iget v0, v0, LRunLoop/CRun;->rh2PauseCompteur:I

    if-eqz v0, :cond_1

    return-void

    .line 2366
    :cond_1
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    const/4 v1, 0x0

    iput v1, v0, LRunLoop/CRun;->rh4TimeOut:I

    :cond_2
    return-void
.end method

.method public pickFromId(I)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 3027
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    const v1, 0xffff

    and-int/2addr v1, p1

    .line 3029
    iget-object v2, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhMaxObjects:I

    const/4 v3, 0x0

    if-lt v1, v2, :cond_0

    return v3

    .line 3033
    :cond_0
    aget-object v1, v0, v1

    if-nez v1, :cond_1

    return v3

    :cond_1
    ushr-int/lit8 p1, p1, 0x10

    .line 3040
    iget-short v2, v1, LObjects/CObject;->hoCreationId:S

    if-eq p1, v2, :cond_2

    return v3

    .line 3046
    :cond_2
    iget-object p1, v1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    .line 3047
    iget v2, p1, LRunLoop/CObjInfo;->oilEventCount:I

    iget v4, p0, LEvents/CEventProgram;->rh2EventCount:I

    if-ne v2, v4, :cond_5

    .line 3049
    iget-short v2, p1, LRunLoop/CObjInfo;->oilListSelected:S

    const/4 v4, 0x0

    :goto_0
    if-ltz v2, :cond_4

    .line 3053
    aget-object v4, v0, v2

    if-ne v1, v4, :cond_3

    goto :goto_1

    .line 3058
    :cond_3
    iget-short v2, v4, LObjects/CObject;->hoNextSelected:S

    goto :goto_0

    :cond_4
    :goto_1
    if-eq v1, v4, :cond_5

    return v3

    .line 3066
    :cond_5
    iget v0, p0, LEvents/CEventProgram;->rh2EventCount:I

    iput v0, p1, LRunLoop/CObjInfo;->oilEventCount:I

    const/4 v0, -0x1

    .line 3067
    iput-short v0, p1, LRunLoop/CObjInfo;->oilListSelected:S

    .line 3068
    iput v3, p1, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 3069
    iput-short v0, v1, LObjects/CObject;->hoNextSelected:S

    .line 3070
    invoke-virtual {p0, v1}, LEvents/CEventProgram;->evt_AddCurrentObject(LObjects/CObject;)V

    const/4 p1, 0x1

    return p1
.end method

.method public prepareProgram()V
    .locals 16

    move-object/from16 v0, p0

    .line 3281
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3284
    iget-object v2, v0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    array-length v2, v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const v5, -0x90001

    if-ge v4, v2, :cond_1

    .line 3287
    iget-object v6, v0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    aget-object v6, v6, v4

    .line 3288
    iget-short v7, v6, LEvents/CEventGroup;->evgFlags:S

    iget v8, v0, LEvents/CEventProgram;->defaultEvgFlagsMask:I

    and-int/2addr v7, v8

    int-to-short v7, v7

    iput-short v7, v6, LEvents/CEventGroup;->evgFlags:S

    .line 3290
    iget-object v6, v6, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v6, v6, v3

    .line 3291
    iget v7, v6, LEvents/CEvent;->evtCode:I

    if-ne v7, v5, :cond_0

    .line 3293
    iget-object v5, v6, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v5, v5, v3

    check-cast v5, LParams/PARAM_GROUP;

    .line 3294
    new-instance v6, LEvents/CGroupFind;

    invoke-direct {v6}, LEvents/CGroupFind;-><init>()V

    .line 3295
    iget-short v7, v5, LParams/PARAM_GROUP;->grpId:S

    iput-short v7, v6, LEvents/CGroupFind;->id:S

    .line 3296
    iput v4, v6, LEvents/CGroupFind;->evg:I

    .line 3297
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3298
    iget-short v6, v5, LParams/PARAM_GROUP;->grpFlags:S

    and-int/lit8 v6, v6, -0xd

    int-to-short v6, v6

    iput-short v6, v5, LParams/PARAM_GROUP;->grpFlags:S

    .line 3300
    iget-short v6, v5, LParams/PARAM_GROUP;->grpFlags:S

    and-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_0

    .line 3302
    iget-short v6, v5, LParams/PARAM_GROUP;->grpFlags:S

    or-int/lit8 v6, v6, 0x8

    int-to-short v6, v6

    iput-short v6, v5, LParams/PARAM_GROUP;->grpFlags:S

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_1
    if-ge v4, v2, :cond_3

    .line 3311
    iget-object v6, v0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    aget-object v6, v6, v4

    .line 3312
    iget-short v7, v6, LEvents/CEventGroup;->evgFlags:S

    iget v8, v0, LEvents/CEventProgram;->defaultEvgFlagsMask:I

    and-int/2addr v7, v8

    int-to-short v7, v7

    iput-short v7, v6, LEvents/CEventGroup;->evgFlags:S

    .line 3314
    iget-object v6, v6, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v6, v6, v3

    .line 3315
    iget v7, v6, LEvents/CEvent;->evtCode:I

    if-ne v7, v5, :cond_2

    .line 3317
    iget-object v6, v6, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v6, v6, v3

    check-cast v6, LParams/PARAM_GROUP;

    .line 3318
    iget-short v7, v6, LParams/PARAM_GROUP;->grpFlags:S

    and-int/lit8 v7, v7, -0x5

    int-to-short v7, v7

    iput-short v7, v6, LParams/PARAM_GROUP;->grpFlags:S

    .line 3321
    iget-short v6, v6, LParams/PARAM_GROUP;->grpFlags:S

    and-int/lit8 v6, v6, 0x8

    if-eqz v6, :cond_2

    .line 3323
    invoke-virtual {v0, v4}, LEvents/CEventProgram;->inactiveGroup(I)I

    move-result v4

    goto :goto_1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    const/4 v4, 0x0

    :goto_2
    if-ge v4, v2, :cond_c

    .line 3333
    iget-object v6, v0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    aget-object v6, v6, v4

    .line 3334
    iget-object v7, v6, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v7, v7, v3

    .line 3335
    iget v7, v7, LEvents/CEvent;->evtCode:I

    const v8, -0xa0001

    if-eq v7, v8, :cond_b

    if-eq v7, v5, :cond_b

    .line 3342
    iput v3, v6, LEvents/CEventGroup;->evgInhibit:I

    .line 3343
    iput v3, v6, LEvents/CEventGroup;->evgInhibitCpt:I

    .line 3344
    iget-short v7, v6, LEvents/CEventGroup;->evgNCond:S

    iget-short v8, v6, LEvents/CEventGroup;->evgNAct:S

    add-int/2addr v7, v8

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v7, :cond_b

    .line 3347
    iget-object v9, v6, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v9, v9, v8

    .line 3350
    iget v10, v9, LEvents/CEvent;->evtCode:I

    if-gez v10, :cond_4

    .line 3352
    iget-byte v10, v9, LEvents/CEvent;->evtFlags:B

    and-int/lit8 v10, v10, 0x3d

    int-to-byte v10, v10

    iput-byte v10, v9, LEvents/CEvent;->evtFlags:B

    goto :goto_4

    .line 3356
    :cond_4
    iget-byte v10, v9, LEvents/CEvent;->evtFlags:B

    and-int/lit8 v10, v10, -0x12

    int-to-byte v10, v10

    iput-byte v10, v9, LEvents/CEvent;->evtFlags:B

    .line 3361
    :goto_4
    iget-byte v10, v9, LEvents/CEvent;->evtNParams:B

    if-eqz v10, :cond_a

    const/4 v10, 0x0

    .line 3363
    :goto_5
    iget-byte v11, v9, LEvents/CEvent;->evtNParams:B

    if-ge v10, v11, :cond_a

    .line 3365
    iget-object v11, v9, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v11, v11, v10

    .line 3366
    iget-short v12, v11, LParams/CParam;->code:S

    const/16 v13, 0xd

    if-eq v12, v13, :cond_8

    const/16 v13, 0x19

    if-eq v12, v13, :cond_7

    const/16 v13, 0x27

    if-eq v12, v13, :cond_5

    goto :goto_7

    .line 3377
    :cond_5
    check-cast v11, LParams/PARAM_GROUPOINTER;

    .line 3379
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v12

    const/4 v13, 0x0

    :goto_6
    if-ge v13, v12, :cond_9

    .line 3382
    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, LEvents/CGroupFind;

    .line 3383
    iget-short v15, v14, LEvents/CGroupFind;->id:S

    iget-short v5, v11, LParams/PARAM_GROUPOINTER;->id:S

    if-ne v15, v5, :cond_6

    .line 3385
    iget v5, v14, LEvents/CGroupFind;->evg:I

    int-to-short v5, v5

    iput-short v5, v11, LParams/PARAM_GROUPOINTER;->pointer:S

    goto :goto_7

    :cond_6
    add-int/lit8 v13, v13, 0x1

    const v5, -0x90001

    goto :goto_6

    .line 3369
    :cond_7
    check-cast v11, LParams/PARAM_INT;

    .line 3370
    iput v3, v11, LParams/PARAM_INT;->value2:I

    goto :goto_7

    .line 3373
    :cond_8
    check-cast v11, LParams/PARAM_EVERY;

    .line 3374
    iget v5, v11, LParams/PARAM_EVERY;->delay:I

    iput v5, v11, LParams/PARAM_EVERY;->compteur:I

    :cond_9
    :goto_7
    add-int/lit8 v10, v10, 0x1

    const v5, -0x90001

    goto :goto_5

    :cond_a
    add-int/lit8 v8, v8, 0x1

    const v5, -0x90001

    goto :goto_3

    :cond_b
    add-int/lit8 v4, v4, 0x1

    const v5, -0x90001

    goto/16 :goto_2

    :cond_c
    return-void
.end method

.method public push_Event(IIILObjects/CObject;S)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "routine",
            "code",
            "lParam",
            "pHo",
            "oi"
        }
    .end annotation

    .line 3079
    new-instance v6, LEvents/CPushedEvent;

    move-object v0, v6

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, LEvents/CPushedEvent;-><init>(IIILObjects/CObject;S)V

    .line 3080
    iget-object p1, p0, LEvents/CEventProgram;->rh2PushedEvents:Ljava/util/ArrayList;

    if-nez p1, :cond_0

    .line 3082
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, LEvents/CEventProgram;->rh2PushedEvents:Ljava/util/ArrayList;

    .line 3084
    :cond_0
    iget-object p1, p0, LEvents/CEventProgram;->rh2PushedEvents:Ljava/util/ArrayList;

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method qoi_GetFirstList(LEvents/CQualToOiList;)S
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pqoi"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1382
    iput-short v0, p1, LEvents/CQualToOiList;->qoiActionPos:S

    .line 1383
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->qoi_GetNextList(LEvents/CQualToOiList;)S

    move-result p1

    return p1
.end method

.method qoi_GetFirstListSelected(LEvents/CQualToOiList;)S
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pqoi"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1350
    iput-short v0, p1, LEvents/CQualToOiList;->qoiActionPos:S

    .line 1351
    iput-boolean v0, p1, LEvents/CQualToOiList;->qoiSelectedFlag:Z

    .line 1352
    invoke-virtual {p0, p1}, LEvents/CEventProgram;->qoi_GetNextListSelected(LEvents/CQualToOiList;)S

    move-result p1

    return p1
.end method

.method qoi_GetNextList(LEvents/CQualToOiList;)S
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pqoi"
        }
    .end annotation

    .line 1359
    iget-short v0, p1, LEvents/CQualToOiList;->qoiActionPos:S

    .line 1362
    iget-object v1, p1, LEvents/CQualToOiList;->qoiList:[S

    const/4 v2, -0x1

    if-nez v1, :cond_0

    return v2

    .line 1364
    :cond_0
    iget-object v1, p1, LEvents/CQualToOiList;->qoiList:[S

    array-length v1, v1

    :goto_0
    if-ge v0, v1, :cond_2

    .line 1367
    iget-object v3, p1, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v4, v0, 0x1

    aget-short v3, v3, v4

    .line 1368
    iget-object v4, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v3, v4, v3

    .line 1369
    iget-short v4, v3, LRunLoop/CObjInfo;->oilObject:S

    if-ltz v4, :cond_1

    add-int/lit8 v0, v0, 0x2

    int-to-short v0, v0

    .line 1371
    iput-short v0, p1, LEvents/CQualToOiList;->qoiActionPos:S

    .line 1372
    iget-short p1, v3, LRunLoop/CObjInfo;->oilObject:S

    return p1

    :cond_1
    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_2
    return v2
.end method

.method qoi_GetNextListSelected(LEvents/CQualToOiList;)S
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pqoi"
        }
    .end annotation

    .line 1323
    iget-short v0, p1, LEvents/CQualToOiList;->qoiActionPos:S

    .line 1326
    iget-object v1, p1, LEvents/CQualToOiList;->qoiList:[S

    const/4 v2, -0x1

    if-nez v1, :cond_0

    return v2

    .line 1328
    :cond_0
    iget-object v1, p1, LEvents/CQualToOiList;->qoiList:[S

    array-length v1, v1

    :goto_0
    if-ge v0, v1, :cond_2

    .line 1331
    iget-object v3, p1, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v4, v0, 0x1

    aget-short v3, v3, v4

    .line 1332
    iget-object v4, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v3, v4, v3

    .line 1333
    iget v4, v3, LRunLoop/CObjInfo;->oilEventCount:I

    iget v5, p0, LEvents/CEventProgram;->rh2EventCount:I

    if-ne v4, v5, :cond_1

    const/4 v4, 0x1

    .line 1335
    iput-boolean v4, p1, LEvents/CQualToOiList;->qoiSelectedFlag:Z

    .line 1336
    iget-short v4, v3, LRunLoop/CObjInfo;->oilListSelected:S

    if-ltz v4, :cond_1

    add-int/lit8 v0, v0, 0x2

    int-to-short v0, v0

    .line 1338
    iput-short v0, p1, LEvents/CQualToOiList;->qoiActionPos:S

    .line 1339
    iget-short p1, v3, LRunLoop/CObjInfo;->oilListSelected:S

    return p1

    :cond_1
    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_2
    return v2
.end method

.method qualProc(S)LObjects/CObject;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sEvtOiList"
        }
    .end annotation

    .line 417
    iget-object v0, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    and-int/lit16 p1, p1, 0x7fff

    aget-object p1, v0, p1

    .line 418
    iget-object v0, p1, LEvents/CQualToOiList;->qoiList:[S

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_7

    .line 421
    iget-object v4, p1, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v5, v2, 0x1

    aget-short v4, v4, v5

    .line 422
    iget-object v5, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v4, v5, v4

    .line 423
    iget v5, v4, LRunLoop/CObjInfo;->oilEventCount:I

    iget v6, p0, LEvents/CEventProgram;->rh2EventCount:I

    if-ne v5, v6, :cond_1

    .line 427
    iget-short v5, v4, LRunLoop/CObjInfo;->oilListSelected:S

    if-ltz v5, :cond_0

    .line 429
    iget v4, v4, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 430
    iget-object v5, p0, LEvents/CEventProgram;->rh2EventQualPos:LEvents/CQualToOiList;

    if-nez v5, :cond_6

    .line 432
    iput-object p1, p0, LEvents/CEventProgram;->rh2EventQualPos:LEvents/CQualToOiList;

    .line 433
    iput v2, p0, LEvents/CEventProgram;->rh2EventQualPosNum:I

    goto :goto_2

    :cond_0
    :goto_1
    const/4 v4, 0x0

    goto :goto_2

    .line 440
    :cond_1
    iput v6, v4, LRunLoop/CObjInfo;->oilEventCount:I

    .line 443
    iget-boolean v5, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    if-eqz v5, :cond_2

    const/4 v5, -0x1

    .line 445
    iput-short v5, v4, LRunLoop/CObjInfo;->oilListSelected:S

    .line 446
    iput v1, v4, LRunLoop/CObjInfo;->oilNumOfSelected:I

    goto :goto_1

    .line 450
    :cond_2
    iget-short v5, v4, LRunLoop/CObjInfo;->oilObject:S

    iput-short v5, v4, LRunLoop/CObjInfo;->oilListSelected:S

    .line 451
    iget-short v5, v4, LRunLoop/CObjInfo;->oilObject:S

    if-gez v5, :cond_3

    .line 453
    iput v1, v4, LRunLoop/CObjInfo;->oilNumOfSelected:I

    goto :goto_1

    .line 457
    :cond_3
    iget-object v5, p0, LEvents/CEventProgram;->rh2EventQualPos:LEvents/CQualToOiList;

    if-nez v5, :cond_4

    .line 459
    iput-object p1, p0, LEvents/CEventProgram;->rh2EventQualPos:LEvents/CQualToOiList;

    .line 460
    iput v2, p0, LEvents/CEventProgram;->rh2EventQualPosNum:I

    .line 462
    :cond_4
    iget-short v5, v4, LRunLoop/CObjInfo;->oilObject:S

    .line 465
    :cond_5
    iget-object v6, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v6, v6, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v5, v6, v5

    .line 466
    iget-short v6, v5, LObjects/CObject;->hoNumNext:S

    iput-short v6, v5, LObjects/CObject;->hoNextSelected:S

    .line 467
    iget-short v5, v5, LObjects/CObject;->hoNumNext:S

    if-gez v5, :cond_5

    .line 470
    iget v5, v4, LRunLoop/CObjInfo;->oilNObjects:I

    iput v5, v4, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 471
    iget v4, v4, LRunLoop/CObjInfo;->oilNObjects:I

    :cond_6
    :goto_2
    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    .line 479
    :cond_7
    iget-object p1, p0, LEvents/CEventProgram;->rh2EventQualPos:LEvents/CQualToOiList;

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    .line 482
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    iget-object v2, p1, LEvents/CQualToOiList;->qoiList:[S

    iget v4, p0, LEvents/CEventProgram;->rh2EventQualPosNum:I

    add-int/lit8 v4, v4, 0x1

    aget-short v2, v2, v4

    aget-object v1, v1, v2

    .line 483
    iput-object v0, p0, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 484
    iput-object v1, p0, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 485
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v1, v1, LRunLoop/CObjInfo;->oilListSelected:S

    aget-object v0, v0, v1

    .line 486
    iput-object v0, p0, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    .line 487
    iget-object p1, p1, LEvents/CQualToOiList;->qoiList:[S

    iget v1, p0, LEvents/CEventProgram;->rh2EventQualPosNum:I

    add-int/lit8 v1, v1, 0x1

    aget-short p1, p1, v1

    iput p1, p0, LEvents/CEventProgram;->rh2EventPosOiList:I

    .line 488
    iput v3, p0, LEvents/CEventProgram;->evtNSelectedObjects:I

    :cond_8
    return-object v0
.end method

.method qual_GetFirstOiList(S)S
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "o"
        }
    .end annotation

    const v0, 0x8000

    and-int/2addr v0, p1

    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 4467
    iput v1, p0, LEvents/CEventProgram;->qualOilPtr:I

    return p1

    :cond_0
    if-ne p1, v1, :cond_1

    return v1

    :cond_1
    and-int/lit16 p1, p1, 0x7fff

    int-to-short p1, p1

    .line 4476
    iput p1, p0, LEvents/CEventProgram;->qualOilPtr:I

    const/4 p1, 0x0

    .line 4477
    iput p1, p0, LEvents/CEventProgram;->qualOilPos:I

    .line 4478
    invoke-virtual {p0}, LEvents/CEventProgram;->qual_GetNextOiList()S

    move-result p1

    return p1
.end method

.method qual_GetFirstOiList2(S)S
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "o"
        }
    .end annotation

    const v0, 0x8000

    and-int/2addr v0, p1

    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 4507
    iput v1, p0, LEvents/CEventProgram;->qualOilPtr2:I

    return p1

    :cond_0
    if-ne p1, v1, :cond_1

    return v1

    :cond_1
    and-int/lit16 p1, p1, 0x7fff

    int-to-short p1, p1

    .line 4516
    iput p1, p0, LEvents/CEventProgram;->qualOilPtr2:I

    const/4 p1, 0x0

    .line 4517
    iput p1, p0, LEvents/CEventProgram;->qualOilPos2:I

    .line 4518
    invoke-virtual {p0}, LEvents/CEventProgram;->qual_GetNextOiList2()S

    move-result p1

    return p1
.end method

.method qual_GetNextOiList()S
    .locals 4

    .line 4494
    iget v0, p0, LEvents/CEventProgram;->qualOilPtr:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget v2, p0, LEvents/CEventProgram;->qualOilPos:I

    iget-object v3, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    aget-object v0, v3, v0

    iget-object v0, v0, LEvents/CQualToOiList;->qoiList:[S

    array-length v0, v0

    if-lt v2, v0, :cond_0

    goto :goto_0

    .line 4498
    :cond_0
    iget-object v0, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    iget v1, p0, LEvents/CEventProgram;->qualOilPtr:I

    aget-object v0, v0, v1

    iget-object v0, v0, LEvents/CQualToOiList;->qoiList:[S

    iget v1, p0, LEvents/CEventProgram;->qualOilPos:I

    add-int/lit8 v2, v1, 0x1

    aget-short v0, v0, v2

    add-int/lit8 v1, v1, 0x2

    .line 4499
    iput v1, p0, LEvents/CEventProgram;->qualOilPos:I

    return v0

    :cond_1
    :goto_0
    return v1
.end method

.method qual_GetNextOiList2()S
    .locals 4

    .line 4534
    iget v0, p0, LEvents/CEventProgram;->qualOilPtr2:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget v2, p0, LEvents/CEventProgram;->qualOilPos2:I

    iget-object v3, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    aget-object v0, v3, v0

    iget-object v0, v0, LEvents/CQualToOiList;->qoiList:[S

    array-length v0, v0

    if-lt v2, v0, :cond_0

    goto :goto_0

    .line 4538
    :cond_0
    iget-object v0, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    iget v1, p0, LEvents/CEventProgram;->qualOilPtr2:I

    aget-object v0, v0, v1

    iget-object v0, v0, LEvents/CQualToOiList;->qoiList:[S

    iget v1, p0, LEvents/CEventProgram;->qualOilPos2:I

    add-int/lit8 v2, v1, 0x1

    aget-short v0, v0, v2

    add-int/lit8 v1, v1, 0x2

    .line 4539
    iput v1, p0, LEvents/CEventProgram;->qualOilPos2:I

    return v0

    :cond_1
    :goto_0
    return v1
.end method

.method public relocatePath(LApplication/CRunApp;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 3204
    iget-object p1, p0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    array-length p1, p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_2

    .line 3207
    iget-object v2, p0, LEvents/CEventProgram;->events:[LEvents/CEventGroup;

    aget-object v2, v2, v1

    .line 3208
    iget-short v3, v2, LEvents/CEventGroup;->evgNCond:S

    iget-short v4, v2, LEvents/CEventGroup;->evgNAct:S

    add-int/2addr v3, v4

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_1

    .line 3211
    iget-object v5, v2, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    aget-object v5, v5, v4

    const/4 v6, 0x0

    .line 3212
    :goto_2
    iget-byte v7, v5, LEvents/CEvent;->evtNParams:B

    if-ge v6, v7, :cond_0

    .line 3214
    iget-object v7, v5, LEvents/CEvent;->evtParams:[LParams/CParam;

    aget-object v7, v7, v6

    .line 3215
    iget-short v7, v7, LParams/CParam;->code:S

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public restartTimerEvents()V
    .locals 5

    .line 1721
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-wide v0, v0, LRunLoop/CRun;->rhTimer:J

    long-to-int v1, v0

    .line 1724
    iget-object v0, p0, LEvents/CEventProgram;->listPointers:[I

    iget-object v2, p0, LEvents/CEventProgram;->rhEvents:[I

    const/4 v3, 0x4

    aget v2, v2, v3

    add-int/lit8 v2, v2, 0x3

    aget v0, v0, v2

    if-eqz v0, :cond_2

    .line 1731
    :cond_0
    iget-object v2, p0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget-object v2, v2, v0

    .line 1732
    iget-object v2, v2, LEvents/CEventGroup;->evgEvents:[LEvents/CEvent;

    iget-object v3, p0, LEvents/CEventProgram;->eventPointersCnd:[S

    aget-short v3, v3, v0

    aget-object v2, v2, v3

    .line 1733
    iget-byte v3, v2, LEvents/CEvent;->evtFlags:B

    or-int/lit8 v3, v3, 0x2

    int-to-byte v3, v3

    iput-byte v3, v2, LEvents/CEvent;->evtFlags:B

    .line 1734
    iget-object v3, v2, LEvents/CEvent;->evtParams:[LParams/CParam;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    check-cast v3, LParams/PARAM_TIME;

    .line 1735
    iget v3, v3, LParams/PARAM_TIME;->timer:I

    if-le v3, v1, :cond_1

    .line 1737
    iget-byte v3, v2, LEvents/CEvent;->evtFlags:B

    and-int/lit8 v3, v3, -0x3

    int-to-byte v3, v3

    iput-byte v3, v2, LEvents/CEvent;->evtFlags:B

    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 1740
    iget-object v2, p0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    aget-object v2, v2, v0

    if-nez v2, :cond_0

    :cond_2
    return-void
.end method

.method public select_LineOfSight(IIII)I
    .locals 25
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x1",
            "y1",
            "x2",
            "y2"
        }
    .end annotation

    move-object/from16 v10, p0

    move/from16 v11, p1

    move/from16 v12, p2

    move/from16 v13, p3

    move/from16 v14, p4

    .line 2761
    iget-object v0, v10, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v15, v0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    .line 2762
    iget-object v0, v10, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v9, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 2763
    array-length v7, v15

    const/4 v8, 0x0

    const/4 v0, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v7, :cond_c

    .line 2766
    aget-object v6, v15, v5

    .line 2767
    iget v1, v6, LRunLoop/CObjInfo;->oilEventCount:I

    iget v2, v10, LEvents/CEventProgram;->rh2EventCount:I

    const/4 v3, 0x0

    if-eq v1, v2, :cond_6

    .line 2771
    iput v8, v6, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 2772
    iget v1, v10, LEvents/CEventProgram;->rh2EventCount:I

    iput v1, v6, LRunLoop/CObjInfo;->oilEventCount:I

    const/4 v4, -0x1

    .line 2773
    iput-short v4, v6, LRunLoop/CObjInfo;->oilListSelected:S

    .line 2776
    iget-boolean v1, v10, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    if-nez v1, :cond_5

    .line 2778
    iget-short v1, v6, LRunLoop/CObjInfo;->oilObject:S

    move/from16 v16, v0

    :goto_1
    if-ltz v1, :cond_4

    .line 2781
    aget-object v1, v9, v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 2786
    :cond_0
    iget-short v0, v1, LObjects/CObject;->hoFlags:S

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_3

    move/from16 v17, v5

    int-to-double v4, v11

    move-object/from16 v19, v9

    int-to-double v8, v12

    move-object/from16 v22, v6

    move/from16 v21, v7

    int-to-double v6, v13

    int-to-double v12, v14

    move-object/from16 v0, p0

    move-object/from16 v23, v1

    move-wide v1, v4

    move-object v5, v3

    const/4 v10, -0x1

    move-wide v3, v8

    move-object v8, v5

    move-object/from16 v9, v22

    move-wide v5, v6

    move-object/from16 v24, v8

    move/from16 v18, v21

    const/16 v20, 0x0

    move-wide v7, v12

    move-object v13, v9

    move-object/from16 v12, v19

    move-object/from16 v9, v23

    .line 2788
    invoke-virtual/range {v0 .. v9}, LEvents/CEventProgram;->losCompare(DDDDLObjects/CObject;)Z

    move-result v0

    if-eqz v0, :cond_2

    add-int/lit8 v16, v16, 0x1

    .line 2791
    iget v0, v13, LRunLoop/CObjInfo;->oilNumOfSelected:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v13, LRunLoop/CObjInfo;->oilNumOfSelected:I

    move-object/from16 v0, v23

    .line 2792
    iput-short v10, v0, LObjects/CObject;->hoNextSelected:S

    move-object/from16 v3, v24

    if-nez v3, :cond_1

    .line 2795
    iget-short v1, v0, LObjects/CObject;->hoNumber:S

    iput-short v1, v13, LRunLoop/CObjInfo;->oilListSelected:S

    goto :goto_2

    .line 2799
    :cond_1
    iget-short v1, v0, LObjects/CObject;->hoNumber:S

    iput-short v1, v3, LObjects/CObject;->hoNextSelected:S

    :goto_2
    move-object v3, v0

    goto :goto_3

    :cond_2
    move-object/from16 v0, v23

    move-object/from16 v3, v24

    goto :goto_3

    :cond_3
    move-object v0, v1

    move/from16 v17, v5

    move-object v13, v6

    move/from16 v18, v7

    move-object v12, v9

    const/4 v10, -0x1

    const/16 v20, 0x0

    .line 2804
    :goto_3
    iget-short v1, v0, LObjects/CObject;->hoNumNext:S

    move-object/from16 v10, p0

    move-object v9, v12

    move-object v6, v13

    move/from16 v5, v17

    move/from16 v7, v18

    const/4 v4, -0x1

    const/4 v8, 0x0

    move/from16 v12, p2

    move/from16 v13, p3

    goto :goto_1

    :cond_4
    :goto_4
    move/from16 v17, v5

    move/from16 v18, v7

    move-object v12, v9

    const/16 v20, 0x0

    move/from16 v0, v16

    goto/16 :goto_9

    :cond_5
    move/from16 v17, v5

    move/from16 v18, v7

    move-object v12, v9

    const/16 v20, 0x0

    goto/16 :goto_9

    :cond_6
    move/from16 v17, v5

    move-object v13, v6

    move/from16 v18, v7

    move-object v12, v9

    const/16 v20, 0x0

    .line 2812
    iget-short v1, v13, LRunLoop/CObjInfo;->oilListSelected:S

    move v10, v0

    move-object v9, v3

    :goto_5
    if-ltz v1, :cond_b

    .line 2815
    aget-object v7, v12, v1

    if-nez v7, :cond_7

    goto :goto_8

    .line 2820
    :cond_7
    iget-short v0, v7, LObjects/CObject;->hoFlags:S

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_a

    int-to-double v1, v11

    move/from16 v8, p2

    int-to-double v3, v8

    move/from16 v5, p3

    move-object/from16 v16, v7

    int-to-double v6, v5

    move-object/from16 v19, v9

    int-to-double v8, v14

    move-object/from16 v0, p0

    move-wide v5, v6

    move-wide v7, v8

    move-object/from16 v11, v19

    move-object/from16 v9, v16

    .line 2822
    invoke-virtual/range {v0 .. v9}, LEvents/CEventProgram;->losCompare(DDDDLObjects/CObject;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 2824
    iget v0, v13, LRunLoop/CObjInfo;->oilNumOfSelected:I

    add-int/lit8 v0, v0, -0x1

    iput v0, v13, LRunLoop/CObjInfo;->oilNumOfSelected:I

    if-nez v11, :cond_8

    move-object/from16 v0, v16

    .line 2827
    iget-short v1, v0, LObjects/CObject;->hoNextSelected:S

    iput-short v1, v13, LRunLoop/CObjInfo;->oilListSelected:S

    goto :goto_6

    :cond_8
    move-object/from16 v0, v16

    .line 2831
    iget-short v1, v0, LObjects/CObject;->hoNextSelected:S

    iput-short v1, v11, LObjects/CObject;->hoNextSelected:S

    goto :goto_6

    :cond_9
    move-object/from16 v0, v16

    add-int/lit8 v10, v10, 0x1

    move-object v9, v0

    goto :goto_7

    :cond_a
    move-object v0, v7

    move-object v11, v9

    :goto_6
    move-object v9, v11

    .line 2840
    :goto_7
    iget-short v1, v0, LObjects/CObject;->hoNextSelected:S

    move/from16 v11, p1

    goto :goto_5

    :cond_b
    :goto_8
    move v0, v10

    :goto_9
    add-int/lit8 v5, v17, 0x1

    move-object/from16 v10, p0

    move/from16 v11, p1

    move/from16 v13, p3

    move-object v9, v12

    move/from16 v7, v18

    const/4 v8, 0x0

    move/from16 v12, p2

    goto/16 :goto_0

    :cond_c
    return v0
.end method

.method public select_ZoneTypeObjects(LParams/PARAM_ZONE;S)I
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "p",
            "type"
        }
    .end annotation

    .line 2575
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    .line 2576
    iget-object v1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 2577
    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v7, v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_0
    :goto_0
    if-ge v5, v2, :cond_2

    .line 2582
    aget-object v7, v0, v5

    if-eqz p2, :cond_2

    if-eqz p2, :cond_1

    .line 2583
    iget-short v8, v7, LRunLoop/CObjInfo;->oilType:S

    if-ne p2, v8, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-ne v5, v2, :cond_3

    return v6

    :cond_3
    add-int/lit8 v5, v5, 0x1

    .line 2596
    iget v8, v7, LRunLoop/CObjInfo;->oilEventCount:I

    iget v9, p0, LEvents/CEventProgram;->rh2EventCount:I

    if-eq v8, v9, :cond_7

    .line 2600
    iput v4, v7, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 2601
    iget v8, p0, LEvents/CEventProgram;->rh2EventCount:I

    iput v8, v7, LRunLoop/CObjInfo;->oilEventCount:I

    const/4 v8, -0x1

    .line 2602
    iput-short v8, v7, LRunLoop/CObjInfo;->oilListSelected:S

    .line 2603
    iget-boolean v9, p0, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    if-nez v9, :cond_0

    .line 2605
    iget-short v9, v7, LRunLoop/CObjInfo;->oilObject:S

    move-object v10, v3

    :goto_2
    if-ltz v9, :cond_0

    .line 2608
    aget-object v9, v1, v9

    if-nez v9, :cond_4

    goto :goto_0

    .line 2613
    :cond_4
    iget-short v11, v9, LObjects/CObject;->hoFlags:S

    and-int/lit8 v11, v11, 0x1

    if-nez v11, :cond_6

    .line 2615
    invoke-virtual {p0, p1, v9}, LEvents/CEventProgram;->czaCompare(LParams/PARAM_ZONE;LObjects/CObject;)Z

    move-result v11

    if-eqz v11, :cond_6

    add-int/lit8 v6, v6, 0x1

    .line 2618
    iget v11, v7, LRunLoop/CObjInfo;->oilNumOfSelected:I

    add-int/lit8 v11, v11, 0x1

    iput v11, v7, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 2619
    iput-short v8, v9, LObjects/CObject;->hoNextSelected:S

    if-nez v10, :cond_5

    .line 2622
    iget-short v10, v9, LObjects/CObject;->hoNumber:S

    iput-short v10, v7, LRunLoop/CObjInfo;->oilListSelected:S

    goto :goto_3

    .line 2626
    :cond_5
    iget-short v11, v9, LObjects/CObject;->hoNumber:S

    iput-short v11, v10, LObjects/CObject;->hoNextSelected:S

    :goto_3
    move-object v10, v9

    .line 2631
    :cond_6
    iget-short v9, v9, LObjects/CObject;->hoNumNext:S

    goto :goto_2

    .line 2640
    :cond_7
    iget-short v8, v7, LRunLoop/CObjInfo;->oilListSelected:S

    move-object v9, v3

    :goto_4
    if-ltz v8, :cond_0

    .line 2643
    aget-object v8, v1, v8

    if-nez v8, :cond_8

    goto :goto_0

    .line 2648
    :cond_8
    iget-short v10, v8, LObjects/CObject;->hoFlags:S

    and-int/lit8 v10, v10, 0x1

    if-nez v10, :cond_b

    .line 2650
    invoke-virtual {p0, p1, v8}, LEvents/CEventProgram;->czaCompare(LParams/PARAM_ZONE;LObjects/CObject;)Z

    move-result v10

    if-nez v10, :cond_a

    .line 2652
    iget v10, v7, LRunLoop/CObjInfo;->oilNumOfSelected:I

    add-int/lit8 v10, v10, -0x1

    iput v10, v7, LRunLoop/CObjInfo;->oilNumOfSelected:I

    if-nez v9, :cond_9

    .line 2655
    iget-short v10, v8, LObjects/CObject;->hoNextSelected:S

    iput-short v10, v7, LRunLoop/CObjInfo;->oilListSelected:S

    goto :goto_5

    .line 2659
    :cond_9
    iget-short v10, v8, LObjects/CObject;->hoNextSelected:S

    iput-short v10, v9, LObjects/CObject;->hoNextSelected:S

    goto :goto_5

    :cond_a
    add-int/lit8 v6, v6, 0x1

    move-object v9, v8

    .line 2668
    :cond_b
    :goto_5
    iget-short v8, v8, LObjects/CObject;->hoNextSelected:S

    goto :goto_4
.end method

.method public unBranchPrograms()V
    .locals 1

    const/4 v0, 0x0

    .line 4409
    iput-boolean v0, p0, LEvents/CEventProgram;->bReady:Z

    const/4 v0, 0x0

    .line 4410
    iput-object v0, p0, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    .line 4411
    iput-object v0, p0, LEvents/CEventProgram;->limitBuffer:[S

    .line 4412
    iput-object v0, p0, LEvents/CEventProgram;->listPointers:[I

    .line 4413
    iput-object v0, p0, LEvents/CEventProgram;->eventPointersGroup:[LEvents/CEventGroup;

    .line 4414
    iput-object v0, p0, LEvents/CEventProgram;->eventPointersCnd:[S

    return-void
.end method

.method public wakeup(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "vk"
        }
    .end annotation

    .line 2318
    iget-boolean v0, p0, LEvents/CEventProgram;->bReady:Z

    if-nez v0, :cond_0

    return-void

    .line 2323
    :cond_0
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rh2PauseCompteur:I

    if-eqz v0, :cond_3

    .line 2325
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rh4PauseKey:I

    const/4 v1, -0x1

    const v2, -0x70003

    if-ne v0, v1, :cond_1

    .line 2327
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->resume()V

    .line 2328
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v1, v0, LRunLoop/CRun;->rhLoopCount:I

    iput v1, v0, LRunLoop/CRun;->rh4EndOfPause:I

    .line 2329
    invoke-virtual {p0, v2}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    .line 2331
    :cond_1
    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rh4PauseKey:I

    if-eqz v0, :cond_2

    iget-object v0, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rh4PauseKey:I

    if-ne v0, p1, :cond_2

    .line 2333
    iget-object p1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    invoke-virtual {p1}, LRunLoop/CRun;->resume()V

    .line 2334
    iget-object p1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    iget v0, p1, LRunLoop/CRun;->rhLoopCount:I

    iput v0, p1, LRunLoop/CRun;->rh4EndOfPause:I

    .line 2335
    invoke-virtual {p0, v2}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    :cond_2
    return-void

    .line 2340
    :cond_3
    iget-object p1, p0, LEvents/CEventProgram;->rhPtr:LRunLoop/CRun;

    const/4 v0, 0x0

    iput v0, p1, LRunLoop/CRun;->rh4TimeOut:I

    return-void
.end method
