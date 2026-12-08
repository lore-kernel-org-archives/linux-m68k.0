Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762151;
	b=tDEkyJAXkb9tZ4pxjTR7+/ewXWpbRM8At2xRhbqOZfpuW+xBTvmw06lfNUNHTy4CRF+o
	 N8z/D0DFhLk43dEJ15LC6BE6hx1WFASCBkbcj5wPEX/c0GzzcWJm0QXSV14izop3K6GNF
	 Z31TetxLt14i4QAQFfJLmrNoLjb9wJXRBhaNlMxHUBrI0+DyPPp+VBKpWbEFrkKFVgKYV
	 TPqRBlEWnjbDfPU4euB0BXfg5ftKwwoDFFV4h7ZraKmBpokM9XT8tLoNW1boF16aI7Hh8
	 vaZSaMOKtWo1CEuTB/DwBa0XFEVGQQg5jvUlmOldkj1fZ+EO111X+SzTsiIr37XG9Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762151;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=S/45Q28z2E/EEKXA76ykE7t5XupZzsW2VxcSYdPUiL0=;
	b=B5Shh8T+GcDLd4vVdTqWQ9oYYgbXDDKuhc63WiHndJTqpTTVT7U5e78pSZ7NzGn6pQ5d
	 AKEHg1xdV5pNVvkMv0jFBmDJQKM6tmQQqMqSeAzZe1aDtmfk5IVckX0YPIixNQKPCPdGg
	 FjkN/qOAuVuTqEjMhZE8U0nW8/aDf0wiYO/qTbT8ORecIfIl35aIYqZJfnFRAzMXeT2Xf
	 ilZp1m49mnVasbGn32E5tbMgHdv/vQ32oLhtfy+rRotcxF5H2mEtMrT8gBPbxtA4Iv4gn
	 RaPUOXHr3JnTdYd4Nc42m2PThVOU/jC3D+70zUFG/z5FoV0MvKGAlZUe5j48ZjQ8KNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=G6vPe8vI;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAFA606A68A
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 20:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BAFA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=G6vPe8vI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762116;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S/45Q28z2E/EEKXA76ykE7t5XupZzsW2VxcSYdPUiL0=;
	b=G6vPe8vIBheQowLIk3ipCOFWCZajoq8LFfQIkxVzwG0R0VW8Urz7+m6FFjJlboMY9bYCe2
	9aozWGl+GUf3qzhILPtxrzsE81bT2qoR6PdQlgTldCnclAuSM3H66jIaZAUfHssmlauX9O
	XBXkeoJrfEb4O8/v/PSs5sLGu2GON90=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id db44d772 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:16 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:11 +0100
Subject: [PATCH v2 07/11] dmaengine: mcf-edma: add platform device id_table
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-7-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.2

Add platform device id_table to match arch device name.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 drivers/dma/mcf-edma-main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index 4efd1a27d371..b5844a8d765c 100644
--- a/drivers/dma/mcf-edma-main.c
+++ b/drivers/dma/mcf-edma-main.c
@@ -261,12 +261,19 @@ static void mcf_edma_remove(struct platform_device *pdev)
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

