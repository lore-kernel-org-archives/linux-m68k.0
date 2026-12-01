Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164844;
	b=k+G5bSUs0jYa+a3EyA2RRFRAFINppB6r5vlqLOt82Y5rCQ7TBnqnx8j1DPJrwbLTs2Tg
	 Wc/Y7MLtDUtGwmHqKgk6U5PCHAp0jBpGvlCXeBSEvEdBrEQWeBeEzN7vXksJQ5QrHRVB9
	 lSI+hgwtm6W1+1pkC0zBEpTHq4yadKxWYmg1FbGy1jvWNjNZ+jnNjTdpItyG0RwDYzr3y
	 69RJi5f6VOEx7B41HkYRHlRkrnm0UgwzX2aqsjqdyiplPnNa3phvqtweZ7F4Gx+qmQahL
	 DEC5O74OKQVdXPc1/9KAR0YCJ5XgMPlCF9dr6q6kvK4AF8OIFnmJbvCnOD4KldX+00Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164844;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=O5A3a2VWkduyaoXh+D/Y+TXaAZt8jkZyfNxftSER7xQ=;
	b=5oSDmh+1aGRoh36YUFqtN6HVEt29eT2MD0gdchLja45DXiejPappi9ZrTVaj1QhGDxDk
	 dVGaFEnx6zw5S+grPQaJkRb5QpPe3RMlMjGaUJea+AC/9ThspnSHLHbXqIrt5fladX8S+
	 HVlGBPYVwbUeF3tLXhT6V8vTt2O0+kohOtO50F93YqY6DrDHY6HHqShx6HWDMz3N4TWd5
	 PK+k4h32R52VP/gDPUhK6QWlugwx3sO9bVu81ctKPVekvttTU6VsHVGMCRvySXzlyXPWR
	 WPayS+Xt8St7wX+njXyIDEVkO8igi5xua7o0mam+DKT7krLhDStfOFYiRkxKeS2UTGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=b54sHV2W;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399BF606A322
	for <linux-m68k@lists.linux-m68k.org>; Tue,  1 Dec 2026 22:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 399BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=b54sHV2W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796164817;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O5A3a2VWkduyaoXh+D/Y+TXaAZt8jkZyfNxftSER7xQ=;
	b=b54sHV2WwRgBbSDe7XCU1KfysoL4aIgj2iimXKrkjD+sj0UkgkeEGyQMSJ9HSV2x5alTQF
	0WUstRzaAqn85ym7SH9kZNuakWkOINioASH0XaaJWBZuiBxAZajnEC0Vvdd8cU5tNyC9C+
	VPdGu3DKEJfVNgVUtHT3EsHpKc5XVfA=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 28949482 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 22:40:17 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 01 Dec 2026 23:40:16 +0100
Subject: [PATCH 05/10] m68K: mcf54415: rename mcf edma clock name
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
Message-Id: <20261201-wip-ks-stmark2-dma-fix-v1-5-99748ff19937@kernel-space.org>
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

Rename edma clock name to be consistent with other clock names.

This fix is done together with re-aligning clok<->device name that
follows in the next patch.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/coldfire/m5441x.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/m68k/coldfire/m5441x.c b/arch/m68k/coldfire/m5441x.c
index 214c634cf057..1d4296cbb162 100644
--- a/arch/m68k/coldfire/m5441x.c
+++ b/arch/m68k/coldfire/m5441x.c
@@ -25,7 +25,7 @@ DEFINE_CLK(0, "flexcan.0", 8, MCF_CLK);
 DEFINE_CLK(0, "flexcan.1", 9, MCF_CLK);
 DEFINE_CLK(0, "imx1-i2c.1", 14, MCF_CLK);
 DEFINE_CLK(0, "mcfdspi.1", 15, MCF_CLK);
-DEFINE_CLK(0, "edma", 17, MCF_CLK);
+DEFINE_CLK(0, "mcfedma.0", 17, MCF_CLK);
 DEFINE_CLK(0, "intc.0", 18, MCF_CLK);
 DEFINE_CLK(0, "intc.1", 19, MCF_CLK);
 DEFINE_CLK(0, "intc.2", 20, MCF_CLK);
@@ -88,7 +88,7 @@ static struct clk_lookup m5411x_clk_lookup[] = {
 	CLKDEV_INIT("mcfcan.1", NULL, &__clk_0_9),
 	CLKDEV_INIT("imx1-i2c.1", NULL, &__clk_0_14),
 	CLKDEV_INIT("mcfdspi.1", NULL, &__clk_0_15),
-	CLKDEV_INIT("edma", NULL, &__clk_0_17),
+	CLKDEV_INIT("mcfedma.0", NULL, &__clk_0_17),
 	CLKDEV_INIT("intc.0", NULL, &__clk_0_18),
 	CLKDEV_INIT("intc.1", NULL, &__clk_0_19),
 	CLKDEV_INIT("intc.2", NULL, &__clk_0_20),

-- 
2.56.1

