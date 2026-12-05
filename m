Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473434;
	b=qjNRd/8BayzJGH3ApApKaBzYCYSfAKHs9dUJIX1ockOcKOERGQQM14u5qv7/G1WALzMJ
	 n19Qt5M9apISJMSkAKpTK2+324ek6+Q5KrkpEL6je8J6EigdCbRubUbqT3TW2JAgNClkH
	 fFxxwHHKUPdIa77nzy0fBRXQEZBLGAVORKAnUl6IJHoZK0gFwwyn7XjSGinH9rW75Ar7x
	 Rg+99U+9Pl0e9Z2WfsVUGSgKwGhrPOL8BMdeqCsdLbTWABH2B5H3zjbxseCmGh+U6mkew
	 1/cwCJuFUslBGR6SwTChTM6j7+JoYyfhn0da5I2B24f84se0AaSNFnmAj8gfZmSfwOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473434;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=rIIQfUsVaQdL+vPeSNGAw6Q1QvccDwBnjeIBSVe/fos=;
	b=Oojycc9DTZt8yTKQ60UX2ai9ifVXtiwQSEbiwWf8rwJzvHofFkkSvLEjSJdKNLAXmOxq
	 dnlRrCGSYELh+ddRYyeH93jRSXdz0k8EwXQ0whYErRsJAKvkM7J8b6UbB4geTyZRSLNkD
	 5BhTTY5WNGkeCuFB8ZtxUY4/1mJAO4C7GJBmjGmsBMAxgRjz4OXcU4Ark/JZZga/q5b6f
	 XhdE9E2YiVWP1g+vMaEbPFXDDZT9PkibAaXVaqV9trI9rRVRJ2SGEDOXccrfZzeTuwRRP
	 ittQT2iP+6TF7/sTw2jhCY+ZW8F+sAwW+3SQ6LNp/0XXYp36aNsSRjxhqyY469FntuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TXpm/w59";
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56212606A322
	for <linux-m68k@lists.linux-m68k.org>; Sat,  5 Dec 2026 12:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56212606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXpm/w59
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9BC496023F;
	Sat,  5 Dec 2026 12:23:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7281F0092B;
	Sat,  5 Dec 2026 12:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473433;
	bh=rIIQfUsVaQdL+vPeSNGAw6Q1QvccDwBnjeIBSVe/fos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TXpm/w59nMhBTMXmKyRJt/mOKCDQxQo4n+DYF0hFnisUMn6ca2m38SDhb6+MRQ/KO
	 I5IqxCZ9EvWhR4fYQ3sQg/96qxywgsOKKIwLJ7O7GFMOTjOyJgl97Zsh9V+19Pti9j
	 PJw5kNgUFz2KIGc49Y8zy5b4I24DPpHKqwxrUHCydx97/V5lBZVqzYEA0K53Em2RtG
	 T3AQ4BGEwbBYFnRTBoFUg4yTqjX0T1H3i39v/uuBhEsQonmDrZXFp1aC4x4xo+kBkn
	 ugG4kxS5jwc7zFt+V5t3AaYanCJigvO/KfpL+QOQ46DjUuQ5YqdvHh2iomL7mOeJ9y
	 RklXZF87iZnZw==
From: Thorsten Blum <blum@kernel.org>
To: Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: linux-alpha@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-arch@vger.kernel.org,
	Thorsten Blum <blum@kernel.org>
Subject: [PATCH 2/5] alpha/serial: Use shared legacy UART I/O port constants
Date: Sat,  5 Dec 2026 13:23:12 +0100
Message-ID: <20261205122309.104396-9-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1209; i=blum@kernel.org; h=from:subject; bh=GUyCLgVbLTtiElFLPRfOnv6ZnKmnFmdme3EQTFERflc=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNkiTLYSieesGuewaQYw3CvuODJx8+UPq89K3dp/KI317 9cHKsyHOkpZGMS4GGTFFFkezPoxw7e0pnKTScROmDmsTCBDGLg4BWAiNXkM/zQFYndukV393j6h ee3iSfdznOonHErZfi5lespTHut9d1UY/ldYTV6+yarVL8m32SPc1sgkt3OXu+evqJbAHsuCO99 2MQIA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Replace the hard-coded port addresses in SERIAL_PORT_DFNS with
PORT_TTYS*. Drop the redundant ttyS comments and align the columns.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/alpha/include/asm/serial.h | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/alpha/include/asm/serial.h b/arch/alpha/include/asm/serial.h
index 7fa754cab5df..5e128cacca12 100644
--- a/arch/alpha/include/asm/serial.h
+++ b/arch/alpha/include/asm/serial.h
@@ -13,11 +13,11 @@
 #define STD_COM4_FLAGS UPF_BOOT_AUTOCONF
 #endif
 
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
 
 #endif /* _ASM_ALPHA_SERIAL_H */
