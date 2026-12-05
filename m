Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473430;
	b=CbPmhLad95nlPFHLUZrgjSkS4DILSulJlX5pfVERZJg6/+2evupVE/d2v1iclXZEuOBO
	 t/BxYCOcOi8ybBF7qON/09oCuEDP0myX6TLoHXXhiLcPSdMiJfwn4EP7ClVc8lEBv7niH
	 uw5/JvQZ4meGQzcqOqAEljXro1v7PxxD4113gD7z3Uo4bAhHGJRgizithdLU6Q3DAmZwM
	 ZjvL2DTbcJ1amD3ifXvOJGGClDY3pcBRmvC9Ra0LfMRm0a1BC7exeoMfs2zUuUuvhZbhr
	 NmcxgHdp8n76HZnvYtezKWUwBGwVgUu0HMcpGD/MkGiW2NhDwDuGl7e1tnwxOiYgzVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473430;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=bHEmOPiPv9UD9kZ23F+kmHGB4nUEcbdCzflChyWsUK4=;
	b=M61QMvqK/JhWsn7JfSJaor085EoeRZ7NkwEKMvRJUl8Eq44AedVJSmFapCYG3zzBdUC3
	 UYDotRW6kyTQ117LBnSfFEbiBDDr7UOlnraOwKStPbW525g7VtlaqmFOc8lMXlFcwb9Q7
	 pqA06oKhB+20y1ALMrMDVQnaBGFjPeM+2UVfJqY/lIQUuVj4DYBKP6kjktqlqZW6KVyJw
	 77Dm5g8/QD5WF3zwAxggiB79Nt/mJ0m6FE5A6YCTvP3uhpXNZkQF6je5qe5LMesxvgOwM
	 m9MjSEnMpKgJZZT5ygnfSBoqRtI8OETxSeFml67A1RnIG0mmWbZAySwhcS4LuR8m2BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrAwu5Wt;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9E5606A680
	for <linux-m68k@lists.linux-m68k.org>; Sat,  5 Dec 2026 12:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF9E5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrAwu5Wt
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7CADD435F6;
	Sat,  5 Dec 2026 12:23:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41D341F00A10;
	Sat,  5 Dec 2026 12:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473429;
	bh=bHEmOPiPv9UD9kZ23F+kmHGB4nUEcbdCzflChyWsUK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TrAwu5WtkhbAulsjffh+LKW3BN6/0NvOKEZwbnN5ny9N50GaCC21j95jZRcbJf8iQ
	 Vfp+AvBEV42kitjaNV37D7v6kDZY0SFVF+IeuQ8WGcjCm4gxZidowYfu2KfHB+Z+Su
	 LNbb0r+L75qmZ1fE/CbbbDxvD12AxkKg8A0iUClDpaJmgtqxlmWOSvyhW5jnTxhh6l
	 lStr41wNeFJHI23BAJSyeYvsoS4bb+NFBwkQ7pigipnNlMU913vBUP990Lmblc7FqZ
	 SkD9slyaUcVfLkX2qrzNh8ewptHlkVbKBxHKzA8dr0+RLUJTHCQ9cEjgqB/oNTXaYn
	 yEgsUly5N6e6g==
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
Subject: [PATCH 1/5] asm-generic: serial: Define legacy UART I/O port addresses
Date: Sat,  5 Dec 2026 13:23:11 +0100
Message-ID: <20261205122309.104396-8-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=722; i=blum@kernel.org; h=from:subject; bh=6IYlCfo50HC7lIp1erzDCmpY61cEBts9NemwJfUN2aA=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNkiTNaCARseCNvemH4pSfLOGsOtbVLWfgKuPy3jDrhEl K6RKZrYUcrCIMbFICumyPJg1o8ZvqU1lZtMInbCzGFlAhnCwMUpABNZF8LIsCahVy/oiFMaD2+s 5dZrs7aFCmUE6iW0Wyg0XP4wd3G0IsN/Zybb6J/FpjH+gbvfNiVwHrgW+j/c51TsEQ577a4dpQa cAA==
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> so serial
port tables and serial drivers can use names for these hard-coded
addresses.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 include/asm-generic/serial.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/asm-generic/serial.h b/include/asm-generic/serial.h
index ca9f7b6be3f0..23a4a72f7493 100644
--- a/include/asm-generic/serial.h
+++ b/include/asm-generic/serial.h
@@ -11,4 +11,10 @@
 
 #define BASE_BAUD (1843200 / 16)
 
+/* Legacy UART I/O port addresses */
+#define PORT_TTYS0 0x3F8
+#define PORT_TTYS1 0x2F8
+#define PORT_TTYS2 0x3E8
+#define PORT_TTYS3 0x2E8
+
 #endif /* __ASM_GENERIC_SERIAL_H */
