Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805999;
	b=vPV9wpsdaxWIArSSsNxBBI8iExYnaVWQHlxs91UYuM16/fZ2hbtylsdbgQHPzvNqYBOy
	 mk64OdMGcItfqwgCDc3FlFDh4udOMvXp+iEIqeELDUJlBOS6RHVWRRfeqLKFDojGbW4K7
	 Y+a0aA1Nokj7g22WNK/PFcImE1I6V9gFmzipU/VwHCuwBt3Qv3sSB/hRjtRX9NGxtgDR9
	 HRwpoZIWIEzP/LVzvjqfn3Rmcu46Z7yWZxi3iabxYSsvC0iHjdq5jNPEXtWg7tDZitN2M
	 7589BNFV43TsE3kLfsuvThsgTnMPWX+45GDMHgTX6ACswIm0XGH2Xx6xoAjt7AgvMLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805999;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=JrUmSTEuvPb8dT+BGKIqXA044p9YWyfPTTSx3/jk3Fo=;
	b=fEtO+uQTY7+X/zfWLO7s4YkwnQjOsXQTfKzkQEzjqLalsMqESWOyoRVgO2bQyPRmfCIj
	 NtB099GvNas3BtlaKMdwPiZqLEiOGLD2XvxhNOeVuxGyqIvl2M6EZnNx7YK5vJXK9Lofg
	 nscf25RyAr5HaFeaNGQkiDfNurPfA0xw7+yxuRPpcVO5qSgGhId/GlBJs7FneRqjujcwg
	 RsvBSSA/TXmms1cKw3W71PQZqkzzZKUJ2joqFKFMPqc3SbPxmCuOcRXJV5BcaKgb/wlq7
	 RLfHqylH7821tAZccpx9zx549leioWBsBtx/hYv6twnazD9KBjb1S1JxS+PvzfeZfZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLqTXtO9;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0182B606A31F
	for <linux-m68k@lists.linux-m68k.org>; Fri,  1 Jan 2027 12:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0182B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLqTXtO9
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 853C6601F5;
	Fri,  1 Jan 2027 12:19:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F58F1F000CA;
	Fri,  1 Jan 2027 12:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798805997;
	bh=JrUmSTEuvPb8dT+BGKIqXA044p9YWyfPTTSx3/jk3Fo=;
	h=From:To:Cc:Subject:Date;
	b=TLqTXtO9jEWpyM4ycjRBdormJb+gvLGIrYeOao8dZsflxe6MMUcMwzZz49tqpmqnp
	 IUC/gbEEECs37PnCerq6c5TyF+KnTM0sEnyErUiyoLZCQYOG+6ZkBdzgmVss7lzlqn
	 LRYwIq1Z74N3N5EfCvK3d8G9udS1gAqnkr3Jdqma7+QK/SkVHAzUlR7duWp2ch/ACq
	 TCcPzRUD0Q82tZmV0dZCHU7LfjOi3oLYQewsdcYVpknqDM9DCO2tP/ViIucEW9tCi9
	 QydWdjuPVdq552BIbkTOJcrKloMmSD7XCS5FofV5TbsW+J7TPb0Ds4AhYZJ7L/QeBr
	 opbOYmT0IuRtg==
From: Thorsten Blum <blum@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Thorsten Blum <blum@kernel.org>,
	linux-m68k@lists.linux-m68k.org
Subject: [PATCH] m68k: atari: Use guard() in mfp_timer_c_handler() and atari_read_clk()
Date: Fri,  1 Jan 2027 13:19:28 +0100
Message-ID: <20270101121927.44918-3-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1568; i=blum@kernel.org; h=from:subject; bh=2rTKxD52ee7zHw/O6AJQHxrqJ6j60XQzk6/NbHzW3vw=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNnmMy8kKe5SLzvosvn2ZOWuoF+/C6+nOV++ODFwqY//B PPILzePdpSyMIhxMciKKbI8mPVjhm9pTeUmk4idMHNYmUCGMHBxCsBEfm5k+J88wdtN2URv4uer KWJNRz+UNn1SXHNi2dpjcryLSzr4jiQxMqx9sULzJVeE3UHFow38b9S8/3juXrIi/+S5hBmrg/8 35DEDAA==
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Use guard() to simplify the code and remove unnecessary local variables.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
Compile-tested only.

 arch/m68k/atari/time.c | 23 ++++++-----------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/arch/m68k/atari/time.c b/arch/m68k/atari/time.c
index 3453c6dc6b41..adeddfcd36e9 100644
--- a/arch/m68k/atari/time.c
+++ b/arch/m68k/atari/time.c
@@ -43,16 +43,13 @@ static u8 last_timer_count;
 
 static irqreturn_t mfp_timer_c_handler(int irq, void *dev_id)
 {
-	unsigned long flags;
-
-	local_irq_save(flags);
+	guard(irqsave)();
 	do {
 		last_timer_count = st_mfp.tim_dt_c;
 	} while (last_timer_count == 1);
 	clk_total += INT_TICKS;
 	legacy_timer_tick(1);
 	timer_heartbeat();
-	local_irq_restore(flags);
 
 	return IRQ_HANDLED;
 }
@@ -76,22 +73,14 @@ atari_sched_init(void)
 
 static u64 atari_read_clk(struct clocksource *cs)
 {
-	unsigned long flags;
-	u8 count;
-	u32 ticks;
+	guard(irqsave)();
 
-	local_irq_save(flags);
-	/* Ensure that the count is monotonically decreasing, even though
+	/*
+	 * Ensure that the count is monotonically decreasing, even though
 	 * the result may briefly stop changing after counter wrap-around.
 	 */
-	count = min(st_mfp.tim_dt_c, last_timer_count);
-	last_timer_count = count;
-
-	ticks = INT_TICKS - count;
-	ticks += clk_total;
-	local_irq_restore(flags);
-
-	return ticks;
+	last_timer_count = min(st_mfp.tim_dt_c, last_timer_count);
+	return INT_TICKS - last_timer_count + clk_total;
 }
 
 
