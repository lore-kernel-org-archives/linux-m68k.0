Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918469;
	b=N/4LOPsrCXkJ/dOo5rNsPFNQwgXEFGW4++k9aLX8Ylw8xYF9QvA/Ul0vKhORN+AHZCrT
	 9t7lJKV5LeaqqRQOifSQ7JgAkbGpXBpqW7kvJ/NbG9zsF5N08gFDonvvaJPKYEbtS+CAf
	 87sDgCYksbZvB9LJ/MAKOShht12Si9e6VyKL5E07gPl0A6A+nk5OGsnHxQ5qVvZUsGt3v
	 4c0iePCKdu67ECMrpY0EvoKgI03/HWvNRz8R9Pcj+2Xl85+Q4nRc0JJwaL2dqggjviuSh
	 hg3xP8ZdSePk+ybW0StE71JMZg3ODnvphv9QLmORDDMhO06XFTIeOjx3hTBc2evdlDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918469;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=G1z8ExIo+/ISJFpRbShC9GjWxMAUWVFn5fYkr3L6+Vs=;
	b=qrlhuIvb7xILnntdCYd+jJxaVxGmSzaFhsZ9bMrEPWnVfcko+yKQFRRsXpuuF5bOaw1K
	 promKJhJk3+2VYcUmf1uZxWrtSDAHkUbhRnuADy1ZL+uwpsaMZlb2i6QqKbw4SWQZLjQx
	 hzx6Nz/CBVEN+jzwfBJ9yT/XDrAG9JFMe0eqNeuPKlVPRLPegdwQaWN8tT1qLJq4+bQvT
	 hMGm2Rh1BpGlalJuz1lAy+Vfxx3kgUPLzG+TPT7F2Z6R1UTLnIvvz5SrOj9diWRJQUIgU
	 0WBfbdP4HDqoevEc5dH+9jzTVv33lAUYzS/Ic+J+bWh0tHz7KjoGAzD1ixGn347D+6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JM7IqWJ+;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBB6606A31A
	for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 16:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABBB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JM7IqWJ+
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E71ED62FA2;
	Thu, 10 Dec 2026 16:01:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74C431F00A10;
	Thu, 10 Dec 2026 16:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918467;
	bh=G1z8ExIo+/ISJFpRbShC9GjWxMAUWVFn5fYkr3L6+Vs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JM7IqWJ+tPA6cPzoryZNG40sNL9AI/tgv1bchvMnJA1Hyuy5jJ/+rX78u1n3OFyu1
	 ysqQggCFGQS8yThKg3EW9l1rGtGRC1WBFtpKiwkTeDOCpz+4ZRBKgchAOlbDrUbrfn
	 gySuaDKdwE30EXZfMrVsx90k7ZiTyTtYpVkCPuD7bQgvPmDxjES/bzS+qzXpmhTkxz
	 DLk+Tu8J2xwirNjSKtsK+Tw8wrsdAsY0GNxE40JvyfpMFe7PfbiqWjO1nZeOzODKvr
	 Tbobcxa3PrQOGGB/QpwysGUw+mtCrHiRay9a/FFwnuqkN1OP1nYEICwoLBMw/l0dAB
	 yzjJBE3r9FI5w==
From: Thorsten Blum <blum@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Thorsten Blum <blum@kernel.org>,
	Kuan-Wei Chiu <visitorckw@gmail.com>,
	linux-m68k@lists.linux-m68k.org
Subject: [PATCH v2 2/2] m68k: Remove redundant extern keywords from config_*() declarations
Date: Thu, 10 Dec 2026 17:00:26 +0100
Message-ID: <20261210160038.47209-4-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210160038.47209-3-blum@kernel.org>
References: <20261210160038.47209-3-blum@kernel.org>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1558; i=blum@kernel.org; h=from:subject; bh=5lwBzb41ut4Tb/H8GxdznUoY00WrHDvVsnv0fH8oeZM=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNlSZ1YuF1hk7VmdvKtj++llgV7OJ3sPHZ6aV3Nwffm+3 XPf3Fim1VHKwiDGxSArpsjyYNaPGb6lNZWbTCJ2wsxhZQIZwsDFKQATKVvF8E+hqHui6NRzrG+f BS6asmd127VdU1epVn1TMsz5GTdr76k9DP80RT7unsdywLWrQq6+6fGK66LqgbOzrsTt/9qw3Do wq5kHAA==
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Remove the redundant extern keywords from the machine-specific
configuration function declarations in config.h.

No functional change.

Reviewed-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
No changes in patch 2/2.

 arch/m68k/include/asm/config.h | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/arch/m68k/include/asm/config.h b/arch/m68k/include/asm/config.h
index 9296cdc3b1de..1f73d72742b0 100644
--- a/arch/m68k/include/asm/config.h
+++ b/arch/m68k/include/asm/config.h
@@ -21,17 +21,17 @@ bool mvme16x_parse_bootinfo(const struct bi_record *record);
 bool q40_parse_bootinfo(const struct bi_record *record);
 bool virt_parse_bootinfo(const struct bi_record *record);
 
-extern void config_amiga(void);
-extern void config_apollo(void);
-extern void config_atari(void);
-extern void config_bvme6000(void);
-extern void config_hp300(void);
-extern void config_mac(void);
-extern void config_mvme147(void);
-extern void config_mvme16x(void);
-extern void config_q40(void);
-extern void config_sun3(void);
-extern void config_sun3x(void);
-extern void config_virt(void);
+void config_amiga(void);
+void config_apollo(void);
+void config_atari(void);
+void config_bvme6000(void);
+void config_hp300(void);
+void config_mac(void);
+void config_mvme147(void);
+void config_mvme16x(void);
+void config_q40(void);
+void config_sun3(void);
+void config_sun3x(void);
+void config_virt(void);
 
 #endif /* _M68K_CONFIG_H */
