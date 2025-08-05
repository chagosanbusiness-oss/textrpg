.class public LMovements/CRMvt;
.super Ljava/lang/Object;
.source "CRMvt.java"


# static fields
.field public static final EF_GOESINPLAYFIELD:S = 0x1s

.field public static final EF_GOESOUTPLAYFIELD:S = 0x2s

.field public static final EF_WRAP:S = 0x4s


# instance fields
.field public rmBouncing:Z

.field public rmEventFlags:S

.field public rmMoveFlag:Z

.field public rmMovement:LMovements/CMove;

.field public rmMvtNum:I

.field public rmReverse:I

.field public rmWrapping:B


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    const/4 v0, 0x0

    .line 38
    iput-boolean v0, p0, LMovements/CRMvt;->rmMoveFlag:Z

    .line 39
    iput v0, p0, LMovements/CRMvt;->rmReverse:I

    .line 40
    iput-boolean v0, p0, LMovements/CRMvt;->rmBouncing:Z

    .line 41
    iput-short v0, p0, LMovements/CRMvt;->rmEventFlags:S

    return-void
.end method


# virtual methods
.method public dirAtStart(LObjects/CObject;II)I
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "hoPtr",
            "dirAtStart",
            "dir"
        }
    .end annotation

    const/16 v0, 0x20

    const/4 v1, 0x0

    if-ltz p3, :cond_0

    if-lt p3, v0, :cond_4

    :cond_0
    move v3, p2

    const/4 p3, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge p3, v0, :cond_2

    shr-int/lit8 v4, v3, 0x1

    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    :cond_1
    add-int/lit8 p3, p3, 0x1

    move v3, v4

    goto :goto_0

    :cond_2
    if-nez v2, :cond_3

    const/4 p3, 0x0

    goto :goto_2

    .line 274
    :cond_3
    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    int-to-short p3, v2

    invoke-virtual {p1, p3}, LRunLoop/CRun;->random(S)I

    move-result p1

    const/4 p3, 0x0

    :goto_1
    shr-int/lit8 v0, p2, 0x1

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    add-int/lit8 p1, p1, -0x1

    if-gez p1, :cond_5

    :cond_4
    :goto_2
    return p3

    :cond_5
    add-int/lit8 p3, p3, 0x1

    move p2, v0

    goto :goto_1
.end method

.method public init(ILObjects/CObject;LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "nMove",
            "hoPtr",
            "ocPtr",
            "cob",
            "forcedType"
        }
    .end annotation

    .line 53
    iget-object v0, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    if-eqz v0, :cond_0

    .line 55
    invoke-virtual {v0}, LMovements/CMove;->kill()V

    :cond_0
    if-eqz p4, :cond_1

    .line 62
    iget-object v0, p2, LObjects/CObject;->roc:LObjects/CRCom;

    iget p4, p4, LRunLoop/CCreateObjectInfo;->cobDir:I

    iput p4, v0, LObjects/CRCom;->rcDir:I

    .line 64
    :cond_1
    iget-object p4, p2, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget-byte p4, p4, LRunLoop/CObjInfo;->oilWrap:B

    iput-byte p4, p0, LMovements/CRMvt;->rmWrapping:B

    .line 69
    iget-object p4, p2, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v0, -0x1

    iput v0, p4, LObjects/CRCom;->rcMovementType:I

    .line 70
    iget-object p4, p3, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    if-eqz p4, :cond_c

    .line 72
    iget-object p4, p3, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    iget p4, p4, LMovements/CMoveDefList;->nMovements:I

    if-ge p1, p4, :cond_c

    .line 74
    iget-object p3, p3, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    iget-object p3, p3, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    aget-object p3, p3, p1

    .line 75
    iput p1, p0, LMovements/CRMvt;->rmMvtNum:I

    if-ne p5, v0, :cond_2

    .line 78
    iget-short p5, p3, LMovements/CMoveDef;->mvType:S

    .line 80
    :cond_2
    iget-object p1, p2, LObjects/CObject;->roc:LObjects/CRCom;

    iput p5, p1, LObjects/CRCom;->rcMovementType:I

    if-eqz p5, :cond_a

    const/4 p1, 0x1

    if-eq p5, p1, :cond_9

    const/4 p1, 0x2

    if-eq p5, p1, :cond_8

    const/4 p1, 0x3

    if-eq p5, p1, :cond_7

    const/4 p1, 0x4

    if-eq p5, p1, :cond_6

    const/4 p1, 0x5

    if-eq p5, p1, :cond_5

    const/16 p1, 0x9

    if-eq p5, p1, :cond_4

    const/16 p1, 0xe

    if-eq p5, p1, :cond_3

    goto :goto_0

    .line 113
    :cond_3
    move-object p1, p3

    check-cast p1, LMovements/CMoveDefExtension;

    invoke-virtual {p0, p2, p1}, LMovements/CRMvt;->loadMvtExtension(LObjects/CObject;LMovements/CMoveDefExtension;)LMovements/CMove;

    move-result-object p1

    iput-object p1, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    if-nez p1, :cond_b

    .line 116
    new-instance p1, LMovements/CMoveStatic;

    invoke-direct {p1}, LMovements/CMoveStatic;-><init>()V

    iput-object p1, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    goto :goto_0

    .line 109
    :cond_4
    new-instance p1, LMovements/CMovePlatform;

    invoke-direct {p1}, LMovements/CMovePlatform;-><init>()V

    iput-object p1, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    goto :goto_0

    .line 105
    :cond_5
    new-instance p1, LMovements/CMovePath;

    invoke-direct {p1}, LMovements/CMovePath;-><init>()V

    iput-object p1, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    goto :goto_0

    .line 101
    :cond_6
    new-instance p1, LMovements/CMoveBall;

    invoke-direct {p1}, LMovements/CMoveBall;-><init>()V

    iput-object p1, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    goto :goto_0

    .line 97
    :cond_7
    new-instance p1, LMovements/CMoveGeneric;

    invoke-direct {p1}, LMovements/CMoveGeneric;-><init>()V

    iput-object p1, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    goto :goto_0

    .line 93
    :cond_8
    new-instance p1, LMovements/CMoveRace;

    invoke-direct {p1}, LMovements/CMoveRace;-><init>()V

    iput-object p1, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    goto :goto_0

    .line 89
    :cond_9
    new-instance p1, LMovements/CMoveMouse;

    invoke-direct {p1}, LMovements/CMoveMouse;-><init>()V

    iput-object p1, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    goto :goto_0

    .line 85
    :cond_a
    new-instance p1, LMovements/CMoveStatic;

    invoke-direct {p1}, LMovements/CMoveStatic;-><init>()V

    iput-object p1, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    .line 120
    :cond_b
    :goto_0
    iget-object p1, p2, LObjects/CObject;->roc:LObjects/CRCom;

    iget p4, p3, LMovements/CMoveDef;->mvDirAtStart:I

    iget-object p5, p2, LObjects/CObject;->roc:LObjects/CRCom;

    iget p5, p5, LObjects/CRCom;->rcDir:I

    invoke-virtual {p0, p2, p4, p5}, LMovements/CRMvt;->dirAtStart(LObjects/CObject;II)I

    move-result p4

    iput p4, p1, LObjects/CRCom;->rcDir:I

    .line 121
    iget-object p1, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {p1, p2, p3}, LMovements/CMove;->init(LObjects/CObject;LMovements/CMoveDef;)V

    .line 125
    :cond_c
    iget-object p1, p2, LObjects/CObject;->roc:LObjects/CRCom;

    iget p1, p1, LObjects/CRCom;->rcMovementType:I

    if-ne p1, v0, :cond_d

    .line 127
    iget-object p1, p2, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 p3, 0x0

    iput p3, p1, LObjects/CRCom;->rcMovementType:I

    .line 128
    new-instance p1, LMovements/CMoveStatic;

    invoke-direct {p1}, LMovements/CMoveStatic;-><init>()V

    iput-object p1, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    const/4 p4, 0x0

    .line 129
    invoke-virtual {p1, p2, p4}, LMovements/CMove;->init(LObjects/CObject;LMovements/CMoveDef;)V

    .line 130
    iget-object p1, p2, LObjects/CObject;->roc:LObjects/CRCom;

    iput p3, p1, LObjects/CRCom;->rcDir:I

    :cond_d
    return-void
.end method

.method public initSimple(LObjects/CObject;IZ)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "hoPtr",
            "forcedType",
            "bRestore"
        }
    .end annotation

    .line 161
    iget-object v0, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    if-eqz v0, :cond_0

    .line 163
    invoke-virtual {v0}, LMovements/CMove;->kill()V

    .line 165
    :cond_0
    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput p2, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v0, 0xb

    if-eq p2, v0, :cond_2

    const/16 v0, 0xd

    if-eq p2, v0, :cond_1

    goto :goto_0

    .line 174
    :cond_1
    new-instance p2, LMovements/CMoveBullet;

    invoke-direct {p2}, LMovements/CMoveBullet;-><init>()V

    iput-object p2, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    goto :goto_0

    .line 170
    :cond_2
    new-instance p2, LMovements/CMoveDisappear;

    invoke-direct {p2}, LMovements/CMoveDisappear;-><init>()V

    iput-object p2, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    .line 177
    :goto_0
    iget-object p2, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    iput-object p1, p2, LMovements/CMove;->hoPtr:LObjects/CObject;

    if-nez p3, :cond_3

    .line 180
    iget-object p2, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    const/4 p3, 0x0

    invoke-virtual {p2, p1, p3}, LMovements/CMove;->init(LObjects/CObject;LMovements/CMoveDef;)V

    :cond_3
    return-void
.end method

.method public kill(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    .line 186
    iget-object p1, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {p1}, LMovements/CMove;->kill()V

    return-void
.end method

.method public loadMvtExtension(LObjects/CObject;LMovements/CMoveDefExtension;)LMovements/CMove;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "hoPtr",
            "mvDef"
        }
    .end annotation

    .line 136
    iget-object p1, p2, LMovements/CMoveDefExtension;->moduleName:Ljava/lang/String;

    .line 137
    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x2d

    .line 138
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    :goto_0
    if-lez v0, :cond_0

    .line 141
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x5f

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 142
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public move()V
    .locals 1

    .line 191
    iget-object v0, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {v0}, LMovements/CMove;->move()V

    return-void
.end method

.method public nextMovement(LObjects/CObject;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hoPtr"
        }
    .end annotation

    .line 196
    iget-object v3, p1, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    .line 197
    iget-object v0, v3, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    if-eqz v0, :cond_1

    .line 199
    iget v0, p0, LMovements/CRMvt;->rmMvtNum:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, v3, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    iget v1, v1, LMovements/CMoveDefList;->nMovements:I

    if-ge v0, v1, :cond_1

    .line 201
    iget v0, p0, LMovements/CRMvt;->rmMvtNum:I

    add-int/lit8 v1, v0, 0x1

    const/4 v4, 0x0

    const/4 v5, -0x1

    move-object v0, p0

    move-object v2, p1

    invoke-virtual/range {v0 .. v5}, LMovements/CRMvt;->init(ILObjects/CObject;LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;I)V

    const/4 v0, 0x0

    .line 204
    iget-object v1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 205
    iget-object v0, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {v0, p1}, LRunLoop/CRun;->GetMBase(LObjects/CObject;)LRunLoop/CRunMBase;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_1

    .line 207
    invoke-virtual {v0}, LRunLoop/CRunMBase;->CreateBody()Ljava/lang/Boolean;

    :cond_1
    return-void
.end method

.method public previousMovement(LObjects/CObject;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hoPtr"
        }
    .end annotation

    .line 214
    iget-object v3, p1, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    .line 215
    iget-object v0, v3, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    if-eqz v0, :cond_1

    .line 217
    iget v0, p0, LMovements/CRMvt;->rmMvtNum:I

    add-int/lit8 v1, v0, -0x1

    if-ltz v1, :cond_1

    add-int/lit8 v1, v0, -0x1

    const/4 v4, 0x0

    const/4 v5, -0x1

    move-object v0, p0

    move-object v2, p1

    .line 219
    invoke-virtual/range {v0 .. v5}, LMovements/CRMvt;->init(ILObjects/CObject;LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;I)V

    const/4 v0, 0x0

    .line 222
    iget-object v1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 223
    iget-object v0, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {v0, p1}, LRunLoop/CRun;->GetMBase(LObjects/CObject;)LRunLoop/CRunMBase;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_1

    .line 225
    invoke-virtual {v0}, LRunLoop/CRunMBase;->CreateBody()Ljava/lang/Boolean;

    :cond_1
    return-void
.end method

.method public selectMovement(LObjects/CObject;I)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "hoPtr",
            "mvt"
        }
    .end annotation

    .line 232
    iget-object v3, p1, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    .line 233
    iget-object v0, v3, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    if-eqz v0, :cond_1

    if-ltz p2, :cond_1

    .line 235
    iget-object v0, v3, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    iget v0, v0, LMovements/CMoveDefList;->nMovements:I

    if-ge p2, v0, :cond_1

    const/4 v4, 0x0

    const/4 v5, -0x1

    move-object v0, p0

    move v1, p2

    move-object v2, p1

    .line 237
    invoke-virtual/range {v0 .. v5}, LMovements/CRMvt;->init(ILObjects/CObject;LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;I)V

    const/4 p2, 0x0

    .line 240
    iget-object v0, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 241
    iget-object p2, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {p2, p1}, LRunLoop/CRun;->GetMBase(LObjects/CObject;)LRunLoop/CRunMBase;

    move-result-object p2

    :cond_0
    if-eqz p2, :cond_1

    .line 243
    invoke-virtual {p2}, LRunLoop/CRunMBase;->CreateBody()Ljava/lang/Boolean;

    :cond_1
    return-void
.end method
