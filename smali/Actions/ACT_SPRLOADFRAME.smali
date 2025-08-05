.class public LActions/ACT_SPRLOADFRAME;
.super LActions/CAct;
.source "ACT_SPRLOADFRAME.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 22
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 45
    iget-object v2, v1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2, v0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    .line 52
    :cond_0
    iget-object v3, v2, LObjects/CObject;->roa:LAnimations/CRAni;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, LAnimations/CRAni;->animIn(I)Z

    .line 56
    iget-object v3, v0, LActions/ACT_SPRLOADFRAME;->evtParams:[LParams/CParam;

    aget-object v3, v3, v4

    iget-short v3, v3, LParams/CParam;->code:S

    const/16 v5, 0x28

    if-ne v3, v5, :cond_1

    .line 58
    iget-object v3, v0, LActions/ACT_SPRLOADFRAME;->evtParams:[LParams/CParam;

    aget-object v3, v3, v4

    check-cast v3, LParams/PARAM_STRING;

    iget-object v3, v3, LParams/PARAM_STRING;->string:Ljava/lang/String;

    goto :goto_0

    .line 62
    :cond_1
    iget-object v3, v0, LActions/ACT_SPRLOADFRAME;->evtParams:[LParams/CParam;

    aget-object v3, v3, v4

    check-cast v3, LParams/CParamExpression;

    invoke-virtual {v1, v3}, LRunLoop/CRun;->get_EventExpressionString(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object v3

    .line 67
    :goto_0
    iget-object v4, v0, LActions/ACT_SPRLOADFRAME;->evtParams:[LParams/CParam;

    const/4 v5, 0x1

    aget-object v4, v4, v5

    iget-short v4, v4, LParams/CParam;->code:S

    const/16 v6, 0xa

    if-ne v4, v6, :cond_2

    .line 69
    iget-object v4, v0, LActions/ACT_SPRLOADFRAME;->evtParams:[LParams/CParam;

    aget-object v4, v4, v5

    check-cast v4, LParams/PARAM_SHORT;

    iget-short v4, v4, LParams/PARAM_SHORT;->value:S

    goto :goto_1

    .line 73
    :cond_2
    iget-object v4, v0, LActions/ACT_SPRLOADFRAME;->evtParams:[LParams/CParam;

    aget-object v4, v4, v5

    check-cast v4, LParams/CParamExpression;

    invoke-virtual {v1, v4}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v4

    .line 78
    :goto_1
    iget-object v6, v0, LActions/ACT_SPRLOADFRAME;->evtParams:[LParams/CParam;

    const/4 v7, 0x2

    aget-object v6, v6, v7

    iget-short v6, v6, LParams/CParam;->code:S

    const/16 v8, 0x1d

    if-ne v6, v8, :cond_3

    .line 80
    iget-object v6, v0, LActions/ACT_SPRLOADFRAME;->evtParams:[LParams/CParam;

    aget-object v6, v6, v7

    check-cast v6, LParams/PARAM_INT;

    iget v6, v6, LParams/PARAM_INT;->value:I

    invoke-virtual {v1, v6}, LRunLoop/CRun;->get_Direction(I)I

    move-result v6

    goto :goto_2

    .line 84
    :cond_3
    iget-object v6, v0, LActions/ACT_SPRLOADFRAME;->evtParams:[LParams/CParam;

    aget-object v6, v6, v7

    check-cast v6, LParams/CParamExpression;

    invoke-virtual {v1, v6}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v6

    :goto_2
    and-int/lit8 v6, v6, 0x1f

    .line 89
    iget-object v8, v0, LActions/ACT_SPRLOADFRAME;->evtParams:[LParams/CParam;

    const/4 v9, 0x3

    aget-object v8, v8, v9

    check-cast v8, LParams/CParamExpression;

    invoke-virtual {v1, v8}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v8

    .line 92
    iget-object v9, v0, LActions/ACT_SPRLOADFRAME;->evtParams:[LParams/CParam;

    const/4 v10, 0x4

    aget-object v9, v9, v10

    check-cast v9, LParams/CParamExpression;

    invoke-virtual {v1, v9}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v9

    .line 95
    iget-object v10, v0, LActions/ACT_SPRLOADFRAME;->evtParams:[LParams/CParam;

    const/4 v11, 0x5

    aget-object v10, v10, v11

    check-cast v10, LParams/CParamExpression;

    invoke-virtual {v1, v10}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v10

    .line 98
    iget-object v11, v0, LActions/ACT_SPRLOADFRAME;->evtParams:[LParams/CParam;

    const/4 v12, 0x6

    aget-object v11, v11, v12

    check-cast v11, LParams/CParamExpression;

    invoke-virtual {v1, v11}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v11

    .line 101
    iget-object v12, v0, LActions/ACT_SPRLOADFRAME;->evtParams:[LParams/CParam;

    const/4 v13, 0x7

    aget-object v12, v12, v13

    check-cast v12, LParams/CParamExpression;

    invoke-virtual {v1, v12}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v12

    .line 112
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v13

    if-eqz v13, :cond_14

    if-ltz v6, :cond_14

    const/16 v13, 0x20

    if-ge v6, v13, :cond_14

    if-gez v8, :cond_4

    goto/16 :goto_4

    .line 118
    :cond_4
    iget-object v14, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v14, v14, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-short v15, v2, LObjects/CObject;->hoOi:S

    invoke-virtual {v14, v15}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v14

    .line 119
    iget v15, v14, LOI/COI;->oiLoadFlags:I

    and-int/2addr v7, v15

    if-nez v7, :cond_5

    .line 120
    iget-object v7, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v14, v7}, LOI/COI;->loadOnCall(LApplication/CRunApp;)V

    .line 123
    :cond_5
    iget-object v7, v2, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    .line 124
    iget-object v7, v7, LOI/CObjectCommon;->ocAnimations:LAnimations/CAnimHeader;

    .line 125
    iget v15, v7, LAnimations/CAnimHeader;->ahAnimMax:I

    if-lt v4, v15, :cond_6

    return-void

    .line 129
    :cond_6
    iget-object v15, v7, LAnimations/CAnimHeader;->ahAnimExists:[B

    aget-byte v15, v15, v4

    if-nez v15, :cond_7

    return-void

    .line 133
    :cond_7
    iget-object v7, v7, LAnimations/CAnimHeader;->ahAnims:[LAnimations/CAnim;

    aget-object v4, v7, v4

    .line 136
    iget-object v7, v4, LAnimations/CAnim;->anDirs:[LAnimations/CAnimDir;

    aget-object v7, v7, v6

    if-nez v7, :cond_8

    return-void

    .line 140
    :cond_8
    iget-object v4, v4, LAnimations/CAnim;->anDirs:[LAnimations/CAnimDir;

    aget-object v4, v4, v6

    .line 143
    iget-short v6, v4, LAnimations/CAnimDir;->adNumberOfFrame:S

    if-lt v8, v6, :cond_9

    return-void

    .line 149
    :cond_9
    iget-object v6, v4, LAnimations/CAnimDir;->adFrames:[S

    aget-short v6, v6, v8

    .line 156
    :try_start_0
    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v16
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 162
    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 163
    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    if-lez v3, :cond_14

    if-gtz v7, :cond_a

    goto :goto_4

    :cond_a
    const v15, 0x186a0

    if-ne v9, v15, :cond_b

    .line 172
    div-int/lit8 v9, v3, 0x2

    :cond_b
    const v13, 0x1adb0

    if-ne v9, v13, :cond_c

    add-int/lit8 v9, v3, -0x1

    :cond_c
    if-ne v10, v15, :cond_d

    .line 180
    div-int/lit8 v10, v7, 0x2

    :cond_d
    if-ne v10, v13, :cond_e

    add-int/lit8 v10, v7, -0x1

    :cond_e
    if-ne v11, v15, :cond_f

    .line 189
    div-int/lit8 v11, v3, 0x2

    :cond_f
    if-ne v11, v13, :cond_10

    add-int/lit8 v11, v3, -0x1

    :cond_10
    if-ne v12, v15, :cond_11

    .line 197
    div-int/lit8 v12, v7, 0x2

    :cond_11
    if-ne v12, v13, :cond_12

    add-int/lit8 v12, v7, -0x1

    .line 205
    :cond_12
    iget-object v3, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v15, v3, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    int-to-short v3, v9

    int-to-short v7, v10

    int-to-short v9, v11

    int-to-short v10, v12

    const/16 v21, 0x0

    move/from16 v17, v3

    move/from16 v18, v7

    move/from16 v19, v9

    move/from16 v20, v10

    invoke-virtual/range {v15 .. v21}, LBanks/CImageBank;->addImage(Landroid/graphics/Bitmap;SSSSZ)S

    move-result v3

    .line 208
    iget-object v4, v4, LAnimations/CAnimDir;->adFrames:[S

    aput-short v3, v4, v8

    .line 211
    iget v4, v14, LOI/COI;->oiLoadFlags:I

    const/16 v7, 0x20

    or-int/2addr v4, v7

    iput v4, v14, LOI/COI;->oiLoadFlags:I

    .line 214
    iget-object v2, v2, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget-short v2, v2, LRunLoop/CObjInfo;->oilObject:S

    :goto_3
    if-ltz v2, :cond_14

    .line 217
    iget-object v4, v1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v2, v4, v2

    check-cast v2, LObjects/CActive;

    .line 218
    iget-object v4, v2, LObjects/CActive;->roc:LObjects/CRCom;

    iget-short v4, v4, LObjects/CRCom;->rcImage:S

    if-ne v4, v6, :cond_13

    .line 220
    iget-object v4, v2, LObjects/CActive;->roc:LObjects/CRCom;

    iput-short v3, v4, LObjects/CRCom;->rcImage:S

    .line 221
    iget-object v4, v2, LObjects/CActive;->roc:LObjects/CRCom;

    iput-boolean v5, v4, LObjects/CRCom;->rcChanged:Z

    .line 223
    :cond_13
    iget-short v2, v2, LObjects/CActive;->hoNumNext:S

    goto :goto_3

    :catch_0
    :cond_14
    :goto_4
    return-void
.end method
