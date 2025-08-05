.class LExtensions/PDollarRecognizer;
.super Ljava/lang/Object;
.source "CRunMultipleTouch.java"


# instance fields
.field public NumPoints:I

.field public Origin:LExtensions/TPoint;

.field public PointClouds:[LExtensions/PointCloud;

.field public gestureName:Ljava/lang/String;

.field public gestureNumber:I

.field public gesturePercent:D


# direct methods
.method constructor <init>()V
    .locals 7

    .line 1299
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x20

    .line 1301
    iput v0, p0, LExtensions/PDollarRecognizer;->NumPoints:I

    .line 1302
    new-instance v0, LExtensions/TPoint;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, LExtensions/TPoint;-><init>(DDI)V

    iput-object v0, p0, LExtensions/PDollarRecognizer;->Origin:LExtensions/TPoint;

    const-wide/16 v0, 0x0

    .line 1303
    iput-wide v0, p0, LExtensions/PDollarRecognizer;->gesturePercent:D

    const/4 v0, -0x1

    .line 1304
    iput v0, p0, LExtensions/PDollarRecognizer;->gestureNumber:I

    const-string v0, ""

    .line 1305
    iput-object v0, p0, LExtensions/PDollarRecognizer;->gestureName:Ljava/lang/String;

    const/4 v0, 0x0

    new-array v0, v0, [LExtensions/PointCloud;

    .line 1306
    iput-object v0, p0, LExtensions/PDollarRecognizer;->PointClouds:[LExtensions/PointCloud;

    return-void
.end method


# virtual methods
.method public AddGesture(Ljava/lang/String;[LExtensions/TPoint;)I
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "name",
            "points"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1356
    :goto_0
    iget-object v2, p0, LExtensions/PDollarRecognizer;->PointClouds:[LExtensions/PointCloud;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 1358
    aget-object v2, v2, v1

    iget-object v2, v2, LExtensions/PointCloud;->Name:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1361
    :cond_1
    :goto_1
    iget-object v2, p0, LExtensions/PDollarRecognizer;->PointClouds:[LExtensions/PointCloud;

    array-length v3, v2

    if-ge v1, v3, :cond_2

    .line 1362
    new-instance v0, LExtensions/PointCloud;

    invoke-direct {v0, p0, p1, p2}, LExtensions/PointCloud;-><init>(LExtensions/PDollarRecognizer;Ljava/lang/String;[LExtensions/TPoint;)V

    aput-object v0, v2, v1

    goto :goto_3

    .line 1366
    :cond_2
    array-length v3, v2

    add-int/lit8 v3, v3, 0x1

    new-array v3, v3, [LExtensions/PointCloud;

    iput-object v3, p0, LExtensions/PDollarRecognizer;->PointClouds:[LExtensions/PointCloud;

    .line 1367
    :goto_2
    array-length v3, v2

    if-ge v0, v3, :cond_3

    .line 1368
    iget-object v3, p0, LExtensions/PDollarRecognizer;->PointClouds:[LExtensions/PointCloud;

    aget-object v4, v2, v0

    aput-object v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 1369
    :cond_3
    iget-object v0, p0, LExtensions/PDollarRecognizer;->PointClouds:[LExtensions/PointCloud;

    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    new-instance v3, LExtensions/PointCloud;

    invoke-direct {v3, p0, p1, p2}, LExtensions/PointCloud;-><init>(LExtensions/PDollarRecognizer;Ljava/lang/String;[LExtensions/TPoint;)V

    aput-object v3, v0, v2

    :goto_3
    return v1
.end method

.method public Centroid([LExtensions/TPoint;)LExtensions/TPoint;
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "points"
        }
    .end annotation

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move-wide v2, v0

    const/4 v4, 0x0

    .line 1496
    :goto_0
    array-length v5, p1

    if-ge v4, v5, :cond_0

    .line 1498
    aget-object v5, p1, v4

    iget-wide v5, v5, LExtensions/TPoint;->X:D

    add-double/2addr v0, v5

    .line 1499
    aget-object v5, p1, v4

    iget-wide v5, v5, LExtensions/TPoint;->Y:D

    add-double/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1501
    :cond_0
    array-length v4, p1

    int-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    div-double v7, v0, v4

    .line 1502
    array-length p1, p1

    int-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double v9, v2, v0

    .line 1503
    new-instance p1, LExtensions/TPoint;

    const/4 v11, 0x0

    move-object v6, p1

    invoke-direct/range {v6 .. v11}, LExtensions/TPoint;-><init>(DDI)V

    return-object p1
.end method

.method public ClearGestures()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [LExtensions/PointCloud;

    .line 1375
    iput-object v0, p0, LExtensions/PDollarRecognizer;->PointClouds:[LExtensions/PointCloud;

    return-void
.end method

.method public CloudDistance([LExtensions/TPoint;[LExtensions/TPoint;I)D
    .locals 17
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pts1",
            "pts2",
            "start"
        }
    .end annotation

    move-object/from16 v0, p1

    move/from16 v1, p3

    .line 1393
    array-length v2, v0

    new-array v3, v2, [Z

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 1394
    :goto_0
    array-length v6, v0

    if-ge v5, v6, :cond_0

    .line 1395
    aput-boolean v4, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    const-wide/16 v5, 0x0

    move v7, v1

    :goto_1
    const/4 v8, -0x1

    const-wide v9, 0x41cdcd6500000000L    # 1.0E9

    const/4 v11, 0x0

    :goto_2
    if-ge v11, v2, :cond_3

    .line 1404
    aget-boolean v12, v3, v11

    if-nez v12, :cond_1

    .line 1406
    aget-object v12, v0, v7

    aget-object v13, p2, v11

    move-object/from16 v14, p0

    invoke-virtual {v14, v12, v13}, LExtensions/PDollarRecognizer;->Distance(LExtensions/TPoint;LExtensions/TPoint;)D

    move-result-wide v12

    cmpg-double v15, v12, v9

    if-gez v15, :cond_2

    move v8, v11

    move-wide v9, v12

    goto :goto_3

    :cond_1
    move-object/from16 v14, p0

    :cond_2
    :goto_3
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_3
    move-object/from16 v14, p0

    const/4 v11, 0x1

    .line 1414
    aput-boolean v11, v3, v8

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    sub-int v8, v7, v1

    .line 1415
    array-length v13, v0

    add-int/2addr v8, v13

    array-length v13, v0

    rem-int/2addr v8, v13

    move-wide v15, v5

    int-to-double v4, v8

    array-length v6, v0

    int-to-double v13, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v13

    sub-double/2addr v11, v4

    mul-double v11, v11, v9

    add-double v5, v15, v11

    add-int/lit8 v7, v7, 0x1

    .line 1417
    array-length v4, v0

    rem-int/2addr v7, v4

    if-ne v7, v1, :cond_4

    return-wide v5

    :cond_4
    const/4 v4, 0x0

    goto :goto_1
.end method

.method public Distance(LExtensions/TPoint;LExtensions/TPoint;)D
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "p1",
            "p2"
        }
    .end annotation

    .line 1524
    iget-wide v0, p2, LExtensions/TPoint;->X:D

    iget-wide v2, p1, LExtensions/TPoint;->X:D

    sub-double/2addr v0, v2

    .line 1525
    iget-wide v2, p2, LExtensions/TPoint;->Y:D

    iget-wide p1, p1, LExtensions/TPoint;->Y:D

    sub-double/2addr v2, p1

    mul-double v0, v0, v0

    mul-double v2, v2, v2

    add-double/2addr v0, v2

    .line 1526
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    return-wide p1
.end method

.method public GreedyCloudMatch([LExtensions/TPoint;LExtensions/PointCloud;)D
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "points",
            "P"
        }
    .end annotation

    .line 1381
    array-length v0, p1

    int-to-double v0, v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-int v0, v0

    const-wide v1, 0x41cdcd6500000000L    # 1.0E9

    const/4 v3, 0x0

    .line 1383
    :goto_0
    array-length v4, p1

    if-ge v3, v4, :cond_0

    .line 1385
    iget-object v4, p2, LExtensions/PointCloud;->Points:[LExtensions/TPoint;

    invoke-virtual {p0, p1, v4, v3}, LExtensions/PDollarRecognizer;->CloudDistance([LExtensions/TPoint;[LExtensions/TPoint;I)D

    move-result-wide v4

    .line 1386
    iget-object v6, p2, LExtensions/PointCloud;->Points:[LExtensions/TPoint;

    invoke-virtual {p0, v6, p1, v3}, LExtensions/PDollarRecognizer;->CloudDistance([LExtensions/TPoint;[LExtensions/TPoint;I)D

    move-result-wide v6

    .line 1387
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    invoke-static {v1, v2, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    add-int/2addr v3, v0

    goto :goto_0

    :cond_0
    return-wide v1
.end method

.method public PathDistance([LExtensions/TPoint;[LExtensions/TPoint;)D
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pts1",
            "pts2"
        }
    .end annotation

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 1508
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_0

    .line 1509
    aget-object v3, p1, v2

    aget-object v4, p2, v2

    invoke-virtual {p0, v3, v4}, LExtensions/PDollarRecognizer;->Distance(LExtensions/TPoint;LExtensions/TPoint;)D

    move-result-wide v3

    add-double/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1510
    :cond_0
    array-length p1, p1

    int-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, p1

    return-wide v0
.end method

.method public PathLength([LExtensions/TPoint;)D
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "points"
        }
    .end annotation

    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    .line 1515
    :goto_0
    array-length v3, p1

    if-ge v0, v3, :cond_1

    .line 1517
    aget-object v3, p1, v0

    iget v3, v3, LExtensions/TPoint;->ID:I

    add-int/lit8 v4, v0, -0x1

    aget-object v5, p1, v4

    iget v5, v5, LExtensions/TPoint;->ID:I

    if-ne v3, v5, :cond_0

    .line 1518
    aget-object v3, p1, v4

    aget-object v4, p1, v0

    invoke-virtual {p0, v3, v4}, LExtensions/PDollarRecognizer;->Distance(LExtensions/TPoint;LExtensions/TPoint;)D

    move-result-wide v3

    add-double/2addr v1, v3

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-wide v1
.end method

.method public Recognize([LExtensions/TPoint;Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "points",
            "name"
        }
    .end annotation

    .line 1310
    iget v0, p0, LExtensions/PDollarRecognizer;->NumPoints:I

    invoke-virtual {p0, p1, v0}, LExtensions/PDollarRecognizer;->Resample([LExtensions/TPoint;I)[LExtensions/TPoint;

    move-result-object p1

    .line 1311
    invoke-virtual {p0, p1}, LExtensions/PDollarRecognizer;->Scale([LExtensions/TPoint;)[LExtensions/TPoint;

    move-result-object p1

    .line 1312
    iget-object v0, p0, LExtensions/PDollarRecognizer;->Origin:LExtensions/TPoint;

    invoke-virtual {p0, p1, v0}, LExtensions/PDollarRecognizer;->TranslateTo([LExtensions/TPoint;LExtensions/TPoint;)[LExtensions/TPoint;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, -0x1

    const-wide v2, 0x412e848000000000L    # 1000000.0

    if-nez p2, :cond_1

    const/4 p2, -0x1

    .line 1318
    :goto_0
    iget-object v4, p0, LExtensions/PDollarRecognizer;->PointClouds:[LExtensions/PointCloud;

    array-length v5, v4

    if-ge v0, v5, :cond_5

    .line 1320
    aget-object v4, v4, v0

    invoke-virtual {p0, p1, v4}, LExtensions/PDollarRecognizer;->GreedyCloudMatch([LExtensions/TPoint;LExtensions/PointCloud;)D

    move-result-wide v4

    cmpg-double v6, v4, v2

    if-gez v6, :cond_0

    move p2, v0

    move-wide v2, v4

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1330
    :cond_1
    :goto_1
    iget-object v4, p0, LExtensions/PDollarRecognizer;->PointClouds:[LExtensions/PointCloud;

    array-length v5, v4

    if-ge v0, v5, :cond_3

    .line 1332
    aget-object v4, v4, v0

    iget-object v4, v4, LExtensions/PointCloud;->Name:Ljava/lang/String;

    invoke-virtual {p2, v4}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1335
    :cond_3
    :goto_2
    iget-object p2, p0, LExtensions/PDollarRecognizer;->PointClouds:[LExtensions/PointCloud;

    array-length v4, p2

    if-ge v0, v4, :cond_4

    .line 1337
    aget-object p2, p2, v0

    invoke-virtual {p0, p1, p2}, LExtensions/PDollarRecognizer;->GreedyCloudMatch([LExtensions/TPoint;LExtensions/PointCloud;)D

    move-result-wide v2

    move p2, v0

    goto :goto_3

    :cond_4
    const/4 p2, -0x1

    :cond_5
    :goto_3
    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    sub-double/2addr v2, v4

    const-wide/high16 v4, -0x4000000000000000L    # -2.0

    div-double/2addr v2, v4

    const-wide/16 v4, 0x0

    .line 1341
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    iput-wide v2, p0, LExtensions/PDollarRecognizer;->gesturePercent:D

    const-string p1, ""

    cmpl-double v0, v2, v4

    if-lez v0, :cond_7

    .line 1344
    iput p2, p0, LExtensions/PDollarRecognizer;->gestureNumber:I

    if-ne p2, v1, :cond_6

    goto :goto_4

    .line 1345
    :cond_6
    iget-object p1, p0, LExtensions/PDollarRecognizer;->PointClouds:[LExtensions/PointCloud;

    aget-object p1, p1, p2

    iget-object p1, p1, LExtensions/PointCloud;->Name:Ljava/lang/String;

    :goto_4
    iput-object p1, p0, LExtensions/PDollarRecognizer;->gestureName:Ljava/lang/String;

    goto :goto_5

    .line 1349
    :cond_7
    iput-object p1, p0, LExtensions/PDollarRecognizer;->gestureName:Ljava/lang/String;

    .line 1350
    iput v1, p0, LExtensions/PDollarRecognizer;->gestureNumber:I

    :goto_5
    return-void
.end method

.method public Resample([LExtensions/TPoint;I)[LExtensions/TPoint;
    .locals 24
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "points",
            "n"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    .line 1423
    invoke-virtual/range {p0 .. p1}, LExtensions/PDollarRecognizer;->PathLength([LExtensions/TPoint;)D

    move-result-wide v2

    add-int/lit8 v4, v1, -0x1

    int-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v4

    const/4 v4, 0x1

    new-array v5, v4, [LExtensions/TPoint;

    const/4 v6, 0x0

    .line 1426
    aget-object v7, p1, v6

    aput-object v7, v5, v6

    move-object v8, v5

    const/4 v9, 0x1

    const-wide/16 v10, 0x0

    move-object/from16 v5, p1

    .line 1427
    :goto_0
    array-length v12, v5

    if-ge v9, v12, :cond_2

    .line 1429
    aget-object v12, v5, v9

    iget v12, v12, LExtensions/TPoint;->ID:I

    add-int/lit8 v13, v9, -0x1

    aget-object v14, v5, v13

    iget v14, v14, LExtensions/TPoint;->ID:I

    if-ne v12, v14, :cond_1

    .line 1431
    aget-object v12, v5, v13

    aget-object v14, v5, v9

    invoke-virtual {v0, v12, v14}, LExtensions/PDollarRecognizer;->Distance(LExtensions/TPoint;LExtensions/TPoint;)D

    move-result-wide v14

    add-double v16, v10, v14

    cmpl-double v12, v16, v2

    if-ltz v12, :cond_0

    .line 1434
    aget-object v12, v5, v13

    iget-wide v6, v12, LExtensions/TPoint;->X:D

    sub-double v10, v2, v10

    div-double/2addr v10, v14

    aget-object v12, v5, v9

    iget-wide v14, v12, LExtensions/TPoint;->X:D

    aget-object v12, v5, v13

    move-object/from16 p1, v5

    iget-wide v4, v12, LExtensions/TPoint;->X:D

    sub-double/2addr v14, v4

    mul-double v14, v14, v10

    add-double v19, v6, v14

    .line 1435
    aget-object v4, p1, v13

    iget-wide v4, v4, LExtensions/TPoint;->Y:D

    aget-object v6, p1, v9

    iget-wide v6, v6, LExtensions/TPoint;->Y:D

    aget-object v12, p1, v13

    iget-wide v12, v12, LExtensions/TPoint;->Y:D

    sub-double/2addr v6, v12

    mul-double v10, v10, v6

    add-double v21, v4, v10

    .line 1436
    new-instance v4, LExtensions/TPoint;

    aget-object v5, p1, v9

    iget v5, v5, LExtensions/TPoint;->ID:I

    move-object/from16 v18, v4

    move/from16 v23, v5

    invoke-direct/range {v18 .. v23}, LExtensions/TPoint;-><init>(DDI)V

    .line 1437
    array-length v5, v8

    invoke-virtual {v0, v8, v5, v4}, LExtensions/PDollarRecognizer;->insertPoint([LExtensions/TPoint;ILExtensions/TPoint;)[LExtensions/TPoint;

    move-result-object v5

    move-object/from16 v6, p1

    .line 1438
    invoke-virtual {v0, v6, v9, v4}, LExtensions/PDollarRecognizer;->insertPoint([LExtensions/TPoint;ILExtensions/TPoint;)[LExtensions/TPoint;

    move-result-object v4

    move-object v8, v5

    const-wide/16 v10, 0x0

    move-object v5, v4

    goto :goto_1

    :cond_0
    move-object v6, v5

    move-wide/from16 v10, v16

    goto :goto_1

    :cond_1
    move-object v6, v5

    :goto_1
    add-int/lit8 v9, v9, 0x1

    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    move-object v6, v5

    .line 1444
    :goto_2
    array-length v2, v8

    if-ge v2, v1, :cond_3

    .line 1445
    array-length v2, v8

    new-instance v3, LExtensions/TPoint;

    array-length v4, v6

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    aget-object v4, v6, v4

    iget-wide v10, v4, LExtensions/TPoint;->X:D

    array-length v4, v6

    sub-int/2addr v4, v5

    aget-object v4, v6, v4

    iget-wide v12, v4, LExtensions/TPoint;->Y:D

    array-length v4, v6

    sub-int/2addr v4, v5

    aget-object v4, v6, v4

    iget v14, v4, LExtensions/TPoint;->ID:I

    move-object v9, v3

    invoke-direct/range {v9 .. v14}, LExtensions/TPoint;-><init>(DDI)V

    invoke-virtual {v0, v8, v2, v3}, LExtensions/PDollarRecognizer;->insertPoint([LExtensions/TPoint;ILExtensions/TPoint;)[LExtensions/TPoint;

    move-result-object v8

    goto :goto_2

    :cond_3
    return-object v8
.end method

.method public Scale([LExtensions/TPoint;)[LExtensions/TPoint;
    .locals 18
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "points"
        }
    .end annotation

    move-object/from16 v0, p1

    const/4 v1, 0x0

    const-wide v2, -0x3e32329b00000000L    # -1.0E9

    const-wide v4, 0x41cdcd6500000000L    # 1.0E9

    move-wide v6, v4

    move-wide v8, v6

    const/4 v10, 0x0

    move-wide v4, v2

    .line 1464
    :goto_0
    array-length v11, v0

    if-ge v10, v11, :cond_0

    .line 1466
    aget-object v11, v0, v10

    iget-wide v11, v11, LExtensions/TPoint;->X:D

    invoke-static {v6, v7, v11, v12}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    .line 1467
    aget-object v11, v0, v10

    iget-wide v11, v11, LExtensions/TPoint;->Y:D

    invoke-static {v8, v9, v11, v12}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    .line 1468
    aget-object v11, v0, v10

    iget-wide v11, v11, LExtensions/TPoint;->X:D

    invoke-static {v2, v3, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    .line 1469
    aget-object v11, v0, v10

    iget-wide v11, v11, LExtensions/TPoint;->Y:D

    invoke-static {v4, v5, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_0
    sub-double/2addr v2, v6

    sub-double/2addr v4, v8

    .line 1471
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    .line 1472
    array-length v4, v0

    new-array v4, v4, [LExtensions/TPoint;

    .line 1473
    :goto_1
    array-length v5, v0

    if-ge v1, v5, :cond_1

    .line 1475
    aget-object v5, v0, v1

    iget-wide v10, v5, LExtensions/TPoint;->X:D

    sub-double/2addr v10, v6

    div-double v13, v10, v2

    .line 1476
    aget-object v5, v0, v1

    iget-wide v10, v5, LExtensions/TPoint;->Y:D

    sub-double/2addr v10, v8

    div-double v15, v10, v2

    .line 1477
    new-instance v5, LExtensions/TPoint;

    aget-object v10, v0, v1

    iget v10, v10, LExtensions/TPoint;->ID:I

    move-object v12, v5

    move/from16 v17, v10

    invoke-direct/range {v12 .. v17}, LExtensions/TPoint;-><init>(DDI)V

    aput-object v5, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-object v4
.end method

.method public TranslateTo([LExtensions/TPoint;LExtensions/TPoint;)[LExtensions/TPoint;
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "points",
            "pt"
        }
    .end annotation

    .line 1483
    invoke-virtual {p0, p1}, LExtensions/PDollarRecognizer;->Centroid([LExtensions/TPoint;)LExtensions/TPoint;

    move-result-object v0

    .line 1484
    array-length v1, p1

    new-array v1, v1, [LExtensions/TPoint;

    const/4 v2, 0x0

    .line 1485
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_0

    .line 1487
    aget-object v3, p1, v2

    iget-wide v3, v3, LExtensions/TPoint;->X:D

    iget-wide v5, p2, LExtensions/TPoint;->X:D

    add-double/2addr v3, v5

    iget-wide v5, v0, LExtensions/TPoint;->X:D

    sub-double v8, v3, v5

    .line 1488
    aget-object v3, p1, v2

    iget-wide v3, v3, LExtensions/TPoint;->Y:D

    iget-wide v5, p2, LExtensions/TPoint;->Y:D

    add-double/2addr v3, v5

    iget-wide v5, v0, LExtensions/TPoint;->Y:D

    sub-double v10, v3, v5

    .line 1489
    new-instance v3, LExtensions/TPoint;

    aget-object v4, p1, v2

    iget v12, v4, LExtensions/TPoint;->ID:I

    move-object v7, v3

    invoke-direct/range {v7 .. v12}, LExtensions/TPoint;-><init>(DDI)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public insertPoint([LExtensions/TPoint;ILExtensions/TPoint;)[LExtensions/TPoint;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "points",
            "position",
            "point"
        }
    .end annotation

    .line 1451
    array-length v0, p1

    add-int/lit8 v0, v0, 0x1

    .line 1452
    new-array v1, v0, [LExtensions/TPoint;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p2, :cond_0

    .line 1455
    aget-object v3, p1, v2

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    :goto_1
    if-le v0, p2, :cond_1

    add-int/lit8 v2, v0, -0x1

    .line 1457
    aget-object v2, p1, v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 1458
    :cond_1
    aput-object p3, v1, p2

    return-object v1
.end method
