Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762143;
	b=As3Q4aUWplwYVkDLaVb3WdwHQ0gH1BrqTJ1pf5mHyGnO0ecWuUlkoDDse6gVsVbClY/e
	 63QDBcjMdJGUbCSlqkyEeXrrCPHb9mi8lU1DREjFe22UH99xnlCafMWVc5wwaiEKPZaMc
	 bUOjOxmMBGaUIL8k6RO/DNNHF9PR60C1K9CK5Hptf2k3gp5Sz6OBtt89WZw+qV+V4BYYt
	 J2lZQA0ZhT/8X3TSqMSyl7PRUPd8T51sF10VSfjyblrHUjLFRb/lgx14obp0353rUjPqM
	 pvt8AegCQoNBrFsZ+XZQ3fJoU9j/+U3YL2qW7dAd8Qv1UdRSJ9kynWUizuq4nUXh9CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762143;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=hSvbdgfMx8dEnL4eKM9c3xuQ6qviAYlzToQXlXYInT8=;
	b=XTNBMdg4i0DvFJCmFF+KK4JlKAsl9agRXh9Gj9sKwnwWFL/KgN4stgHAgYzukUYSg8ZY
	 2YRgz4P9vneJCu2gkcCQPIYBMsiRWMci2vE8Jfysjv913Uwbm0h85yIPqho4J6UvvEbqL
	 qVfpbqzn5VgeGIyPAzdHeGbF2tvibf9e524lbPRQHUI+NRG66NvmyxXPg1ovfGqUbQkIF
	 7D4CjsZ6s3s1pZlzYrXDYs7ZOJF2teLOrBvHHcCw3IM2dtG1SuAMaYgzvTVcV/57AQ6QC
	 8qwLWlszoimVj5M+lmWrEDZQf1x1EAhY7y8/pJLqhUG56IZhLOxUxqjTmmka0Sadrvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=o6C3w8+X;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE2D606A6BB
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 20:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE2D606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=o6C3w8+X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762112;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=hSvbdgfMx8dEnL4eKM9c3xuQ6qviAYlzToQXlXYInT8=;
	b=o6C3w8+XVHRf1V01D9EijdO2gteuN2YEtpSqS/NtDY/xFfVuVtxX3oej6gxsoHSFdsinV0
	gJJ5F3B+/F+LjPDgeMaI2aD0ACsVQMgLM9KjOSaDNa+YSdZe3outXrwTWil0BC8paWrn3g
	AvcUMsye8HGbYbhLKZh8Xz42wfsESrg=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id e77e53f9 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:12 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Subject: [PATCH v2 00/11] m68k: mcf54415: fix ColdFire edma-related issues
Date: Tue, 08 Dec 2026 21:35:04 +0100
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0K6dgwtCNaV9zAsCkyhIoXMIGoId
 7fgAVy+n///WwQjOWRxiRZBODt2gw+gDpGoWuMbBFcHFipWmVSxhJcboWPgqTfUKah7A9a9QaX
 mpBNZ2qxWIoxHwhDvx7fix/ws71hN29vWaB1PA3128yy33l/JLCEGrfP0bK3UOsmvHZLHB/BoK
 jwO1IhiXdcvkvxQjdUAAAA=
X-Change-ID: 20261201-wip-ks-stmark2-dma-fix-24a5931bf6d2
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, 
 Sashiko AI Review <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2

Fix a group of Freescale ColdFire edma-related issues.

This patchset has been driven from the following error:

[ 5.520000] fsl-dspi fsl-dspi.0: DMA tx timeout
[ 5.520000] fsl-dspi fsl-dspi.0: DMA transfer failed

A sequence of issues was causing it:
- ColdFire mcf54415 dma support has been disabled since couldn't work
  properly, due to the default ACR registers setup to have a fully
  cacheable (non-coherent) DDR memory,
- as a consequence, fsl-dspi and other drivers using mcf-edma driver are
  not working anymore (error above, and other similar),
- additionally, some other issues preventing edma driver to work has
  been fixed (some reported by Sashiko, except for the last patch of the
  serie).
 
Together, some minor adjustments in the architecture (m68k) area has been
done for the proper "edma fix" purpose. 

Important note:
this patchset has been developed over (and depends from) the patch:
Greg Ungerer <gerg@linux-m68k.org>
m68k: coldfire: fix non-standard readX()/writeX() functions

Link: https://lore.kernel.org/all/20260907134037.1855408-4-gerg@linux-m68k.org/
Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>

---
Changes in v2:
- Split clock enable and id_table setup in 2 commits (now 7 and 8/11).
- Improve commit description in patch 10/11.
- Link to v1: https://patch.msgid.link/20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org

---
Angelo Dureghello (11):
      m68k: add DMA global pool config
      m68k: add DMA global pool setup
      m68k: mcf54415: add defines for DMA global pool
      m68k: mcf54415: add DMA global pool initialization
      m68K: mcf54415: rename mcf edma clock name
      m68k: mcf54415: align device name with clock name
      dmaengine: mcf-edma: add platform device id_table
      dmaengine: mcf-edma: enable module clock
      dmaengine: mcf-edma: fix wrong BIT() usage on u64
      dmaengine: mcf-edma: fix wrong error handling
      dmaengine: fsl-edma: fix missing big-endian swap

 arch/m68k/Kconfig.cpu            | 14 ++++++++++++++
 arch/m68k/coldfire/Makefile      |  2 ++
 arch/m68k/coldfire/device.c      |  2 +-
 arch/m68k/coldfire/dma.c         | 30 ++++++++++++++++++++++++++++++
 arch/m68k/coldfire/head.S        |  5 +++++
 arch/m68k/coldfire/m5441x.c      | 11 +++++++++--
 arch/m68k/include/asm/m54xxacr.h | 21 +++++++++++++++++----
 arch/m68k/mm/kmap.c              |  5 +++++
 drivers/dma/fsl-edma-common.h    |  6 +++---
 drivers/dma/mcf-edma-main.c      | 39 ++++++++++++++++++++++-----------------
 10 files changed, 108 insertions(+), 27 deletions(-)
---
base-commit: 36d2d9084e75ecb2a4412766151856fab7a7686d
change-id: 20261201-wip-ks-stmark2-dma-fix-24a5931bf6d2

Best regards,
--  
Angelo Dureghello <angelo@kernel-space.org>

