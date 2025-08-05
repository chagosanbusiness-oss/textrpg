.class public LEvents/CPosOnLoop;
.super Ljava/lang/Object;
.source "CPosOnLoop.java"


# instance fields
.field private STEP:I

.field public m_bOR:Z

.field private m_length:I

.field public m_name:Ljava/lang/String;

.field public m_pointers:[LEvents/CEventGroup;

.field private m_position:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, LEvents/CPosOnLoop;->m_bOR:Z

    const/4 v0, 0x4

    .line 33
    iput v0, p0, LEvents/CPosOnLoop;->STEP:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, LEvents/CPosOnLoop;->m_bOR:Z

    const/4 v1, 0x4

    .line 33
    iput v1, p0, LEvents/CPosOnLoop;->STEP:I

    .line 40
    iput-object p1, p0, LEvents/CPosOnLoop;->m_name:Ljava/lang/String;

    const/4 p1, 0x1

    .line 41
    iput p1, p0, LEvents/CPosOnLoop;->m_length:I

    .line 42
    iput v0, p0, LEvents/CPosOnLoop;->m_position:I

    add-int/2addr p1, p1

    .line 43
    new-array p1, p1, [LEvents/CEventGroup;

    iput-object p1, p0, LEvents/CPosOnLoop;->m_pointers:[LEvents/CEventGroup;

    return-void
.end method


# virtual methods
.method public addOnLoop(LEvents/CEventGroup;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "evgPtr"
        }
    .end annotation

    .line 47
    iget v0, p0, LEvents/CPosOnLoop;->m_position:I

    iget v1, p0, LEvents/CPosOnLoop;->m_length:I

    if-lt v0, v1, :cond_1

    .line 49
    iget v0, p0, LEvents/CPosOnLoop;->STEP:I

    add-int/2addr v1, v0

    iput v1, p0, LEvents/CPosOnLoop;->m_length:I

    add-int/lit8 v1, v1, 0x1

    .line 50
    new-array v0, v1, [LEvents/CEventGroup;

    const/4 v1, 0x0

    .line 52
    :goto_0
    iget v2, p0, LEvents/CPosOnLoop;->m_position:I

    add-int/lit8 v2, v2, 0x1

    if-ge v1, v2, :cond_0

    .line 53
    iget-object v2, p0, LEvents/CPosOnLoop;->m_pointers:[LEvents/CEventGroup;

    aget-object v2, v2, v1

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 54
    :cond_0
    iput-object v0, p0, LEvents/CPosOnLoop;->m_pointers:[LEvents/CEventGroup;

    .line 56
    :cond_1
    iget-object v0, p0, LEvents/CPosOnLoop;->m_pointers:[LEvents/CEventGroup;

    iget v1, p0, LEvents/CPosOnLoop;->m_position:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, LEvents/CPosOnLoop;->m_position:I

    aput-object p1, v0, v1

    const/4 p1, 0x0

    .line 57
    aput-object p1, v0, v2

    return-void
.end method
