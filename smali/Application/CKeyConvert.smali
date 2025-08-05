.class public LApplication/CKeyConvert;
.super Ljava/lang/Object;
.source "CKeyConvert.java"


# static fields
.field public static final MAX_VK:I

.field public static final VK_LBUTTON:I

.field public static final VK_MBUTTON:I

.field public static final VK_RBUTTON:I

.field public static final keys:[I


# direct methods
.method static constructor <clinit>()V
    .locals 22

    .line 34
    invoke-static {}, Landroid/view/KeyEvent;->getMaxKeyCode()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, LApplication/CKeyConvert;->VK_LBUTTON:I

    .line 35
    invoke-static {}, Landroid/view/KeyEvent;->getMaxKeyCode()I

    move-result v2

    const/4 v3, 0x2

    add-int/2addr v2, v3

    sput v2, LApplication/CKeyConvert;->VK_MBUTTON:I

    .line 36
    invoke-static {}, Landroid/view/KeyEvent;->getMaxKeyCode()I

    move-result v4

    const/4 v5, 0x3

    add-int/2addr v4, v5

    sput v4, LApplication/CKeyConvert;->VK_RBUTTON:I

    .line 37
    invoke-static {}, Landroid/view/KeyEvent;->getMaxKeyCode()I

    move-result v6

    add-int/lit8 v6, v6, 0x5

    sput v6, LApplication/CKeyConvert;->MAX_VK:I

    const/16 v6, 0x7b

    new-array v6, v6, [I

    const/4 v7, 0x0

    aput v1, v6, v7

    aput v0, v6, v1

    aput v3, v6, v3

    aput v4, v6, v5

    const/4 v0, 0x4

    aput v0, v6, v0

    const/4 v1, 0x5

    aput v2, v6, v1

    const/4 v1, 0x6

    const/16 v2, 0xd

    aput v2, v6, v1

    const/4 v1, 0x7

    const/16 v3, 0x42

    aput v3, v6, v1

    const/16 v4, 0x8

    const/16 v7, 0x10

    aput v7, v6, v4

    const/16 v8, 0x3b

    const/16 v9, 0x9

    aput v8, v6, v9

    const/16 v8, 0x11

    const/16 v10, 0xa

    aput v8, v6, v10

    const/16 v8, 0x71

    const/16 v11, 0xb

    aput v8, v6, v11

    const/16 v8, 0x12

    const/16 v12, 0xc

    aput v8, v6, v12

    const/16 v8, 0x39

    aput v8, v6, v2

    const/16 v13, 0xe

    const/16 v14, 0x20

    aput v14, v6, v13

    const/16 v15, 0x3e

    const/16 v16, 0xf

    aput v15, v6, v16

    const/16 v15, 0x25

    aput v15, v6, v7

    const/16 v17, 0x11

    const/16 v18, 0x15

    aput v18, v6, v17

    const/16 v17, 0x12

    const/16 v18, 0x26

    aput v18, v6, v17

    const/16 v17, 0x13

    const/16 v19, 0x13

    aput v19, v6, v17

    const/16 v17, 0x14

    const/16 v19, 0x27

    aput v19, v6, v17

    const/16 v17, 0x15

    const/16 v20, 0x16

    aput v20, v6, v17

    const/16 v17, 0x16

    const/16 v20, 0x28

    aput v20, v6, v17

    const/16 v17, 0x17

    const/16 v21, 0x14

    aput v21, v6, v17

    const/16 v17, 0x18

    aput v4, v6, v17

    const/16 v17, 0x19

    aput v0, v6, v17

    const/16 v0, 0x1a

    const/16 v17, 0x24

    aput v17, v6, v0

    const/16 v0, 0x1b

    aput v5, v6, v0

    const/16 v0, 0x1c

    const/16 v5, 0x2e

    aput v5, v6, v0

    const/16 v0, 0x1d

    const/16 v5, 0x43

    aput v5, v6, v0

    const/16 v0, 0x1e

    const/16 v5, 0x30

    aput v5, v6, v0

    const/16 v0, 0x1f

    aput v1, v6, v0

    const/16 v0, 0x31

    aput v0, v6, v14

    const/16 v0, 0x21

    aput v4, v6, v0

    const/16 v0, 0x22

    const/16 v5, 0x32

    aput v5, v6, v0

    const/16 v0, 0x23

    aput v9, v6, v0

    const/16 v0, 0x33

    aput v0, v6, v17

    aput v10, v6, v15

    const/16 v0, 0x34

    aput v0, v6, v18

    aput v11, v6, v19

    const/16 v0, 0x35

    aput v0, v6, v20

    const/16 v0, 0x29

    aput v12, v6, v0

    const/16 v0, 0x2a

    const/16 v5, 0x36

    aput v5, v6, v0

    const/16 v0, 0x2b

    aput v2, v6, v0

    const/16 v0, 0x2c

    const/16 v5, 0x37

    aput v5, v6, v0

    const/16 v0, 0x2d

    aput v13, v6, v0

    const/16 v0, 0x2e

    const/16 v5, 0x38

    aput v5, v6, v0

    const/16 v0, 0x2f

    aput v16, v6, v0

    const/16 v0, 0x30

    aput v8, v6, v0

    const/16 v0, 0x31

    aput v7, v6, v0

    const/16 v0, 0x32

    const/16 v5, 0x41

    aput v5, v6, v0

    const/16 v0, 0x33

    const/16 v5, 0x1d

    aput v5, v6, v0

    const/16 v0, 0x34

    aput v3, v6, v0

    const/16 v0, 0x35

    const/16 v5, 0x1e

    aput v5, v6, v0

    const/16 v0, 0x36

    const/16 v5, 0x43

    aput v5, v6, v0

    const/16 v0, 0x37

    const/16 v5, 0x1f

    aput v5, v6, v0

    const/16 v0, 0x38

    const/16 v5, 0x44

    aput v5, v6, v0

    aput v14, v6, v8

    const/16 v0, 0x3a

    const/16 v5, 0x45

    aput v5, v6, v0

    const/16 v0, 0x3b

    const/16 v5, 0x21

    aput v5, v6, v0

    const/16 v0, 0x3c

    const/16 v5, 0x46

    aput v5, v6, v0

    const/16 v0, 0x3d

    const/16 v5, 0x22

    aput v5, v6, v0

    const/16 v0, 0x3e

    const/16 v5, 0x47

    aput v5, v6, v0

    const/16 v0, 0x3f

    const/16 v5, 0x23

    aput v5, v6, v0

    const/16 v0, 0x40

    const/16 v5, 0x48

    aput v5, v6, v0

    const/16 v0, 0x41

    aput v17, v6, v0

    const/16 v0, 0x49

    aput v0, v6, v3

    const/16 v0, 0x43

    aput v15, v6, v0

    const/16 v0, 0x44

    const/16 v3, 0x4a

    aput v3, v6, v0

    const/16 v0, 0x45

    aput v18, v6, v0

    const/16 v0, 0x46

    const/16 v3, 0x4b

    aput v3, v6, v0

    const/16 v0, 0x47

    aput v19, v6, v0

    const/16 v0, 0x48

    const/16 v3, 0x4c

    aput v3, v6, v0

    const/16 v0, 0x49

    aput v20, v6, v0

    const/16 v0, 0x4a

    const/16 v3, 0x4d

    aput v3, v6, v0

    const/16 v0, 0x4b

    const/16 v3, 0x29

    aput v3, v6, v0

    const/16 v0, 0x4c

    const/16 v3, 0x4e

    aput v3, v6, v0

    const/16 v0, 0x4d

    const/16 v3, 0x2a

    aput v3, v6, v0

    const/16 v0, 0x4e

    const/16 v3, 0x4f

    aput v3, v6, v0

    const/16 v0, 0x4f

    const/16 v3, 0x2b

    aput v3, v6, v0

    const/16 v0, 0x50

    const/16 v3, 0x50

    aput v3, v6, v0

    const/16 v0, 0x51

    const/16 v3, 0x2c

    aput v3, v6, v0

    const/16 v0, 0x52

    const/16 v3, 0x51

    aput v3, v6, v0

    const/16 v0, 0x53

    const/16 v3, 0x2d

    aput v3, v6, v0

    const/16 v0, 0x54

    const/16 v3, 0x52

    aput v3, v6, v0

    const/16 v0, 0x55

    const/16 v3, 0x2e

    aput v3, v6, v0

    const/16 v0, 0x56

    const/16 v3, 0x53

    aput v3, v6, v0

    const/16 v0, 0x57

    const/16 v3, 0x2f

    aput v3, v6, v0

    const/16 v0, 0x58

    const/16 v3, 0x54

    aput v3, v6, v0

    const/16 v0, 0x59

    const/16 v3, 0x30

    aput v3, v6, v0

    const/16 v0, 0x5a

    const/16 v3, 0x55

    aput v3, v6, v0

    const/16 v0, 0x5b

    const/16 v3, 0x31

    aput v3, v6, v0

    const/16 v0, 0x5c

    const/16 v3, 0x56

    aput v3, v6, v0

    const/16 v0, 0x5d

    const/16 v3, 0x32

    aput v3, v6, v0

    const/16 v0, 0x5e

    const/16 v3, 0x57

    aput v3, v6, v0

    const/16 v0, 0x5f

    const/16 v3, 0x33

    aput v3, v6, v0

    const/16 v0, 0x60

    const/16 v3, 0x58

    aput v3, v6, v0

    const/16 v0, 0x61

    const/16 v3, 0x34

    aput v3, v6, v0

    const/16 v0, 0x62

    const/16 v3, 0x59

    aput v3, v6, v0

    const/16 v0, 0x63

    const/16 v3, 0x35

    aput v3, v6, v0

    const/16 v0, 0x64

    const/16 v3, 0x5a

    aput v3, v6, v0

    const/16 v0, 0x65

    const/16 v3, 0x36

    aput v3, v6, v0

    const/16 v0, 0x66

    const/16 v3, 0x60

    aput v3, v6, v0

    const/16 v0, 0x67

    aput v1, v6, v0

    const/16 v0, 0x68

    const/16 v1, 0x61

    aput v1, v6, v0

    const/16 v0, 0x69

    aput v4, v6, v0

    const/16 v0, 0x6a

    const/16 v1, 0x62

    aput v1, v6, v0

    const/16 v0, 0x6b

    aput v9, v6, v0

    const/16 v0, 0x6c

    const/16 v1, 0x63

    aput v1, v6, v0

    const/16 v0, 0x6d

    aput v10, v6, v0

    const/16 v0, 0x6e

    const/16 v1, 0x64

    aput v1, v6, v0

    const/16 v0, 0x6f

    aput v11, v6, v0

    const/16 v0, 0x70

    const/16 v1, 0x65

    aput v1, v6, v0

    const/16 v0, 0x71

    aput v12, v6, v0

    const/16 v0, 0x72

    const/16 v1, 0x66

    aput v1, v6, v0

    const/16 v0, 0x73

    aput v2, v6, v0

    const/16 v0, 0x74

    const/16 v1, 0x67

    aput v1, v6, v0

    const/16 v0, 0x75

    aput v13, v6, v0

    const/16 v0, 0x76

    const/16 v1, 0x68

    aput v1, v6, v0

    const/16 v0, 0x77

    aput v16, v6, v0

    const/16 v0, 0x78

    const/16 v1, 0x69

    aput v1, v6, v0

    const/16 v0, 0x79

    aput v7, v6, v0

    const/16 v0, 0x7a

    const/4 v1, -0x1

    aput v1, v6, v0

    .line 39
    sput-object v6, LApplication/CKeyConvert;->keys:[I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getJavaKey(I)I
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pcKey"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 131
    :goto_0
    sget-object v2, LApplication/CKeyConvert;->keys:[I

    aget v3, v2, v1

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    .line 133
    aget v3, v2, v1

    if-ne v3, p0, :cond_0

    add-int/lit8 v1, v1, 0x1

    .line 135
    aget p0, v2, v1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_1
    return v0
.end method
