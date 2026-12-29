.class public final Lcom/connector/firewall/ui/CompactMenuClick;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function0;
.field private final state:Landroidx/compose/runtime/MutableState;
.field private final action:Lkotlin/jvm/functions/Function0;
.field private final toggle:Z
.method public constructor <init>(Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function0;Z)V
    .registers 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/connector/firewall/ui/CompactMenuClick;->state:Landroidx/compose/runtime/MutableState;
    iput-object p2, p0, Lcom/connector/firewall/ui/CompactMenuClick;->action:Lkotlin/jvm/functions/Function0;
    iput-boolean p3, p0, Lcom/connector/firewall/ui/CompactMenuClick;->toggle:Z
    return-void
.end method
.method public final invoke()Ljava/lang/Object;
    .registers 4
    iget-object v0, p0, Lcom/connector/firewall/ui/CompactMenuClick;->state:Landroidx/compose/runtime/MutableState;
    iget-boolean v1, p0, Lcom/connector/firewall/ui/CompactMenuClick;->toggle:Z
    if-eqz v1, :close
    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Boolean;
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
    xor-int/lit8 v1, v1, 0x1
    goto :set
    :close
    const/4 v1, 0x0
    :set
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v1
    invoke-interface {v0, v1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/connector/firewall/ui/CompactMenuClick;->action:Lkotlin/jvm/functions/Function0;
    if-eqz v0, :done
    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    :done
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method
