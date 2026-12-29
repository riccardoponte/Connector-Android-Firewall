.class public final Lcom/connector/firewall/ui/CompactMenuBox;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function3;
.field public final state:Lcom/connector/firewall/ui/FirewallUiState;
.field public final expanded:Landroidx/compose/runtime/MutableState;
.field public final clear:Lkotlin/jvm/functions/Function0;
.field public final refresh:Lkotlin/jvm/functions/Function0;

.method public constructor <init>(Lcom/connector/firewall/ui/FirewallUiState;Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V
    .registers 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/connector/firewall/ui/CompactMenuBox;->state:Lcom/connector/firewall/ui/FirewallUiState;
    iput-object p2, p0, Lcom/connector/firewall/ui/CompactMenuBox;->expanded:Landroidx/compose/runtime/MutableState;
    iput-object p3, p0, Lcom/connector/firewall/ui/CompactMenuBox;->clear:Lkotlin/jvm/functions/Function0;
    iput-object p4, p0, Lcom/connector/firewall/ui/CompactMenuBox;->refresh:Lkotlin/jvm/functions/Function0;
    return-void
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16
    iget-object v0, p0, Lcom/connector/firewall/ui/CompactMenuBox;->expanded:Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0
    new-instance v2, Lcom/connector/firewall/ui/CompactMenuClick;
    const/4 v3, 0x1
    invoke-direct {v2, v0, v1, v3}, Lcom/connector/firewall/ui/CompactMenuClick;-><init>(Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function0;Z)V
    move-object v0, v2
    const/4 v1, 0x0
    const/4 v2, 0x0
    const/4 v3, 0x0
    const/4 v4, 0x0
    sget-object v5, Lcom/connector/firewall/ui/CompactMenuGlyph;->INSTANCE:Lcom/connector/firewall/ui/CompactMenuGlyph;
    move-object v6, p2
    check-cast v6, Landroidx/compose/runtime/Composer;
    const/4 v7, 0x0
    const/16 v8, 0x1e
    invoke-static/range {v0 .. v8}, Landroidx/compose/material3/IconButtonKt;->IconButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/IconButtonColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V
    iget-object v0, p0, Lcom/connector/firewall/ui/CompactMenuBox;->state:Lcom/connector/firewall/ui/FirewallUiState;
    iget-object v1, p0, Lcom/connector/firewall/ui/CompactMenuBox;->expanded:Landroidx/compose/runtime/MutableState;
    iget-object v2, p0, Lcom/connector/firewall/ui/CompactMenuBox;->clear:Lkotlin/jvm/functions/Function0;
    iget-object v3, p0, Lcom/connector/firewall/ui/CompactMenuBox;->refresh:Lkotlin/jvm/functions/Function0;
    move-object v4, p2
    check-cast v4, Landroidx/compose/runtime/Composer;
    invoke-static {v0, v1, v2, v3, v4}, Lcom/connector/firewall/ui/CompactHeader;->dropdown(Lcom/connector/firewall/ui/FirewallUiState;Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;)V
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method
