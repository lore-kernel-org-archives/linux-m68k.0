Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684472;
	b=YgPpiy1qXbQjkM2dwtW41FklUNLVbUbOxJ9u3Az8LmBdVqsxQsCv+qfsxiIvaeOk8bTB
	 403hyUmhI6V1lOhEY0mRPlN0JHY24JP3Mc6ZdVaolsn/10+Sh76jKAQtlJfGmK/y+Q77h
	 MPh6JWzm3812SBo/6I+rdty9GFQsBfllEw3VmSAbn+Hum3Q51qYUnE4AwV9Atner7W36M
	 jlQNdnINb/96E2trn1z87YhR9DjrHde0VZA5em7/BF/OXZh0crv9p3JwvGjcNbOUPF9xT
	 7D6DUP72naUvvDaDRaOd4D76mArfyRpMBq8pBfWJrc/hmPZ8A8q33SvporwNbnGzw1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684472;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=Tzc2j3ObGX4MLqd62hg/M+G65AIHz1QAnzerQ87UHL8=;
	b=MsdpBF/zx8mDqgciohce3jHAKvXXji7Fw00V1UZkC1sGtXgI8jqfBPgY351BuikQC4xQ
	 zph80XbFhfPz6qllU5b8rl+bknSDRS7GiWCum8Gru716/CivSx1EljCDoGXkGabKB/L8W
	 GnD78/GrTzzJHyU+1kJ7jY0Op/E7JrjOAlKbsY75Yf24aAwLJwUnchdLCLQg+/l6jxky6
	 gbuys5C2BhrdgeTMmdnSpjSX0UPmuBsvDwUwwrTv3tXV7P4P2zJIQxRp+sIccHSVnPyHT
	 +6Qc4AChys/wT34nIoBiEJzxbG5TbLpNLuIYqiPVwd10tUA/7NNRXvhcIxV+lLpJUWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3sl0WRc;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAED6606A31F
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 02:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAED6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3sl0WRc
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 89EF240F09;
	Thu, 31 Dec 2026 02:34:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7925C1F000DA;
	Thu, 31 Dec 2026 02:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798684471;
	bh=Tzc2j3ObGX4MLqd62hg/M+G65AIHz1QAnzerQ87UHL8=;
	h=From:To:Cc:Subject:Date;
	b=T3sl0WRc8s1opWQv5JhtVWRRNk6KpJ7MCbFIBa47c0qQM6r5FwBQkOrWGwcb75xwl
	 IHEmWoNNhGezQFXs7U4KH4pPJPfzwo1/dr81xmItAYO97hAgHpr5hQPayhb3sYY1vb
	 PVH9/4SkJ+4JGKHeJDWSGKlXAfQqFcnpXPm7q8g2avz9/wbkkvze5N81UhWUx3wSc6
	 CqJ0b4i9mVcQqPdpK+lQ30gfxPxSxPkXQfxQSRNJmlvFq75dzt6D9C7W/+8vkw8pNv
	 CrElWEOSWCq6zPFzFJEYBVIHutZeyzkZ+MEohR3fwNX3ZY3ZweyXbZ0KGEPX5LI+h+
	 qIFULuZ+vYNnQ==
From: Thorsten Blum <blum@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Thorsten Blum <blum@kernel.org>,
	linux-m68k@lists.linux-m68k.org
Subject: [PATCH] m68k: amiga: Fix potential NULL pointer dereference in Gayle IDE probe
Date: Thu, 31 Dec 2026 03:33:25 +0100
Message-ID: <20261231023325.214049-3-blum@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2188; i=blum@kernel.org; h=from:subject; bh=dqnpHjkyRJycv274l1ieqojAIBpiO9S69NduV66JBto=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNmm+766bgpw3rJywi4RhnfCrjP2zQmQOSy46bjdDq6J+ dUGkXfOdJSyMIhxMciKKbI8mPVjhm9pTeUmk4idMHNYmUCGMHBxCsBEvuYxMsx16TBd9k163pV3 7yUmX3XdPHXTS3fp015RydeKTguX/wpm+B/D/VPx4rH7P33CGgtyYr8+nXt/1U1lG+87L2/3T/y 4N4IRAA==
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

If platform_device_add_data() fails, the platform device stays
registered without platform data. This can lead to a NULL pointer
dereference in pata_gayle_init_one() when accessing pdata->explicit_ack.

Use platform_device_register_resndata() to attach the platform data
before adding the device. If copying the data fails, the device is
released without being registered.

Fixes: 9aed23026558 ("m68k: amiga - Amiga Gayle IDE platform device conversion")
Cc: stable@vger.kernel.org
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/m68k/amiga/platform.c | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/arch/m68k/amiga/platform.c b/arch/m68k/amiga/platform.c
index d34029d7b058..d4f496818a2c 100644
--- a/arch/m68k/amiga/platform.c
+++ b/arch/m68k/amiga/platform.c
@@ -134,7 +134,6 @@ static const struct resource amiga_rtc_resource __initconst = {
 static int __init amiga_init_devices(void)
 {
 	struct platform_device *pdev;
-	int error;
 
 	if (!MACH_IS_AMIGA)
 		return -ENODEV;
@@ -182,25 +181,19 @@ static int __init amiga_init_devices(void)
 
 	if (AMIGAHW_PRESENT(A1200_IDE) ||
 	    z_dev_present(ZORRO_PROD_MTEC_VIPER_MK_V_E_MATRIX_530_SCSI_IDE)) {
-		pdev = platform_device_register_simple("amiga-gayle-ide", -1,
-						       &a1200_ide_resource, 1);
+		pdev = platform_device_register_resndata(NULL, "amiga-gayle-ide", -1,
+							 &a1200_ide_resource, 1, &a1200_ide_pdata,
+							 sizeof(a1200_ide_pdata));
 		if (IS_ERR(pdev))
 			return PTR_ERR(pdev);
-		error = platform_device_add_data(pdev, &a1200_ide_pdata,
-						 sizeof(a1200_ide_pdata));
-		if (error)
-			return error;
 	}
 
 	if (AMIGAHW_PRESENT(A4000_IDE)) {
-		pdev = platform_device_register_simple("amiga-gayle-ide", -1,
-						       &a4000_ide_resource, 1);
+		pdev = platform_device_register_resndata(NULL, "amiga-gayle-ide", -1,
+							 &a4000_ide_resource, 1, &a4000_ide_pdata,
+							 sizeof(a4000_ide_pdata));
 		if (IS_ERR(pdev))
 			return PTR_ERR(pdev);
-		error = platform_device_add_data(pdev, &a4000_ide_pdata,
-						 sizeof(a4000_ide_pdata));
-		if (error)
-			return error;
 	}
 
 
