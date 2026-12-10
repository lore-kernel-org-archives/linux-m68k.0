Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918466;
	b=MMtIMyxZ33VSRhX6T8wQep7M+VQrZ2JfMRbsY3liOyE0ZbX3l9Em3nGWnD0co8UOw7Dk
	 6ylpoj87Xjgeg40DT8nLuCuwbaZgo8kDdzjOIk1dpoXddMb8wPg9p2nbrb3sOn7+jwlay
	 oODO7VKvmajzkZvnIbg9AvqtqnYR/zeI7j9V2MWf6YLRkjYJsmr9iB0ptfOZVpMiaL9dy
	 xNGzcNm+mCiKXoqK3Gmdf1A4DffXyB6+ol+XAEpZa4fUu70TcZwXrdx2RQJKCdIfZuay+
	 bBYCIYvxhDhMenzSwlQHSFe+fnPaLmyDgJXjXpe6Cd45Lzoj6ZnO7RqHpFQUxY7jINQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918466;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=jKLXNVukXb3xFLLLA5M9b3iwPQAfsAQYr1J6ptJYl/E=;
	b=qYbVzn00Csua7IaXVZDbiJDqPkF6rg8et5vrKXDzwwYvDkXzkmmvXkfUlnJJcxkP4KWU
	 BlaRAk/hS5yNGkO+3vtuf3eg6o1Y0SnpXFTKzdwymdPrQansJIKBJ4ddycF/FpWWHdH/Q
	 A97U8mL0tLc7E+Te1ikH0KOb/roMPhvx3fsSYL3+N5vmRlxLMtccWUiFvXoEpplzpRbpz
	 54dwRROXvoMV+vBCImsF+yoqSyMXTVuXm0Hq3GKugTUg09x5sZdXEwlmj+ggzGm9LbIh1
	 TwMjMiCSrZXykCdzx+KI2y5x1+YrZxtqyDbbgflGt4kqsGEz5eEkyPe5QXUB01a0gWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBuJGzoQ;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17BB606A330
	for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 16:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D17BB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBuJGzoQ
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A62DC62FA1;
	Thu, 10 Dec 2026 16:01:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 270961F00A06;
	Thu, 10 Dec 2026 16:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918464;
	bh=jKLXNVukXb3xFLLLA5M9b3iwPQAfsAQYr1J6ptJYl/E=;
	h=From:To:Cc:Subject:Date;
	b=OBuJGzoQ44bqTlfsdYFA9wmEvba27CV9DSwIXb7B1a8Xc2K9l0ic2asayz0rTd+Iu
	 03aLcfxrWreB+xy8MFsoj0U5M1+kNY1T7e+00v+wTyi1L56HFlDo9+U/Ua74K1x5pP
	 HYKDjprOqY31pezBU/rwnwz9IL6ZCGI6tO5hpgdJFg0oWCgY7QKuvegjPJV6aUvaZi
	 5T6r5aGT7gLhsr9RA6XyCW39vA0k0Rh12y9vuLOkmFMNiovPJD44mZN6GQBpY4Moh+
	 d1tG968dmiXycCf0dyQUK5JI4IDihpA0f7ZPz3NfdGeAnPQPipcZO1cC5qkDybRXQR
	 ih+rTG5K6wxXw==
From: Thorsten Blum <blum@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>,
	Philip Blundell <philb@gnu.org>,
	Joshua Thompson <funaho@jurai.org>,
	Daniel Palmer <daniel@thingy.jp>,
	Thorsten Blum <blum@kernel.org>,
	Michael Schmitz <schmitzmic@gmail.com>,
	Miro Kropacek <miro.kropacek@gmail.com>,
	Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: linux-m68k@lists.linux-m68k.org
Subject: [PATCH v2 1/2] m68k: Return bool from *_parse_bootinfo()
Date: Thu, 10 Dec 2026 17:00:25 +0100
Message-ID: <20261210160038.47209-3-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11805; i=blum@kernel.org; h=from:subject; bh=Px3Ko8B1/fabH64RZ5k1DPKdD+3cElT51txoPKbm6ME=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNlSZ5bN2OpiwieVZfFqSijfw7IOqXbXxXnHnvp1KM5bt F1K9u2JjlIWBjEuBlkxRZYHs37M8C2tqdxkErETZg4rE8gQBi5OAZhIciojwwxGZZd9NzVat+tP 79/+82H//cDaGE+r7YyHXwp+ab61+jEjw0xepaqiOu6Drx78nZDQtSE7oVG6or7vtMCh03f/XLj fwgMA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Change the return type of the machine-specific bootinfo parsers from int
to bool. Invert the return values: true for known tags and false for
unknown tags. Make m68k_parse_bootinfo() warn on false.

Also simplify the VME parsers and remove redundant extern keywords from
the bootinfo parser declarations.

No functional change.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
Changes in v2:
- Invert parser return values and make the caller warn on false (Kuan-Wei)
- v1: https://lore.kernel.org/r/20261207133100.360566-3-blum@kernel.org/

 arch/m68k/amiga/config.c       |  7 +++----
 arch/m68k/apollo/config.c      |  7 +++----
 arch/m68k/atari/config.c       |  9 ++++-----
 arch/m68k/bvme6000/config.c    |  7 ++-----
 arch/m68k/hp300/config.c       |  7 +++----
 arch/m68k/include/asm/config.h | 22 ++++++++++++----------
 arch/m68k/kernel/setup_mm.c    | 26 +++++++++++++-------------
 arch/m68k/mac/config.c         |  8 +++-----
 arch/m68k/mvme147/config.c     |  8 +++-----
 arch/m68k/mvme16x/config.c     |  8 +++-----
 arch/m68k/q40/config.c         |  4 ++--
 arch/m68k/virt/config.c        |  8 +++-----
 12 files changed, 54 insertions(+), 67 deletions(-)

diff --git a/arch/m68k/amiga/config.c b/arch/m68k/amiga/config.c
index 6e89e7f7e98b..88c13075850b 100644
--- a/arch/m68k/amiga/config.c
+++ b/arch/m68k/amiga/config.c
@@ -138,9 +138,8 @@ static struct resource ram_resource[NUM_MEMINFO];
      *  Parse an Amiga-specific record in the bootinfo
      */
 
-int __init amiga_parse_bootinfo(const struct bi_record *record)
+bool __init amiga_parse_bootinfo(const struct bi_record *record)
 {
-	int unknown = 0;
 	const void *data = record->data;
 
 	switch (be16_to_cpu(record->tag)) {
@@ -197,9 +196,9 @@ int __init amiga_parse_bootinfo(const struct bi_record *record)
 		break;
 
 	default:
-		unknown = 1;
+		return false;
 	}
-	return unknown;
+	return true;
 }
 
     /*
diff --git a/arch/m68k/apollo/config.c b/arch/m68k/apollo/config.c
index e324c5f671de..28b3e68180c7 100644
--- a/arch/m68k/apollo/config.c
+++ b/arch/m68k/apollo/config.c
@@ -42,9 +42,8 @@ static const char *apollo_models[] = {
 	[APOLLO_DN4500-APOLLO_DN3000] = "DN4500 (Roadrunner)"
 };
 
-int __init apollo_parse_bootinfo(const struct bi_record *record)
+bool __init apollo_parse_bootinfo(const struct bi_record *record)
 {
-	int unknown = 0;
 	const void *data = record->data;
 
 	switch (be16_to_cpu(record->tag)) {
@@ -53,10 +52,10 @@ int __init apollo_parse_bootinfo(const struct bi_record *record)
 		break;
 
 	default:
-		 unknown=1;
+		return false;
 	}
 
-	return unknown;
+	return true;
 }
 
 static void __init dn_setup_model(void)
diff --git a/arch/m68k/atari/config.c b/arch/m68k/atari/config.c
index bdafc86241b7..79a645864f04 100644
--- a/arch/m68k/atari/config.c
+++ b/arch/m68k/atari/config.c
@@ -118,9 +118,8 @@ static int __init scc_test(volatile char *ctla)
      *  Parse an Atari-specific record in the bootinfo
      */
 
-int __init atari_parse_bootinfo(const struct bi_record *record)
+bool __init atari_parse_bootinfo(const struct bi_record *record)
 {
-	int unknown = 0;
 	const void *data = record->data;
 
 	switch (be16_to_cpu(record->tag)) {
@@ -131,10 +130,10 @@ int __init atari_parse_bootinfo(const struct bi_record *record)
 		atari_mch_type = be32_to_cpup(data);
 		break;
 	default:
-		unknown = 1;
-		break;
+		return false;
 	}
-	return unknown;
+
+	return true;
 }
 
 
diff --git a/arch/m68k/bvme6000/config.c b/arch/m68k/bvme6000/config.c
index 8a2ee69a09f6..8f7600a8ee36 100644
--- a/arch/m68k/bvme6000/config.c
+++ b/arch/m68k/bvme6000/config.c
@@ -41,12 +41,9 @@ extern void bvme6000_reset (void);
 void bvme6000_set_vectors (void);
 
 
-int __init bvme6000_parse_bootinfo(const struct bi_record *bi)
+bool __init bvme6000_parse_bootinfo(const struct bi_record *bi)
 {
-	if (be16_to_cpu(bi->tag) == BI_VME_TYPE)
-		return 0;
-	else
-		return 1;
+	return be16_to_cpu(bi->tag) == BI_VME_TYPE;
 }
 
 void bvme6000_reset(void)
diff --git a/arch/m68k/hp300/config.c b/arch/m68k/hp300/config.c
index 1a2739852351..181fa578bcf0 100644
--- a/arch/m68k/hp300/config.c
+++ b/arch/m68k/hp300/config.c
@@ -69,9 +69,8 @@ static char hp300_model_name[13] = "HP9000/";
 
 extern void hp300_reset(void);
 
-int __init hp300_parse_bootinfo(const struct bi_record *record)
+bool __init hp300_parse_bootinfo(const struct bi_record *record)
 {
-	int unknown = 0;
 	const void *data = record->data;
 
 	switch (be16_to_cpu(record->tag)) {
@@ -88,10 +87,10 @@ int __init hp300_parse_bootinfo(const struct bi_record *record)
 		break;
 
 	default:
-		unknown = 1;
+		return false;
 	}
 
-	return unknown;
+	return true;
 }
 
 #ifdef CONFIG_HEARTBEAT
diff --git a/arch/m68k/include/asm/config.h b/arch/m68k/include/asm/config.h
index 9bb888ab5009..9296cdc3b1de 100644
--- a/arch/m68k/include/asm/config.h
+++ b/arch/m68k/include/asm/config.h
@@ -8,16 +8,18 @@
 #ifndef _M68K_CONFIG_H
 #define _M68K_CONFIG_H
 
-extern int amiga_parse_bootinfo(const struct bi_record *record);
-extern int apollo_parse_bootinfo(const struct bi_record *record);
-extern int atari_parse_bootinfo(const struct bi_record *record);
-extern int bvme6000_parse_bootinfo(const struct bi_record *record);
-extern int hp300_parse_bootinfo(const struct bi_record *record);
-extern int mac_parse_bootinfo(const struct bi_record *record);
-extern int mvme147_parse_bootinfo(const struct bi_record *record);
-extern int mvme16x_parse_bootinfo(const struct bi_record *record);
-extern int q40_parse_bootinfo(const struct bi_record *record);
-extern int virt_parse_bootinfo(const struct bi_record *record);
+#include <linux/types.h>
+
+bool amiga_parse_bootinfo(const struct bi_record *record);
+bool apollo_parse_bootinfo(const struct bi_record *record);
+bool atari_parse_bootinfo(const struct bi_record *record);
+bool bvme6000_parse_bootinfo(const struct bi_record *record);
+bool hp300_parse_bootinfo(const struct bi_record *record);
+bool mac_parse_bootinfo(const struct bi_record *record);
+bool mvme147_parse_bootinfo(const struct bi_record *record);
+bool mvme16x_parse_bootinfo(const struct bi_record *record);
+bool q40_parse_bootinfo(const struct bi_record *record);
+bool virt_parse_bootinfo(const struct bi_record *record);
 
 extern void config_amiga(void);
 extern void config_apollo(void);
diff --git a/arch/m68k/kernel/setup_mm.c b/arch/m68k/kernel/setup_mm.c
index c7e8de0d34bb..650d36af270b 100644
--- a/arch/m68k/kernel/setup_mm.c
+++ b/arch/m68k/kernel/setup_mm.c
@@ -113,7 +113,7 @@ static void __init m68k_parse_bootinfo(const struct bi_record *record)
 	uint16_t tag;
 
 	while ((tag = be16_to_cpu(record->tag)) != BI_LAST) {
-		int unknown = 0;
+		bool known_tag = true;
 		const void *data = record->data;
 		uint16_t size = be16_to_cpu(record->size);
 
@@ -163,29 +163,29 @@ static void __init m68k_parse_bootinfo(const struct bi_record *record)
 
 		default:
 			if (MACH_IS_AMIGA)
-				unknown = amiga_parse_bootinfo(record);
+				known_tag = amiga_parse_bootinfo(record);
 			else if (MACH_IS_ATARI)
-				unknown = atari_parse_bootinfo(record);
+				known_tag = atari_parse_bootinfo(record);
 			else if (MACH_IS_MAC)
-				unknown = mac_parse_bootinfo(record);
+				known_tag = mac_parse_bootinfo(record);
 			else if (MACH_IS_Q40)
-				unknown = q40_parse_bootinfo(record);
+				known_tag = q40_parse_bootinfo(record);
 			else if (MACH_IS_BVME6000)
-				unknown = bvme6000_parse_bootinfo(record);
+				known_tag = bvme6000_parse_bootinfo(record);
 			else if (MACH_IS_MVME16x)
-				unknown = mvme16x_parse_bootinfo(record);
+				known_tag = mvme16x_parse_bootinfo(record);
 			else if (MACH_IS_MVME147)
-				unknown = mvme147_parse_bootinfo(record);
+				known_tag = mvme147_parse_bootinfo(record);
 			else if (MACH_IS_HP300)
-				unknown = hp300_parse_bootinfo(record);
+				known_tag = hp300_parse_bootinfo(record);
 			else if (MACH_IS_APOLLO)
-				unknown = apollo_parse_bootinfo(record);
+				known_tag = apollo_parse_bootinfo(record);
 			else if (MACH_IS_VIRT)
-				unknown = virt_parse_bootinfo(record);
+				known_tag = virt_parse_bootinfo(record);
 			else
-				unknown = 1;
+				known_tag = false;
 		}
-		if (unknown)
+		if (!known_tag)
 			pr_warn("%s: unknown tag 0x%04x ignored\n", __func__,
 				tag);
 		record = (struct bi_record *)((unsigned long)record + size);
diff --git a/arch/m68k/mac/config.c b/arch/m68k/mac/config.c
index b745cf20a71f..958a0ea86cb4 100644
--- a/arch/m68k/mac/config.c
+++ b/arch/m68k/mac/config.c
@@ -69,9 +69,8 @@ static void __init mac_sched_init(void)
  * Parse a Macintosh-specific record in the bootinfo
  */
 
-int __init mac_parse_bootinfo(const struct bi_record *record)
+bool __init mac_parse_bootinfo(const struct bi_record *record)
 {
-	int unknown = 0;
 	const void *data = record->data;
 
 	switch (be16_to_cpu(record->tag)) {
@@ -114,10 +113,9 @@ int __init mac_parse_bootinfo(const struct bi_record *record)
 		mac_bi_data.rombase = be32_to_cpup(data);
 		break;
 	default:
-		unknown = 1;
-		break;
+		return false;
 	}
-	return unknown;
+	return true;
 }
 
 void __init config_mac(void)
diff --git a/arch/m68k/mvme147/config.c b/arch/m68k/mvme147/config.c
index 3054d3857efa..3529939770ef 100644
--- a/arch/m68k/mvme147/config.c
+++ b/arch/m68k/mvme147/config.c
@@ -40,13 +40,11 @@ static void __init mvme147_sched_init(void);
 extern void mvme147_reset (void);
 
 
-int __init mvme147_parse_bootinfo(const struct bi_record *bi)
+bool __init mvme147_parse_bootinfo(const struct bi_record *bi)
 {
 	uint16_t tag = be16_to_cpu(bi->tag);
-	if (tag == BI_VME_TYPE || tag == BI_VME_BRDINFO)
-		return 0;
-	else
-		return 1;
+
+	return tag == BI_VME_TYPE || tag == BI_VME_BRDINFO;
 }
 
 void mvme147_reset(void)
diff --git a/arch/m68k/mvme16x/config.c b/arch/m68k/mvme16x/config.c
index 99768fe8da73..b44a95c79253 100644
--- a/arch/m68k/mvme16x/config.c
+++ b/arch/m68k/mvme16x/config.c
@@ -48,13 +48,11 @@ unsigned short mvme16x_config;
 EXPORT_SYMBOL(mvme16x_config);
 
 
-int __init mvme16x_parse_bootinfo(const struct bi_record *bi)
+bool __init mvme16x_parse_bootinfo(const struct bi_record *bi)
 {
 	uint16_t tag = be16_to_cpu(bi->tag);
-	if (tag == BI_VME_TYPE || tag == BI_VME_BRDINFO)
-		return 0;
-	else
-		return 1;
+
+	return tag == BI_VME_TYPE || tag == BI_VME_BRDINFO;
 }
 
 void mvme16x_reset(void)
diff --git a/arch/m68k/q40/config.c b/arch/m68k/q40/config.c
index ed59a742baae..c12902543960 100644
--- a/arch/m68k/q40/config.c
+++ b/arch/m68k/q40/config.c
@@ -165,9 +165,9 @@ void __init config_q40(void)
 }
 
 
-int __init q40_parse_bootinfo(const struct bi_record *rec)
+bool __init q40_parse_bootinfo(const struct bi_record *rec)
 {
-	return 1;
+	return false;
 }
 
 /*
diff --git a/arch/m68k/virt/config.c b/arch/m68k/virt/config.c
index b338e2a8da6a..4dfd67cdf3dc 100644
--- a/arch/m68k/virt/config.c
+++ b/arch/m68k/virt/config.c
@@ -30,9 +30,8 @@ static void virt_reset(void)
  * Parse a virtual-m68k-specific record in the bootinfo
  */
 
-int __init virt_parse_bootinfo(const struct bi_record *record)
+bool __init virt_parse_bootinfo(const struct bi_record *record)
 {
-	int unknown = 0;
 	const void *data = record->data;
 
 	switch (be16_to_cpu(record->tag)) {
@@ -65,10 +64,9 @@ int __init virt_parse_bootinfo(const struct bi_record *record)
 		virt_bi_data.virtio.irq = be32_to_cpup(data);
 		break;
 	default:
-		unknown = 1;
-		break;
+		return false;
 	}
-	return unknown;
+	return true;
 }
 
 static void __init virt_sched_init(void)
