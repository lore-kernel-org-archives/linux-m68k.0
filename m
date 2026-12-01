Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164848;
	b=REgZwPD1PCa3RQTKtpMlalZBIVVd4CN2Nfikxrp3JC7+B+h5lKbJ8bYACKXfbr22tYoX
	 Mkky2rg9NmhaETkjipl23HURoPTZvvblfzFh0lS45fxrl2aCkE01j6R1m3UYpYFwiJz8I
	 4OshXKKd0dy/y/WLu94mUbUotboeFOEbcJO0xq2D2IVyyNVziL3WtYs3/mDPK6dNQHz6T
	 L5v5uctzYCm54x6lOP+0kXTNJN3IYKrbJCrXhZ7tJEJop3uHQd+I749I++SkxIL1IHRfe
	 whmJCULXkoCX/ecBg/apFwe6mkg/NjuAJigPxuBuyTIS29nGbAJNgthjG4r6eouYYSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164848;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=rnrPidhafu1EDqx2YSsAntUqyCBICxfHi1aqfF2B510=;
	b=HShWEnrWdGUbeBaKRHKIkVsOwdr3i1oNVjjj1EXxfOGiK7b4zqIAkCqH1ntkhtAkrEvx
	 Ks1YzGXyP9bXZkNXi/dndSbYsFYCRAeJ7EGB+vJkP0FO56tYQZ7DgH9Bmn7wkr01Oz/5+
	 z8YFpMShkwOMtx5qFX8pwTRYmpuledLfl+YvcveceGme8OkAYB5OJ0ANhKj5rcrAQQP2f
	 yYVp0SD9YyruT0OwzO0ufTl81Y7oYluFcg0LvALKGuxmdm51CTdyDpKf8fUI4fq36ByLV
	 L5yAcdp0DU2Vv1vvf04HBOWb50Be1siudDpxo4Mh6f3ddFCttd6QL92teLgpry5x/QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=0182hqym;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1D4606A327
	for <linux-m68k@lists.linux-m68k.org>; Tue,  1 Dec 2026 22:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1D4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=0182hqym
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796164819;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rnrPidhafu1EDqx2YSsAntUqyCBICxfHi1aqfF2B510=;
	b=0182hqym41cnfkVt3vrfPgxu7o6Z64Lnnx1nFs6vQOZb5eDArRm/JPMQOs7dMbQW15ZVMv
	MPCwTu4f58jE1dizyrUvJHS91NWrL95npMfmoA5eEpu9Pgc7Lk6uHLit5WyT2SiCKaCI1A
	hvRB6Cz3w3tS4KfVIIv4pXIsguFBCUA=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 968d9e1d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 22:40:19 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 01 Dec 2026 23:40:20 +0100
Subject: [PATCH 09/10] dmaengine: mcf-edma: fix wrong error handling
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
Message-Id: <20261201-wip-ks-stmark2-dma-fix-v1-9-99748ff19937@kernel-space.org>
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

Fix wrong error handling on error interrupt.

Reported-by: Sashiko AI Review <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20260907134037.1855408-4-gerg@linux-m68k.org?part=1
Fixes: e7a3ff92eaf1 ("dmaengine: fsl-edma: add ColdFire mcf5441x edma support")
Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 drivers/dma/mcf-edma-main.c | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index 281919f59612..60940c891409 100644
--- a/drivers/dma/mcf-edma-main.c
+++ b/drivers/dma/mcf-edma-main.c
@@ -42,29 +42,20 @@ static irqreturn_t mcf_edma_err_handler(int irq, void *dev_id)
 {
 	struct fsl_edma_engine *mcf_edma = dev_id;
 	struct edma_regs *regs = &mcf_edma->regs;
-	unsigned int err, ch;
-
-	err = ioread32be(regs->errl);
-	if (!err)
-		return IRQ_NONE;
-
-	for (ch = 0; ch < (EDMA_CHANNELS / 2); ch++) {
-		if (err & BIT(ch)) {
-			fsl_edma_disable_request(&mcf_edma->chans[ch]);
-			iowrite8(EDMA_CERR_CERR(ch), regs->cerr);
-			fsl_edma_err_chan_handler(&mcf_edma->chans[ch]);
-		}
-	}
+	unsigned int ch;
+	u64 err;
 
 	err = ioread32be(regs->errh);
+	err <<= 32;
+	err |= ioread32be(regs->errl);
 	if (!err)
 		return IRQ_NONE;
 
-	for (ch = (EDMA_CHANNELS / 2); ch < EDMA_CHANNELS; ch++) {
-		if (err & (BIT(ch - (EDMA_CHANNELS / 2)))) {
+	for (ch = 0; ch < EDMA_CHANNELS; ch++) {
+		if (err & BIT_U64(ch)) {
 			fsl_edma_disable_request(&mcf_edma->chans[ch]);
 			iowrite8(EDMA_CERR_CERR(ch), regs->cerr);
-			mcf_edma->chans[ch].status = DMA_ERROR;
+			fsl_edma_err_chan_handler(&mcf_edma->chans[ch]);
 		}
 	}
 

-- 
2.56.1

