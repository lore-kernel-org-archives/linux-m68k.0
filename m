Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898445;
	b=pVVDR3tiu3l7/55MJm8PphJPf6mAXrj/UtJS2RfvJmXadKZ5T4tYJW4mtkeeNjocEkMN
	 3tCWwajbg85Ix12QI+X9WwF0i7Gy046SWzoTXEfyRnfaU7zpIzG7wQ3iHY2e3TTtKb9c7
	 Ant4fFkO1NbeJvuGrqEjo/ZTiKl9aIeOp4BJ1g7/Suqv2+droxx3+JJSuwSXCvJZRoq8V
	 qHoqRv+iJsCTdkjxX7SrQGQz/hIHr8/jGxb5g0kUpxByzB9fM/pUt9YXmhogbxkfQ9iI0
	 oY/jrcd8z1ct/xQo+rpW79kH9bUcM5iTgcGisLSAZu8+flhbPVXuCYmitR1U0bQvMSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Va1LrMt/FOK+z4IEBdQY7nrnG/0gBRthyt+Cuu+YE3g=;
	b=G6y8Kgb/KjNTjDFMYsp5FeXEVgHP71FF64T19Tjapfh4Y4NAA7sMdjvKj/KhOHbDxxs5
	 E7xJgU79hWRFsgCgF9hmvbmA4/KlZO5RwJvIXmOZN+/ZoHjh+0n3Olsw/sjHr0QrkzgmJ
	 HR4bWwwHojJv+nBGvFyr6adDb4ucR23rBVNSJdWaOTgcrL1tvgY45gGbnqhp1bNLwqTpX
	 rmxg+GoTLR122t+cqQ88Ac9GGIH7jLHgcKKXQCENzG/CQVFuEWhQRzD1AAZaWzTBHTamd
	 9sQDTovuaisXhrP8pWZMIXlwUEvcSswKKLYN7qHKnh2OktB69HAtmTdyzF7Ulvq2eeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=ut8CTZH2;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91086606A33A
	for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 10:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91086606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=ut8CTZH2
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so591458a12.0
        for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 02:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796898445; x=1797503245; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Va1LrMt/FOK+z4IEBdQY7nrnG/0gBRthyt+Cuu+YE3g=;
        b=ut8CTZH2Udl4IH4QV4/daLReDHL9691TPbmWfSgF777Zun/RHgE+Ibazss2bgoi3UN
         hpt463zLNuIns9ZuOG9uSKUi/T+t8Gn+H+vuXHrdL3nA7SPgUFckxaNXE9vUqGhPIfTv
         o60NEY9eclynvDNJ9WMi4ZLiwwzA6tJKj4c2o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898445; x=1797503245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Va1LrMt/FOK+z4IEBdQY7nrnG/0gBRthyt+Cuu+YE3g=;
        b=HbUg7HhnQ02PNYaNvXFgbmaNmXF7RJ4TnpX+2r3nuU/1LPEM28wPigIbUvXiicSvdr
         C7xZEvf9qxUew7PQ1Y+VMGHdCzO7tHhvtN8T8yBa3yht2w60ZLe2D06w+/5x9JReDPiA
         UnrEAQhjHJkj2Ctm8q+I1L7Gqd4/XjFOpa4WMe3WQ1ZCPxiuWNCypqumBIcBpJ5/ZOUe
         rdZLkI2EPCVzf3NIU9wwLN4d99Xf0rwu1B5bgNoCyyJ7CpvuAdI/JoSvDWfFc9ggdQCF
         G4THdRo7FRpUTSeqXdDoNPL7CzayZhymmA8oJWjnDp5AUxS0g4y2aDxc9sQHmuLFK43x
         D8yg==
X-Forwarded-Encrypted: i=1; AL+hErFIRU28OU+WqMAdlDhaxtROWiakV3uZNv9pUzISYnfV2dee3ndwKFXR8WQLjs0aS3G93JLLuuZmofch@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uFtbsVASi5AVj9VJNNKr3jbMqLdh10XSTfc9HZrUvUTzeE4iCuR
	JAXd5UF2qvuXPwBClc0ppr8yp6EgJtObyg1UrOBk8Xv0T+b7FtMBoE2zFd7E1cW0Yrg=
X-Gm-Gg: AZFdTZerzym6FXPN11W8MERDUi308G8mEXLDGJ33Q4OMAEoUvsxNEN1fpj+feAEhEM6
	xjyp+yXfs8JmUfmwitUR46EQiMVftR1fK0+cMBiywkLt/kmJuma9i+mBLybYW5uUqhtiiHq9szT
	u9O8FWHTKBNKamVho8wx8+QOXzqsIOAB7VzMxObOCffCydE37SWYoomGVyKmMXWAKbGTphedApc
	JcoABg3XBeuBSEZ4UZzAz9Z9Jmev28MBGsiumD+fdfO4+P4I673Ci680Lpwfz8Iv0MoNfA1mjY9
	KvC3T9A5kXPpf6pPh8kDy/J59YVGiEvLNRlwpqGPiHQEiMbWHJIQ1gGzygqCussYM2BG96c3LMW
	lcqXsnvocEBhRlj1YSdLm1CliBW0txYyTH30CgEweHR9kJ4fDcFftdAyJOXRMVDxYzN0ZYhX02i
	wWJDKHhermYjkOJfwSkcFBS0D4A40+TsEC/ut5AhcavG1dHLcK4wAigeVfgD4dAKItxh2n7ZMR2
	Ig8fzzhYY5u9QzInVivqyfDvOvB9mSFBwoR+9AeeomC+I1codSzzgbCeJSw5cjh0eYq/KZbg5ZB
	eHReb1UUtQcmcn2NbducEaBkr0qZVLvTaG8rZlADYlDGOXlR36cw6JmsgNDpGjvHCcCnJPQ=
X-Received: by 2002:a17:90a:709:b0:3a8:a98c:ea07 with SMTP id 98e67ed59e1d1-3b86f370f91mr3714486a91.13.1796898444930;
        Thu, 10 Dec 2026 02:27:24 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm3472449a91.3.2026.12.10.02.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:27:24 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: geert@linux-m68k.org
Cc: gerg@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>,
	Paolo Pisati <p.pisati@gmail.com>
Subject: [PATCH v2 4/4] m68k: show the 68060's PCR in /proc/cpuinfo
Date: Thu, 10 Dec 2026 19:26:44 +0900
Message-ID: <20261210102644.3643649-5-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210102644.3643649-1-daniel@0x0f.com>
References: <20261210102644.3643649-1-daniel@0x0f.com>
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

Add the revision information etc from the PCR to /proc/cpuinfo.
This is useful to confirm the 68060 you have is actually the
revision written on the chip.

My Amiga A4000 with a full 68060, revision 6 looks like this:

  CPU:		68060
  MMU:		68060
  FPU:		68060
  Clocking:	49.3MHz
  BogoMips:	98.71
  Calibration:	493568 loops
  PCR:		0x04300601 (ID 0x0430, revision 6, superscalar)

Tested-by: Paolo Pisati <p.pisati@gmail.com>
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---
 arch/m68k/kernel/setup_mm.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/m68k/kernel/setup_mm.c b/arch/m68k/kernel/setup_mm.c
index 41b595256ad1..8460328cbace 100644
--- a/arch/m68k/kernel/setup_mm.c
+++ b/arch/m68k/kernel/setup_mm.c
@@ -451,6 +451,17 @@ static int show_cpuinfo(struct seq_file *m, void *v)
 		   clockfreq/1000000,(clockfreq/100000)%10,
 		   loops_per_jiffy/(500000/HZ),(loops_per_jiffy/(5000/HZ))%100,
 		   loops_per_jiffy);
+	if (CPU_IS_060) {
+		u32 pcr = m68060_get_pcr();
+		u32 id = FIELD_GET(M68060_PCR_ID, pcr);
+		u32 rev = FIELD_GET(M68060_PCR_REVISION, pcr);
+
+		seq_printf(m, "PCR:\t\t0x%08x (ID 0x%04x%s, revision %u%s%s)\n",
+			   pcr, id, id == M68060_PCR_ID_68LC060 ? " LC/EC" : "",
+			   rev,
+			   pcr & M68060_PCR_ESS ? ", superscalar" : "",
+			   pcr & M68060_PCR_I14 ? ", I14 workaround" : "");
+	}
 	return 0;
 }
 
-- 
2.55.0

