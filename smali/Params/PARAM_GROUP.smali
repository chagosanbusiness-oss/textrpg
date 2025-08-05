.class public LParams/PARAM_GROUP;
.super LParams/CParam;
.source "PARAM_GROUP.java"


# static fields
.field public static final GRPFLAGS_CLOSED:S = 0x2s

.field public static final GRPFLAGS_GLOBAL:S = 0x10s

.field public static final GRPFLAGS_GROUPINACTIVE:S = 0x8s

.field public static final GRPFLAGS_INACTIVE:S = 0x1s

.field public static final GRPFLAGS_PARENTINACTIVE:S = 0x4s


# instance fields
.field public grpFlags:S

.field public grpId:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, LParams/CParam;-><init>()V

    return-void
.end method


# virtual methods
.method public load(LApplication/CRunApp;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 40
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_GROUP;->grpFlags:S

    .line 41
    iget-object p1, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput-short p1, p0, LParams/PARAM_GROUP;->grpId:S

    return-void
.end method
