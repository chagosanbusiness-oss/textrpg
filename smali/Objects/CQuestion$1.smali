.class LObjects/CQuestion$1;
.super Ljava/lang/Object;
.source "CQuestion.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LObjects/CQuestion;->handle()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LObjects/CQuestion;

.field final synthetic val$obj:LObjects/CQuestion;

.field final synthetic val$texts:LOI/CDefTexts;


# direct methods
.method constructor <init>(LObjects/CQuestion;LOI/CDefTexts;LObjects/CQuestion;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$texts",
            "val$obj"
        }
    .end annotation

    .line 78
    iput-object p1, p0, LObjects/CQuestion$1;->this$0:LObjects/CQuestion;

    iput-object p2, p0, LObjects/CQuestion$1;->val$texts:LOI/CDefTexts;

    iput-object p3, p0, LObjects/CQuestion$1;->val$obj:LObjects/CQuestion;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dialog",
            "n"
        }
    .end annotation

    .line 82
    iget-object p1, p0, LObjects/CQuestion$1;->val$texts:LOI/CDefTexts;

    iget-object p1, p1, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    const/4 v0, 0x1

    add-int/lit8 v4, p2, 0x1

    aget-object p1, p1, v4

    iget-short p1, p1, LOI/CDefText;->tsFlags:S

    and-int/lit16 p1, p1, 0x100

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 84
    :goto_0
    iget-object p1, p0, LObjects/CQuestion$1;->this$0:LObjects/CQuestion;

    iget-object p1, p1, LObjects/CQuestion;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const/4 v2, 0x1

    const v3, -0x52fffc

    iget-object v5, p0, LObjects/CQuestion$1;->val$obj:LObjects/CQuestion;

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, LEvents/CEventProgram;->push_Event(IIILObjects/CObject;S)V

    if-eqz v0, :cond_1

    .line 87
    iget-object p1, p0, LObjects/CQuestion$1;->this$0:LObjects/CQuestion;

    iget-object p1, p1, LObjects/CQuestion;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const/4 v1, 0x1

    const v2, -0x50fffc

    const/4 v3, 0x0

    iget-object v4, p0, LObjects/CQuestion$1;->val$obj:LObjects/CQuestion;

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, LEvents/CEventProgram;->push_Event(IIILObjects/CObject;S)V

    goto :goto_1

    .line 89
    :cond_1
    iget-object p1, p0, LObjects/CQuestion$1;->this$0:LObjects/CQuestion;

    iget-object p1, p1, LObjects/CQuestion;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const/4 v1, 0x1

    const v2, -0x51fffc

    const/4 v3, 0x0

    iget-object v4, p0, LObjects/CQuestion$1;->val$obj:LObjects/CQuestion;

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, LEvents/CEventProgram;->push_Event(IIILObjects/CObject;S)V

    .line 91
    :goto_1
    iget-object p1, p0, LObjects/CQuestion$1;->val$obj:LObjects/CQuestion;

    invoke-virtual {p1}, LObjects/CQuestion;->done()V

    return-void
.end method
