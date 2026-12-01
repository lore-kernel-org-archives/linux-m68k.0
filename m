Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164849;
	b=d+KZbOhpNmTeLWISfDMma4Vy+55HIRreB7a5PXl2IIJ1sBCBK9XMu1KGLdcUv1fDgBcf
	 ALLh4IHMKEcKy8dRQvNCB7uSxqYxmtJlX7/6jEwGKKnAPZOoojAzYWy77PvO9qWyblxFX
	 9eP0HhXOrzR1M6vlZSneXamcP5AprOHgo15wx++GKZg1Td46xcd8GctmuQgNBFpkYbBJu
	 IdxvImzqiynLMbRsEFKbU64CtgljejVvVCdUCZeyxyPN7/Oudqn7/gxuYff3qF6/Hyl+P
	 8dEq40lYDsTpizu20qz1Ur4fk3NrPi8rx0BJBiMgWwtVn2oc+XUYFywX1ku0wK9cISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164849;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=/fwlxXxyO1Gf6UDqEInGZNcAxqtZhejvREg69VNxaMM=;
	b=dKkuzwhuS0mmcSqkOwFkQIm0ZJTjx8Jzid9fw+zG8Rdk34Q1w4ULTouMf3U+l6J/i3jN
	 y2oz00smbgnqXZrX1tmA4hd3q+C2FBMkDgTuHt2Bazbdh742/0nVMlTgc1uHOn1D9K17R
	 TRyw7fDRyYNyvwYS+dw7xJbtaOBO5u83O0Uo5/wKzGLHOKdYtIatw/DdFNtmMbjj+ds/p
	 PMLs2p5C+jCIEr//Ql1eNr28FxT0dJviAk59b06xREuJPtFpFg7zAy5cakcA0qDdCziQw
	 lokZo4DmfZRhyF6m7Pkmq219tpt7rx/F872k4RIdu+SKkNB0aoGzGAfTYHyxIKBry9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=e24jjukU;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7844D606A320
	for <linux-m68k@lists.linux-m68k.org>; Tue,  1 Dec 2026 22:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7844D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=e24jjukU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796164820;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/fwlxXxyO1Gf6UDqEInGZNcAxqtZhejvREg69VNxaMM=;
	b=e24jjukUFtxv2XU4XZlOrXsrl+Oie5QS27jkWaxtr8Xb2kr2A5/Id9tXfyH/Tz1gMInZ+r
	sYTX0ZciMGD6y2RDBmTlp893qBmM7wMhrOg7EEMP9mzLdbYmavmgLNN9Jupv8T+mB6R9wv
	87MM1jDG93qWNC13VpZCt5UVbWDRDgc=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id fd5d986c (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 22:40:20 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 01 Dec 2026 23:40:21 +0100
Subject: [PATCH 10/10] dmaengine: fsl-edma: fix missing big-endian swap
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
Message-Id: <20261201-wip-ks-stmark2-dma-fix-v1-10-99748ff19937@kernel-space.org>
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

Fix missing little-endian to big-endian byte swap for BE CPUs as ColdFire.

Writing CPU iomem hw registers for native BE CPU must happen with bytes
already ordered as big-endian.

Fixes: 3f2282931f00 ("dmaengine: fsl-edma: use _Generic to handle difference type")
Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 drivers/dma/fsl-edma-common.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/fsl-edma-common.h b/drivers/dma/fsl-edma-common.h
index cbb077e98f55..7e82b0aabc6d 100644
--- a/drivers/dma/fsl-edma-common.h
+++ b/drivers/dma/fsl-edma-common.h
@@ -296,9 +296,9 @@ _Generic(((_tcd)->__name),						\
 
 #define edma_write_tcdreg_c(chan, _tcd, _val, __name)					\
 _Generic((_tcd->__name),								\
-	__iomem __le64 : edma_writeq(chan->edma, (u64 __force)(_val), &_tcd->__name),	\
-	__iomem __le32 : edma_writel(chan->edma, (u32 __force)(_val), &_tcd->__name),	\
-	__iomem __le16 : edma_writew(chan->edma, (u16 __force)(_val), &_tcd->__name),	\
+	__iomem __le64 : edma_writeq(chan->edma, le64_to_cpu(_val), &_tcd->__name),	\
+	__iomem __le32 : edma_writel(chan->edma, le32_to_cpu(_val), &_tcd->__name),	\
+	__iomem __le16 : edma_writew(chan->edma, le16_to_cpu(_val), &_tcd->__name),	\
 	__iomem u8 : edma_writeb(chan->edma, _val, &_tcd->__name)			\
 	)
 

-- 
2.56.1

