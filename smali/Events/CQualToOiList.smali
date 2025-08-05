.class public LEvents/CQualToOiList;
.super Ljava/lang/Object;
.source "CQualToOiList.java"


# instance fields
.field public qoiActionCount:I

.field public qoiActionLoopCount:I

.field public qoiActionPos:S

.field public qoiCurrentOi:S

.field public qoiCurrentRoutine:I

.field public qoiList:[S

.field public qoiNext:S

.field public qoiNextFlag:Z

.field public qoiSelectedFlag:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-short v0, p0, LEvents/CQualToOiList;->qoiCurrentOi:S

    .line 29
    iput-short v0, p0, LEvents/CQualToOiList;->qoiNext:S

    .line 30
    iput-short v0, p0, LEvents/CQualToOiList;->qoiActionPos:S

    .line 31
    iput v0, p0, LEvents/CQualToOiList;->qoiCurrentRoutine:I

    .line 32
    iput v0, p0, LEvents/CQualToOiList;->qoiActionCount:I

    .line 33
    iput v0, p0, LEvents/CQualToOiList;->qoiActionLoopCount:I

    .line 34
    iput-boolean v0, p0, LEvents/CQualToOiList;->qoiNextFlag:Z

    .line 35
    iput-boolean v0, p0, LEvents/CQualToOiList;->qoiSelectedFlag:Z

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, LEvents/CQualToOiList;->qoiList:[S

    return-void
.end method
