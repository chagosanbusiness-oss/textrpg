.class public LObjects/CQuestion;
.super LObjects/CObject;
.source "CQuestion.java"


# instance fields
.field alertDialog:Landroid/app/AlertDialog;

.field public rsBoxCx:I

.field public rsBoxCy:I

.field shown:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, LObjects/CObject;-><init>()V

    return-void
.end method


# virtual methods
.method public display()V
    .locals 0

    return-void
.end method

.method public done()V
    .locals 2

    .line 114
    iget-object v0, p0, LObjects/CQuestion;->alertDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    .line 116
    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    const/4 v0, 0x0

    .line 117
    iput-object v0, p0, LObjects/CQuestion;->alertDialog:Landroid/app/AlertDialog;

    .line 122
    :cond_0
    :try_start_0
    iget-object v0, p0, LObjects/CQuestion;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->resume()V

    .line 123
    iget-object v0, p0, LObjects/CQuestion;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v1, p0, LObjects/CQuestion;->hoNumber:S

    invoke-virtual {v0, v1}, LRunLoop/CRun;->destroy_Add(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public draw()V
    .locals 0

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

.method public getZoneInfos()V
    .locals 0

    return-void
.end method

.method public handle()V
    .locals 6

    .line 58
    iget-boolean v0, p0, LObjects/CQuestion;->shown:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 61
    iput-boolean v0, p0, LObjects/CQuestion;->shown:Z

    .line 63
    iget-object v1, p0, LObjects/CQuestion;->hoCommon:LOI/CObjectCommon;

    iget-object v1, v1, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    check-cast v1, LOI/CDefTexts;

    .line 65
    new-instance v2, Landroid/app/AlertDialog$Builder;

    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 67
    iget-object v3, v1, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    iget-object v3, v3, LOI/CDefText;->tsText:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 68
    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 70
    iget v3, v1, LOI/CDefTexts;->otNumberOfText:I

    sub-int/2addr v3, v0

    new-array v3, v3, [Ljava/lang/CharSequence;

    .line 72
    :goto_0
    iget v4, v1, LOI/CDefTexts;->otNumberOfText:I

    if-ge v0, v4, :cond_1

    add-int/lit8 v4, v0, -0x1

    .line 73
    iget-object v5, v1, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    aget-object v5, v5, v0

    iget-object v5, v5, LOI/CDefText;->tsText:Ljava/lang/String;

    aput-object v5, v3, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    .line 77
    new-instance v4, LObjects/CQuestion$1;

    invoke-direct {v4, p0, v1, p0}, LObjects/CQuestion$1;-><init>(LObjects/CQuestion;LOI/CDefTexts;LObjects/CQuestion;)V

    invoke-virtual {v2, v3, v0, v4}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 96
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, LObjects/CQuestion;->alertDialog:Landroid/app/AlertDialog;

    .line 98
    new-instance v1, LObjects/CQuestion$2;

    invoke-direct {v1, p0, p0}, LObjects/CQuestion$2;-><init>(LObjects/CQuestion;LObjects/CQuestion;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 107
    iget-object v0, p0, LObjects/CQuestion;->alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 109
    iget-object v0, p0, LObjects/CQuestion;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->pause()V

    return-void
.end method

.method public init(LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;)V
    .locals 0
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

    .line 50
    iput-boolean p1, p0, LObjects/CQuestion;->shown:Z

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

    return-void
.end method

.method public modif()V
    .locals 0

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

    .line 142
    invoke-virtual {p0}, LObjects/CQuestion;->draw()V

    return-void
.end method

.method public spriteGetMask()LSprites/CMask;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public spriteKill(LSprites/CSprite;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "spr"
        }
    .end annotation

    return-void
.end method
