.class public LServices/ObjectSelection;
.super Ljava/lang/Object;
.source "ObjectSelection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LServices/ObjectSelection$Filter;
    }
.end annotation


# instance fields
.field private ObjectList:[LObjects/CObject;

.field private OiList:[LRunLoop/CObjInfo;

.field private QualToOiList:[LEvents/CQualToOiList;

.field private eventProgram:LEvents/CEventProgram;

.field private rhPtr:LApplication/CRunApp;

.field private run:LRunLoop/CRun;


# direct methods
.method public constructor <init>(LApplication/CRunApp;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "runApp"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, LServices/ObjectSelection;->rhPtr:LApplication/CRunApp;

    .line 45
    iget-object p1, p1, LApplication/CRunApp;->run:LRunLoop/CRun;

    iput-object p1, p0, LServices/ObjectSelection;->run:LRunLoop/CRun;

    .line 46
    iget-object p1, p0, LServices/ObjectSelection;->rhPtr:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget-object p1, p1, LApplication/CRunFrame;->evtProg:LEvents/CEventProgram;

    iput-object p1, p0, LServices/ObjectSelection;->eventProgram:LEvents/CEventProgram;

    .line 47
    iget-object p1, p0, LServices/ObjectSelection;->run:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iput-object p1, p0, LServices/ObjectSelection;->ObjectList:[LObjects/CObject;

    .line 48
    iget-object p1, p0, LServices/ObjectSelection;->run:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    iput-object p1, p0, LServices/ObjectSelection;->OiList:[LRunLoop/CObjInfo;

    .line 49
    iget-object p1, p0, LServices/ObjectSelection;->eventProgram:LEvents/CEventProgram;

    iget-object p1, p1, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    iput-object p1, p0, LServices/ObjectSelection;->QualToOiList:[LEvents/CQualToOiList;

    return-void
.end method


# virtual methods
.method GetOILFromOI(I)LRunLoop/CObjInfo;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "Oi"
        }
    .end annotation

    const/4 v0, 0x0

    .line 278
    :goto_0
    iget-object v1, p0, LServices/ObjectSelection;->run:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhMaxOI:I

    if-ge v0, v1, :cond_1

    .line 280
    iget-object v1, p0, LServices/ObjectSelection;->OiList:[LRunLoop/CObjInfo;

    aget-object v1, v1, v0

    .line 281
    iget-short v2, v1, LRunLoop/CObjInfo;->oilOi:S

    if-ne v2, p1, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public filterNonQualifierObjects(Ljava/lang/Object;IZLServices/ObjectSelection$Filter;)Z
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "rdPtr",
            "OiList",
            "negate",
            "filter"
        }
    .end annotation

    .line 168
    iget-object v0, p0, LServices/ObjectSelection;->OiList:[LRunLoop/CObjInfo;

    aget-object v0, v0, p2

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 172
    :cond_0
    iget v2, v0, LRunLoop/CObjInfo;->oilEventCount:I

    iget-object v3, p0, LServices/ObjectSelection;->eventProgram:LEvents/CEventProgram;

    iget v3, v3, LEvents/CEventProgram;->rh2EventCount:I

    if-eq v2, v3, :cond_1

    .line 173
    invoke-virtual {p0, p2}, LServices/ObjectSelection;->selectAll(I)V

    .line 177
    :cond_1
    iget p2, v0, LRunLoop/CObjInfo;->oilNumOfSelected:I

    if-gtz p2, :cond_2

    return v1

    .line 183
    :cond_2
    iget-short p2, v0, LRunLoop/CObjInfo;->oilListSelected:S

    const/4 v2, 0x0

    const/4 v3, -0x1

    move-object v4, v2

    const/4 v2, 0x0

    const/4 v5, -0x1

    :goto_0
    const/high16 v6, -0x80000000

    and-int/2addr v6, p2

    if-nez v6, :cond_7

    .line 188
    iget-object v6, p0, LServices/ObjectSelection;->ObjectList:[LObjects/CObject;

    aget-object v6, v6, p2

    if-nez v6, :cond_3

    goto :goto_0

    .line 191
    :cond_3
    invoke-virtual {p4, p1, v6}, LServices/ObjectSelection$Filter;->filter(Ljava/lang/Object;LObjects/CObject;)Z

    move-result v7

    xor-int/2addr v7, p3

    or-int/2addr v1, v7

    if-eqz v7, :cond_6

    if-ne v5, v3, :cond_4

    move v5, p2

    :cond_4
    if-eqz v4, :cond_5

    int-to-short p2, p2

    .line 202
    iput-short p2, v4, LObjects/CObject;->hoNextSelected:S

    :cond_5
    add-int/lit8 v2, v2, 0x1

    move-object v4, v6

    .line 208
    :cond_6
    iget-short p2, v6, LObjects/CObject;->hoNextSelected:S

    goto :goto_0

    :cond_7
    if-eqz v4, :cond_8

    .line 211
    iput-short v3, v4, LObjects/CObject;->hoNextSelected:S

    :cond_8
    int-to-short p1, v5

    .line 214
    iput-short p1, v0, LRunLoop/CObjInfo;->oilListSelected:S

    .line 215
    iput v2, v0, LRunLoop/CObjInfo;->oilNumOfSelected:I

    return v1
.end method

.method public filterObjects(Ljava/lang/Object;IZLServices/ObjectSelection$Filter;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "rdPtr",
            "OiList",
            "negate",
            "filter"
        }
    .end annotation

    const v0, 0x8000

    and-int/2addr v0, p2

    if-eqz v0, :cond_0

    and-int/lit16 p2, p2, 0x7fff

    .line 140
    invoke-virtual {p0, p1, p2, p3, p4}, LServices/ObjectSelection;->filterQualifierObjects(Ljava/lang/Object;IZLServices/ObjectSelection$Filter;)Z

    move-result p1

    xor-int/2addr p1, p3

    return p1

    :cond_0
    and-int/lit16 p2, p2, 0x7fff

    .line 142
    invoke-virtual {p0, p1, p2, p3, p4}, LServices/ObjectSelection;->filterNonQualifierObjects(Ljava/lang/Object;IZLServices/ObjectSelection$Filter;)Z

    move-result p1

    xor-int/2addr p1, p3

    return p1
.end method

.method public filterQualifierObjects(Ljava/lang/Object;IZLServices/ObjectSelection$Filter;)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "rdPtr",
            "OiList",
            "negate",
            "filter"
        }
    .end annotation

    .line 148
    iget-object v0, p0, LServices/ObjectSelection;->QualToOiList:[LEvents/CQualToOiList;

    aget-object p2, v0, p2

    .line 152
    iget-object v0, p2, LEvents/CQualToOiList;->qoiList:[S

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 155
    iget-object v3, p2, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v4, v1, 0x1

    aget-short v3, v3, v4

    .line 158
    invoke-virtual {p0, p1, v3, p3, p4}, LServices/ObjectSelection;->filterNonQualifierObjects(Ljava/lang/Object;IZLServices/ObjectSelection$Filter;)Z

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_0
    return v2
.end method

.method public getNumberOfSelected(I)I
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "OiList"
        }
    .end annotation

    const v0, 0x8000

    and-int/2addr v0, p1

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    and-int/lit16 p1, p1, 0x7fff

    .line 229
    iget-object v0, p0, LServices/ObjectSelection;->QualToOiList:[LEvents/CQualToOiList;

    aget-object p1, v0, p1

    .line 232
    iget-object v0, p1, LEvents/CQualToOiList;->qoiList:[S

    array-length v0, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 235
    iget-object v4, p1, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v5, v2, 0x1

    aget-short v4, v4, v5

    invoke-virtual {p0, v4}, LServices/ObjectSelection;->GetOILFromOI(I)LRunLoop/CObjInfo;

    move-result-object v4

    if-nez v4, :cond_0

    return v1

    .line 238
    :cond_0
    iget v4, v4, LRunLoop/CObjInfo;->oilNumOfSelected:I

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_1
    return v3

    .line 245
    :cond_2
    iget-object v0, p0, LServices/ObjectSelection;->OiList:[LRunLoop/CObjInfo;

    aget-object p1, v0, p1

    if-nez p1, :cond_3

    return v1

    .line 248
    :cond_3
    iget p1, p1, LRunLoop/CObjInfo;->oilNumOfSelected:I

    return p1
.end method

.method public objectIsOfType(LObjects/CObject;I)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "obj",
            "OiList"
        }
    .end annotation

    const v0, 0x8000

    and-int/2addr v0, p2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    and-int/lit16 p2, p2, 0x7fff

    .line 258
    iget-object v0, p0, LServices/ObjectSelection;->QualToOiList:[LEvents/CQualToOiList;

    aget-object p2, v0, p2

    const/4 v0, 0x0

    .line 261
    :goto_0
    iget-object v3, p2, LEvents/CQualToOiList;->qoiList:[S

    array-length v3, v3

    if-ge v0, v3, :cond_2

    .line 263
    iget-object v3, p0, LServices/ObjectSelection;->run:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    iget-object v4, p2, LEvents/CQualToOiList;->qoiList:[S

    add-int/lit8 v5, v0, 0x1

    aget-short v4, v4, v5

    aget-object v3, v3, v4

    if-nez v3, :cond_0

    return v2

    .line 266
    :cond_0
    iget-short v3, v3, LRunLoop/CObjInfo;->oilOi:S

    iget-short v4, p1, LObjects/CObject;->hoOi:S

    if-ne v3, v4, :cond_1

    return v1

    :cond_1
    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_2
    return v2

    .line 272
    :cond_3
    iget-short p1, p1, LObjects/CObject;->hoOi:S

    iget-object v0, p0, LServices/ObjectSelection;->run:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object p2, v0, p2

    iget-short p2, p2, LRunLoop/CObjInfo;->oilOi:S

    if-ne p1, p2, :cond_4

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method public selectAll(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "OiList"
        }
    .end annotation

    .line 55
    iget-object v0, p0, LServices/ObjectSelection;->OiList:[LRunLoop/CObjInfo;

    aget-object p1, v0, p1

    if-nez p1, :cond_0

    return-void

    .line 58
    :cond_0
    iget v0, p1, LRunLoop/CObjInfo;->oilNObjects:I

    iput v0, p1, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 59
    iget-short v0, p1, LRunLoop/CObjInfo;->oilObject:S

    iput-short v0, p1, LRunLoop/CObjInfo;->oilListSelected:S

    .line 60
    iget-object v0, p0, LServices/ObjectSelection;->eventProgram:LEvents/CEventProgram;

    iget v0, v0, LEvents/CEventProgram;->rh2EventCount:I

    iput v0, p1, LRunLoop/CObjInfo;->oilEventCount:I

    .line 62
    iget-short p1, p1, LRunLoop/CObjInfo;->oilObject:S

    :goto_0
    const/high16 v0, -0x80000000

    and-int/2addr v0, p1

    if-nez v0, :cond_2

    .line 65
    iget-object v0, p0, LServices/ObjectSelection;->run:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v0, v0, p1

    if-nez v0, :cond_1

    goto :goto_0

    .line 68
    :cond_1
    iget-short p1, v0, LObjects/CObject;->hoNumNext:S

    iput-short p1, v0, LObjects/CObject;->hoNextSelected:S

    .line 69
    iget-short p1, v0, LObjects/CObject;->hoNumNext:S

    goto :goto_0

    :cond_2
    return-void
.end method

.method public selectNone(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "OiList"
        }
    .end annotation

    .line 77
    iget-object v0, p0, LServices/ObjectSelection;->OiList:[LRunLoop/CObjInfo;

    aget-object p1, v0, p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 80
    iput v0, p1, LRunLoop/CObjInfo;->oilNumOfSelected:I

    const/4 v0, -0x1

    .line 81
    iput-short v0, p1, LRunLoop/CObjInfo;->oilListSelected:S

    .line 82
    iget-object v0, p0, LServices/ObjectSelection;->eventProgram:LEvents/CEventProgram;

    iget v0, v0, LEvents/CEventProgram;->rh2EventCount:I

    iput v0, p1, LRunLoop/CObjInfo;->oilEventCount:I

    return-void
.end method

.method public selectObjects(ILjava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "OiList",
            "objects"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "LObjects/CObject;",
            ">;)V"
        }
    .end annotation

    .line 102
    iget-object v0, p0, LServices/ObjectSelection;->OiList:[LRunLoop/CObjInfo;

    aget-object p1, v0, p1

    if-nez p1, :cond_0

    return-void

    .line 107
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p1, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 108
    iget-object v0, p0, LServices/ObjectSelection;->eventProgram:LEvents/CEventProgram;

    iget v0, v0, LEvents/CEventProgram;->rh2EventCount:I

    iput v0, p1, LRunLoop/CObjInfo;->oilEventCount:I

    .line 110
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 112
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 115
    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LObjects/CObject;

    iget-short v0, v0, LObjects/CObject;->hoNumber:S

    int-to-short v1, v0

    .line 116
    iput-short v1, p1, LRunLoop/CObjInfo;->oilListSelected:S

    .line 118
    :cond_2
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 120
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LObjects/CObject;

    iget-short p1, p1, LObjects/CObject;->hoNumber:S

    .line 121
    iget-object v1, p0, LServices/ObjectSelection;->ObjectList:[LObjects/CObject;

    aget-object v2, v1, v0

    if-eqz v2, :cond_2

    .line 123
    aget-object v0, v1, v0

    int-to-short v1, p1

    iput-short v1, v0, LObjects/CObject;->hoNextSelected:S

    move v0, p1

    goto :goto_0

    .line 127
    :cond_3
    iget-object p1, p0, LServices/ObjectSelection;->ObjectList:[LObjects/CObject;

    aget-object p2, p1, v0

    if-eqz p2, :cond_4

    .line 128
    aget-object p1, p1, v0

    const/4 p2, -0x1

    iput-short p2, p1, LObjects/CObject;->hoNextSelected:S

    :cond_4
    return-void
.end method

.method public selectOneObject(LObjects/CObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "object"
        }
    .end annotation

    .line 88
    iget-object v0, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 91
    iput v1, v0, LRunLoop/CObjInfo;->oilNumOfSelected:I

    .line 92
    iget-object v1, p0, LServices/ObjectSelection;->eventProgram:LEvents/CEventProgram;

    iget v1, v1, LEvents/CEventProgram;->rh2EventCount:I

    iput v1, v0, LRunLoop/CObjInfo;->oilEventCount:I

    .line 93
    iget-short v1, p1, LObjects/CObject;->hoNumber:S

    iput-short v1, v0, LRunLoop/CObjInfo;->oilListSelected:S

    .line 94
    iget-object v0, p0, LServices/ObjectSelection;->ObjectList:[LObjects/CObject;

    iget-short p1, p1, LObjects/CObject;->hoNumber:S

    aget-object p1, v0, p1

    if-eqz p1, :cond_1

    const/4 v0, -0x1

    .line 96
    iput-short v0, p1, LObjects/CObject;->hoNextSelected:S

    :cond_1
    return-void
.end method
