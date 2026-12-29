Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509619;
	b=tWYH3odABGSbwkbyKFk1peyX57tzUSKovtQorXf7wG3sLYgKshlQal4C0lOZleKr5GoU
	 ijAtFfyhJ6P+G3M1sEGmNFoul2WvsIoyxnpRli3u/uRuOmY/LJI4V/MAQNriGxUqDosVi
	 DO0xNM3pBLxJzQiudmdOcBxwFVIakMHjCws3B5KOUkEDJYBeM0rVUJ4pkOQ4vCAh4daBT
	 NtreSnfv18Tzn4Tedu1fbGpa2JrGeDvp/KDNvE0yEkLMHnYoLA2kFqJqKsbUJDw6vhg5b
	 cSsZfxvE2TSGY1+0KE+2ntP+OP45qXvZ9SvnhAiFzh7/OPYeObrq59I960a8d6oIfrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ct1caEkEBAedfIWkbb8x+cBkrs0CXD5IngSA0YmOzf4=;
	b=Kf1eDHGPQ8weT/3X++QfRtgPhOpch1ZxS32zSQjPOArCElLo7rf2p2fZR6pcXFbCa/CV
	 8+jKqM27h/842Cy/CW9rxc/2bxf1EZq/b4fIAYrYGAgmmffIDOjfTQD1VBHT0UduWbbZz
	 1LE1EPrS3jtkpcv1CnoOPioHVhPIXMnKOUYe0j1aidUpaK0tANWPH5PmIMOysgj/7Ya35
	 FTxv7gADXcl8OMt4xjy2ReBZXl/LTtY9Fdfz4RY5mKti0kCv8x2+61pRgneiJJ4s6Wd4V
	 tljcoJF1HcARnoHvmv6nCN7gl+n6Y1Q6z2s6EUn3anHlM7ax5RuAIV4kWnG91ZrZh9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g2lRoE/r";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3E6606A685
	for <linux-m68k@lists.linux-m68k.org>; Tue, 29 Dec 2026 02:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3E6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2lRoE/r
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so3717970a91.1
        for <linux-m68k@lists.linux-m68k.org>; Mon, 28 Dec 2026 18:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509619; x=1799114419; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ct1caEkEBAedfIWkbb8x+cBkrs0CXD5IngSA0YmOzf4=;
        b=g2lRoE/rURj7EuN5IojLspHGaSFUVmK97oSXklpL+z9JH73DloWJlmav6dJZcx8nce
         2NcxQJZAm9AuOo5WjCy85tipUijjSr1TjG1lQwnxx0dxcbui6k5RtrwdfVRZ7sjiRRLH
         MdNZTnvpxBNrKtZyfAh5pJGmhM905r/qWd9G517tWzLUJJRLuaPopoiqOFw6C+S//C1g
         1AIsggdxr8iilfu7k2IiwQuhpEVbJ1oaRomHxQD46+3YAIUMtoUGL/rVPbsfId4Td/sm
         39xoZ2JsOELP4OBC8zM/iao6EPE6+272FqBy0wuIuWNXyNohOHziAOHgxtY1heUV4sVV
         yJNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509619; x=1799114419;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ct1caEkEBAedfIWkbb8x+cBkrs0CXD5IngSA0YmOzf4=;
        b=UmdBwZT2Wwt3Jl/7N0H5dATRQJkyfydFqy+l0FyVaGfOYhMWpBVQne9ojs/Ue2NW2T
         XxNLLjZhcmwwu3+NYpZIhV+Ae3k4sey78J6aCWrGpzPn+VVpCCPOfeoLYOuE09zB18jA
         OGX1m3rejOJdwwMaZ9akJauiRmZSf/mW1L3WKLEtoldTJR3qZCssDbdcbYgnTtXf8JVS
         L+6ADXA0wcDPqqJeUGBcmPxhkHn0UPDaoBFFRLDLHeZz2gHgMM8QhgzQg1plJqeY1l+v
         wujmRn22EmE66p0GpAeGAEBXDxO35wNOGLaMtGOFa6sgIL5RAnGgNqBnPdiTa65RoL6Z
         Cddw==
X-Gm-Message-State: AB4q+uEqF63p/6Q7MjcSmW9EnqVG3oc6P9aiCnii7j8/rZ7nX8ZQZSfR
	8sB3xwrAML3LpjQN5SFZzashS5FwCjkRHmgaHpVMOT9Y/k7YC3RP1L4h
X-Gm-Gg: AZFdTZcZ2Q1lHg8+OA7etDsm4jlWjTd1/DDKSF/lTsKwvx2AO5rcIAlVjT3+uYViZc0
	UgCDvbTgMNfWbQ+Q4vBRPgpCdVbt+ThG0oiwp6eS/MzhnGHze7dnNRJSjS0wzN1uCdelxGdKnID
	QfFDLLKeUFJUutnIx3FjGNxkF8nmbqGgU4wFj6P6mP9P56CGcNYBE+nyu+HG4gRwmkfu1/IvgNp
	pNXIQ5MGSExBXOXpY9sqyMNfs8Hb+mxWvnQpup2eCHkltH2g4Uy+0rLyO9vFarFq6ddccQDKP0+
	tnEnIJNYdm5Uzcry1nEvzMygCYR24cAwUIUgIm9heASrRg+7jBX/lITxH0900o7VKS6Ra7YGJht
	va+N/KuzVT+G5PEC1aYVUfYTLWTkbCpB5jCp7+JSTy3AmQOSn8syCQD9XeHJjaiz2OqlfU7VVdk
	bax0AtH/lxG0n61lIBOX3T2Rnq//Y1ZM0bN2aKEQwc6ctODiJ9F5aHrk1mqR7KgLO23T+PcK2nD
	0BHqzGKHrgB0UUz93/7E2DT6DthkRd8FzPp4Y62uYvLOToEtxwOxelukzF3js5srGb5dg7XgSAr
	1jJhdkLFFRwqIg+OUpCRnjPubogEjKeD+JIIanfjBleoac5CgpInrN3F
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr17173717a91.51.1798509618606;
        Mon, 28 Dec 2026 18:00:18 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm10626436a91.2.2026.12.28.18.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:00:17 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org,
	Finn Thain <fthain@linux-m68k.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	Daniel Palmer <daniel@0x0f.com>,
	Greg Ungerer <gerg@linux-m68k.org>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] m68k: bitops: Use the builtin __fls() for constants on 68020+
Date: Tue, 29 Dec 2026 10:00:08 +0800
Message-Id: <20261229020008.1283396-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On 68020 and later CPUs, __fls() wraps the bfffo asm of fls(), which
GCC cannot evaluate at compile time. Even a constant such as
PP_DMA_INDEX_SHIFT is computed at run time.

Use the builtin for constant arguments, with __always_inline so that
GCC sees the constant. Keep the asm for run-time arguments, where the
builtin can make _find_last_bit() slower. A multi_defconfig kernel
built with GCC 16 gets 1.2K smaller.

Suggested-by: Yury Norov <yury.norov@gmail.com>
Link: https://lore.kernel.org/all/ayLAE2gDYMPNG-i3@yury/
Signed-off-by: Tzu-Ching Yang <shingekinocore@gmail.com>
---
v2: Use the builtin only for constants. v1 made find_last_bit about 2%
slower on Daniel's 68060; now lib/find_bit.o is unchanged by the patch
with GCC 8 to 16.
v1: https://lore.kernel.org/all/20261213072819.2694518-1-shingekinocore@gmail.com/

Yury, I dropped both my __builtin_clzl(x) ^ 31 and the xor in your asm.
The xor saves an instruction per call in most builds, but with GCC 15
and 16 at -Os it makes _find_last_bit() slower on sparse bitmaps: the
loop runs one more instruction for every all-zero word.

Daniel, I dropped your Tested-by because the code has changed. Could
you test v2 as well?

The ffs and bitops KUnit tests pass under QEMU with GCC 8 to 16.

 arch/m68k/include/asm/bitops.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/m68k/include/asm/bitops.h b/arch/m68k/include/asm/bitops.h
index e9639e48c6c3c..8536caf2fbcb8 100644
--- a/arch/m68k/include/asm/bitops.h
+++ b/arch/m68k/include/asm/bitops.h
@@ -549,8 +549,10 @@ static inline __attribute_const__ int fls(unsigned int x)
 	return 32 - cnt;
 }
 
-static inline __attribute_const__ unsigned long __fls(unsigned long x)
+static __always_inline __attribute_const__ unsigned long __fls(unsigned long x)
 {
+	if (__builtin_constant_p(x))
+		return __builtin_clzl(x) ^ 31;
 	return fls(x) - 1;
 }
 
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.34.1

