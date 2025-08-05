.class public LExtensions/CRunMultipleTouch;
.super LExtensions/CRunExtension;
.source "CRunMultipleTouch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LExtensions/CRunMultipleTouch$MultiTouch;
    }
.end annotation


# static fields
.field public static final ACT_CLEARGESTURES:I = 0x8

.field public static final ACT_LOADINI:I = 0x6

.field public static final ACT_RECOGNIZE:I = 0x2

.field public static final ACT_RECOGNIZEG:I = 0x7

.field public static final ACT_SETRECOGNITION:I = 0x3

.field public static final ACT_SETZONE:I = 0x4

.field public static final ACT_SETZONECOORD:I = 0x5

.field public static final CND_LAST:I = 0xb

.field public static final CND_NEWGESTURE:I = 0xa

.field public static final CND_NEWPITCH:I = 0x8

.field public static final CND_NEWTOUCHOBJECT:I = 0x6

.field public static final CND_PITCHACTIVE:I = 0x9

.field public static final CND_TOUCHACTIVEOBJECT:I = 0x7

.field public static final EXP_PITCHANGLE:I = 0xd

.field public static final EXP_PITCHDISTANCE:I = 0xc

.field public static final EXP_PITCHPERCENTAGE:I = 0xe

.field public static final EXP_RECOGNIZEDNAME:I = 0xf

.field public static final EXP_RECOGNIZEDPERCENT:I = 0x10

.field public static final MTFLAG_AUTO:I = 0x2

.field public static final MTFLAG_RECOGNITION:I = 0x1

.field public static multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;


# instance fields
.field OiUnder:S

.field depth:I

.field endTouchCount:I

.field private expRet:LExpressions/CValue;

.field flags:I

.field gestureName:Ljava/lang/String;

.field gestureNumber:I

.field gesturePercent:D

.field height:I

.field hoUnder:I

.field movedTouchCount:I

.field newGestureCount:I

.field newPitchCount:I

.field newTouchCount:I

.field pitch1:I

.field pitch2:I

.field pitchDistance:I

.field recognizer:LExtensions/PDollarRecognizer;

.field touchArray:LServices/CArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "LServices/CArrayList<",
            "LServices/CArrayList<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field touchRecord:Z

.field touchXPrevious:F

.field touchYPrevious:F

.field width:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    const/4 v0, -0x1

    .line 272
    iput v0, p0, LExtensions/CRunMultipleTouch;->pitch1:I

    .line 273
    iput v0, p0, LExtensions/CRunMultipleTouch;->pitch2:I

    .line 288
    iput v0, p0, LExtensions/CRunMultipleTouch;->newTouchCount:I

    .line 289
    iput v0, p0, LExtensions/CRunMultipleTouch;->endTouchCount:I

    .line 290
    iput v0, p0, LExtensions/CRunMultipleTouch;->movedTouchCount:I

    .line 291
    iput v0, p0, LExtensions/CRunMultipleTouch;->newGestureCount:I

    return-void
.end method

.method static synthetic access$000(LExtensions/CRunMultipleTouch;)I
    .locals 0

    .line 46
    invoke-direct {p0}, LExtensions/CRunMultipleTouch;->getDistance()I

    move-result p0

    return p0
.end method

.method private actClearGestures()V
    .locals 1

    .line 974
    iget v0, p0, LExtensions/CRunMultipleTouch;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    .line 976
    invoke-direct {p0}, LExtensions/CRunMultipleTouch;->createRecognizer()V

    .line 977
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->recognizer:LExtensions/PDollarRecognizer;

    invoke-virtual {v0}, LExtensions/PDollarRecognizer;->ClearGestures()V

    :cond_0
    return-void
.end method

.method private actRecognize(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 982
    iget v0, p0, LExtensions/CRunMultipleTouch;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_2

    .line 984
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    move v1, p1

    .line 987
    :goto_0
    iget p1, p0, LExtensions/CRunMultipleTouch;->depth:I

    if-le v1, p1, :cond_1

    move v1, p1

    :cond_1
    const/4 p1, 0x0

    .line 989
    invoke-direct {p0, v1, p1}, LExtensions/CRunMultipleTouch;->recognize(ILjava/lang/String;)V

    :cond_2
    return-void
.end method

.method private actRecognizeG(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 994
    iget v0, p0, LExtensions/CRunMultipleTouch;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_2

    .line 996
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 997
    iget-object v2, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    invoke-virtual {p1, v2, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    move v1, p1

    .line 1000
    :goto_0
    iget p1, p0, LExtensions/CRunMultipleTouch;->depth:I

    if-le v1, p1, :cond_1

    move v1, p1

    .line 1002
    :cond_1
    invoke-direct {p0, v1, v0}, LExtensions/CRunMultipleTouch;->recognize(ILjava/lang/String;)V

    :cond_2
    return-void
.end method

.method private actSetRecognition(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1007
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    .line 1008
    iget-object v1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    iput p1, p0, LExtensions/CRunMultipleTouch;->depth:I

    if-eqz v0, :cond_0

    .line 1012
    iget p1, p0, LExtensions/CRunMultipleTouch;->flags:I

    or-int/2addr p1, v2

    iput p1, p0, LExtensions/CRunMultipleTouch;->flags:I

    .line 1013
    new-instance p1, LServices/CArrayList;

    invoke-direct {p1}, LServices/CArrayList;-><init>()V

    iput-object p1, p0, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    goto :goto_0

    .line 1017
    :cond_0
    iget p1, p0, LExtensions/CRunMultipleTouch;->flags:I

    and-int/lit8 p1, p1, -0x2

    iput p1, p0, LExtensions/CRunMultipleTouch;->flags:I

    const/4 p1, 0x0

    .line 1018
    iput-object p1, p0, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    :goto_0
    return-void
.end method

.method private actSetZone(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 914
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamZone(LRunLoop/CRun;I)LParams/PARAM_ZONE;

    move-result-object p1

    .line 915
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-short v1, p1, LParams/PARAM_ZONE;->x1:S

    iput v1, v0, LObjects/CExtension;->hoX:I

    .line 916
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-short v1, p1, LParams/PARAM_ZONE;->y1:S

    iput v1, v0, LObjects/CExtension;->hoY:I

    .line 917
    iget-short v0, p1, LParams/PARAM_ZONE;->x2:S

    iget-short v1, p1, LParams/PARAM_ZONE;->x1:S

    sub-int/2addr v0, v1

    iput v0, p0, LExtensions/CRunMultipleTouch;->width:I

    .line 918
    iget-short v0, p1, LParams/PARAM_ZONE;->y2:S

    iget-short p1, p1, LParams/PARAM_ZONE;->y1:S

    sub-int/2addr v0, p1

    iput v0, p0, LExtensions/CRunMultipleTouch;->height:I

    return-void
.end method

.method private actSetZoneCoords(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 922
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-object v1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v1

    iput v1, v0, LObjects/CExtension;->hoX:I

    .line 923
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-object v1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v1

    iput v1, v0, LObjects/CExtension;->hoY:I

    .line 924
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    iput v0, p0, LExtensions/CRunMultipleTouch;->width:I

    .line 925
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    const/4 v1, 0x3

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    iput p1, p0, LExtensions/CRunMultipleTouch;->height:I

    return-void
.end method

.method private addGestures([Ljava/lang/String;)V
    .locals 22
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "strings"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 378
    new-instance v2, LServices/CFuncVal;

    invoke-direct {v2}, LServices/CFuncVal;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 381
    :goto_0
    array-length v6, v1

    if-ge v4, v6, :cond_1

    .line 383
    aget-object v5, v1, v4

    const-string v6, "["

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_0

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 390
    :cond_1
    :goto_1
    array-length v6, v1

    if-lt v4, v6, :cond_2

    return-void

    .line 392
    :cond_2
    aget-object v6, v1, v4

    const-string v7, "]"

    invoke-virtual {v6, v7, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v6

    if-gez v6, :cond_3

    goto :goto_0

    .line 395
    :cond_3
    aget-object v7, v1, v4

    const/4 v8, 0x1

    invoke-virtual {v7, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    new-array v7, v3, [LExtensions/TPoint;

    add-int/lit8 v4, v4, 0x1

    const/4 v8, 0x0

    const/4 v14, 0x0

    .line 399
    :goto_2
    array-length v9, v1

    if-ge v4, v9, :cond_a

    .line 401
    aget-object v9, v1, v4

    const-string v10, "="

    invoke-virtual {v9, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-gez v9, :cond_4

    goto/16 :goto_7

    .line 405
    :cond_4
    aget-object v10, v1, v4

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v10, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v15

    const-string v13, "("

    .line 410
    invoke-virtual {v15, v13}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    const/4 v10, 0x0

    :goto_3
    if-ltz v9, :cond_5

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v9, v9, 0x1

    .line 414
    invoke-virtual {v15, v13, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v9

    goto :goto_3

    :cond_5
    if-lez v10, :cond_9

    .line 418
    invoke-direct {v0, v7, v10}, LExtensions/CRunMultipleTouch;->growPointArray([LExtensions/TPoint;I)[LExtensions/TPoint;

    move-result-object v16

    move v7, v8

    const/4 v8, 0x0

    .line 421
    :goto_4
    invoke-virtual {v15, v13, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v8

    if-gez v8, :cond_6

    goto :goto_5

    :cond_6
    const-string v9, ","

    .line 424
    invoke-virtual {v15, v9, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v9

    if-gez v9, :cond_7

    goto :goto_5

    :cond_7
    add-int/lit8 v8, v8, 0x1

    .line 428
    invoke-virtual {v15, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, LServices/CFuncVal;->parse(Ljava/lang/String;)I

    .line 429
    iget v8, v2, LServices/CFuncVal;->intValue:I

    const-string v10, ")"

    .line 430
    invoke-virtual {v15, v10, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v11

    if-gez v11, :cond_8

    :goto_5
    move/from16 v19, v4

    move v8, v7

    move-object/from16 v7, v16

    goto :goto_6

    :cond_8
    add-int/lit8 v9, v9, 0x1

    .line 433
    invoke-virtual {v15, v9, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, LServices/CFuncVal;->parse(Ljava/lang/String;)I

    .line 434
    iget v9, v2, LServices/CFuncVal;->intValue:I

    add-int/lit8 v17, v7, 0x1

    .line 436
    new-instance v18, LExtensions/TPoint;

    move/from16 v19, v4

    int-to-double v3, v8

    int-to-double v9, v9

    move-object/from16 v8, v18

    move-wide/from16 v20, v9

    move-wide v9, v3

    move v3, v11

    move-wide/from16 v11, v20

    move-object v4, v13

    move v13, v14

    invoke-direct/range {v8 .. v13}, LExtensions/TPoint;-><init>(DDI)V

    aput-object v18, v16, v7

    move v8, v3

    move-object v13, v4

    move/from16 v7, v17

    move/from16 v4, v19

    const/4 v3, 0x0

    goto :goto_4

    :cond_9
    move/from16 v19, v4

    :goto_6
    add-int/lit8 v14, v14, 0x1

    add-int/lit8 v4, v19, 0x1

    const/4 v3, 0x0

    goto/16 :goto_2

    :cond_a
    :goto_7
    move/from16 v19, v4

    .line 440
    array-length v3, v7

    const/4 v4, 0x2

    if-lt v3, v4, :cond_b

    .line 442
    iget-object v3, v0, LExtensions/CRunMultipleTouch;->recognizer:LExtensions/PDollarRecognizer;

    invoke-virtual {v3, v6, v7}, LExtensions/PDollarRecognizer;->AddGesture(Ljava/lang/String;[LExtensions/TPoint;)I

    :cond_b
    move/from16 v4, v19

    const/4 v3, 0x0

    goto/16 :goto_0
.end method

.method private cleanName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    const/16 v0, 0x5c

    .line 960
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    const/16 v0, 0x2f

    .line 963
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    :cond_0
    if-ltz v0, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 965
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 967
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method private cndEndTouch(LConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 771
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    const/4 v0, 0x1

    if-gez p1, :cond_0

    :goto_0
    const/4 p1, 0x1

    goto :goto_1

    .line 779
    :cond_0
    sget-object v2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget v2, v2, LExtensions/CRunMultipleTouch$MultiTouch;->lastEndTouch:I

    if-ne v2, p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_3

    .line 786
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-short p1, p1, LObjects/CExtension;->hoFlags:S

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_2

    return v0

    .line 790
    :cond_2
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iget v2, p0, LExtensions/CRunMultipleTouch;->endTouchCount:I

    if-ne p1, v2, :cond_3

    return v0

    :cond_3
    return v1
.end method

.method private cndMovedTouch(LConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 800
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    const/4 v0, 0x1

    if-gez p1, :cond_0

    :goto_0
    const/4 p1, 0x1

    goto :goto_1

    .line 809
    :cond_0
    sget-object v2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget v2, v2, LExtensions/CRunMultipleTouch$MultiTouch;->lastTouch:I

    if-ne v2, p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_3

    .line 816
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-short p1, p1, LObjects/CExtension;->hoFlags:S

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_2

    return v0

    .line 820
    :cond_2
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iget v2, p0, LExtensions/CRunMultipleTouch;->movedTouchCount:I

    if-ne p1, v2, :cond_3

    return v0

    :cond_3
    return v1
.end method

.method private cndNewGesture(LConditions/CCndExtension;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 830
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-short p1, p1, LObjects/CExtension;->hoFlags:S

    and-int/lit8 p1, p1, 0x2

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    return v0

    .line 834
    :cond_0
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iget v1, p0, LExtensions/CRunMultipleTouch;->newGestureCount:I

    if-ne p1, v1, :cond_1

    return v0

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private cndNewTouch(LConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 742
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    const/4 v0, 0x1

    if-gez p1, :cond_0

    :goto_0
    const/4 p1, 0x1

    goto :goto_1

    .line 750
    :cond_0
    sget-object v2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget v2, v2, LExtensions/CRunMultipleTouch$MultiTouch;->lastNewTouch:I

    if-ne v2, p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_3

    .line 757
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-short p1, p1, LObjects/CExtension;->hoFlags:S

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_2

    return v0

    .line 761
    :cond_2
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iget v2, p0, LExtensions/CRunMultipleTouch;->newTouchCount:I

    if-ne p1, v2, :cond_3

    return v0

    :cond_3
    return v1
.end method

.method private cndNewTouchObject(LConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 843
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamObject(LRunLoop/CRun;I)LParams/PARAM_OBJECT;

    move-result-object p1

    .line 844
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-short v0, v0, LObjects/CExtension;->hoFlags:S

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_1

    .line 846
    iget-short v0, p0, LExtensions/CRunMultipleTouch;->OiUnder:S

    iget-short v2, p1, LParams/PARAM_OBJECT;->oi:S

    if-eq v0, v2, :cond_0

    iget-short v0, p1, LParams/PARAM_OBJECT;->oi:S

    if-ltz v0, :cond_0

    return v1

    .line 848
    :cond_0
    iget-short p1, p1, LParams/PARAM_OBJECT;->oiList:S

    iget v0, p0, LExtensions/CRunMultipleTouch;->hoUnder:I

    invoke-direct {p0, p1, v0}, LExtensions/CRunMultipleTouch;->selectObjectByFixedValue(SI)Z

    move-result p1

    return p1

    .line 850
    :cond_1
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getEventCount()I

    move-result v0

    iget v2, p0, LExtensions/CRunMultipleTouch;->newTouchCount:I

    if-ne v0, v2, :cond_2

    .line 852
    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget v0, v0, LExtensions/CRunMultipleTouch$MultiTouch;->lastNewTouchId:I

    iget-short p1, p1, LParams/PARAM_OBJECT;->oiList:S

    invoke-direct {p0, v0, p1}, LExtensions/CRunMultipleTouch;->isActiveRoutine(IS)Z

    move-result p1

    return p1

    :cond_2
    return v1
.end method

.method private createRecognizer()V
    .locals 1

    .line 355
    iget v0, p0, LExtensions/CRunMultipleTouch;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 357
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->recognizer:LExtensions/PDollarRecognizer;

    if-nez v0, :cond_0

    .line 359
    new-instance v0, LExtensions/PDollarRecognizer;

    invoke-direct {v0}, LExtensions/PDollarRecognizer;-><init>()V

    iput-object v0, p0, LExtensions/CRunMultipleTouch;->recognizer:LExtensions/PDollarRecognizer;

    :cond_0
    return-void
.end method

.method private expPitchAngle()I
    .locals 4

    .line 1201
    iget v0, p0, LExtensions/CRunMultipleTouch;->pitch1:I

    if-ltz v0, :cond_0

    iget v0, p0, LExtensions/CRunMultipleTouch;->pitch2:I

    if-ltz v0, :cond_0

    .line 1203
    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v0, v0, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    iget v1, p0, LExtensions/CRunMultipleTouch;->pitch1:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunMultipleTouchItem;

    .line 1204
    sget-object v1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v1, v1, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    iget v2, p0, LExtensions/CRunMultipleTouch;->pitch2:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LExtensions/CRunMultipleTouchItem;

    .line 1205
    iget v2, v1, LExtensions/CRunMultipleTouchItem;->x:F

    iget v3, v0, LExtensions/CRunMultipleTouchItem;->x:F

    sub-float/2addr v2, v3

    .line 1206
    iget v1, v1, LExtensions/CRunMultipleTouchItem;->y:F

    iget v0, v0, LExtensions/CRunMultipleTouchItem;->y:F

    sub-float/2addr v1, v0

    float-to-double v0, v1

    float-to-double v2, v2

    .line 1208
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    sub-double v0, v2, v0

    rem-double/2addr v0, v2

    const-wide v2, 0x4066800000000000L    # 180.0

    mul-double v0, v0, v2

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v0, v2

    double-to-int v0, v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method private expPitchPercentage()I
    .locals 5

    .line 1190
    invoke-direct {p0}, LExtensions/CRunMultipleTouch;->getDistance()I

    move-result v0

    int-to-double v0, v0

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-ltz v4, :cond_0

    .line 1191
    iget v2, p0, LExtensions/CRunMultipleTouch;->pitchDistance:I

    if-lez v2, :cond_0

    int-to-double v2, v2

    .line 1193
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double v0, v0, v2

    double-to-int v0, v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method private getDistance()I
    .locals 4

    .line 652
    iget v0, p0, LExtensions/CRunMultipleTouch;->pitch1:I

    if-ltz v0, :cond_0

    iget v1, p0, LExtensions/CRunMultipleTouch;->pitch2:I

    if-ltz v1, :cond_0

    sget-object v1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v1, v1, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    .line 653
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget v0, p0, LExtensions/CRunMultipleTouch;->pitch2:I

    sget-object v1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v1, v1, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    .line 654
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 656
    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v0, v0, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    iget v1, p0, LExtensions/CRunMultipleTouch;->pitch1:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunMultipleTouchItem;

    .line 657
    sget-object v1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v1, v1, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    iget v2, p0, LExtensions/CRunMultipleTouch;->pitch2:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LExtensions/CRunMultipleTouchItem;

    .line 658
    iget v2, v1, LExtensions/CRunMultipleTouchItem;->x:F

    iget v3, v0, LExtensions/CRunMultipleTouchItem;->x:F

    sub-float/2addr v2, v3

    .line 659
    iget v1, v1, LExtensions/CRunMultipleTouchItem;->y:F

    iget v0, v0, LExtensions/CRunMultipleTouchItem;->y:F

    sub-float/2addr v1, v0

    mul-float v2, v2, v2

    mul-float v1, v1, v1

    add-float/2addr v2, v1

    float-to-double v0, v2

    .line 660
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-int v0, v0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method private getStrings(Ljava/lang/String;)[Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 930
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_0
    const/16 v4, 0xd

    const/16 v5, 0xa

    if-ge v2, v0, :cond_1

    .line 933
    invoke-virtual {p1, v5, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    .line 934
    invoke-virtual {p1, v4, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 935
    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v7

    add-int/lit8 v3, v3, 0x1

    .line 937
    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    if-gez v7, :cond_0

    .line 942
    :cond_1
    new-array v2, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 946
    invoke-virtual {p1, v5, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    .line 947
    invoke-virtual {p1, v4, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v7

    .line 948
    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v8

    if-gez v8, :cond_2

    .line 950
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v3

    goto :goto_1

    :cond_2
    add-int/lit8 v9, v3, 0x1

    .line 953
    invoke-virtual {p1, v1, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v3

    .line 954
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    move v3, v9

    goto :goto_0

    :cond_3
    :goto_1
    return-object v2
.end method

.method private growPointArray([LExtensions/TPoint;I)[LExtensions/TPoint;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "points",
            "size"
        }
    .end annotation

    .line 367
    array-length v0, p1

    add-int/2addr v0, p2

    new-array p2, v0, [LExtensions/TPoint;

    const/4 v0, 0x0

    .line 368
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 369
    aget-object v1, p1, v0

    aput-object v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p2
.end method

.method private isActiveRoutine(IS)Z
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "id",
            "oiList"
        }
    .end annotation

    const/4 v0, 0x0

    if-ltz p1, :cond_4

    .line 561
    sget-object v1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v1, v1, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_4

    .line 563
    sget-object v1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v1, v1, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExtensions/CRunMultipleTouchItem;

    if-eqz p1, :cond_4

    .line 564
    iget-boolean v1, p1, LExtensions/CRunMultipleTouchItem;->free:Z

    if-nez v1, :cond_4

    .line 566
    iget-object v1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-object v1, v1, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    .line 567
    iget-object v2, v1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    .line 569
    iget-object v3, v2, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 570
    iget-object v4, v2, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 571
    iget-object v5, v2, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    .line 572
    iget v6, v2, LEvents/CEventProgram;->rh2EventPosOiList:I

    .line 573
    iget v7, v2, LEvents/CEventProgram;->evtNSelectedObjects:I

    .line 578
    iget-object v8, v1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v8, p2}, LEvents/CEventProgram;->evt_FirstObject(S)LObjects/CObject;

    move-result-object p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 581
    :cond_0
    iget-object v8, v1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v8, v8, LEvents/CEventProgram;->evtNSelectedObjects:I

    .line 585
    :cond_1
    iget v9, p1, LExtensions/CRunMultipleTouchItem;->x:F

    float-to-int v9, v9

    iget v10, p1, LExtensions/CRunMultipleTouchItem;->y:F

    float-to-int v10, v10

    invoke-direct {p0, p2, v9, v10}, LExtensions/CRunMultipleTouch;->isObjectUnder(LObjects/CObject;II)Z

    move-result p2

    if-nez p2, :cond_2

    add-int/lit8 v8, v8, -0x1

    .line 588
    iget-object p2, v1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p2}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 590
    :cond_2
    iget-object p2, v1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p2}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object p2

    if-nez p2, :cond_1

    if-eqz v8, :cond_3

    const/4 p1, 0x1

    const/4 v0, 0x1

    .line 596
    :cond_3
    :goto_0
    iput-object v3, v2, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 597
    iput-object v4, v2, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 598
    iput-object v5, v2, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    .line 599
    iput v6, v2, LEvents/CEventProgram;->rh2EventPosOiList:I

    .line 600
    iput v7, v2, LEvents/CEventProgram;->evtNSelectedObjects:I

    :cond_4
    return v0
.end method

.method private isObjectUnder(LObjects/CObject;II)Z
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pHox",
            "x",
            "y"
        }
    .end annotation

    .line 525
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-object v0, v0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    .line 527
    iget v1, p1, LObjects/CObject;->hoX:I

    iget v2, p1, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v1, v2

    .line 528
    iget v2, p1, LObjects/CObject;->hoY:I

    iget v3, p1, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v2, v3

    .line 529
    iget v3, p1, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v3, v1

    .line 530
    iget v4, p1, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v4, v2

    .line 534
    iget-object v5, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v5, v5, LApplication/CRunApp;->absoluteX:I

    sub-int v9, p2, v5

    .line 535
    iget-object p2, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget p2, p2, LApplication/CRunApp;->absoluteY:I

    sub-int v10, p3, p2

    .line 537
    iget p2, v0, LRunLoop/CRun;->rhWindowX:I

    add-int/2addr p2, v9

    .line 538
    iget p3, v0, LRunLoop/CRun;->rhWindowY:I

    add-int/2addr p3, v10

    const/4 v5, 0x0

    if-lt p2, v1, :cond_2

    if-ge p2, v3, :cond_2

    if-lt p3, v2, :cond_2

    if-ge p3, v4, :cond_2

    .line 543
    iget-short p2, p1, LObjects/CObject;->hoFlags:S

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-nez p2, :cond_2

    .line 545
    iget-short p2, p1, LObjects/CObject;->hoType:S

    const/4 v1, 0x2

    if-ne p2, v1, :cond_1

    iget-object p2, p1, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget-short p2, p2, LOI/CObjectCommon;->ocFlags2:S

    and-int/lit8 p2, p2, 0x4

    if-nez p2, :cond_1

    .line 547
    iget-object v6, v0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v7, p1, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    const/4 v8, -0x1

    const/4 v11, 0x0

    invoke-virtual/range {v6 .. v11}, LSprites/CSpriteGen;->spriteCol_TestPointOne(LSprites/CSprite;SIII)LSprites/CSprite;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v5, 0x1

    :cond_0
    return v5

    :cond_1
    return p3

    :cond_2
    return v5
.end method

.method private recognize(ILjava/lang/String;)V
    .locals 17
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "depth",
            "name"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 449
    invoke-direct/range {p0 .. p0}, LExtensions/CRunMultipleTouch;->createRecognizer()V

    const/4 v1, 0x0

    new-array v2, v1, [LExtensions/TPoint;

    const/4 v9, 0x0

    :goto_0
    const/4 v10, 0x2

    move/from16 v11, p1

    if-ge v9, v11, :cond_2

    .line 456
    iget-object v3, v0, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    invoke-virtual {v3}, LServices/CArrayList;->size()I

    move-result v3

    if-lt v9, v3, :cond_0

    goto :goto_2

    .line 459
    :cond_0
    iget-object v3, v0, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    invoke-virtual {v3}, LServices/CArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v9

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v4}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, LServices/CArrayList;

    .line 460
    array-length v13, v2

    .line 461
    invoke-virtual {v12}, LServices/CArrayList;->size()I

    move-result v3

    div-int/2addr v3, v10

    invoke-direct {v0, v2, v3}, LExtensions/CRunMultipleTouch;->growPointArray([LExtensions/TPoint;I)[LExtensions/TPoint;

    move-result-object v2

    const/4 v14, 0x0

    .line 464
    :goto_1
    invoke-virtual {v12}, LServices/CArrayList;->size()I

    move-result v3

    div-int/2addr v3, v10

    if-ge v14, v3, :cond_1

    mul-int/lit8 v3, v14, 0x2

    .line 466
    invoke-virtual {v12, v3}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    add-int/lit8 v3, v3, 0x1

    .line 467
    invoke-virtual {v12, v3}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    add-int v15, v13, v14

    .line 468
    new-instance v16, LExtensions/TPoint;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-double v4, v4

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-double v6, v3

    move-object/from16 v3, v16

    move v8, v9

    invoke-direct/range {v3 .. v8}, LExtensions/TPoint;-><init>(DDI)V

    aput-object v16, v2, v15

    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 472
    :cond_2
    :goto_2
    array-length v3, v2

    if-lt v3, v10, :cond_3

    .line 474
    iget-object v3, v0, LExtensions/CRunMultipleTouch;->recognizer:LExtensions/PDollarRecognizer;

    move-object/from16 v4, p2

    invoke-virtual {v3, v2, v4}, LExtensions/PDollarRecognizer;->Recognize([LExtensions/TPoint;Ljava/lang/String;)V

    .line 475
    iget-object v2, v0, LExtensions/CRunMultipleTouch;->recognizer:LExtensions/PDollarRecognizer;

    iget v2, v2, LExtensions/PDollarRecognizer;->gestureNumber:I

    iput v2, v0, LExtensions/CRunMultipleTouch;->gestureNumber:I

    .line 476
    iget-object v2, v0, LExtensions/CRunMultipleTouch;->recognizer:LExtensions/PDollarRecognizer;

    iget-wide v2, v2, LExtensions/PDollarRecognizer;->gesturePercent:D

    iput-wide v2, v0, LExtensions/CRunMultipleTouch;->gesturePercent:D

    .line 477
    iget-object v2, v0, LExtensions/CRunMultipleTouch;->recognizer:LExtensions/PDollarRecognizer;

    iget-object v2, v2, LExtensions/PDollarRecognizer;->gestureName:Ljava/lang/String;

    iput-object v2, v0, LExtensions/CRunMultipleTouch;->gestureName:Ljava/lang/String;

    .line 478
    iget v2, v0, LExtensions/CRunMultipleTouch;->gestureNumber:I

    if-ltz v2, :cond_4

    .line 480
    iget-object v2, v0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {v2}, LObjects/CExtension;->getEventCount()I

    move-result v2

    iput v2, v0, LExtensions/CRunMultipleTouch;->newGestureCount:I

    .line 481
    iget-object v2, v0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    const/16 v3, 0xa

    invoke-virtual {v2, v3, v1}, LObjects/CExtension;->generateEvent(II)V

    goto :goto_3

    :cond_3
    const/4 v1, -0x1

    .line 486
    iput v1, v0, LExtensions/CRunMultipleTouch;->gestureNumber:I

    const-wide/16 v1, 0x0

    .line 487
    iput-wide v1, v0, LExtensions/CRunMultipleTouch;->gesturePercent:D

    const-string v1, ""

    .line 488
    iput-object v1, v0, LExtensions/CRunMultipleTouch;->gestureName:Ljava/lang/String;

    :cond_4
    :goto_3
    return-void
.end method

.method private selectObjectByFixedValue(SI)Z
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "oiList",
            "hoFV"
        }
    .end annotation

    .line 610
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-object v0, v0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    .line 611
    iget-object v1, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    .line 613
    iget-object v2, v1, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 614
    iget-object v3, v1, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 615
    iget-object v4, v1, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    .line 616
    iget v5, v1, LEvents/CEventProgram;->rh2EventPosOiList:I

    .line 617
    iget v6, v1, LEvents/CEventProgram;->evtNSelectedObjects:I

    .line 622
    iget-object v7, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v7, p1}, LEvents/CEventProgram;->evt_FirstObject(S)LObjects/CObject;

    move-result-object p1

    const/4 v7, 0x0

    if-nez p1, :cond_0

    goto :goto_0

    .line 625
    :cond_0
    iget-object v8, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v8, v8, LEvents/CEventProgram;->evtNSelectedObjects:I

    .line 629
    :cond_1
    iget-short v9, p1, LObjects/CObject;->hoCreationId:S

    shl-int/lit8 v9, v9, 0x10

    iget-short p1, p1, LObjects/CObject;->hoNumber:S

    const v10, 0xffff

    and-int/2addr p1, v10

    or-int/2addr p1, v9

    if-eq p1, p2, :cond_2

    add-int/lit8 v8, v8, -0x1

    .line 633
    iget-object p1, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p1}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 635
    :cond_2
    iget-object p1, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p1}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object p1

    if-nez p1, :cond_1

    if-eqz v8, :cond_3

    const/4 p1, 0x1

    const/4 v7, 0x1

    .line 641
    :cond_3
    :goto_0
    iput-object v2, v1, LEvents/CEventProgram;->rh2EventPrev:LObjects/CObject;

    .line 642
    iput-object v3, v1, LEvents/CEventProgram;->rh2EventPrevOiList:LRunLoop/CObjInfo;

    .line 643
    iput-object v4, v1, LEvents/CEventProgram;->rh2EventPos:LObjects/CObject;

    .line 644
    iput v5, v1, LEvents/CEventProgram;->rh2EventPosOiList:I

    .line 645
    iput v6, v1, LEvents/CEventProgram;->evtNSelectedObjects:I

    return v7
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

    :pswitch_0
    goto/16 :goto_0

    .line 907
    :pswitch_1
    invoke-direct {p0}, LExtensions/CRunMultipleTouch;->actClearGestures()V

    goto/16 :goto_0

    .line 904
    :pswitch_2
    invoke-direct {p0, p2}, LExtensions/CRunMultipleTouch;->actRecognizeG(LActions/CActExtension;)V

    goto :goto_0

    .line 898
    :pswitch_3
    invoke-direct {p0, p2}, LExtensions/CRunMultipleTouch;->actSetZoneCoords(LActions/CActExtension;)V

    goto :goto_0

    .line 895
    :pswitch_4
    invoke-direct {p0, p2}, LExtensions/CRunMultipleTouch;->actSetZone(LActions/CActExtension;)V

    goto :goto_0

    .line 892
    :pswitch_5
    invoke-direct {p0, p2}, LExtensions/CRunMultipleTouch;->actSetRecognition(LActions/CActExtension;)V

    goto :goto_0

    .line 889
    :pswitch_6
    invoke-direct {p0, p2}, LExtensions/CRunMultipleTouch;->actRecognize(LActions/CActExtension;)V

    goto :goto_0

    .line 877
    :pswitch_7
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    if-ltz p1, :cond_2

    .line 879
    sget-object v1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v1, v1, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p1, v1, :cond_0

    goto :goto_0

    .line 882
    :cond_0
    sget-object v1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v1, v1, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExtensions/CRunMultipleTouchItem;

    .line 883
    iget-object v1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    iget-object v0, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr p2, v0

    int-to-float p2, p2

    iput p2, p1, LExtensions/CRunMultipleTouchItem;->startY:F

    goto :goto_0

    .line 864
    :pswitch_8
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    if-ltz p1, :cond_2

    .line 866
    sget-object v1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v1, v1, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p1, v1, :cond_1

    goto :goto_0

    .line 869
    :cond_1
    sget-object v1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v1, v1, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExtensions/CRunMultipleTouchItem;

    .line 870
    iget-object v1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    iget-object v0, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr p2, v0

    int-to-float p2, p2

    iput p2, p1, LExtensions/CRunMultipleTouchItem;->startX:F

    :cond_2
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public callObjectConditions(II)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "x",
            "y"
        }
    .end annotation

    .line 494
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-object v0, v0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    .line 496
    new-instance v1, LServices/CArrayList;

    invoke-direct {v1}, LServices/CArrayList;-><init>()V

    .line 498
    iget v2, v0, LRunLoop/CRun;->rhNObjects:I

    .line 499
    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    array-length v3, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_2

    aget-object v6, v0, v5

    if-eqz v6, :cond_0

    add-int/lit8 v2, v2, -0x1

    .line 504
    invoke-direct {p0, v6, p1, p2}, LExtensions/CRunMultipleTouch;->isObjectUnder(LObjects/CObject;II)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 506
    invoke-virtual {v1, v6}, LServices/CArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 513
    :cond_2
    :goto_1
    invoke-virtual {v1}, LServices/CArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 515
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LObjects/CObject;

    .line 516
    iget-short v0, p2, LObjects/CObject;->hoOi:S

    iput-short v0, p0, LExtensions/CRunMultipleTouch;->OiUnder:S

    .line 517
    iget-short v0, p2, LObjects/CObject;->hoCreationId:S

    shl-int/lit8 v0, v0, 0x10

    iget-short p2, p2, LObjects/CObject;->hoNumber:S

    const v1, 0xffff

    and-int/2addr p2, v1

    or-int/2addr p2, v0

    iput p2, p0, LExtensions/CRunMultipleTouch;->hoUnder:I

    .line 518
    iget-object p2, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    const/4 v0, 0x6

    invoke-virtual {p2, v0, v4}, LObjects/CExtension;->generateEvent(II)V

    goto :goto_2

    :cond_3
    return-void
.end method

.method public condition(ILConditions/CCndExtension;)Z
    .locals 2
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

    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 734
    :pswitch_0
    invoke-direct {p0, p2}, LExtensions/CRunMultipleTouch;->cndNewGesture(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 732
    :pswitch_1
    iget p1, p0, LExtensions/CRunMultipleTouch;->pitch1:I

    if-ltz p1, :cond_0

    iget p1, p0, LExtensions/CRunMultipleTouch;->pitch2:I

    if-ltz p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 721
    :pswitch_2
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-short p1, p1, LObjects/CExtension;->hoFlags:S

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_1

    return v1

    .line 725
    :cond_1
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iget p2, p0, LExtensions/CRunMultipleTouch;->newPitchCount:I

    if-ne p1, p2, :cond_2

    return v1

    :cond_2
    return v0

    .line 718
    :pswitch_3
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    iget-object v0, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v1}, LConditions/CCndExtension;->getParamObject(LRunLoop/CRun;I)LParams/PARAM_OBJECT;

    move-result-object p2

    iget-short p2, p2, LParams/PARAM_OBJECT;->oiList:S

    invoke-direct {p0, p1, p2}, LExtensions/CRunMultipleTouch;->isActiveRoutine(IS)Z

    move-result p1

    return p1

    .line 716
    :pswitch_4
    invoke-direct {p0, p2}, LExtensions/CRunMultipleTouch;->cndNewTouchObject(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 708
    :pswitch_5
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v0}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    if-ltz p1, :cond_8

    .line 710
    sget-object p2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object p2, p2, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lt p1, p2, :cond_3

    goto :goto_0

    .line 713
    :cond_3
    sget-object p2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object p2, p2, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExtensions/CRunMultipleTouchItem;

    iget-boolean p1, p1, LExtensions/CRunMultipleTouchItem;->free:Z

    xor-int/2addr p1, v1

    return p1

    .line 704
    :pswitch_6
    invoke-direct {p0, p2}, LExtensions/CRunMultipleTouch;->cndMovedTouch(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 692
    :pswitch_7
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-short p1, p1, LObjects/CExtension;->hoFlags:S

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_4

    return v1

    .line 696
    :cond_4
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iget p2, p0, LExtensions/CRunMultipleTouch;->endTouchCount:I

    if-ne p1, p2, :cond_5

    return v1

    :cond_5
    return v0

    .line 680
    :pswitch_8
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget-short p1, p1, LObjects/CExtension;->hoFlags:S

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_6

    return v1

    .line 684
    :cond_6
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iget p2, p0, LExtensions/CRunMultipleTouch;->newTouchCount:I

    if-ne p1, p2, :cond_7

    return v1

    :cond_7
    return v0

    .line 676
    :pswitch_9
    invoke-direct {p0, p2}, LExtensions/CRunMultipleTouch;->cndEndTouch(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 672
    :pswitch_a
    invoke-direct {p0, p2}, LExtensions/CRunMultipleTouch;->cndNewTouch(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    :cond_8
    :goto_0
    return v0

    :pswitch_data_0
    .packed-switch 0x0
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

    .line 304
    iget-object p2, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    iget p3, p2, LObjects/CExtension;->hoOEFlags:I

    or-int/lit16 p3, p3, 0x6000

    iput p3, p2, LObjects/CExtension;->hoOEFlags:I

    .line 306
    sget-object p2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    if-nez p2, :cond_0

    .line 307
    new-instance p2, LExtensions/CRunMultipleTouch$MultiTouch;

    invoke-direct {p2}, LExtensions/CRunMultipleTouch$MultiTouch;-><init>()V

    sput-object p2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    .line 309
    :cond_0
    sget-object p2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object p2, p2, LExtensions/CRunMultipleTouch$MultiTouch;->objects:Ljava/util/Set;

    invoke-interface {p2, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 310
    sget-object p2, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object p2, p2, LExtensions/CRunMultipleTouch$MultiTouch;->objects:Ljava/util/Set;

    invoke-interface {p2, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 312
    :cond_1
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p2

    iput p2, p0, LExtensions/CRunMultipleTouch;->width:I

    .line 313
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p2

    iput p2, p0, LExtensions/CRunMultipleTouch;->height:I

    .line 314
    invoke-virtual {p1}, LServices/CBinaryFile;->readInt()I

    move-result p2

    iput p2, p0, LExtensions/CRunMultipleTouch;->flags:I

    .line 315
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p2

    iput p2, p0, LExtensions/CRunMultipleTouch;->depth:I

    .line 316
    invoke-virtual {p1}, LServices/CBinaryFile;->readString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, -0x1

    .line 317
    iput p2, p0, LExtensions/CRunMultipleTouch;->pitch1:I

    .line 318
    iput p2, p0, LExtensions/CRunMultipleTouch;->pitch2:I

    const/4 p3, 0x0

    .line 319
    iput-boolean p3, p0, LExtensions/CRunMultipleTouch;->touchRecord:Z

    .line 320
    iput p2, p0, LExtensions/CRunMultipleTouch;->newGestureCount:I

    iput p2, p0, LExtensions/CRunMultipleTouch;->movedTouchCount:I

    iput p2, p0, LExtensions/CRunMultipleTouch;->endTouchCount:I

    iput p2, p0, LExtensions/CRunMultipleTouch;->newTouchCount:I

    .line 321
    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iput p2, v0, LExtensions/CRunMultipleTouch$MultiTouch;->lastEndTouch:I

    .line 322
    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iput p2, v0, LExtensions/CRunMultipleTouch$MultiTouch;->lastNewTouch:I

    .line 323
    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iput p2, v0, LExtensions/CRunMultipleTouch$MultiTouch;->lastTouch:I

    .line 324
    iput p2, p0, LExtensions/CRunMultipleTouch;->newTouchCount:I

    .line 325
    iput p2, p0, LExtensions/CRunMultipleTouch;->endTouchCount:I

    .line 326
    iput p2, p0, LExtensions/CRunMultipleTouch;->movedTouchCount:I

    .line 327
    iput p2, p0, LExtensions/CRunMultipleTouch;->newGestureCount:I

    .line 329
    new-instance p2, LExpressions/CValue;

    invoke-direct {p2, p3}, LExpressions/CValue;-><init>(I)V

    iput-object p2, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    .line 331
    iget p2, p0, LExtensions/CRunMultipleTouch;->flags:I

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_2

    .line 333
    invoke-direct {p0}, LExtensions/CRunMultipleTouch;->createRecognizer()V

    .line 334
    invoke-direct {p0, p1}, LExtensions/CRunMultipleTouch;->getStrings(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunMultipleTouch;->addGestures([Ljava/lang/String;)V

    .line 335
    new-instance p1, LServices/CArrayList;

    invoke-direct {p1}, LServices/CArrayList;-><init>()V

    iput-object p1, p0, LExtensions/CRunMultipleTouch;->touchArray:LServices/CArrayList;

    :cond_2
    return p3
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

    .line 344
    sget-object p1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object p1, p1, LExtensions/CRunMultipleTouch$MultiTouch;->objects:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public expression(I)LExpressions/CValue;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 1179
    :pswitch_0
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    iget-wide v0, p0, LExtensions/CRunMultipleTouch;->gesturePercent:D

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double v0, v0, v2

    double-to-int v0, v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1180
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1176
    :pswitch_1
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunMultipleTouch;->gestureName:Ljava/lang/String;

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1177
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1173
    :pswitch_2
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    invoke-direct {p0}, LExtensions/CRunMultipleTouch;->expPitchPercentage()I

    move-result v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1174
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1170
    :pswitch_3
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    invoke-direct {p0}, LExtensions/CRunMultipleTouch;->expPitchAngle()I

    move-result v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1171
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1167
    :pswitch_4
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    invoke-direct {p0}, LExtensions/CRunMultipleTouch;->getDistance()I

    move-result v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1168
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1149
    :pswitch_5
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    if-ltz p1, :cond_9

    .line 1151
    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v0, v0, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto/16 :goto_0

    .line 1154
    :cond_0
    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v0, v0, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExtensions/CRunMultipleTouchItem;

    if-nez p1, :cond_1

    goto/16 :goto_0

    .line 1159
    :cond_1
    iget v0, p1, LExtensions/CRunMultipleTouchItem;->dragX:F

    iget v1, p1, LExtensions/CRunMultipleTouchItem;->startX:F

    sub-float/2addr v0, v1

    .line 1160
    iget v1, p1, LExtensions/CRunMultipleTouchItem;->dragY:F

    iget p1, p1, LExtensions/CRunMultipleTouchItem;->startY:F

    sub-float/2addr v1, p1

    .line 1162
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    mul-float v0, v0, v0

    mul-float v1, v1, v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v1, v0

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1163
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1131
    :pswitch_6
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p0, p1}, LExtensions/CRunMultipleTouch;->getTouchParam(LObjects/CExtension;)LExtensions/CRunMultipleTouchItem;

    move-result-object p1

    .line 1132
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    if-eqz p1, :cond_2

    .line 1135
    iget v0, p1, LExtensions/CRunMultipleTouchItem;->dragX:F

    iget v1, p1, LExtensions/CRunMultipleTouchItem;->startX:F

    sub-float/2addr v0, v1

    .line 1136
    iget v1, p1, LExtensions/CRunMultipleTouchItem;->dragY:F

    iget p1, p1, LExtensions/CRunMultipleTouchItem;->startY:F

    sub-float/2addr v1, p1

    float-to-double v1, v1

    float-to-double v3, v0

    .line 1138
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    sub-double v0, v2, v0

    rem-double/2addr v0, v2

    const-wide v2, 0x4066800000000000L    # 180.0

    mul-double v0, v0, v2

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v0, v2

    .line 1140
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v0, v1}, LExpressions/CValue;->forceDouble(D)V

    .line 1141
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1143
    :cond_2
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1120
    :pswitch_7
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p0, p1}, LExtensions/CRunMultipleTouch;->getTouchParam(LObjects/CExtension;)LExtensions/CRunMultipleTouchItem;

    move-result-object p1

    if-nez p1, :cond_3

    goto/16 :goto_0

    .line 1125
    :cond_3
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    iget v1, p1, LExtensions/CRunMultipleTouchItem;->dragY:F

    iget p1, p1, LExtensions/CRunMultipleTouchItem;->startY:F

    sub-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    .line 1126
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1109
    :pswitch_8
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p0, p1}, LExtensions/CRunMultipleTouch;->getTouchParam(LObjects/CExtension;)LExtensions/CRunMultipleTouchItem;

    move-result-object p1

    if-nez p1, :cond_4

    goto/16 :goto_0

    .line 1114
    :cond_4
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    iget v1, p1, LExtensions/CRunMultipleTouchItem;->dragX:F

    iget p1, p1, LExtensions/CRunMultipleTouchItem;->startX:F

    sub-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    .line 1115
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1098
    :pswitch_9
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p0, p1}, LExtensions/CRunMultipleTouch;->getTouchParam(LObjects/CExtension;)LExtensions/CRunMultipleTouchItem;

    move-result-object p1

    if-nez p1, :cond_5

    goto/16 :goto_0

    .line 1103
    :cond_5
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    iget p1, p1, LExtensions/CRunMultipleTouchItem;->startY:F

    iget-object v1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowY:I

    int-to-float v1, v1

    add-float/2addr p1, v1

    iget-object v1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->absoluteY:I

    int-to-float v1, v1

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    .line 1104
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1087
    :pswitch_a
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p0, p1}, LExtensions/CRunMultipleTouch;->getTouchParam(LObjects/CExtension;)LExtensions/CRunMultipleTouchItem;

    move-result-object p1

    if-nez p1, :cond_6

    goto/16 :goto_0

    .line 1092
    :cond_6
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    iget p1, p1, LExtensions/CRunMultipleTouchItem;->startX:F

    iget-object v1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowX:I

    int-to-float v1, v1

    add-float/2addr p1, v1

    iget-object v1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->absoluteX:I

    int-to-float v1, v1

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    .line 1093
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1082
    :pswitch_b
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget v0, v0, LExtensions/CRunMultipleTouch$MultiTouch;->lastEndTouch:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1083
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1078
    :pswitch_c
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget v0, v0, LExtensions/CRunMultipleTouch$MultiTouch;->lastNewTouch:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1079
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1068
    :pswitch_d
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p0, p1}, LExtensions/CRunMultipleTouch;->getTouchParam(LObjects/CExtension;)LExtensions/CRunMultipleTouchItem;

    move-result-object p1

    if-nez p1, :cond_7

    goto :goto_0

    .line 1073
    :cond_7
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    iget p1, p1, LExtensions/CRunMultipleTouchItem;->y:F

    iget-object v1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowY:I

    int-to-float v1, v1

    add-float/2addr p1, v1

    iget-object v1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->absoluteY:I

    int-to-float v1, v1

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    .line 1074
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1057
    :pswitch_e
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->ho:LObjects/CExtension;

    invoke-virtual {p0, p1}, LExtensions/CRunMultipleTouch;->getTouchParam(LObjects/CExtension;)LExtensions/CRunMultipleTouchItem;

    move-result-object p1

    if-nez p1, :cond_8

    goto :goto_0

    .line 1062
    :cond_8
    iget-object v0, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    iget p1, p1, LExtensions/CRunMultipleTouchItem;->x:F

    iget-object v1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowX:I

    int-to-float v1, v1

    add-float/2addr p1, v1

    iget-object v1, p0, LExtensions/CRunMultipleTouch;->rh:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->absoluteX:I

    int-to-float v1, v1

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    .line 1063
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1052
    :pswitch_f
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget v0, v0, LExtensions/CRunMultipleTouch$MultiTouch;->lastTouch:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1053
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1048
    :pswitch_10
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget v0, v0, LExtensions/CRunMultipleTouch$MultiTouch;->touchCount:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1049
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    .line 1183
    :cond_9
    :goto_0
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1184
    iget-object p1, p0, LExtensions/CRunMultipleTouch;->expRet:LExpressions/CValue;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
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

    const/16 v0, 0xb

    return v0
.end method

.method public getTouchParam(LObjects/CExtension;)LExtensions/CRunMultipleTouchItem;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ho"
        }
    .end annotation

    .line 1029
    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    const/4 v0, 0x0

    if-gez p1, :cond_0

    return-object v0

    .line 1034
    :cond_0
    sget-object v1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v1, v1, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    sget-object v1, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v1, v1, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1035
    sget-object v0, LExtensions/CRunMultipleTouch;->multiTouch:LExtensions/CRunMultipleTouch$MultiTouch;

    iget-object v0, v0, LExtensions/CRunMultipleTouch$MultiTouch;->touches:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExtensions/CRunMultipleTouchItem;

    return-object p1

    :cond_1
    return-object v0
.end method

.method public handleRunObject()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
