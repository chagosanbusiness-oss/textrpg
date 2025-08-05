.class public LObjects/CCounter;
.super LObjects/CObject;
.source "CCounter.java"


# instance fields
.field public displayFlags:I

.field public rsBoxCx:I

.field public rsBoxCy:I

.field public rsColor1:I

.field public rsColor2:I

.field public rsFlags:S

.field public rsFont:S

.field public rsHidden:B

.field public rsMaxi:I

.field public rsMaxiDouble:D

.field public rsMini:I

.field public rsMiniDouble:D

.field public rsOldFrame:S

.field public rsValue:LExpressions/CValue;

.field textSurface:LOpenGL/CTextSurface;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, LObjects/CObject;-><init>()V

    return-void
.end method


# virtual methods
.method public cpt_Add(LExpressions/CValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pValue"
        }
    .end annotation

    .line 569
    invoke-virtual {p1}, LExpressions/CValue;->getType()B

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getType()B

    move-result v0

    if-nez v0, :cond_0

    .line 571
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->convertToDouble()V

    .line 572
    invoke-virtual {p0}, LObjects/CCounter;->display()V

    .line 573
    iget-object v0, p0, LObjects/CCounter;->roc:LObjects/CRCom;

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    .line 576
    :cond_0
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getType()B

    move-result v0

    if-nez v0, :cond_3

    .line 579
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    add-int/2addr v0, p1

    .line 580
    iget p1, p0, LObjects/CCounter;->rsMini:I

    if-ge v0, p1, :cond_1

    move v0, p1

    .line 584
    :cond_1
    iget p1, p0, LObjects/CCounter;->rsMaxi:I

    if-le v0, p1, :cond_2

    move v0, p1

    .line 588
    :cond_2
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    if-eq v0, p1, :cond_6

    .line 590
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 591
    invoke-virtual {p0}, LObjects/CCounter;->modif()V

    goto :goto_0

    .line 597
    :cond_3
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getDouble()D

    move-result-wide v0

    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide v2

    add-double/2addr v0, v2

    .line 598
    iget-wide v2, p0, LObjects/CCounter;->rsMiniDouble:D

    cmpg-double p1, v0, v2

    if-gez p1, :cond_4

    move-wide v0, v2

    .line 602
    :cond_4
    iget-wide v2, p0, LObjects/CCounter;->rsMaxiDouble:D

    cmpl-double p1, v0, v2

    if-lez p1, :cond_5

    move-wide v0, v2

    .line 606
    :cond_5
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide v2

    cmpl-double p1, v0, v2

    if-eqz p1, :cond_6

    .line 608
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1, v0, v1}, LExpressions/CValue;->forceDouble(D)V

    .line 609
    invoke-virtual {p0}, LObjects/CCounter;->modif()V

    :cond_6
    :goto_0
    return-void
.end method

.method public cpt_Change(LExpressions/CValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pValue"
        }
    .end annotation

    .line 520
    invoke-virtual {p1}, LExpressions/CValue;->getType()B

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getType()B

    move-result v0

    if-nez v0, :cond_0

    .line 522
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->convertToDouble()V

    .line 523
    invoke-virtual {p0}, LObjects/CCounter;->display()V

    .line 524
    iget-object v0, p0, LObjects/CCounter;->roc:LObjects/CRCom;

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    .line 527
    :cond_0
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getType()B

    move-result v0

    if-nez v0, :cond_3

    .line 530
    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    .line 531
    iget v0, p0, LObjects/CCounter;->rsMini:I

    if-ge p1, v0, :cond_1

    move p1, v0

    .line 535
    :cond_1
    iget v0, p0, LObjects/CCounter;->rsMaxi:I

    if-le p1, v0, :cond_2

    move p1, v0

    .line 539
    :cond_2
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    if-eq p1, v0, :cond_6

    .line 541
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    .line 542
    invoke-virtual {p0}, LObjects/CCounter;->modif()V

    goto :goto_0

    .line 548
    :cond_3
    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide v0

    .line 549
    iget-wide v2, p0, LObjects/CCounter;->rsMiniDouble:D

    cmpg-double p1, v0, v2

    if-gez p1, :cond_4

    move-wide v0, v2

    .line 553
    :cond_4
    iget-wide v2, p0, LObjects/CCounter;->rsMaxiDouble:D

    cmpl-double p1, v0, v2

    if-lez p1, :cond_5

    move-wide v0, v2

    .line 557
    :cond_5
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide v2

    cmpl-double p1, v0, v2

    if-eqz p1, :cond_6

    .line 559
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1, v0, v1}, LExpressions/CValue;->forceDouble(D)V

    .line 560
    invoke-virtual {p0}, LObjects/CCounter;->modif()V

    :cond_6
    :goto_0
    return-void
.end method

.method public cpt_GetColor1()I
    .locals 1

    .line 810
    iget v0, p0, LObjects/CCounter;->rsColor1:I

    invoke-static {v0}, LServices/CServices;->swapRGB(I)I

    move-result v0

    return v0
.end method

.method public cpt_GetColor2()I
    .locals 1

    .line 817
    iget v0, p0, LObjects/CCounter;->rsColor2:I

    invoke-static {v0}, LServices/CServices;->swapRGB(I)I

    move-result v0

    return v0
.end method

.method public cpt_GetMax()LExpressions/CValue;
    .locals 3

    .line 794
    new-instance v0, LExpressions/CValue;

    invoke-direct {v0}, LExpressions/CValue;-><init>()V

    .line 795
    iget-object v1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    iget-byte v1, v1, LExpressions/CValue;->type:B

    if-nez v1, :cond_0

    .line 797
    iget v1, p0, LObjects/CCounter;->rsMaxi:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    goto :goto_0

    .line 801
    :cond_0
    iget-wide v1, p0, LObjects/CCounter;->rsMaxiDouble:D

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    :goto_0
    return-object v0
.end method

.method public cpt_GetMin()LExpressions/CValue;
    .locals 3

    .line 778
    new-instance v0, LExpressions/CValue;

    invoke-direct {v0}, LExpressions/CValue;-><init>()V

    .line 779
    iget-object v1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    iget-byte v1, v1, LExpressions/CValue;->type:B

    if-nez v1, :cond_0

    .line 781
    iget v1, p0, LObjects/CCounter;->rsMini:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    goto :goto_0

    .line 785
    :cond_0
    iget-wide v1, p0, LObjects/CCounter;->rsMiniDouble:D

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    :goto_0
    return-object v0
.end method

.method public cpt_GetValue()LExpressions/CValue;
    .locals 1

    .line 771
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    return-object v0
.end method

.method public cpt_SetColor1(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rgb"
        }
    .end annotation

    .line 753
    iput p1, p0, LObjects/CCounter;->rsColor1:I

    .line 754
    invoke-virtual {p0}, LObjects/CCounter;->display()V

    .line 755
    iget-object p1, p0, LObjects/CCounter;->roc:LObjects/CRCom;

    const/4 v0, 0x1

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    return-void
.end method

.method public cpt_SetColor2(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rgb"
        }
    .end annotation

    .line 762
    iput p1, p0, LObjects/CCounter;->rsColor2:I

    .line 763
    invoke-virtual {p0}, LObjects/CCounter;->display()V

    .line 764
    iget-object p1, p0, LObjects/CCounter;->roc:LObjects/CRCom;

    const/4 v0, 0x1

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    return-void
.end method

.method public cpt_SetMax(LExpressions/CValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 710
    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result v0

    iput v0, p0, LObjects/CCounter;->rsMaxi:I

    .line 711
    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide v0

    iput-wide v0, p0, LObjects/CCounter;->rsMaxiDouble:D

    .line 713
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1}, LExpressions/CValue;->getType()B

    move-result p1

    if-nez p1, :cond_2

    .line 715
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    .line 716
    iget v0, p0, LObjects/CCounter;->rsMini:I

    if-ge p1, v0, :cond_0

    move p1, v0

    .line 720
    :cond_0
    iget v0, p0, LObjects/CCounter;->rsMaxi:I

    if-le p1, v0, :cond_1

    move p1, v0

    .line 724
    :cond_1
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    if-eq p1, v0, :cond_5

    .line 726
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    .line 727
    invoke-virtual {p0}, LObjects/CCounter;->modif()V

    goto :goto_0

    .line 732
    :cond_2
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide v0

    .line 733
    iget-wide v2, p0, LObjects/CCounter;->rsMiniDouble:D

    cmpg-double p1, v0, v2

    if-gez p1, :cond_3

    move-wide v0, v2

    .line 737
    :cond_3
    iget-wide v2, p0, LObjects/CCounter;->rsMaxiDouble:D

    cmpl-double p1, v0, v2

    if-lez p1, :cond_4

    move-wide v0, v2

    .line 741
    :cond_4
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide v2

    cmpl-double p1, v0, v2

    if-eqz p1, :cond_5

    .line 743
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1, v0, v1}, LExpressions/CValue;->forceDouble(D)V

    .line 744
    invoke-virtual {p0}, LObjects/CCounter;->modif()V

    :cond_5
    :goto_0
    return-void
.end method

.method public cpt_SetMin(LExpressions/CValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 667
    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result v0

    iput v0, p0, LObjects/CCounter;->rsMini:I

    .line 668
    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide v0

    iput-wide v0, p0, LObjects/CCounter;->rsMiniDouble:D

    .line 670
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1}, LExpressions/CValue;->getType()B

    move-result p1

    if-nez p1, :cond_2

    .line 672
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    .line 673
    iget v0, p0, LObjects/CCounter;->rsMini:I

    if-ge p1, v0, :cond_0

    move p1, v0

    .line 677
    :cond_0
    iget v0, p0, LObjects/CCounter;->rsMaxi:I

    if-le p1, v0, :cond_1

    move p1, v0

    .line 681
    :cond_1
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    if-eq p1, v0, :cond_5

    .line 683
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    .line 684
    invoke-virtual {p0}, LObjects/CCounter;->modif()V

    goto :goto_0

    .line 689
    :cond_2
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide v0

    .line 690
    iget-wide v2, p0, LObjects/CCounter;->rsMiniDouble:D

    cmpg-double p1, v0, v2

    if-gez p1, :cond_3

    move-wide v0, v2

    .line 694
    :cond_3
    iget-wide v2, p0, LObjects/CCounter;->rsMaxiDouble:D

    cmpl-double p1, v0, v2

    if-lez p1, :cond_4

    move-wide v0, v2

    .line 698
    :cond_4
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide v2

    cmpl-double p1, v0, v2

    if-eqz p1, :cond_5

    .line 700
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1, v0, v1}, LExpressions/CValue;->forceDouble(D)V

    .line 701
    invoke-virtual {p0}, LObjects/CCounter;->modif()V

    :cond_5
    :goto_0
    return-void
.end method

.method public cpt_Sub(LExpressions/CValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pValue"
        }
    .end annotation

    .line 618
    invoke-virtual {p1}, LExpressions/CValue;->getType()B

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getType()B

    move-result v0

    if-nez v0, :cond_0

    .line 620
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->convertToDouble()V

    .line 621
    invoke-virtual {p0}, LObjects/CCounter;->display()V

    .line 622
    iget-object v0, p0, LObjects/CCounter;->roc:LObjects/CRCom;

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    .line 625
    :cond_0
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getType()B

    move-result v0

    if-nez v0, :cond_3

    .line 628
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    sub-int/2addr v0, p1

    .line 629
    iget p1, p0, LObjects/CCounter;->rsMini:I

    if-ge v0, p1, :cond_1

    move v0, p1

    .line 633
    :cond_1
    iget p1, p0, LObjects/CCounter;->rsMaxi:I

    if-le v0, p1, :cond_2

    move v0, p1

    .line 637
    :cond_2
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    if-eq v0, p1, :cond_6

    .line 639
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 640
    invoke-virtual {p0}, LObjects/CCounter;->modif()V

    goto :goto_0

    .line 646
    :cond_3
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getDouble()D

    move-result-wide v0

    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide v2

    sub-double/2addr v0, v2

    .line 647
    iget-wide v2, p0, LObjects/CCounter;->rsMiniDouble:D

    cmpg-double p1, v0, v2

    if-gez p1, :cond_4

    move-wide v0, v2

    .line 651
    :cond_4
    iget-wide v2, p0, LObjects/CCounter;->rsMaxiDouble:D

    cmpl-double p1, v0, v2

    if-lez p1, :cond_5

    move-wide v0, v2

    .line 655
    :cond_5
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide v2

    cmpl-double p1, v0, v2

    if-eqz p1, :cond_6

    .line 657
    iget-object p1, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {p1, v0, v1}, LExpressions/CValue;->forceDouble(D)V

    .line 658
    invoke-virtual {p0}, LObjects/CCounter;->modif()V

    :cond_6
    :goto_0
    return-void
.end method

.method public display()V
    .locals 1

    .line 125
    iget-object v0, p0, LObjects/CCounter;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->displayRoutine()V

    return-void
.end method

.method public draw()V
    .locals 18

    move-object/from16 v1, p0

    .line 341
    iget-object v0, v1, LObjects/CCounter;->hoCommon:LOI/CObjectCommon;

    iget-object v0, v0, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    if-nez v0, :cond_0

    return-void

    .line 345
    :cond_0
    iget-object v0, v1, LObjects/CCounter;->hoCommon:LOI/CObjectCommon;

    iget-object v0, v0, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 346
    iget-object v2, v1, LObjects/CCounter;->ros:LSprites/CRSpr;

    iget v2, v2, LSprites/CRSpr;->rsEffect:I

    .line 347
    iget-object v3, v1, LObjects/CCounter;->ros:LSprites/CRSpr;

    iget v12, v3, LSprites/CRSpr;->rsEffectParam:I

    .line 348
    iget-object v3, v1, LObjects/CCounter;->ros:LSprites/CRSpr;

    iget v11, v3, LSprites/CRSpr;->rsEffectShader:I

    const-wide/16 v3, 0x0

    .line 352
    iget-object v5, v1, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v5}, LExpressions/CValue;->getType()B

    move-result v5

    if-nez v5, :cond_1

    .line 354
    iget-object v5, v1, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v5}, LExpressions/CValue;->getInt()I

    move-result v5

    goto :goto_0

    .line 358
    :cond_1
    iget-object v3, v1, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v3}, LExpressions/CValue;->getDouble()D

    move-result-wide v3

    double-to-int v5, v3

    .line 368
    :goto_0
    iget v6, v1, LObjects/CCounter;->rsColor1:I

    .line 370
    iget-short v7, v0, LOI/CDefCounters;->odDisplayType:S

    const/4 v13, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eq v7, v9, :cond_e

    const/4 v10, 0x2

    if-eq v7, v10, :cond_7

    const/4 v14, 0x3

    if-eq v7, v14, :cond_7

    const/4 v6, 0x4

    if-eq v7, v6, :cond_5

    const/4 v6, 0x5

    if-eq v7, v6, :cond_2

    goto/16 :goto_b

    .line 481
    :cond_2
    iget-object v6, v1, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v6}, LExpressions/CValue;->getType()B

    move-result v6

    if-nez v6, :cond_3

    .line 483
    iget v3, v1, LObjects/CCounter;->displayFlags:I

    invoke-static {v5, v3}, LServices/CServices;->intToString(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 487
    :cond_3
    iget v5, v1, LObjects/CCounter;->displayFlags:I

    invoke-static {v3, v4, v5}, LServices/CServices;->doubleToString(DI)Ljava/lang/String;

    move-result-object v3

    :goto_1
    move-object v5, v3

    .line 491
    iget-short v3, v1, LObjects/CCounter;->rsFont:S

    if-ne v3, v13, :cond_4

    .line 494
    iget-short v3, v0, LOI/CDefCounters;->odFont:S

    .line 496
    :cond_4
    iget-object v0, v1, LObjects/CCounter;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v0, v3}, LBanks/CFontBank;->getFontFromHandle(S)LBanks/CFont;

    move-result-object v0

    .line 498
    sget-short v3, LServices/CServices;->DT_RIGHT:S

    sget-short v4, LServices/CServices;->DT_VCENTER:S

    or-int/2addr v3, v4

    sget-short v4, LServices/CServices;->DT_SINGLELINE:S

    or-int/2addr v3, v4

    int-to-short v6, v3

    .line 500
    iget-object v3, v1, LObjects/CCounter;->hoRect:LServices/CRect;

    iget v3, v3, LServices/CRect;->bottom:I

    iget-object v4, v1, LObjects/CCounter;->hoRect:LServices/CRect;

    iget v4, v4, LServices/CRect;->top:I

    sub-int/2addr v3, v4

    if-eqz v3, :cond_18

    .line 502
    iget-object v4, v1, LObjects/CCounter;->textSurface:LOpenGL/CTextSurface;

    iget v7, v1, LObjects/CCounter;->rsColor1:I

    invoke-virtual {v0}, LBanks/CFont;->getFontInfo()LServices/CFontInfo;

    move-result-object v8

    const/4 v9, 0x1

    invoke-virtual/range {v4 .. v9}, LOpenGL/CTextSurface;->setText(Ljava/lang/String;SILServices/CFontInfo;Z)Z

    .line 503
    iget-object v0, v1, LObjects/CCounter;->textSurface:LOpenGL/CTextSurface;

    iget-object v3, v1, LObjects/CCounter;->hoRect:LServices/CRect;

    iget v3, v3, LServices/CRect;->left:I

    iget-object v4, v1, LObjects/CCounter;->hoRect:LServices/CRect;

    iget v4, v4, LServices/CRect;->top:I

    invoke-virtual {v0, v3, v4, v2, v12}, LOpenGL/CTextSurface;->draw(IIII)V

    goto/16 :goto_b

    .line 374
    :cond_5
    iget-short v3, v1, LObjects/CCounter;->rsOldFrame:S

    iget-object v4, v0, LOI/CDefCounters;->frames:[S

    array-length v4, v4

    if-gt v3, v4, :cond_18

    iget-short v3, v1, LObjects/CCounter;->rsOldFrame:S

    if-gez v3, :cond_6

    goto/16 :goto_b

    .line 377
    :cond_6
    iget-object v3, v1, LObjects/CCounter;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v0, v0, LOI/CDefCounters;->frames:[S

    iget-short v4, v1, LObjects/CCounter;->rsOldFrame:S

    aget-short v4, v0, v4

    iget-object v0, v1, LObjects/CCounter;->hoRect:LServices/CRect;

    iget v5, v0, LServices/CRect;->left:I

    iget-object v0, v1, LObjects/CCounter;->hoRect:LServices/CRect;

    iget v6, v0, LServices/CRect;->top:I

    const/4 v7, 0x0

    move v8, v2

    move v9, v12

    move v10, v11

    invoke-virtual/range {v3 .. v10}, LSprites/CSpriteGen;->pasteSpriteEffect(SIIIIII)V

    goto/16 :goto_b

    .line 382
    :cond_7
    iget v3, v1, LObjects/CCounter;->rsBoxCx:I

    .line 383
    iget-short v4, v0, LOI/CDefCounters;->odDisplayType:S

    if-ne v4, v10, :cond_8

    .line 385
    iget v3, v1, LObjects/CCounter;->rsBoxCy:I

    .line 389
    :cond_8
    iget-short v4, v0, LOI/CDefCounters;->ocFillType:S

    if-ne v4, v10, :cond_a

    .line 391
    iget v4, v1, LObjects/CCounter;->rsColor1:I

    .line 392
    iget v5, v1, LObjects/CCounter;->rsColor2:I

    .line 393
    invoke-static {v5}, LServices/CServices;->getRValueJava(I)I

    move-result v6

    invoke-static {v4}, LServices/CServices;->getRValueJava(I)I

    move-result v7

    sub-int/2addr v6, v7

    .line 394
    iget-short v7, v1, LObjects/CCounter;->rsOldFrame:S

    mul-int v6, v6, v7

    div-int/2addr v6, v3

    invoke-static {v4}, LServices/CServices;->getRValueJava(I)I

    move-result v7

    add-int/2addr v6, v7

    and-int/lit16 v6, v6, 0xff

    .line 395
    invoke-static {v5}, LServices/CServices;->getGValueJava(I)I

    move-result v7

    invoke-static {v4}, LServices/CServices;->getGValueJava(I)I

    move-result v11

    sub-int/2addr v7, v11

    .line 396
    iget-short v11, v1, LObjects/CCounter;->rsOldFrame:S

    mul-int v7, v7, v11

    div-int/2addr v7, v3

    invoke-static {v4}, LServices/CServices;->getGValueJava(I)I

    move-result v11

    add-int/2addr v7, v11

    and-int/lit16 v7, v7, 0xff

    .line 397
    invoke-static {v5}, LServices/CServices;->getBValueJava(I)I

    move-result v5

    invoke-static {v4}, LServices/CServices;->getBValueJava(I)I

    move-result v11

    sub-int/2addr v5, v11

    .line 398
    iget-short v11, v1, LObjects/CCounter;->rsOldFrame:S

    mul-int v5, v5, v11

    div-int/2addr v5, v3

    invoke-static {v4}, LServices/CServices;->getBValueJava(I)I

    move-result v3

    add-int/2addr v5, v3

    and-int/lit16 v3, v5, 0xff

    .line 399
    invoke-static {v6, v7, v3}, LServices/CServices;->RGBJava(III)I

    move-result v3

    .line 401
    iget-short v5, v0, LOI/CDefCounters;->odDisplayFlags:S

    and-int/lit16 v5, v5, 0x100

    if-eqz v5, :cond_9

    move v11, v3

    move v13, v4

    goto :goto_2

    :cond_9
    move v13, v3

    move v11, v4

    goto :goto_2

    :cond_a
    move v11, v6

    const/4 v13, 0x0

    .line 410
    :goto_2
    iget-object v3, v1, LObjects/CCounter;->hoRect:LServices/CRect;

    iget v3, v3, LServices/CRect;->right:I

    iget-object v4, v1, LObjects/CCounter;->hoRect:LServices/CRect;

    iget v4, v4, LServices/CRect;->left:I

    sub-int v6, v3, v4

    .line 411
    iget-object v3, v1, LObjects/CCounter;->hoRect:LServices/CRect;

    iget v3, v3, LServices/CRect;->bottom:I

    iget-object v4, v1, LObjects/CCounter;->hoRect:LServices/CRect;

    iget v4, v4, LServices/CRect;->top:I

    sub-int v7, v3, v4

    .line 412
    iget-object v3, v1, LObjects/CCounter;->hoRect:LServices/CRect;

    iget v4, v3, LServices/CRect;->left:I

    .line 413
    iget-object v3, v1, LObjects/CCounter;->hoRect:LServices/CRect;

    iget v5, v3, LServices/CRect;->top:I

    .line 414
    sget-object v14, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    monitor-enter v14

    .line 416
    :try_start_0
    iget-short v3, v0, LOI/CDefCounters;->ocFillType:S

    if-eq v3, v9, :cond_d

    if-eq v3, v10, :cond_b

    goto :goto_4

    .line 422
    :cond_b
    sget-object v3, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v0, v0, LOI/CDefCounters;->ocGradientFlags:I

    if-eqz v0, :cond_c

    const/4 v10, 0x1

    goto :goto_3

    :cond_c
    const/4 v10, 0x0

    :goto_3
    move v8, v11

    move v9, v13

    move v11, v2

    .line 423
    invoke-virtual/range {v3 .. v12}, LOpenGL/GLRenderer;->renderGradient(IIIIIIZII)V

    goto :goto_4

    .line 419
    :cond_d
    sget-object v3, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    move v8, v11

    move v9, v2

    move v10, v12

    invoke-virtual/range {v3 .. v10}, LOpenGL/GLRenderer;->fillZone(IIIIIII)V

    .line 428
    :goto_4
    monitor-exit v14

    goto/16 :goto_b

    :catchall_0
    move-exception v0

    monitor-exit v14
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 432
    :cond_e
    iget-object v6, v1, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v6}, LExpressions/CValue;->getType()B

    move-result v6

    if-nez v6, :cond_f

    .line 434
    iget v3, v1, LObjects/CCounter;->displayFlags:I

    invoke-static {v5, v3}, LServices/CServices;->intToString(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    .line 438
    :cond_f
    iget v5, v1, LObjects/CCounter;->displayFlags:I

    invoke-static {v3, v4, v5}, LServices/CServices;->doubleToString(DI)Ljava/lang/String;

    move-result-object v3

    :goto_5
    move-object v14, v3

    .line 441
    iget-object v3, v1, LObjects/CCounter;->hoRect:LServices/CRect;

    iget v3, v3, LServices/CRect;->left:I

    .line 442
    iget-object v4, v1, LObjects/CCounter;->hoRect:LServices/CRect;

    iget v15, v4, LServices/CRect;->top:I

    move/from16 v16, v3

    const/4 v10, 0x0

    .line 446
    :goto_6
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v10, v3, :cond_18

    .line 448
    invoke-virtual {v14, v10}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_10

    .line 452
    iget-object v3, v0, LOI/CDefCounters;->frames:[S

    const/16 v4, 0xa

    aget-short v3, v3, v4

    :goto_7
    move v9, v3

    goto :goto_9

    :cond_10
    const/16 v4, 0x2e

    if-ne v3, v4, :cond_11

    .line 456
    iget-object v3, v0, LOI/CDefCounters;->frames:[S

    const/16 v4, 0xc

    aget-short v3, v3, v4

    goto :goto_7

    :cond_11
    const/16 v4, 0x2b

    if-ne v3, v4, :cond_12

    .line 460
    iget-object v3, v0, LOI/CDefCounters;->frames:[S

    const/16 v4, 0xb

    aget-short v3, v3, v4

    goto :goto_7

    :cond_12
    const/16 v4, 0x65

    if-eq v3, v4, :cond_15

    const/16 v4, 0x45

    if-ne v3, v4, :cond_13

    goto :goto_8

    :cond_13
    const/16 v4, 0x30

    if-lt v3, v4, :cond_14

    const/16 v4, 0x39

    if-gt v3, v4, :cond_14

    .line 468
    iget-object v4, v0, LOI/CDefCounters;->frames:[S

    add-int/lit8 v3, v3, -0x30

    aget-short v3, v4, v3

    goto :goto_7

    :cond_14
    const/4 v9, -0x1

    goto :goto_9

    .line 464
    :cond_15
    :goto_8
    iget-object v3, v0, LOI/CDefCounters;->frames:[S

    const/16 v4, 0xd

    aget-short v3, v3, v4

    goto :goto_7

    :goto_9
    if-eq v9, v13, :cond_16

    .line 472
    iget-object v3, v1, LObjects/CCounter;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    const/4 v7, 0x0

    move v4, v9

    move/from16 v5, v16

    move v6, v15

    move v8, v2

    move v13, v9

    move v9, v12

    move/from16 v17, v10

    move v10, v11

    invoke-virtual/range {v3 .. v10}, LSprites/CSpriteGen;->pasteSpriteEffect(SIIIIII)V

    .line 473
    iget-object v3, v1, LObjects/CCounter;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v3, v13}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v3

    if-eqz v3, :cond_17

    .line 475
    invoke-virtual {v3}, LBanks/CImage;->getWidth()I

    move-result v3

    add-int v16, v16, v3

    goto :goto_a

    :cond_16
    move/from16 v17, v10

    :cond_17
    :goto_a
    add-int/lit8 v10, v17, 0x1

    const/4 v13, -0x1

    goto :goto_6

    :cond_18
    :goto_b
    return-void
.end method

.method public getCollisionMask(I)LSprites/CMask;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flags"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public getFont()LServices/CFontInfo;
    .locals 3

    .line 824
    iget-object v0, p0, LObjects/CCounter;->hoCommon:LOI/CObjectCommon;

    iget-object v0, v0, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 825
    iget-short v1, v0, LOI/CDefCounters;->odDisplayType:S

    const/4 v2, 0x5

    if-ne v1, v2, :cond_1

    .line 827
    iget-short v1, p0, LObjects/CCounter;->rsFont:S

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    .line 830
    iget-short v1, v0, LOI/CDefCounters;->odFont:S

    .line 832
    :cond_0
    iget-object v0, p0, LObjects/CCounter;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v0, v1}, LBanks/CFontBank;->getFontInfoFromHandle(S)LServices/CFontInfo;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getFontColor()I
    .locals 1

    .line 859
    iget v0, p0, LObjects/CCounter;->rsColor1:I

    return v0
.end method

.method public getZoneInfos()V
    .locals 15

    const/4 v0, 0x1

    .line 139
    iput v0, p0, LObjects/CCounter;->hoImgHeight:I

    iput v0, p0, LObjects/CCounter;->hoImgWidth:I

    .line 140
    iget-object v1, p0, LObjects/CCounter;->hoCommon:LOI/CObjectCommon;

    iget-object v1, v1, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    if-nez v1, :cond_0

    return-void

    .line 144
    :cond_0
    iget-object v1, p0, LObjects/CCounter;->hoCommon:LOI/CObjectCommon;

    iget-object v1, v1, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    const-wide/16 v2, 0x0

    .line 148
    iget-object v4, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v4}, LExpressions/CValue;->getType()B

    move-result v4

    if-nez v4, :cond_1

    .line 150
    iget-object v4, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v4}, LExpressions/CValue;->getInt()I

    move-result v4

    goto :goto_0

    .line 154
    :cond_1
    iget-object v2, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v2}, LExpressions/CValue;->getDouble()D

    move-result-wide v2

    double-to-int v4, v2

    .line 161
    :goto_0
    iget-short v5, v1, LOI/CDefCounters;->odDisplayType:S

    const/4 v6, 0x0

    if-eq v5, v0, :cond_f

    const/4 v7, 0x3

    const/4 v8, 0x2

    if-eq v5, v8, :cond_9

    if-eq v5, v7, :cond_9

    const/4 v7, 0x4

    const/4 v8, -0x1

    if-eq v5, v7, :cond_6

    const/4 v7, 0x5

    if-eq v5, v7, :cond_2

    .line 331
    iput v0, p0, LObjects/CCounter;->hoImgHeight:I

    iput v0, p0, LObjects/CCounter;->hoImgWidth:I

    goto/16 :goto_8

    .line 282
    :cond_2
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getType()B

    move-result v0

    if-nez v0, :cond_3

    .line 284
    iget v0, p0, LObjects/CCounter;->displayFlags:I

    invoke-static {v4, v0}, LServices/CServices;->intToString(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 288
    :cond_3
    iget v0, p0, LObjects/CCounter;->displayFlags:I

    invoke-static {v2, v3, v0}, LServices/CServices;->doubleToString(DI)Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v10, v0

    .line 292
    new-instance v0, LServices/CRect;

    invoke-direct {v0}, LServices/CRect;-><init>()V

    .line 294
    iget v2, p0, LObjects/CCounter;->hoX:I

    iget-object v3, p0, LObjects/CCounter;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v2, v3

    iput v2, v0, LServices/CRect;->left:I

    .line 295
    iget v2, p0, LObjects/CCounter;->hoY:I

    iget-object v3, p0, LObjects/CCounter;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v2, v3

    iput v2, v0, LServices/CRect;->top:I

    .line 296
    iget v2, v0, LServices/CRect;->left:I

    iget v3, p0, LObjects/CCounter;->rsBoxCx:I

    add-int/2addr v2, v3

    iput v2, v0, LServices/CRect;->right:I

    .line 297
    iget v2, v0, LServices/CRect;->top:I

    iget v3, p0, LObjects/CCounter;->rsBoxCy:I

    add-int/2addr v2, v3

    iput v2, v0, LServices/CRect;->bottom:I

    .line 298
    iget v2, v0, LServices/CRect;->right:I

    iget v3, v0, LServices/CRect;->left:I

    sub-int/2addr v2, v3

    int-to-short v2, v2

    iput v2, p0, LObjects/CCounter;->hoImgWidth:I

    .line 299
    iget v2, v0, LServices/CRect;->bottom:I

    iget v3, v0, LServices/CRect;->top:I

    sub-int/2addr v2, v3

    int-to-short v2, v2

    iput v2, p0, LObjects/CCounter;->hoImgHeight:I

    .line 300
    iput v6, p0, LObjects/CCounter;->hoImgYSpot:I

    iput v6, p0, LObjects/CCounter;->hoImgXSpot:I

    .line 303
    iget-short v2, p0, LObjects/CCounter;->rsFont:S

    if-ne v2, v8, :cond_4

    .line 306
    iget-short v2, v1, LOI/CDefCounters;->odFont:S

    .line 308
    :cond_4
    iget-object v1, p0, LObjects/CCounter;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v1, v2}, LBanks/CFontBank;->getFontFromHandle(S)LBanks/CFont;

    move-result-object v1

    .line 312
    sget-short v2, LServices/CServices;->DT_RIGHT:S

    sget-short v3, LServices/CServices;->DT_VCENTER:S

    or-int/2addr v2, v3

    sget-short v3, LServices/CServices;->DT_SINGLELINE:S

    or-int/2addr v2, v3

    int-to-short v11, v2

    .line 313
    iget v2, v0, LServices/CRect;->right:I

    .line 315
    new-instance v3, LServices/CRect;

    invoke-direct {v3}, LServices/CRect;-><init>()V

    .line 316
    invoke-virtual {v3, v0}, LServices/CRect;->copyRect(LServices/CRect;)V

    .line 317
    iget-object v9, p0, LObjects/CCounter;->textSurface:LOpenGL/CTextSurface;

    invoke-virtual {v1}, LBanks/CFont;->getFontInfo()LServices/CFontInfo;

    move-result-object v12

    const/4 v14, -0x1

    move-object v13, v3

    invoke-virtual/range {v9 .. v14}, LOpenGL/CTextSurface;->measureText(Ljava/lang/String;SLServices/CFontInfo;LServices/CRect;I)V

    .line 318
    iget v1, v3, LServices/CRect;->bottom:I

    iget v4, v3, LServices/CRect;->top:I

    sub-int/2addr v1, v4

    .line 319
    iput v2, v0, LServices/CRect;->right:I

    if-eqz v1, :cond_19

    .line 322
    iget v0, v3, LServices/CRect;->right:I

    iget v2, v3, LServices/CRect;->left:I

    sub-int/2addr v0, v2

    int-to-short v0, v0

    iput v0, p0, LObjects/CCounter;->hoImgWidth:I

    iput v0, p0, LObjects/CCounter;->hoImgXSpot:I

    .line 323
    iget v0, p0, LObjects/CCounter;->hoImgHeight:I

    if-ge v0, v1, :cond_5

    int-to-short v0, v1

    .line 325
    iput v0, p0, LObjects/CCounter;->hoImgHeight:I

    .line 327
    :cond_5
    iget v0, p0, LObjects/CCounter;->hoImgHeight:I

    iput v0, p0, LObjects/CCounter;->hoImgYSpot:I

    goto/16 :goto_8

    .line 164
    :cond_6
    iget-short v2, v1, LOI/CDefCounters;->nFrames:S

    add-int/2addr v2, v8

    .line 166
    iget v3, p0, LObjects/CCounter;->rsMaxi:I

    iget v5, p0, LObjects/CCounter;->rsMini:I

    if-gt v3, v5, :cond_7

    .line 168
    iput-short v6, p0, LObjects/CCounter;->rsOldFrame:S

    goto :goto_2

    :cond_7
    sub-int/2addr v4, v5

    mul-int v4, v4, v2

    sub-int/2addr v3, v5

    .line 172
    div-int/2addr v4, v3

    int-to-short v2, v4

    iput-short v2, p0, LObjects/CCounter;->rsOldFrame:S

    .line 173
    iget-short v3, v1, LOI/CDefCounters;->nFrames:S

    if-lt v2, v3, :cond_8

    .line 174
    iget-short v2, v1, LOI/CDefCounters;->nFrames:S

    sub-int/2addr v2, v0

    int-to-short v0, v2

    iput-short v0, p0, LObjects/CCounter;->rsOldFrame:S

    .line 176
    :cond_8
    :goto_2
    iget-object v0, v1, LOI/CDefCounters;->frames:[S

    iget-short v1, p0, LObjects/CCounter;->rsOldFrame:S

    aget-short v0, v0, v1

    .line 177
    iget-object v1, p0, LObjects/CCounter;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v1, v0}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 179
    invoke-virtual {v0}, LBanks/CImage;->getWidth()I

    move-result v1

    iput v1, p0, LObjects/CCounter;->hoImgWidth:I

    iput v1, p0, LObjects/CCounter;->rsBoxCx:I

    .line 180
    invoke-virtual {v0}, LBanks/CImage;->getHeight()I

    move-result v1

    iput v1, p0, LObjects/CCounter;->hoImgHeight:I

    iput v1, p0, LObjects/CCounter;->rsBoxCy:I

    .line 181
    invoke-virtual {v0}, LBanks/CImage;->getXSpot()I

    move-result v1

    iput v1, p0, LObjects/CCounter;->hoImgXSpot:I

    .line 182
    invoke-virtual {v0}, LBanks/CImage;->getYSpot()I

    move-result v0

    iput v0, p0, LObjects/CCounter;->hoImgYSpot:I

    goto/16 :goto_8

    .line 188
    :cond_9
    iget v0, p0, LObjects/CCounter;->rsBoxCx:I

    .line 189
    iget-short v2, v1, LOI/CDefCounters;->odDisplayType:S

    if-ne v2, v8, :cond_a

    .line 191
    iget v0, p0, LObjects/CCounter;->rsBoxCy:I

    .line 193
    :cond_a
    iget v2, p0, LObjects/CCounter;->rsMaxi:I

    iget v3, p0, LObjects/CCounter;->rsMini:I

    if-gt v2, v3, :cond_b

    .line 195
    iput-short v6, p0, LObjects/CCounter;->rsOldFrame:S

    goto :goto_3

    :cond_b
    sub-int/2addr v4, v3

    mul-int v4, v4, v0

    sub-int/2addr v2, v3

    .line 199
    div-int/2addr v4, v2

    int-to-short v0, v4

    iput-short v0, p0, LObjects/CCounter;->rsOldFrame:S

    .line 201
    :goto_3
    iget-short v0, v1, LOI/CDefCounters;->odDisplayType:S

    if-ne v0, v7, :cond_d

    .line 203
    iput v6, p0, LObjects/CCounter;->hoImgYSpot:I

    .line 204
    iget v0, p0, LObjects/CCounter;->rsBoxCy:I

    iput v0, p0, LObjects/CCounter;->hoImgHeight:I

    .line 205
    iget-short v0, p0, LObjects/CCounter;->rsOldFrame:S

    iput v0, p0, LObjects/CCounter;->hoImgWidth:I

    .line 206
    iget-short v0, v1, LOI/CDefCounters;->odDisplayFlags:S

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_c

    .line 208
    iget-short v0, p0, LObjects/CCounter;->rsOldFrame:S

    iget v1, p0, LObjects/CCounter;->rsBoxCx:I

    sub-int/2addr v0, v1

    iput v0, p0, LObjects/CCounter;->hoImgXSpot:I

    goto/16 :goto_8

    .line 212
    :cond_c
    iput v6, p0, LObjects/CCounter;->hoImgXSpot:I

    goto/16 :goto_8

    .line 217
    :cond_d
    iput v6, p0, LObjects/CCounter;->hoImgXSpot:I

    .line 218
    iget v0, p0, LObjects/CCounter;->rsBoxCx:I

    iput v0, p0, LObjects/CCounter;->hoImgWidth:I

    .line 219
    iget-short v0, p0, LObjects/CCounter;->rsOldFrame:S

    iput v0, p0, LObjects/CCounter;->hoImgHeight:I

    .line 220
    iget-short v0, v1, LOI/CDefCounters;->odDisplayFlags:S

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_e

    .line 222
    iget-short v0, p0, LObjects/CCounter;->rsOldFrame:S

    iget v1, p0, LObjects/CCounter;->rsBoxCy:I

    sub-int/2addr v0, v1

    iput v0, p0, LObjects/CCounter;->hoImgYSpot:I

    goto/16 :goto_8

    .line 226
    :cond_e
    iput v6, p0, LObjects/CCounter;->hoImgYSpot:I

    goto/16 :goto_8

    .line 232
    :cond_f
    iget-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-virtual {v0}, LExpressions/CValue;->getType()B

    move-result v0

    if-nez v0, :cond_10

    .line 234
    iget v0, p0, LObjects/CCounter;->displayFlags:I

    invoke-static {v4, v0}, LServices/CServices;->intToString(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    .line 238
    :cond_10
    iget v0, p0, LObjects/CCounter;->displayFlags:I

    invoke-static {v2, v3, v0}, LServices/CServices;->doubleToString(DI)Ljava/lang/String;

    move-result-object v0

    :goto_4
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 244
    :goto_5
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v2, v5, :cond_18

    .line 246
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v7, 0x2d

    if-ne v5, v7, :cond_11

    .line 250
    iget-object v5, v1, LOI/CDefCounters;->frames:[S

    const/16 v7, 0xa

    aget-short v5, v5, v7

    goto :goto_7

    :cond_11
    const/16 v7, 0x2e

    if-ne v5, v7, :cond_12

    .line 254
    iget-object v5, v1, LOI/CDefCounters;->frames:[S

    const/16 v7, 0xc

    aget-short v5, v5, v7

    goto :goto_7

    :cond_12
    const/16 v7, 0x2b

    if-ne v5, v7, :cond_13

    .line 258
    iget-object v5, v1, LOI/CDefCounters;->frames:[S

    const/16 v7, 0xb

    aget-short v5, v5, v7

    goto :goto_7

    :cond_13
    const/16 v7, 0x65

    if-eq v5, v7, :cond_16

    const/16 v7, 0x45

    if-ne v5, v7, :cond_14

    goto :goto_6

    :cond_14
    const/16 v7, 0x30

    if-lt v5, v7, :cond_15

    const/16 v7, 0x39

    if-gt v5, v7, :cond_15

    .line 266
    iget-object v7, v1, LOI/CDefCounters;->frames:[S

    add-int/lit8 v5, v5, -0x30

    aget-short v5, v7, v5

    goto :goto_7

    :cond_15
    const/4 v5, 0x0

    goto :goto_7

    .line 262
    :cond_16
    :goto_6
    iget-object v5, v1, LOI/CDefCounters;->frames:[S

    const/16 v7, 0xd

    aget-short v5, v5, v7

    .line 268
    :goto_7
    iget-object v7, p0, LObjects/CCounter;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v7, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v7, v7, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v7, v5}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v5

    if-eqz v5, :cond_17

    .line 271
    invoke-virtual {v5}, LBanks/CImage;->getWidth()I

    move-result v7

    add-int/2addr v3, v7

    .line 272
    invoke-virtual {v5}, LBanks/CImage;->getHeight()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    :cond_17
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 275
    :cond_18
    iput v3, p0, LObjects/CCounter;->hoImgWidth:I

    .line 276
    iput v4, p0, LObjects/CCounter;->hoImgHeight:I

    .line 277
    iput v3, p0, LObjects/CCounter;->hoImgXSpot:I

    .line 278
    iput v4, p0, LObjects/CCounter;->hoImgYSpot:I

    :cond_19
    :goto_8
    return-void
.end method

.method public handle()V
    .locals 2

    .line 108
    iget-object v0, p0, LObjects/CCounter;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->handle()V

    .line 109
    iget-object v0, p0, LObjects/CCounter;->roc:LObjects/CRCom;

    iget-boolean v0, v0, LObjects/CRCom;->rcChanged:Z

    if-eqz v0, :cond_0

    .line 111
    iget-object v0, p0, LObjects/CCounter;->roc:LObjects/CRCom;

    const/4 v1, 0x0

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    .line 112
    invoke-virtual {p0}, LObjects/CCounter;->modif()V

    :cond_0
    return-void
.end method

.method public init(LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "ocPtr",
            "cob"
        }
    .end annotation

    const/4 p1, 0x0

    .line 64
    iput-short p1, p0, LObjects/CCounter;->rsFlags:S

    const/4 p2, -0x1

    .line 65
    iput-short p2, p0, LObjects/CCounter;->rsFont:S

    .line 66
    iput p1, p0, LObjects/CCounter;->rsColor1:I

    .line 67
    iput p1, p0, LObjects/CCounter;->rsColor2:I

    const/4 p1, 0x1

    .line 68
    iput p1, p0, LObjects/CCounter;->hoImgHeight:I

    iput p1, p0, LObjects/CCounter;->hoImgWidth:I

    .line 70
    iget-object v0, p0, LObjects/CCounter;->hoCommon:LOI/CObjectCommon;

    iget-object v0, v0, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    if-nez v0, :cond_0

    .line 72
    iput p1, p0, LObjects/CCounter;->rsBoxCx:I

    iput p1, p0, LObjects/CCounter;->hoImgWidth:I

    .line 73
    iput p1, p0, LObjects/CCounter;->rsBoxCy:I

    iput p1, p0, LObjects/CCounter;->hoImgHeight:I

    goto :goto_0

    .line 77
    :cond_0
    iget-object p1, p0, LObjects/CCounter;->hoCommon:LOI/CObjectCommon;

    iget-object p1, p1, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 78
    iget v0, p1, LOI/CDefCounters;->odCx:I

    iput v0, p0, LObjects/CCounter;->rsBoxCx:I

    iput v0, p0, LObjects/CCounter;->hoImgWidth:I

    .line 79
    iget v0, p1, LOI/CDefCounters;->odCy:I

    iput v0, p0, LObjects/CCounter;->rsBoxCy:I

    iput v0, p0, LObjects/CCounter;->hoImgHeight:I

    .line 80
    iget-short v0, p1, LOI/CDefCounters;->odDisplayFlags:S

    iput v0, p0, LObjects/CCounter;->displayFlags:I

    .line 81
    iget-short v0, p1, LOI/CDefCounters;->odDisplayType:S

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 84
    :cond_1
    iget p1, p1, LOI/CDefCounters;->ocColor1:I

    iput p1, p0, LObjects/CCounter;->rsColor1:I

    .line 85
    new-instance p1, LOpenGL/CTextSurface;

    iget-object v0, p0, LObjects/CCounter;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v1, p0, LObjects/CCounter;->hoImgWidth:I

    iget v2, p0, LObjects/CCounter;->hoImgHeight:I

    invoke-direct {p1, v0, v1, v2}, LOpenGL/CTextSurface;-><init>(LApplication/CRunApp;II)V

    iput-object p1, p0, LObjects/CCounter;->textSurface:LOpenGL/CTextSurface;

    goto :goto_0

    .line 89
    :cond_2
    iget v0, p1, LOI/CDefCounters;->ocColor1:I

    iput v0, p0, LObjects/CCounter;->rsColor1:I

    .line 90
    iget p1, p1, LOI/CDefCounters;->ocColor2:I

    iput p1, p0, LObjects/CCounter;->rsColor2:I

    .line 95
    :goto_0
    iget-object p1, p0, LObjects/CCounter;->hoCommon:LOI/CObjectCommon;

    iget-object p1, p1, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    check-cast p1, LOI/CDefCounter;

    .line 96
    iget v0, p1, LOI/CDefCounter;->ctMini:I

    iput v0, p0, LObjects/CCounter;->rsMini:I

    .line 97
    iget v0, p1, LOI/CDefCounter;->ctMaxi:I

    iput v0, p0, LObjects/CCounter;->rsMaxi:I

    .line 98
    iget v1, p0, LObjects/CCounter;->rsMini:I

    int-to-double v1, v1

    iput-wide v1, p0, LObjects/CCounter;->rsMiniDouble:D

    int-to-double v0, v0

    .line 99
    iput-wide v0, p0, LObjects/CCounter;->rsMaxiDouble:D

    .line 100
    new-instance v0, LExpressions/CValue;

    iget p1, p1, LOI/CDefCounter;->ctInit:I

    invoke-direct {v0, p1}, LExpressions/CValue;-><init>(I)V

    iput-object v0, p0, LObjects/CCounter;->rsValue:LExpressions/CValue;

    .line 101
    iput-short p2, p0, LObjects/CCounter;->rsOldFrame:S

    .line 102
    invoke-virtual {p0}, LObjects/CCounter;->getZoneInfos()V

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

    .line 131
    iget-object p1, p0, LObjects/CCounter;->textSurface:LOpenGL/CTextSurface;

    if-eqz p1, :cond_0

    .line 132
    invoke-virtual {p1}, LOpenGL/CTextSurface;->recycle()V

    :cond_0
    return-void
.end method

.method public modif()V
    .locals 1

    .line 119
    iget-object v0, p0, LObjects/CCounter;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->modifRoutine()V

    return-void
.end method

.method public setFont(LServices/CFontInfo;LServices/CRect;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "info",
            "pRc"
        }
    .end annotation

    .line 841
    iget-object v0, p0, LObjects/CCounter;->hoCommon:LOI/CObjectCommon;

    iget-object v0, v0, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 842
    iget-short v0, v0, LOI/CDefCounters;->odDisplayType:S

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    .line 844
    iget-object v0, p0, LObjects/CCounter;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v0, p1}, LBanks/CFontBank;->addFont(LServices/CFontInfo;)S

    move-result p1

    iput-short p1, p0, LObjects/CCounter;->rsFont:S

    if-eqz p2, :cond_0

    .line 847
    iget p1, p2, LServices/CRect;->right:I

    iget v0, p2, LServices/CRect;->left:I

    sub-int/2addr p1, v0

    iput p1, p0, LObjects/CCounter;->rsBoxCx:I

    iput p1, p0, LObjects/CCounter;->hoImgWidth:I

    .line 848
    iget p1, p2, LServices/CRect;->bottom:I

    iget p2, p2, LServices/CRect;->top:I

    sub-int/2addr p1, p2

    iput p1, p0, LObjects/CCounter;->rsBoxCy:I

    iput p1, p0, LObjects/CCounter;->hoImgHeight:I

    .line 850
    :cond_0
    invoke-virtual {p0}, LObjects/CCounter;->modif()V

    .line 851
    iget-object p1, p0, LObjects/CCounter;->roc:LObjects/CRCom;

    const/4 p2, 0x1

    iput-boolean p2, p1, LObjects/CRCom;->rcChanged:Z

    :cond_1
    return-void
.end method

.method public setFontColor(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rgb"
        }
    .end annotation

    .line 866
    iput p1, p0, LObjects/CCounter;->rsColor1:I

    .line 867
    invoke-virtual {p0}, LObjects/CCounter;->modif()V

    .line 868
    iget-object p1, p0, LObjects/CCounter;->roc:LObjects/CRCom;

    const/4 v0, 0x1

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    return-void
.end method

.method public spriteDraw(LSprites/CSprite;LBanks/CImageBank;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "spr",
            "bank",
            "x",
            "y"
        }
    .end annotation

    .line 874
    invoke-virtual {p0}, LObjects/CCounter;->draw()V

    return-void
.end method

.method public spriteGetMask()LSprites/CMask;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public spriteKill(LSprites/CSprite;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "spr"
        }
    .end annotation

    const/4 v0, 0x0

    .line 886
    iput-object v0, p1, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    return-void
.end method
