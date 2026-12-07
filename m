Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650302;
	b=a2N6rHJMSvqZPc/OCev3oF3d7YW52fppeejtcv4rlKy0iqPe7h9yWC7BI9y/LxzZytnB
	 b5Q/miCg8MayYJDaMUKp9sxJGpY+FQIDt+jau4dmB445+dsCGjXCRFvADTBqZElNE1Opr
	 O/nX0CQqUFbQ8QPXwnly88EFbINb0zeXAtiTe+koJAu36HzNTDdKU7LbWjxhpm6Jv/lMq
	 rOjJtOgkIbtcl24xW233UYYZlNxnQjnthJjHt0MZM6vvGEy3foCyEDgotHtagfrcpVJ23
	 iHGaZxaKTJehSdoyhduKiUqKtWqO7l9dvwQuUWBD+n3hkjQjtYU6pGRBORB9qwEedug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650302;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=dk037iCs/kxO0ScKVuwc7k17YMQo5W6j8IMEjgNhiFo=;
	b=NvLrOc4LklyWxctS0lF9a/rS5VxPrsDJ52MkCcbUZNmgy4zFwj4BXu95wHRu6rNcOvCW
	 0eEf+w3a7z8R7N6JQgjRv4+gEa7BEtjWsUsC327aeV5qlKtEbsAt1RXR0pyCSOH+FOM54
	 VPil8x63E8ohakmN5WoZQKhATH86RDM48GavLYnPx0mfvHgOheui4uDZTfOWcxf2r3gm7
	 0/7gDuS4QR/UwJd/Dn3C3oDbUJu/sGRsu5Qmw+ZB4B3w8iAeVmpwnRv/diUvhruYbMMt7
	 vcUR/aV4d2QBW/1Kkx2zgiKrn7t3oqLoiEHuKIKtSV0me+4t4+LllbC07baKfkFUZIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJnO8E3R;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614BC606A31D
	for <linux-m68k@lists.linux-m68k.org>; Mon,  7 Dec 2026 13:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJnO8E3R
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 718B1601F6;
	Mon,  7 Dec 2026 13:31:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13E191F00936;
	Mon,  7 Dec 2026 13:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650300;
	bh=dk037iCs/kxO0ScKVuwc7k17YMQo5W6j8IMEjgNhiFo=;
	h=From:To:Cc:Subject:Date;
	b=BJnO8E3RrR29FWD7zxxEP4/mBxd7hUNdS+MAZfCWb7doZwRfQy40vrdVvTqRIl4SG
	 ZoD2J4LF+WlTAGeK77yBVsnsIm5dAeU6N+TIeYP1zr6dW1WP0dCU8UkmSmaUCJRSu+
	 dS18k/WWGs9yTS2QiVu1RPhJX0X3uUV+DcsDXVVXqSzZytfwJsmIJtfAU471Ieo+Oc
	 xut0LlX+d3ilQaeaPukEf0SRXDYTey6JTriALy/1uPIEsEyUQ99z+gPmCXYdovzEXv
	 6ekuxUtILbwQsSI5w44wfvIWLN32AAOc54i0MVTuJVHCZ+Fiez6LnRUpM7dXt3VQWf
	 XWmeXlBmDgHfg==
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
Subject: [PATCH 1/2] m68k: Return bool from *_parse_bootinfo()
Date: Mon,  7 Dec 2026 14:30:47 +0100
Message-ID: <20261207133100.360566-3-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10115; i=blum@kernel.org; h=from:subject; bh=3KjteEOE7YC8iQthkNVpOVuiJQPGKf6tZKS85cbdk5c=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNliW0VSV2+JW/dAbYKDzGbnJxcawmZ12dl0CyVOUlhU6 MsUwmXVUcrCIMbFICumyPJg1o8ZvqU1lZtMInbCzGFlAhnCwMUpABNJfc/I0Jn2+DyzgWJX8EHr hl1+3+69/Se1sPLZLJvo1d8yOo10exgZntRY6q5grLv9wmVi8v7cBR9Wnlx7NXdlkYXcyd0r0ma 1MgIA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Change the return type of the machine-specific bootinfo parsers from int
to bool and update the local "unknown" variables accordingly.

Also simplify the VME parsers and remove redundant extern keywords from
the bootinfo parser declarations.

No functional change.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/m68k/amiga/config.c       |  6 +++---
 arch/m68k/apollo/config.c      |  6 +++---
 arch/m68k/atari/config.c       |  6 +++---
 arch/m68k/bvme6000/config.c    |  7 ++-----
 arch/m68k/hp300/config.c       |  6 +++---
 arch/m68k/include/asm/config.h | 22 ++++++++++++----------
 arch/m68k/kernel/setup_mm.c    |  4 ++--
 arch/m68k/mac/config.c         |  6 +++---
 arch/m68k/mvme147/config.c     |  7 ++-----
 arch/m68k/mvme16x/config.c     |  7 ++-----
 arch/m68k/q40/config.c         |  4 ++--
 arch/m68k/virt/config.c        |  6 +++---
 12 files changed, 40 insertions(+), 47 deletions(-)

diff --git a/arch/m68k/amiga/config.c b/arch/m68k/amiga/config.c
index 6e89e7f7e98b..41132bd23ff3 100644
--- a/arch/m68k/amiga/config.c
+++ b/arch/m68k/amiga/config.c
@@ -138,9 +138,9 @@ static struct resource ram_resource[NUM_MEMINFO];
      *  Parse an Amiga-specific record in the bootinfo
      */
 
-int __init amiga_parse_bootinfo(const struct bi_record *record)
+bool __init amiga_parse_bootinfo(const struct bi_record *record)
 {
-	int unknown = 0;
+	bool unknown = false;
 	const void *data = record->data;
 
 	switch (be16_to_cpu(record->tag)) {
@@ -197,7 +197,7 @@ int __init amiga_parse_bootinfo(const struct bi_record *record)
 		break;
 
 	default:
-		unknown = 1;
+		unknown = true;
 	}
 	return unknown;
 }
diff --git a/arch/m68k/apollo/config.c b/arch/m68k/apollo/config.c
index e324c5f671de..dae7aed4bf2c 100644
--- a/arch/m68k/apollo/config.c
+++ b/arch/m68k/apollo/config.c
@@ -42,9 +42,9 @@ static const char *apollo_models[] = {
 	[APOLLO_DN4500-APOLLO_DN3000] = "DN4500 (Roadrunner)"
 };
 
-int __init apollo_parse_bootinfo(const struct bi_record *record)
+bool __init apollo_parse_bootinfo(const struct bi_record *record)
 {
-	int unknown = 0;
+	bool unknown = false;
 	const void *data = record->data;
 
 	switch (be16_to_cpu(record->tag)) {
@@ -53,7 +53,7 @@ int __init apollo_parse_bootinfo(const struct bi_record *record)
 		break;
 
 	default:
-		 unknown=1;
+		unknown = true;
 	}
 
 	return unknown;
diff --git a/arch/m68k/atari/config.c b/arch/m68k/atari/config.c
index bdafc86241b7..3928dda1b13c 100644
--- a/arch/m68k/atari/config.c
+++ b/arch/m68k/atari/config.c
@@ -118,9 +118,9 @@ static int __init scc_test(volatile char *ctla)
      *  Parse an Atari-specific record in the bootinfo
      */
 
-int __init atari_parse_bootinfo(const struct bi_record *record)
+bool __init atari_parse_bootinfo(const struct bi_record *record)
 {
-	int unknown = 0;
+	bool unknown = false;
 	const void *data = record->data;
 
 	switch (be16_to_cpu(record->tag)) {
@@ -131,7 +131,7 @@ int __init atari_parse_bootinfo(const struct bi_record *record)
 		atari_mch_type = be32_to_cpup(data);
 		break;
 	default:
-		unknown = 1;
+		unknown = true;
 		break;
 	}
 	return unknown;
diff --git a/arch/m68k/bvme6000/config.c b/arch/m68k/bvme6000/config.c
index 8a2ee69a09f6..0aa920bf3a72 100644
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
+	return be16_to_cpu(bi->tag) != BI_VME_TYPE;
 }
 
 void bvme6000_reset(void)
diff --git a/arch/m68k/hp300/config.c b/arch/m68k/hp300/config.c
index 1a2739852351..49077046c278 100644
--- a/arch/m68k/hp300/config.c
+++ b/arch/m68k/hp300/config.c
@@ -69,9 +69,9 @@ static char hp300_model_name[13] = "HP9000/";
 
 extern void hp300_reset(void);
 
-int __init hp300_parse_bootinfo(const struct bi_record *record)
+bool __init hp300_parse_bootinfo(const struct bi_record *record)
 {
-	int unknown = 0;
+	bool unknown = false;
 	const void *data = record->data;
 
 	switch (be16_to_cpu(record->tag)) {
@@ -88,7 +88,7 @@ int __init hp300_parse_bootinfo(const struct bi_record *record)
 		break;
 
 	default:
-		unknown = 1;
+		unknown = true;
 	}
 
 	return unknown;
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
index c7e8de0d34bb..e6cfa6554e3c 100644
--- a/arch/m68k/kernel/setup_mm.c
+++ b/arch/m68k/kernel/setup_mm.c
@@ -113,7 +113,7 @@ static void __init m68k_parse_bootinfo(const struct bi_record *record)
 	uint16_t tag;
 
 	while ((tag = be16_to_cpu(record->tag)) != BI_LAST) {
-		int unknown = 0;
+		bool unknown = false;
 		const void *data = record->data;
 		uint16_t size = be16_to_cpu(record->size);
 
@@ -183,7 +183,7 @@ static void __init m68k_parse_bootinfo(const struct bi_record *record)
 			else if (MACH_IS_VIRT)
 				unknown = virt_parse_bootinfo(record);
 			else
-				unknown = 1;
+				unknown = true;
 		}
 		if (unknown)
 			pr_warn("%s: unknown tag 0x%04x ignored\n", __func__,
diff --git a/arch/m68k/mac/config.c b/arch/m68k/mac/config.c
index b745cf20a71f..5cc1115eaa12 100644
--- a/arch/m68k/mac/config.c
+++ b/arch/m68k/mac/config.c
@@ -69,9 +69,9 @@ static void __init mac_sched_init(void)
  * Parse a Macintosh-specific record in the bootinfo
  */
 
-int __init mac_parse_bootinfo(const struct bi_record *record)
+bool __init mac_parse_bootinfo(const struct bi_record *record)
 {
-	int unknown = 0;
+	bool unknown = false;
 	const void *data = record->data;
 
 	switch (be16_to_cpu(record->tag)) {
@@ -114,7 +114,7 @@ int __init mac_parse_bootinfo(const struct bi_record *record)
 		mac_bi_data.rombase = be32_to_cpup(data);
 		break;
 	default:
-		unknown = 1;
+		unknown = true;
 		break;
 	}
 	return unknown;
diff --git a/arch/m68k/mvme147/config.c b/arch/m68k/mvme147/config.c
index 3054d3857efa..e30faaae7a52 100644
--- a/arch/m68k/mvme147/config.c
+++ b/arch/m68k/mvme147/config.c
@@ -40,13 +40,10 @@ static void __init mvme147_sched_init(void);
 extern void mvme147_reset (void);
 
 
-int __init mvme147_parse_bootinfo(const struct bi_record *bi)
+bool __init mvme147_parse_bootinfo(const struct bi_record *bi)
 {
 	uint16_t tag = be16_to_cpu(bi->tag);
-	if (tag == BI_VME_TYPE || tag == BI_VME_BRDINFO)
-		return 0;
-	else
-		return 1;
+	return tag != BI_VME_TYPE && tag != BI_VME_BRDINFO;
 }
 
 void mvme147_reset(void)
diff --git a/arch/m68k/mvme16x/config.c b/arch/m68k/mvme16x/config.c
index 99768fe8da73..c7dcdb5dbd66 100644
--- a/arch/m68k/mvme16x/config.c
+++ b/arch/m68k/mvme16x/config.c
@@ -48,13 +48,10 @@ unsigned short mvme16x_config;
 EXPORT_SYMBOL(mvme16x_config);
 
 
-int __init mvme16x_parse_bootinfo(const struct bi_record *bi)
+bool __init mvme16x_parse_bootinfo(const struct bi_record *bi)
 {
 	uint16_t tag = be16_to_cpu(bi->tag);
-	if (tag == BI_VME_TYPE || tag == BI_VME_BRDINFO)
-		return 0;
-	else
-		return 1;
+	return tag != BI_VME_TYPE && tag != BI_VME_BRDINFO;
 }
 
 void mvme16x_reset(void)
diff --git a/arch/m68k/q40/config.c b/arch/m68k/q40/config.c
index ed59a742baae..6377819691ab 100644
--- a/arch/m68k/q40/config.c
+++ b/arch/m68k/q40/config.c
@@ -165,9 +165,9 @@ void __init config_q40(void)
 }
 
 
-int __init q40_parse_bootinfo(const struct bi_record *rec)
+bool __init q40_parse_bootinfo(const struct bi_record *rec)
 {
-	return 1;
+	return true;
 }
 
 /*
diff --git a/arch/m68k/virt/config.c b/arch/m68k/virt/config.c
index b338e2a8da6a..cdb3558acee3 100644
--- a/arch/m68k/virt/config.c
+++ b/arch/m68k/virt/config.c
@@ -30,9 +30,9 @@ static void virt_reset(void)
  * Parse a virtual-m68k-specific record in the bootinfo
  */
 
-int __init virt_parse_bootinfo(const struct bi_record *record)
+bool __init virt_parse_bootinfo(const struct bi_record *record)
 {
-	int unknown = 0;
+	bool unknown = false;
 	const void *data = record->data;
 
 	switch (be16_to_cpu(record->tag)) {
@@ -65,7 +65,7 @@ int __init virt_parse_bootinfo(const struct bi_record *record)
 		virt_bi_data.virtio.irq = be32_to_cpup(data);
 		break;
 	default:
-		unknown = 1;
+		unknown = true;
 		break;
 	}
 	return unknown;
