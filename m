Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762150;
	b=XIZcb6TjgqGQSi7B5Zq/rUQfShftJSmGYekvif2B8VgNvYF7MghYYPbAXG+E4dIg5ojq
	 EaozrdszJM6wE0OErytqAIrS6kpx/RAvVBedxp1At4LIVBku4QkckqKxiQpwU748YE6g9
	 gSioJtpoWF3wlMpV89X+7qIujnOFduYPex+L19HtUFSIKBCpzHUzmlgkWEnt6dNPm+tBK
	 7AZH+JhuTgDPscce63ZM3rzJBeXbXlN6/GNNTQYBFJdGZGy8YO0iULHZnDKC84+1rfnHT
	 4c5HRBoA/h0qQcmiyRAOaEVEl5ZWT9dSUBxBswu6pOXObHVsazbki0CGmj6+s200n9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762150;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=8wVa+NbaABhOEQt2e8Jh63o8KRd1A0MchYdnc6v6wHo=;
	b=TNf1gFJ7q90TMgmdHZS0MB4rP7tsqs8O2KJo4If7mG2M92nTi5RYafcTERI+9GPYUoDG
	 8Tgu7WdQXhKr09pE0H2cyloWup99ZHBrNWrLXAJ0PslswuT6D272HlGdZzICUSHgzHRqU
	 MaBGttjowddN5vdwyCatUURepwVNTjZwCqCFjOYlwn1usszr16HKvQHjEdaTQwfxsJvJc
	 czbFNeSAmNSdodoA3pyr4SOuVAlhukOlsfFN9Jti+N2SM+8D7HnspGdoFdGmEXDtrFvSZ
	 iv5ttjCF1mxzj+k0l/sSUQzfz7nkZC6rb5rrh6/Yx7m7BP/YNHUIPYy9+Avxlp8JVhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=cSYszwpy;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D50606A33F
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 20:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D50606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=cSYszwpy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762115;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8wVa+NbaABhOEQt2e8Jh63o8KRd1A0MchYdnc6v6wHo=;
	b=cSYszwpyvVs8jexQ/ATe741sXHz5PtBISqwnxXQc+jQjaperlN4TsEhxOGZiF4lDV6jnJf
	eL2uuuzclJVfIqLR/pAxOhbpDc7FGVXV/smtfgtWxrXprbnLsIfkEr1uKSAF3nXnYBIzFK
	6im1w2pCUDoApME1wifZj+xBAv539N8=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 6ed2970c (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:15 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:10 +0100
Subject: [PATCH v2 06/11] m68k: mcf54415: align device name with clock name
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-6-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.2

Align device name with clock name.

To get the clk from the driver probe, device and clock name shall be
aligned.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/coldfire/device.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/m68k/coldfire/device.c b/arch/m68k/coldfire/device.c
index f0963d53976c..80ecb5de62dd 100644
--- a/arch/m68k/coldfire/device.c
+++ b/arch/m68k/coldfire/device.c
@@ -542,7 +542,7 @@ static struct resource mcf_edma_resources[] = {
 static u64 mcf_edma_dmamask = DMA_BIT_MASK(32);
 
 static struct platform_device mcf_edma = {
-	.name			= "mcf-edma",
+	.name			= "mcfedma",
 	.id			= 0,
 	.num_resources		= ARRAY_SIZE(mcf_edma_resources),
 	.resource		= mcf_edma_resources,

-- 
2.56.1

