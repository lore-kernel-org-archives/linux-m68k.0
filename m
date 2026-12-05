Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473443;
	b=re5yidATrmBUVQI/ToLKvNUxOxPbV2vaw6GpyvHFilzmV8S6f8+XWNgwnrk7E3rUeeDM
	 QH7TQLyZnXWz8JcZteAVr7WXBLKDulrVkyyO9OeRq9lAo+bzcNjoIp1mangVpKkzcG0Si
	 NRG/dqJaKC7IBDhxzcnDOSviKFgwcF8I8qjWGi9I6zn6BS7AAgrgxELgdLaG5jJwQarh9
	 a1O1dv9qWMVmqndcQdFR79xkFCstSr8wRr7lZMn+USmCN5YOujLUBzXZ7dL0qWzPZHGHg
	 7t250zrzedd6PETyj6zTtX9SMDRwifNrphOxCQtYLvzSrfLTGouZxeMvXC7EdONqQZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473443;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=tEL6YKil+OL5vWHraJ96sFICPNoqf+0jQN1bMKOZfFU=;
	b=oLqA05C8LwwhieF8WC3Z1AOIvxqJc2tM66dtpJqdc298ySp0LV4Hk87XLNYUjussYcHc
	 5T/Asx22L3HfADdxLpYCFHAQb+qKkqiR1W+vBN3AMC2iVHzzM40TZ31hoiRGxztJhEFec
	 e2eIKH/9KC6LA5FU/FsRsZY8qjRtvMoly032atJPdGkojMukLLkmxOOjIQZo4rzGpDcjt
	 K3z5EmWCVykGVGkP9s7Z10i2cDhnrLLJ6PtJT3U5pa4rP1pNedIgAYC/jDo0eksZCuNGP
	 +wCtMuXxN6y8r0K5lThMBKmNBRgsNuLqC/aXOnnhvfvifjH93GuMylXHzMPcZBfWjig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gV6rs0F1;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA6F606A68A
	for <linux-m68k@lists.linux-m68k.org>; Sat,  5 Dec 2026 12:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA6F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gV6rs0F1
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7866C4309D;
	Sat,  5 Dec 2026 12:24:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524CC1F0092B;
	Sat,  5 Dec 2026 12:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473442;
	bh=tEL6YKil+OL5vWHraJ96sFICPNoqf+0jQN1bMKOZfFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gV6rs0F1BnBhE7035M8E4u1fIY8bhUzfEysC+RyVx4uVWEyXMyyeaVWm8DNbScnQY
	 npqNaIWzJJxCldKYiCVH4WS1eu2Tn8fU7oUUgC3r4P2+XiH0ImzfvB+oBqauTOlyA4
	 j6vUWPrqcxVx70y8mmPdiOzebeTQnrwCfVmouMO3NQ1rWjOfNj7KhCsYg9FPGNgkuT
	 jea5PkqfxSTx/KdnqUaLjZSpw2Hlae9vVMQqYCO+n7Rg1fhM0sdMERq5KkiXIMMjXd
	 pJ6yNS5YCE4Ew8BmZvnsQX8pVkUphAKsRT8kXKEQlyEkLUmF7mVOitqWlDb9R2vTq9
	 K03KhxUGXW5rw==
From: Thorsten Blum <blum@kernel.org>
To: Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Thorsten Blum <blum@kernel.org>
Cc: linux-alpha@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-arch@vger.kernel.org
Subject: [PATCH 4/5] m68k/serial: Use shared legacy UART I/O port constants
Date: Sat,  5 Dec 2026 13:23:14 +0100
Message-ID: <20261205122309.104396-11-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205122309.104396-7-blum@kernel.org>
References: <20261205122309.104396-7-blum@kernel.org>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1189; i=blum@kernel.org; h=from:subject; bh=45sYk6jyKsxGrY9LYJMV5YEPtCz/sWl2tJSNnIPdPP4=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNkiTI7/dgfJek/8o//0ycHFEyY99j/U1b6Vn+vssurQc yaXii4e6ShlYRDjYpAVU2R5MOvHDN/SmspNJhE7YeawMoEMYeDiFICJ6Icw/E8J7ZXZsfPmL9nE qct/L5P58+7g+rX5k3osYjO6AmaH35RnZFi4Yunn1ZE/CkK5tGLWcP+b01z05l3ApOhw/uDlS0V ev+MCAA==
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Replace the hard-coded port addresses in SERIAL_PORT_DFNS with
PORT_TTYS*. Drop the redundant ttyS comments and align the columns.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/m68k/include/asm/serial.h | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/m68k/include/asm/serial.h b/arch/m68k/include/asm/serial.h
index 866ef25a74a2..8f9847eb0b9d 100644
--- a/arch/m68k/include/asm/serial.h
+++ b/arch/m68k/include/asm/serial.h
@@ -14,12 +14,12 @@
 #endif
 
 #ifdef CONFIG_ISA
-#define SERIAL_PORT_DFNS			\
-	/* UART CLK   PORT IRQ     FLAGS        */			\
-	{ 0, BASE_BAUD, 0x3F8, 4, STD_COM_FLAGS },	/* ttyS0 */	\
-	{ 0, BASE_BAUD, 0x2F8, 3, STD_COM_FLAGS },	/* ttyS1 */	\
-	{ 0, BASE_BAUD, 0x3E8, 4, STD_COM_FLAGS },	/* ttyS2 */	\
-	{ 0, BASE_BAUD, 0x2E8, 3, STD_COM4_FLAGS },	/* ttyS3 */
+#define SERIAL_PORT_DFNS							\
+	/* UART	CLK		PORT		IRQ	FLAGS		*/	\
+	{ 0,	BASE_BAUD,	PORT_TTYS0,	4,	STD_COM_FLAGS	},	\
+	{ 0,	BASE_BAUD,	PORT_TTYS1,	3,	STD_COM_FLAGS	},	\
+	{ 0,	BASE_BAUD,	PORT_TTYS2,	4,	STD_COM_FLAGS	},	\
+	{ 0,	BASE_BAUD,	PORT_TTYS3,	3,	STD_COM4_FLAGS	},
 #endif
 
 #endif /* _ASM_M68K_SERIAL_H */
