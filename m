Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196745;
	b=0csYee5D3c07pqwvoH2lUFoV45TAyTHkt9ag8Jx/IpRPKdupdOQvgcC4zv6zk5VJ6Cvq
	 fU4F1C/IuYTiJ75vaRAWtqJ2oqTWVsAUqFWTXSbagikFzLTolr2Qhk8wp/ffVL8emUvBr
	 icU02pYGIiBpF1VbCx4erFA82vXtMJm3VdAVV9DJlEh2pp1FcFAUJqXs508DCqjoq472A
	 zQkN6p1cPvCqZgVjymbzmKzdbLMZwllcs1N7mR5AoePe8g3tWhpIqOy1iD88UsQ6W1Qi4
	 EnezCrx/5uWvidae+/ax1+MvbB/ivNhR4Yd1JT9gbdQfpQ/poK0VTJSsA0lAO93Dq8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=02KOPYzyABCI2qfSPF1UmZNnpEfKM1diwA3GF6SGd8E=;
	b=oo+vB/ocB0WtwiRcSHJx8jRrTJlpj+by5kPx6TwVLDUPv/GpD+kQD5O7k+qkXEQQV5Tz
	 4joggui42EK72oaBn6hq/7gLvo3mnz572yLItwN83e8MLozfJN3/SKOo2UtlGwRpqedrf
	 W5RJV2AlCqG2Ct5hvQanpkMACIr8ZyWQwnJiPysju4v7vCTeeBOFAbxX0yhIvoxkZS2nF
	 uVv9aKvpjwGi3aG1Py4YU6L0Wi6iastMIem9iJim4r4ALJ9GT1fZSdlErramdGQfOAPH6
	 lL3T/it2weoYzooJBEnZvvLscw9ahIbaLy0KSird6LSWB54r+V/U7E088WhfQMOkAzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQnyDMn1;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C457606A32D
	for <linux-m68k@lists.linux-m68k.org>; Wed,  2 Dec 2026 07:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C457606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQnyDMn1
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so6146671b3a.2
        for <linux-m68k@lists.linux-m68k.org>; Tue, 01 Dec 2026 23:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196744; x=1796801544; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=02KOPYzyABCI2qfSPF1UmZNnpEfKM1diwA3GF6SGd8E=;
        b=KQnyDMn18F7FaKdH+NFbfj2MFnz2Ywh+uq3RQetz8RlyrebjeEtQtswWN1zjJZSYnN
         lE9wKTSz2IfQQzZjOt+xX922eaZd56Iwq1X6q4jot+57c6pNCB05Vfq8jTvEprl+jQM5
         +Uz102WmybLzKAEL0J4m1J7jwtnuMe+ISyslzZRSAjRPCSqDZ3R4BJk6MPROR+y0WtxC
         DCCUxNGCPC3tR5U14jSsIPGXRSghoWbDCc631qZOBSHOlRFvhLqUx1z5qgRBZMD/Hf94
         6+D9d2FupGl4TuiLjCP9auy5jbB//1YHlRGUc8V0Dp62TF73ReppbvZAwtxo8GAkHk4G
         y1+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196744; x=1796801544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02KOPYzyABCI2qfSPF1UmZNnpEfKM1diwA3GF6SGd8E=;
        b=lNIcbCTHh2MQ7++vm5PpV79I2yik0XwmKZtjelzOBgSiJGV55DiHn4tiy8QDnzEz47
         h9GRCdWTdn9OIr4JJjtzY44VCgh6Py9/30xTiHXiyrY+TyTL95PDc72sSP60Sylc6ywc
         GpoSVwbTF5+A6AGTwBs3hFT2OnEDV/gvPV/qdjwIRqszPLU4W3rVdkjyG617LSR6L/vH
         oqW8mLNYbAOmBek2O1gLxgXyYpD9rGWc4W2VvmFrHFRVJeOKgM4+OC9c80wSN+iB0kqB
         07ixhoD1cUs8jw6PG9nHfkZhRotDm8xYI+bnZlkOhI9XPv+iVQtVJJFprOuXYmMwvija
         HH3Q==
X-Gm-Message-State: APuU4Z/ou4dIwQ9Fr7pED3j42GHiQU4tfpgfyRqUE94r+VwOKCAga2PG
	R4kXft+bFOjUPw5cY0Kp9wbSarJq/uZEVgt3Y+eDSSdhEpzBOaNrM7gz
X-Gm-Gg: AZFdTZfpFpr90XRdB0g9s9qQQXluoi6Fvm6OP4v5ZWx1fFxebSDIhUXeLJ90NEcm8d3
	ZaOLkfDbpzivT4Nb6wjmUuPJmffVNPJqhMxWKM/ZvqCm+Hufe4xXrAFsFC9aONBbjfpxdnwIqfH
	An4EaLqqT9GNCkqIsMZsvgvB3SnG1GuFogeKqUf1BTsrdq0H9byyWgYJaoRG8zww9v62Q355SaC
	n5XeKC4NO01NkBIQ7NbJwVuDlMfmU3Vyfzk07EamMga5G6VVvO7H8ms9MbT0kCpknbNT0XVwvmv
	4mFNRvNc21nImDOAA4OljTPmDA4zY/K6ZkqqHWJ3KqLsc255bgl2H2TzuerLTQFAxpzWsWkK/dK
	aXaEBFxZ/kgfw90pJisgUvEcosk75EnnKHIpW6amVtu/njjWPwk5u9C31Vt64Zlo6QXkX/I773p
	BTp5D4PyXFvEc5c3R7Mtzi2uBG2LGGM7Z/pRmIXgsT5bkQJsQkdUbox1eMGOFOLr382UH6Xigy8
	ZhSxm2FzlHpvzmayRjWq/MBKpw/zspyIlsQKk4IpJ8/QhKB+E27lChUuSY36hqf72GvUlr+GYJN
	g8Mrs/PiD6Oz/0pW7t7yBSVJlvMKQ7CRw68g1+8wJMQXolYiETs=
X-Received: by 2002:a05:6a00:1817:b0:8a0:5f63:5521 with SMTP id d2e1a72fcca58-8c8792bef60mr38090289b3a.8.1796196744156;
        Tue, 01 Dec 2026 23:32:24 -0800 (PST)
Received: from fedora.tailc1fb0a.ts.net ([172.219.65.15])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm17743951b3a.16.2026.12.01.23.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:23 -0800 (PST)
From: Artem Novak <artem122novak@gmail.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Artem Novak <artem122novak@gmail.com>
Subject: [PATCH] m68k: add Zstandard-compressed vmlinux target
Date: Wed,  2 Dec 2026 01:32:19 -0600
Message-ID: <20261202073219.96697-1-artem122novak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add an optional vmlinux.zst target for building Zstandard-compressed
m68k kernel images.

Follow the existing vmlinux.gz and vmlinux.bz2 targets, including
stripping vmlinux when CONFIG_KGDB is disabled, and add the
generated artifact to CLEAN_FILES.

Signed-off-by: Artem Novak <artem122novak@gmail.com>
---
 arch/m68k/Makefile | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/arch/m68k/Makefile b/arch/m68k/Makefile
index 0abcf994ce55..27086950e7ae 100644
--- a/arch/m68k/Makefile
+++ b/arch/m68k/Makefile
@@ -124,7 +124,18 @@ else
 	$(KBZIP2) -1c vmlinux >vmlinux.bz2
 endif
 
-CLEAN_FILES += vmlinux.gz vmlinux.bz2
+vmlinux.zst: vmlinux
+
+ifndef CONFIG_KGDB
+	cp vmlinux vmlinux.tmp
+	$(STRIP) vmlinux.tmp
+	$(ZSTD) -19 -c vmlinux.tmp >vmlinux.zst
+	rm vmlinux.tmp
+else
+	$(ZSTD) -19 -c vmlinux >vmlinux.zst
+endif
+
+CLEAN_FILES += vmlinux.gz vmlinux.bz2 vmlinux.zst
 
 archheaders:
 	$(Q)$(MAKE) $(build)=arch/m68k/kernel/syscalls all
-- 
2.56.1

