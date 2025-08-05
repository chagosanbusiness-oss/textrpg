.class public LMovements/CMoveDefList;
.super Ljava/lang/Object;
.source "CMoveDefList.java"


# instance fields
.field public moveList:[LMovements/CMoveDef;

.field public nMovements:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public load(LServices/CFile;)V
    .locals 18
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 38
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->getFilePointer()I

    move-result v2

    int-to-long v2, v2

    .line 39
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAInt()I

    move-result v4

    iput v4, v0, LMovements/CMoveDefList;->nMovements:I

    .line 40
    new-array v4, v4, [LMovements/CMoveDef;

    iput-object v4, v0, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 42
    :goto_0
    iget v6, v0, LMovements/CMoveDefList;->nMovements:I

    if-ge v5, v6, :cond_9

    const-wide/16 v6, 0x4

    add-long/2addr v6, v2

    mul-int/lit8 v8, v5, 0x10

    int-to-long v8, v8

    add-long/2addr v6, v8

    .line 44
    invoke-virtual {v1, v6, v7}, LServices/CFile;->seek(J)V

    .line 47
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAInt()I

    move-result v6

    .line 48
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAInt()I

    move-result v7

    .line 49
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAInt()I

    move-result v8

    .line 50
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAInt()I

    move-result v9

    int-to-long v10, v8

    add-long/2addr v10, v2

    .line 53
    invoke-virtual {v1, v10, v11}, LServices/CFile;->seek(J)V

    .line 54
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAShort()S

    move-result v14

    .line 55
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAShort()S

    move-result v8

    .line 56
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readByte()B

    move-result v15

    .line 57
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readByte()B

    move-result v17

    const/4 v10, 0x2

    .line 58
    invoke-virtual {v1, v10}, LServices/CFile;->skipBytes(I)I

    .line 59
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAInt()I

    move-result v16

    const/16 v11, 0xe

    const/4 v13, 0x4

    if-eqz v8, :cond_7

    const/4 v12, 0x1

    if-eq v8, v12, :cond_6

    if-eq v8, v10, :cond_5

    const/4 v10, 0x3

    if-eq v8, v10, :cond_4

    if-eq v8, v13, :cond_3

    const/4 v10, 0x5

    if-eq v8, v10, :cond_2

    const/16 v10, 0x9

    if-eq v8, v10, :cond_1

    if-eq v8, v11, :cond_0

    goto :goto_1

    .line 92
    :cond_0
    iget-object v10, v0, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    new-instance v12, LMovements/CMoveDefExtension;

    invoke-direct {v12}, LMovements/CMoveDefExtension;-><init>()V

    aput-object v12, v10, v5

    goto :goto_1

    .line 88
    :cond_1
    iget-object v10, v0, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    new-instance v12, LMovements/CMoveDefPlatform;

    invoke-direct {v12}, LMovements/CMoveDefPlatform;-><init>()V

    aput-object v12, v10, v5

    goto :goto_1

    .line 84
    :cond_2
    iget-object v10, v0, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    new-instance v12, LMovements/CMoveDefPath;

    invoke-direct {v12}, LMovements/CMoveDefPath;-><init>()V

    aput-object v12, v10, v5

    goto :goto_1

    .line 80
    :cond_3
    iget-object v10, v0, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    new-instance v12, LMovements/CMoveDefBall;

    invoke-direct {v12}, LMovements/CMoveDefBall;-><init>()V

    aput-object v12, v10, v5

    goto :goto_1

    .line 76
    :cond_4
    iget-object v10, v0, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    new-instance v12, LMovements/CMoveDefGeneric;

    invoke-direct {v12}, LMovements/CMoveDefGeneric;-><init>()V

    aput-object v12, v10, v5

    goto :goto_1

    .line 72
    :cond_5
    iget-object v10, v0, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    new-instance v12, LMovements/CMoveDefRace;

    invoke-direct {v12}, LMovements/CMoveDefRace;-><init>()V

    aput-object v12, v10, v5

    goto :goto_1

    .line 68
    :cond_6
    iget-object v10, v0, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    new-instance v12, LMovements/CMoveDefMouse;

    invoke-direct {v12}, LMovements/CMoveDefMouse;-><init>()V

    aput-object v12, v10, v5

    goto :goto_1

    .line 64
    :cond_7
    iget-object v10, v0, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    new-instance v12, LMovements/CMoveDefStatic;

    invoke-direct {v12}, LMovements/CMoveDefStatic;-><init>()V

    aput-object v12, v10, v5

    .line 95
    :goto_1
    iget-object v10, v0, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    aget-object v12, v10, v5

    const/4 v10, 0x4

    move v13, v8

    invoke-virtual/range {v12 .. v17}, LMovements/CMoveDef;->setData(SSBIB)V

    .line 96
    iget-object v12, v0, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    aget-object v12, v12, v5

    add-int/lit8 v9, v9, -0xc

    invoke-virtual {v12, v1, v9}, LMovements/CMoveDef;->load(LServices/CFile;I)V

    if-ne v8, v11, :cond_8

    int-to-long v8, v6

    add-long/2addr v8, v2

    .line 99
    invoke-virtual {v1, v8, v9}, LServices/CFile;->seek(J)V

    .line 100
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v6

    .line 101
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    sub-int/2addr v8, v10

    invoke-virtual {v6, v4, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 102
    iget-object v8, v0, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    aget-object v8, v8, v5

    check-cast v8, LMovements/CMoveDefExtension;

    invoke-virtual {v8, v6, v7}, LMovements/CMoveDefExtension;->setModuleName(Ljava/lang/String;I)V

    :cond_8
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_9
    return-void
.end method
