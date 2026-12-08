Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762151;
	b=qGT13ouMLkAjIMYP3b3AdZQfcjD0BNbwHe7O5r9xtuIbYkvyeQ6MrgTrOTBk0Nr3SshM
	 /6vl5WCA8T9UIdSm2Uy6tQuw9hBbiOG4lhD0Cup2RiPolFKzsyqZpqg3vQl5tiZ93oghk
	 If9kHvp52tWx+fuHD6/uLYVgoLQRMPe3ewX3F7ngBfDhbeuL8oS9Xiprwx4+Bt1EidIMW
	 SGwAkIte2jLwl9yJR5CgJILUOAxnLqMpLtNAb4O6vUyjUkR4n4kYh/6pbnI7ebIV3BcIW
	 HSS4xNpgrhN8NJiQWtjlYL2dL5zzxGTkJ83bB/uQbnls+6MkfEcAe2l5Eo5JpzdDQ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762151;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=uPLzuoeS+l0rmBpxcTgyAcsAoiAeSbhPQ4SK5/SXmlI=;
	b=g7v0748/mciilBc3Al6l4pDkdS5RkzrUPq3xija5lqupySJZ81HnTu6PRp0t2xHF4jOh
	 3ipwrf88EhBk+7aiMm3JyaI+zX1IE982OcsQij6gUgrARukRSLZ5r8myEvO5YCsBRPHDT
	 WnKTOPyolbhRGNJZ8PKsGlU1xvhjuZ8usq5iDc3Og5CPGAo8dbQCR0CA5KRCsLPDyr5/s
	 REups6pCqr9DMorBFcfLp4y6+aC7eodkFgD+wexSPgrRMd9cxl9ddf1iwqsCXf+5ZGuRn
	 K3BVYs9YdfDL46IYqmRiKbIMFNP+xhJDzsy4FCkK91YgTpk0fqtnXNTv1LfmFLnrE3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=vSrmX397;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE4C606A335
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 20:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE4C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=vSrmX397
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762116;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uPLzuoeS+l0rmBpxcTgyAcsAoiAeSbhPQ4SK5/SXmlI=;
	b=vSrmX397+AkW+EiSt9W7RsgTVB34Dt/enDHZ7J1vCaMhOwtSQxsy03g2vxo0GVYlFBvHHK
	YX++YwJM0m43vEBAERPirDWm21i2Q+emGCtjotpBdUfLG9wMIbBsgMnURkDm5rt7OOmuGV
	z32nge6ArpsbPCzMOuf+OlecLYHhoDY=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 1a26a164 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:16 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:12 +0100
Subject: [PATCH v2 08/11] dmaengine: mcf-edma: enable module clock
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-8-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.2

Enable clock always, independently from arch defaults that may
change.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 drivers/dma/mcf-edma-main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index b5844a8d765c..cf2048bd77bb 100644
--- a/drivers/dma/mcf-edma-main.c
+++ b/drivers/dma/mcf-edma-main.c
@@ -3,6 +3,7 @@
 // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
 // Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
 
+#include <linux/clk.h>
 #include <linux/module.h>
 #include <linux/interrupt.h>
 #include <linux/dmaengine.h>
@@ -185,6 +186,12 @@ static int mcf_edma_probe(struct platform_device *pdev)
 	if (IS_ERR(mcf_edma->membase))
 		return PTR_ERR(mcf_edma->membase);
 
+	mcf_edma->dmaclk = devm_clk_get_optional_enabled(&pdev->dev, "edma");
+	if (IS_ERR(mcf_edma->dmaclk))
+		return dev_err_probe(&pdev->dev,
+				     PTR_ERR(mcf_edma->dmaclk),
+				     "Missing DMA block clock.\n");
+
 	fsl_edma_setup_regs(mcf_edma);
 	regs = &mcf_edma->regs;
 

-- 
2.56.1

