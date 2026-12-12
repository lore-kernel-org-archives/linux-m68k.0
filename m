Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041506;
	b=LRcBAshGc8lstrOssRGzMZp+2mS4pgv2IZ+0u0YJ9efTZ1BhG+u+oE/2k5gMb7OBZsBS
	 fpcct3XDsev0dWNbox3/uLvEzYwLvM9rh9QehHzohSWn92oJ3jAGRwo0WILaqZxnhoAVU
	 PK39lG3US05uzCe5P8+TyWSv7x2U7RkC7QVYjtIXDTtMUuG7HlwD68MgHPmDdS0RjGdHH
	 Xe6+HneFOQ5Lo5tNj6BD1jjWe8Ith8V8dLIPgEsaGLGJ0UPQBSqEpByeCXzUZfEfuH2+N
	 piTL9ulAZ5C8ZfkMuk61IzGXCaWu37nnyGdjMPL7g14z2dn9XSfsrFUg3hlvB/g7o0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=choyivjYCsKIrLVnfNq3f6pmLCxJymwOIKKrbacw+2g=;
	b=Rxu3QBrGW4voLXR0R9/o2MkeYPSh2YFdX1P0MDdh5mcoQvS3o7r2h2HElGOmapHejwSE
	 gntWfEcWGJ6Pq+8B7wI/mkk4ZEaF+3zHoo4N096qH1QSdxyI0Dxkq9YVgWO+iKpMhbf9O
	 PbJFLYOg34zhgxzPhC8BBw9fD0uULeyxWVhTzpe7/AlNn6+GxoQ0NcZ2t1T85L7Gxir8e
	 sJYVRcZumTgWFqd9lY41MBgvPVNnytKls4Qx7lm9yGDBFzPvz9J6iIp1/WaTfNvpRMNJ0
	 yR2AOelG0QqZsnE1euhgB/e/f/kn26YP3Y+N6s+L9Y4mz+K35E0LWK+vpy1OhMa/DNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=R9yfcTwH;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4879B606A325
	for <linux-m68k@lists.linux-m68k.org>; Sat, 12 Dec 2026 02:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4879B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=R9yfcTwH
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso762925a91.2
        for <linux-m68k@lists.linux-m68k.org>; Fri, 11 Dec 2026 18:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797041504; x=1797646304; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=choyivjYCsKIrLVnfNq3f6pmLCxJymwOIKKrbacw+2g=;
        b=R9yfcTwH4om3cMEfbTIcfiFVJL+2xH+5ddQc0b37QOHMdtzvO/E+0ioJYjsBvGfKnn
         Koohn0cCoBDp3TKnyKVOgNx1JcoNwy5PDyeOTEwXoXQ2Hf0IDaFLO24SbNWGnGFQDl3B
         6YrgFime9Lfx484gBcJltPcHbGzfz3iZKmnXk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041504; x=1797646304;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=choyivjYCsKIrLVnfNq3f6pmLCxJymwOIKKrbacw+2g=;
        b=jydkbDcUyuU93nkDvg4bHIBtutydj3epPKuYlw2c8dkyCZMflXmGpVsa9LuLA7/PDl
         30qSJEtG1XPjgmZx0k+yig+BTqvhkNMs2M2MNfQ4m/jRXaazSYbbh/I1xRn9vQ6j1rTU
         fp1l33Q8bINzw0CCjRBZkyxHuXqvvtKodHJWmz7LJmvb4cpgnq5/aYTqJoR0qHKWlhBe
         yn+7tT1mCmzlrBSsR8dpOwK4Vt8dryci1DoshOwZqAnks7O5eW/LIigltitQUwsJeRkw
         b5yOz883j3YwlCoajEkRvV7rrTg/KPoFCet/4aQwNmac4RQb9Y60tI9Hxo3KHVLE53Ww
         pVUQ==
X-Gm-Message-State: AB4q+uFR1sNm4a8vx9q0KuXCLe4SWVfrttowPvgQ2n7cXjXr369QIRmz
	QhBZF3h+vp1pHVCtZGtxjcI4V+LVTg2u7+4FevCKiUp9W6EzXO18sKoUwiEK7nYTSdY=
X-Gm-Gg: AZFdTZdQDhWrLqkaL1WXA0rYFzfy+Bow73CJgVvUQERwhCMeGNr7MddHlSEL+eC+0fM
	gUFo3KCoMfpjYe6+/1vJCErQQEpHobTqeH5cJiRE7vPAltOkG6yWCvC8GBTfRcK5rckxh9HgcTZ
	JJoatpLBQ4k5dav9Jp5zk2BR42Zx7LcCuykirMhnwO15fZCrw3FprZKlDRB+Oc9wtNFqD4s6YPK
	PC91+w8eezLdzcQ7t7aqtF96WLsgnzMTVG5F3ilf183PZw2dVGytClKhUQPgIlUSXLBDTon08e1
	sSMdfkGxJgGggKj8cujplt7mryd6XITxMOfwE1p7cUpBYxjX1OriY93QRS3uRy078lhEZFPX8Rd
	+O33Iqd3yTg6jIrhws8W+09UF14eHW7bpENtURVG2AlYq2DIQJUQ3cuVJ6g/xPv/0QqAJPMSIcU
	DMsunAziy1s+K1oOEvmx9bxH+46t08xJeFYC6PoNKnA4fwBOcOSEOV1lb5BpOAvlRrVkSht5Q64
	tfTC44iocMisujaZhs3ddw5go+k9vC98s73fKX4Lng3bLzOunXM4G7lLhpNPHiMSYrXW7nSt/PP
	Lbs5UmAJ8hc+vPavkKDpyLkFzegkxKgdE71Vueska2sCSB8NsssfpJw0//4oma8OPYq1gu+lwsc
	RgdD8/1PomjKlWfA=
X-Received: by 2002:a17:90b:4d86:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b8ba8803bcmr3743928a91.48.1797041504458;
        Fri, 11 Dec 2026 18:11:44 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b8b92cf399sm3260814a91.1.2026.12.11.18.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:11:44 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: geert@linux-m68k.org
Cc: linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	visitorckw@gmail.com,
	schmitzmic@gmail.com,
	sunyiqixm@gmail.com,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH] m68k: Fetch all six syscall arguments in syscall_get_arguments()
Date: Sat, 12 Dec 2026 11:11:24 +0900
Message-ID: <20261212021124.3869518-1-daniel@0x0f.com>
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

syscall_get_arguments() is meant to return the six arguments of the
system call, the first in args[0].  The m68k version puts the syscall
number (orig_d0) in args[0] and the first five arguments in args[1..5],
so a seccomp filter sees every argument one slot late and never sees the
sixth: a filter checking seccomp_data.args[0] gets the syscall number.

This turned up while testing the m68k BPF JIT: a seccomp filter
matching kill()'s pid in seccomp_data.args[0] never matched, and the
pid was in args[1].  A filter that requires all six arguments to hold
known values fails without this change.

Fix up the order in which the arguments are copied to/from registers.

Fixes: 6baaade15594 ("m68k: Add kernel seccomp support")
Reported-by: Yiqi Sun <sunyiqixm@gmail.com>
Link: https://lore.kernel.org/20260529094023.1428008-1-sunyiqixm@gmail.com
Suggested-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---

This is a follow up to: https://lore.kernel.org/linux-m68k/20261209094848.3559699-1-daniel@0x0f.com/

I trimmed down the LLM's commit message a bit and changed the way
the registers are copied to the way suggested by Kuan-Wei.


 arch/m68k/include/asm/syscall.h | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/arch/m68k/include/asm/syscall.h b/arch/m68k/include/asm/syscall.h
index bf84b160c2eb..8a71a6cc2ac4 100644
--- a/arch/m68k/include/asm/syscall.h
+++ b/arch/m68k/include/asm/syscall.h
@@ -52,20 +52,24 @@ static inline void syscall_get_arguments(struct task_struct *task,
 					 struct pt_regs *regs,
 					 unsigned long *args)
 {
-	args[0] = regs->orig_d0;
-	args++;
-
-	memcpy(args, &regs->d1, 5 * sizeof(args[0]));
+	args[0] = regs->d1;
+	args[1] = regs->d2;
+	args[2] = regs->d3;
+	args[3] = regs->d4;
+	args[4] = regs->d5;
+	args[5] = regs->a0;
 }
 
 static inline void syscall_set_arguments(struct task_struct *task,
 					 struct pt_regs *regs,
 					 unsigned long *args)
 {
-	regs->orig_d0 = args[0];
-	args++;
-
-	memcpy(&regs->d1, args, 5 * sizeof(args[0]));
+	regs->d1 = args[0];
+	regs->d2 = args[1];
+	regs->d3 = args[2];
+	regs->d4 = args[3];
+	regs->d5 = args[4];
+	regs->a0 = args[5];
 }
 
 static inline int syscall_get_arch(struct task_struct *task)
-- 
2.55.0

