Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164846;
	b=mk47QenG3IfJJTG7wi97L8ZbUdEb/jQBPjySlsQYU5D1rlepZwNk4YIiUBPpjfpiU+gy
	 mprMnRMeke4NQJYbzYvO8QmuqTjs3AELr1fkazNeO3Qw6WNKXX4Xz2onLtjvF8MaWFg1p
	 1ESWxQl/9du7r5WSskSB5VWG/7qVS6KNbvU70Ds0yptPqJLM2h3A8N3KeDKYA/xmz565N
	 MZDt413Ekt7OwNzDuyFyPjMDsA/1MZ7QE2L8NSPiR4kNyjMT0Pms51mfDIU7fSuufToyE
	 DgTX5jxegV7jTKHOy/8TldNOJQ58bgzIG/SFrl7ErhabtKv+mhtBhuj0ESw/Odflkzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164846;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=F4FIrjI0QVsdvNgNYUOVOEr/rTZocC7bdj0NovppTxY=;
	b=JVvB1exhLF7MOX8Bn44c4vOsnyUleuYDGBUELGE9UW/r6O/SywOqP8FvGmqkHHbfGlfM
	 q4ObSvvrNgg/fAa/5wvSY0XeNamiP2NJaKPkk+YvRexsoSBMBoe35n4TuaG0XqEz1L8IW
	 qyjBRb7m0aDwvjX5+rUvaR0mQGWQiHREUXwP/dg+XB3yW6+peVAcF1WpY8vzALVE8qn+d
	 WOZxVS81qV8rdyugzuNOqo5WFuxA2NjbbRwGvtAb3DhDyIMGHHQidiNhetCs92CRV70a4
	 l5L6JVDKBN8S+oemZ0zDF6ae7Zo74V0hHUBqEIwqFc5xCJvfm/TuLoI9HZXClZDC/og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b="Jfmv/yoD";
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5623606A323
	for <linux-m68k@lists.linux-m68k.org>; Tue,  1 Dec 2026 22:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5623606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=Jfmv/yoD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796164818;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F4FIrjI0QVsdvNgNYUOVOEr/rTZocC7bdj0NovppTxY=;
	b=Jfmv/yoD7SH5Rh0pqGd6pHlHQD16A/sqpBwhegA/9kTXdgSqU+EjE6Di63CGvqM25x+CIC
	arest4VKETmt2bvAp4oCkEWowN9aiTs88qOUHPyusJWk87tLJftQewzMroKE+tX5Xvm2tX
	SEEq+abUueRrQTCtMscbQJhivDxVaGk=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 17b220f8 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 22:40:18 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 01 Dec 2026 23:40:18 +0100
Subject: [PATCH 07/10] dmaengine: mcf-edma: enable edma clock
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-wip-ks-stmark2-dma-fix-v1-7-99748ff19937@kernel-space.org>
References: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
In-Reply-To: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@sysam.it>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, 
 Angelo Dureghello <angelo@kernel-space.org>
X-Mailer: b4 0.15.2

Enable edma clock on probe for ColdFire (mcf) edma.

Actually, the edma clock was default-enable from the ColdFire arch init.
To be sure that module clock is always enabled, whatever defaults are and
could be in the future, enabling it.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 drivers/dma/mcf-edma-main.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index 4ed0ce644e37..4e46110a2a98 100644
--- a/drivers/dma/mcf-edma-main.c
+++ b/drivers/dma/mcf-edma-main.c
@@ -3,6 +3,7 @@
 // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
 // Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
 
+#include <linux/clk.h>
 #include <linux/module.h>
 #include <linux/interrupt.h>
 #include <linux/dmaengine.h>
@@ -145,7 +146,7 @@ static void mcf_edma_irq_free(struct platform_device *pdev,
 }
 
 static struct fsl_edma_drvdata mcf_data = {
-	.flags = FSL_EDMA_DRV_EDMA64,
+	.flags = FSL_EDMA_DRV_EDMA64 | FSL_EDMA_DRV_HAS_DMACLK,
 	.setup_irq = mcf_edma_irq_init,
 };
 
@@ -186,6 +187,14 @@ static int mcf_edma_probe(struct platform_device *pdev)
 	if (IS_ERR(mcf_edma->membase))
 		return PTR_ERR(mcf_edma->membase);
 
+	if (mcf_edma->drvdata->flags & FSL_EDMA_DRV_HAS_DMACLK) {
+		mcf_edma->dmaclk = devm_clk_get_enabled(&pdev->dev, "edma");
+		if (IS_ERR(mcf_edma->dmaclk))
+			return dev_err_probe(&pdev->dev,
+					     PTR_ERR(mcf_edma->dmaclk),
+					     "Missing DMA block clock.\n");
+	}
+
 	fsl_edma_setup_regs(mcf_edma);
 	regs = &mcf_edma->regs;
 
@@ -262,12 +271,19 @@ static void mcf_edma_remove(struct platform_device *pdev)
 	dma_async_device_unregister(&mcf_edma->dma_dev);
 }
 
+static const struct platform_device_id mcf_edma_ids[] = {
+	{ .name = "mcfedma" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, mcf_edma_ids);
+
 static struct platform_driver mcf_edma_driver = {
 	.driver		= {
 		.name	= "mcf-edma",
 	},
 	.probe		= mcf_edma_probe,
 	.remove		= mcf_edma_remove,
+	.id_table	= mcf_edma_ids,
 };
 
 bool mcf_edma_filter_fn(struct dma_chan *chan, void *param)

-- 
2.56.1

