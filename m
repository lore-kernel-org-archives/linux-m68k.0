Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342219;
	b=n0ryKIlcaeFtIg8DQ+0XtZyYKyR3DL+MkBJUOfSkM+fFb5W5eFWK8wWtPWlyFP1848EZ
	 rmX4yKDSBQ40hoP4tZhqvYbPQ1e62tfauKctFkZQy+e2mJzpqhQStKyZsOOUE03HSt9Cr
	 7aEJRAwBJAsosut+dswzmUMYFvgB3Aicp/lWbjaZ0YrhY9vyxtxGglnLWtP8MdLFwuZKk
	 gg16gibpXWuC14f3Lmupx5mO/2PgTkxnbHE0GtbXGdr/uHgiluLyRyFdRlRrkSlZD6nc9
	 sVa2rk1EhIihGpOwwbFS+OUPY/5/drUOe38B2jpERA3ajKhy1e1VRJMldRNEz4KgVEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PsVnTVjAXuFI4FsoXgBFiN3ezbpm2Wm9yc2XfgZSMpY=;
	b=p1aMFs3/os7lBqZF7AAXBmCMjrqdw9Ys/WdWrgslPAEVMASipyjR0pGHwkXLimhVhVWa
	 ku/GHeEDnDTwtcELmQX/28NbqwH7Uu+KSF14ndLFJRYBFiNg1CYXR1M+iSHdyMevRg5zV
	 mYB+ln4HSYCXi98XB7RkufLz2vlBILdWpQlT5iewkmsf+WwkIE7fDb2XSvlRfa68aUX7h
	 mZxqyosic98MaOHVOrcPV50knFrdLISLU4F5XlTcGcYUSwEWKNFy/ggYK2egkVEyCxNcl
	 RJ7rA6J0Hwcw2ZEiIHqQ1YBlVsKUF62PoBmuv4UgV0GbRZOP/AzM5twWpA7xUm+8+2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=MccECfyv;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1345A606A322
	for <linux-m68k@lists.linux-m68k.org>; Thu,  3 Dec 2026 23:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1345A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=MccECfyv
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0458cc9easo4124625ad.3
        for <linux-m68k@lists.linux-m68k.org>; Thu, 03 Dec 2026 15:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796342217; x=1796947017; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PsVnTVjAXuFI4FsoXgBFiN3ezbpm2Wm9yc2XfgZSMpY=;
        b=MccECfyvpI7XeI5KufO+9ipPMT6QwP5Hp6SCC6w2BDibXTpNVjlTxcGBgnVuwwVXrB
         OxgDt+LdRw5Qmq0uZatyohZhksbxA79EAWeps/VgkmlEhNn83bjepnyVn4I+JG9LU7DN
         umgXnbgHnsoQiYuz9l4B0q3ehkQYq4Bd3OS7Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342217; x=1796947017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PsVnTVjAXuFI4FsoXgBFiN3ezbpm2Wm9yc2XfgZSMpY=;
        b=20aSyfKfxEs5DUwHEDSvF+2tYvLHkm0IIIT/AwctA2kojANh/eXTkcMeE2mpqJfDdd
         3ksqzDGTeyTXAamzAbRUM/iqhfdoEn03vEK79dJynXuI7zmIqtBbjLCZif3J57STmUWF
         rkhq41nw3x96kpHVXAV5jKB5VONBD64SEbAT5M1hSb5WXPi9BUpGwj3Xm74jJ8zNGY5C
         ratDzSeZPeouNOaMyV49+OXdnzrrdQp0KbFf/pgg0tTs6U1WJlG5L0Zxvt+yRvaRQylp
         1jdsUdy8bst3o4YbdsbjbgWKVyZBxK/IYocKYAkzvrbkSUVr+cG3JyhDl4KieQDuu35j
         X31Q==
X-Forwarded-Encrypted: i=1; AL+hErEyaLyY3YndykiUOap6jGlF7NVb5PyYsIAPadTO+dgTre1OajanWdpdC0KUwYG84Uob8AiZTAP4+O9C@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z+iw1KHIDNgSixxy8u92wtq8es0JIHRGwVDZ3MMHGMkzhiTIZG/
	7/yovmooamZErruPQ9QRDfY/DfSX7rra0NCDgcTI2lrxeiLxGikbVPA9Gvreil46Pmo=
X-Gm-Gg: AZFdTZfT0KyNXvI3luGbNaVSP0CiovhwaEr+VKes7+wRhHSqE4/QF0eBAxry1kVzFr7
	KZhVV+rpFBoucTFz28WMY2I57PcjGNTugC1dJLxU/yyzDxSvdb6fP24d4axqvMvq0M8GqTL3HIh
	u156rPrsgT14vVHVEZOUhv+dNg09JKAyHW5vF1irVrYNWGq8MXbVTDQbzzv4Bg8iO6qJ9I9Mnwx
	6aVnVPvDM6X/GyD7FD7Lz+TboI6Q5Zcqdi6WXe8WmKs7D67dVDH3z8q7xyi5qfHy9fp2QG6KX+g
	fpi49KtH10K8EEPTw9Pj3E0WG0cmQ7egyiBB37Gm6Tn89On416TvzGvbULAK/h2vOKEHbaScqtH
	HufwdUdca9/vxHJ/Foy0spFvGl6HFol3AS61iBe1l+G0fUjxOsaadEC64Luw7T0OtMP1oB4hKyI
	D6PSN9GJ6/wHqtztQqE1+x6BhynH2DMWhtR4vLaDrDaYM4p1En2zg1aco2SLdG3mk0nsmex27E8
	r1bSkmwqyhmZzVIKY6yQwFo/G44SRQ6/5DRUR4PGVnk58T9blxcKh2QwP2UZAOc6f0b4A+r33SO
	eLbvLbluHV/LWEcz9lOY9/76orzgvKGEOSx+D3oV30PgmrFw4zc6+H6TvTPidLlewfvUrjfu
X-Received: by 2002:a17:90b:562c:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b5e0636263mr132205a91.31.1796342217015;
        Thu, 03 Dec 2026 15:56:57 -0800 (PST)
Received: from shiro (p1721212-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.166.141.212])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm934064a91.14.2026.12.03.15.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:56:56 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: geert@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org
Cc: linux-kernel@vger.kernel.org,
	visitorckw@gmail.com,
	laurent@vivier.eu,
	Daniel Palmer <daniel@0x0f.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Denis Ahrens <denis@h3q.com>,
	"Steffen A. Mork" <linux-dev@morknet.de>
Subject: [PATCH] m68k: mm: Set min_low_pfn to the start of RAM
Date: Fri,  4 Dec 2026 08:55:21 +0900
Message-ID: <20261203235521.2914377-1-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Currently min_low_pfn is the first page after the kernel image.

Freeing the init sections causes some memory at the tail of the kernel
image to be freed and become available to be allocated.

Since commit b12d66278dd6 ("dma-direct: check for overflows on 32 bit DMA addresses")
dma_capable() checks the memory that is about to be used for DMA isn't
below min_low_pfn so if memory allocated from the freed init sections
is passed in it'll be rejected because it is below min_low_pfn resulting
in DMA not working for SCSI etc.

The kernel image itself is protected by memblock_reserve() so we can
just set min_low_pfn to the lowest RAM pfn without having to worry
about the kernel get stomped on.

This also means the workaround the virt machine had is no longer
needed so get rid of that too.

Fixes: b12d66278dd6 ("dma-direct: check for overflows on 32 bit DMA addresses")
Tested-by: Daniel Palmer <daniel@thingy.jp> # Amiga 4000, MVME147
Tested-by: Denis Ahrens <denis@h3q.com> # MVME177
Tested-by: Steffen A. Mork <linux-dev@morknet.de> # Amiga 2000, Amiga 3000 (FS-UAE)
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---
 arch/m68k/mm/motorola.c   | 2 +-
 arch/m68k/virt/platform.c | 3 ---
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/arch/m68k/mm/motorola.c b/arch/m68k/mm/motorola.c
index f3efa0d13963..ad7777541100 100644
--- a/arch/m68k/mm/motorola.c
+++ b/arch/m68k/mm/motorola.c
@@ -511,7 +511,7 @@ void __init paging_init(void)
 
 	high_memory = phys_to_virt(max_addr) + 1;
 
-	min_low_pfn = availmem >> PAGE_SHIFT;
+	min_low_pfn = min_addr >> PAGE_SHIFT;
 	max_pfn = max_low_pfn = (max_addr >> PAGE_SHIFT) + 1;
 
 	/* Reserve kernel text/data/bss and the memory allocated in head.S */
diff --git a/arch/m68k/virt/platform.c b/arch/m68k/virt/platform.c
index 764f556b4b32..1b3b99dd9557 100644
--- a/arch/m68k/virt/platform.c
+++ b/arch/m68k/virt/platform.c
@@ -41,9 +41,6 @@ static int __init virt_platform_init(void)
 	if (!MACH_IS_VIRT)
 		return -ENODEV;
 
-	/* We need this to have DMA'able memory provided to goldfish-tty */
-	min_low_pfn = 0;
-
 	pdev1 = platform_device_register_simple("goldfish_tty",
 						PLATFORM_DEVID_NONE,
 						goldfish_tty_res,
-- 
2.55.0

