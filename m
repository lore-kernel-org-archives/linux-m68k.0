Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164848;
	b=kglr+eXvn/wUZqHnzKHmJp/HubO1v9fZVa8SukWiizFGuhfux+yADK38efww/+2eyrEF
	 1y+6PW7Ph/ywAtr5G2t0JjLiVL4z3p6K4iAiCRdcQVi7kn5UOSgCeVUKQIXR/7kjCjq44
	 CHQzyjocZD2PkJildK632eOybQ1fXY+zpB0zfaU/RrGLJydMdoKJ/qJlFhhxl30DZg5wj
	 8T+30fZMiEtC3l2IF+09i/ngyrAPA5IiV5Ch/A06IXyZ3924leNBXrn+equMrJ+FzJHo9
	 uQIt746YXeXPyHQh46uScq14m18IX6GBSiHW7IoLYApOgP4ZMY+n9+nosVSrNsKp8Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164848;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Hu9eckpThBQ7vgatagPbgXWWffRjlT9aqxjaeTOpG+E=;
	b=0qMrrpLmXmftYRpLWfsKpo6YCd7faePh9LrNFR2Py60t9UURf0sshwuqSSg51BF8U1Yl
	 Vwgih6NG2KQCvYxq/gyC4jRVK+97HZ6xW2jLguUlfkoMwwVFBTcyIhMYC/PJzt6NM/1xr
	 a4th1QR0LrSJZtU+htyr4FFbydnPDGUm5peKgIWRcI6NGOpD7W6N9zjahqwywUwuovwzK
	 GNJIAHagzCf+O41mK3U8lN8oMdf5UUFEDPSU/iLXlpYRu021xPJKIk82ovu3LIT/7jIAx
	 N7OWgxFC9xe3v4k2J8ZdOXiPZRX5xXduB5H5PqY4mWV/Xlsfw5ohsgA6SBr3rGHocdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=iu+fD4Rn;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C194606A320
	for <linux-m68k@lists.linux-m68k.org>; Tue,  1 Dec 2026 22:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C194606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=iu+fD4Rn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796164819;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hu9eckpThBQ7vgatagPbgXWWffRjlT9aqxjaeTOpG+E=;
	b=iu+fD4Rnol61q+srmyOFsGIh6qukf74E0ZDT8nd2aaEM7xwH8/NF04O4913H12DV7VDRuE
	x4djVNwQmiug3phHvKHn/TfxDctnyJJMtM2tidVd+drbSKQs0XIN2jCY11+8dDkkPYiDsO
	tZNALHrAN206wZSEXA+lVXcoEYL4JYI=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 0d8420a5 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 22:40:19 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 01 Dec 2026 23:40:19 +0100
Subject: [PATCH 08/10] dmaengine: mcf-edma: fix wrong BIT() usage on u64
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
Message-Id: <20261201-wip-ks-stmark2-dma-fix-v1-8-99748ff19937@kernel-space.org>
References: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
In-Reply-To: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@sysam.it>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, 
 Angelo Dureghello <angelo@kernel-space.org>, 
 Sashiko AI Review <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2

Fix wrong BIT() macro usage on u64.

Reported-by: Sashiko AI Review <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20260907134037.1855408-4-gerg@linux-m68k.org?part=1
Fixes: e7a3ff92eaf1 ("dmaengine: fsl-edma: add ColdFire mcf5441x edma support")
Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 drivers/dma/mcf-edma-main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index 4e46110a2a98..281919f59612 100644
--- a/drivers/dma/mcf-edma-main.c
+++ b/drivers/dma/mcf-edma-main.c
@@ -29,7 +29,7 @@ static irqreturn_t mcf_edma_tx_handler(int irq, void *dev_id)
 		return IRQ_NONE;
 
 	for (ch = 0; ch < mcf_edma->n_chans; ch++) {
-		if (intmap & BIT(ch)) {
+		if (intmap & BIT_U64(ch)) {
 			iowrite8(EDMA_MASK_CH(ch), regs->cint);
 			fsl_edma_tx_chan_handler(&mcf_edma->chans[ch]);
 		}

-- 
2.56.1

