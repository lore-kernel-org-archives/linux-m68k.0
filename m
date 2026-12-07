Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650305;
	b=o9SsN47xXHgVHBr+WXjTyx9KvxxAo+2XfwRLR8d8AE0MCuzYPOFC1GTN2Fx+VvqcmmXn
	 VH6kw/+pASfjgDhXFTr+4PIaziNzb4FhhI5DzaHEs/cedl3/GliKEZp5Oyh+Nh71VH7CS
	 tnpNoVu+5TIab86uAVgzdqoVWHbzn+9WDXVEQRfxC2uZXyjO7MWOlOtaNFtxQndEDGpKD
	 0zOxOOvZJHJZjHKUjTGLZiUNDI3gOfPoSJocZFkz4ccNlL8Wt4W/sf+ZSI/5G+0Q3sByo
	 HfW6/+ggChE5Ca9sF20Z0YA216U8LK++vdbM+KrEMZn3UgC+EjxOdQKN7MXUDBIcArw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650305;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=TMO+pokyvC4ovwiC5sIvYwNSXrp9wJ3I9VUKmCCJO1Q=;
	b=D42ynCObqyqMTnYMMfCpfDP1afrh4Hl66EZOzzAgkqh7gWG8RRo+WYjSXV5s2Vb5SWGj
	 P6uG2I45FeIgVlVwlQKg5wxK59xWgT3S7RhIKrKwSOYj5eMKs9k9eW26g7vx/SxgupsaQ
	 g4JAru7X48nJ49NCTwJXe8+GaeobARzhZaZZ2NfBgWqOinUy7dIy83uMCH5qWMw7ChYG0
	 wzGnp0LE9epdZHmpGC/9O4IkncHs5DoJ6Qg0X3N+u+9WiUIPa/xyNKdiMGoL4+YMN6haw
	 P4/XZpARbov38hHb8KgVTa44TokS/jJ4VLRxuqdrTtEel2hjE69sL4+bP8Qx+UfmLAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OG1/YQo0";
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA511606A31D
	for <linux-m68k@lists.linux-m68k.org>; Mon,  7 Dec 2026 13:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA511606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OG1/YQo0
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A98844425;
	Mon,  7 Dec 2026 13:31:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D5D91F0093B;
	Mon,  7 Dec 2026 13:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650304;
	bh=TMO+pokyvC4ovwiC5sIvYwNSXrp9wJ3I9VUKmCCJO1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OG1/YQo0hDfQnIJuFDtDX8l4nnXLlNXEZQ6koBHbxqIstrHlnlAG13OOKdf1DFnMa
	 3rzgc3ogiYt+DVdNJB9zKSq8TQvmBI1F/PVsVgBvfMxy/3G8fJYjTovJn1tCZoCrx0
	 PC7U2muDRdUIcM787f5TflMWT9iojv/tN65Qv+tuxLE0/kQCue0G3ER6Kvq8Ehujhj
	 wGWiAX5RQQbyil075HjNHfcfv7JOz8ZngL2xmkpZMCSjdFaPTkylE2Fi4YXvxhSmeQ
	 UaxiArA7GCdA/h1hLWNEZtnykRlML3BlAQL3MiIK3+whJY+un9TPTR8X8U1Of7D4OI
	 r0CfxXVNHMILA==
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
Subject: [PATCH 2/2] m68k: Remove redundant extern keywords from config_*() declarations
Date: Mon,  7 Dec 2026 14:30:48 +0100
Message-ID: <20261207133100.360566-4-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207133100.360566-3-blum@kernel.org>
References: <20261207133100.360566-3-blum@kernel.org>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1479; i=blum@kernel.org; h=from:subject; bh=K5jTHtt7EAsN2aeriw45J0hqlWHP31lnOYW6cSSHPU0=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNliW8XefvzB8qyPs7faTmPjwWvmzxqslNR8vJ/vmn52n 8ufmr60jlIWBjEuBlkxRZYHs37M8C2tqdxkErETZg4rE8gQBi5OAZhIJhsjw4O7nadC5ugusdic F7BoXVO8jYNHRjfbn4L501I2HNhsUcbIsEMi17Ohu6rn04mOGIv/ExJ/O8Uf3eumWxp11/3S6ow vHAA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Remove the redundant extern keywords from the machine-specific
configuration function declarations in config.h.

No functional change.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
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
