Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830331;
	b=x3/PT2UuJkBNH5afJgIWEcodS1ChdtlAsR0irtacaY1fKNeW4qguEQuVOWL6JCNIPMa+
	 nNfJYCHPEU70A6KmRlAPqQtEcqev/XiXmCOsoJxpGoUHNDOfkFgHT5I/yGFo+6FZbc6x0
	 0wDo9RFvJGe51aBsr7Oqdd8uciRNI5babwos7aAN4Q/HhlQiixO6Xr+z7SmPYJLW3sRqZ
	 OgbjW8urr8IOKluCPYGR5amuJVOlYPXDpr4iso+PDp/LzmQ+U1v5Q9uUHwM2IQVlBLTz2
	 pIK4TjW+z6+wRuDUT/Ck4CkZqvlcFJWoJJFJ1GyqMNGijo1oN8fanQ7gjWBLQ01BzbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830331;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=k29GBaRLlKHrYF3Fzta5cWcv78/ERhOsPRW9YtGaEsk=;
	b=UF2Ue9lbBRTG3kwEK2HyZKT2xQfmjWI/GDL127pKxSJ9d01AtZQABj0PxNUefLPhMupk
	 pexI9hiIXfXtBF0mRl14jZjzL7w7u6p7SbUQeHdS5DYvRK4mPdI+9Zla0DC7wAJzlDJZ7
	 qB7wu/wFZG1zW+8OT5pnKy+U1mOD1nFIz6ph56UD34cJ6VryRzC7tMG8/HmQpFX7W5KpZ
	 h0e+p468aIfcgAXyibZRMmMnoHQYYqS5yL1Nbb12s1qumKMR++HnRE1mAqjBpUw54+tkR
	 NdvfzKHFGTAD79JeFAmikxD+PvgpV5iwYQ6UYhf+jMUqRXdXghiGd65UA5g/072lJsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDWIK+NE;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393FC606A32D
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 15:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 393FC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDWIK+NE
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 151C361351;
	Wed,  9 Dec 2026 15:32:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C4BE1F00A04;
	Wed,  9 Dec 2026 15:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830329;
	bh=k29GBaRLlKHrYF3Fzta5cWcv78/ERhOsPRW9YtGaEsk=;
	h=From:To:Cc:Subject:Date;
	b=bDWIK+NEitYX0lA7CtkOeDVAneibSxKbWUlcHlB3c71MySlZmjCcS23bNIz7BJIEq
	 iRBgiW/t2MQ8X9sYpvCY9aV5QoKvBIsyfmG8pyru7eKaGjkg4w8W82IS1HlxaopoAs
	 eILVNc8GshxniIyosKps8lENEVS3EuuqQuTkFGQ0CbG3YSwKU7+3n9O1GlHGIiNge+
	 uNYQ/XPDPOPKuhwXQkpgtC3wIbSr44p0MQ0SAErUpbcwN7YKqwCkhudKnv79Ec9lkc
	 DpRS75fd9cdGP9E+U1kuA7AKVcttAtTO0wU4dF6rWgw8i/EBohmJ8E3vWQC3P8uOtU
	 5jo6+QBdmMYhw==
From: Thorsten Blum <blum@kernel.org>
To: Daniel Palmer <daniel@thingy.jp>,
	Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Thorsten Blum <blum@kernel.org>,
	linux-m68k@lists.linux-m68k.org
Subject: [PATCH] m68k: mvme147: Drop redundant forward declarations
Date: Wed,  9 Dec 2026 16:31:34 +0100
Message-ID: <20261209153134.154374-2-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1298; i=blum@kernel.org; h=from:subject; bh=U3AHZAObkwZ7qU/PddtI9Uw+Ig9m0AkUTVQjU4HOq14=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNmSJWE9Jlo75ybNU/sdkfa6p4Xlw7yJmTzTWURFf4tv/ lJcJVfZUcrCIMbFICumyPJg1o8ZvqU1lZtMInbCzGFlAhnCwMUpABN518HIcONnTq51SrLM1Iau 5v2LEl++WedRV2jK/uDvfR2roxtLGxkZPpef8NzkPod/a9r+jwbuh2WmPyn4tOCGO+sB09eVGcf lmAE=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Both callbacks are defined before use, so drop the forward declarations.

Make mvme147_reset() static because it is only used in this file, mark
it as __noreturn because it waits until the watchdog fires, and use
__func__ instead of logging the hard-coded function name.

No functional change.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/m68k/mvme147/config.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/arch/m68k/mvme147/config.c b/arch/m68k/mvme147/config.c
index 894bd86ae723..1f98ac8921cc 100644
--- a/arch/m68k/mvme147/config.c
+++ b/arch/m68k/mvme147/config.c
@@ -35,10 +35,7 @@
 
 #include "mvme147.h"
 
-static void mvme147_get_model(char *model, size_t model_size);
 static void __init mvme147_sched_init(void);
-extern void mvme147_reset (void);
-
 
 int __init mvme147_parse_bootinfo(const struct bi_record *bi)
 {
@@ -49,9 +46,9 @@ int __init mvme147_parse_bootinfo(const struct bi_record *bi)
 		return 1;
 }
 
-void mvme147_reset(void)
+static void __noreturn mvme147_reset(void)
 {
-	pr_info("\r\n\nCalled mvme147_reset\r\n");
+	pr_info("\r\n\nCalled %s\r\n", __func__);
 	m147_pcc->watchdog = 0x0a;	/* Clear timer */
 	m147_pcc->watchdog = 0xa5;	/* Enable watchdog - 100ms to reset */
 	while (1)
