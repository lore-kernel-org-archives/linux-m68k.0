Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164845;
	b=fmcR812wbJGq3BHHkNe2Bv5nViNbfxqMSFN2oqqsJdH4R1BZKYEIbZPQy+8KUFjqTtQa
	 9hCZ04GprlH4S5C6EREtfc5ZSArN/hjTDIeIXOoQwF96qA7bHMfYn0rB48UXCknAGOmJD
	 ua7Mqc/X/MOBrn9cL/kmTtBlDf4UY14z/ajjPf6My+RtHpS6F/WGZ6nXjPY3NgRs5xiMb
	 TkPOIXlh/jGOUy4g5YPhmwkUiC/cBT9E6f9VYFL4tVv26dkV2B4C78LdQyp4PdFXH3/5J
	 8/U+XR1EJV5K21hMMbO2d7WyCZvD5/asS57XDq47V5oXP85CRYzvHKsZPkqupWeMxdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164845;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=8wVa+NbaABhOEQt2e8Jh63o8KRd1A0MchYdnc6v6wHo=;
	b=y1eTa/Yrco5FG3ornodi04QjSFwocg9sjM0RL+MTxTZXGY+G57F2E86LEnz05wyU0z9W
	 Pc+WWfMjZR8g+nZ6Cni8tkp7fD47WQsAAqlAoKgGMOYM/2ycrS2nEY1YUXdNbJV2EKdpD
	 jhFF2Xbuq3Jg5KfrPqpAcdNXVIkRb01dDZtejSMGfXUUr+dInFNQg28vDLoOBH8LW2PVB
	 RTotH7zzlE8dQnZ9HMQQmVfqlWYlY1jlIHbLjryJG3BT+8oYO9r/5c2ASMt9aEH/sLfm6
	 2FVrRk5/2BQcFvUQdao6ZwFZXqnCcQAHZ+GvZDcndM31D1A42Sy4XWLe7zhzZ4lbsHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b="Xode/iRb";
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5E2606A31A
	for <linux-m68k@lists.linux-m68k.org>; Tue,  1 Dec 2026 22:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=Xode/iRb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796164817;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8wVa+NbaABhOEQt2e8Jh63o8KRd1A0MchYdnc6v6wHo=;
	b=Xode/iRbkgRi9scU3P4llB0fe9Wi+XvmzWmqq150jRdX1b/KqLWfa5ynK64jCnFxIrsn05
	ARkQCRoddnLB2741RtS4vNQBKTm4peXQzWNZocZP7KAcgpZnLV4r1pLpvMSsgCjc3pgALj
	V2avgLV9f9vE2Gp6mnyKysiQoHtFQNA=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 64418727 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 22:40:17 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 01 Dec 2026 23:40:17 +0100
Subject: [PATCH 06/10] m68k: mcf54415: align device name with clock name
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
Message-Id: <20261201-wip-ks-stmark2-dma-fix-v1-6-99748ff19937@kernel-space.org>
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

