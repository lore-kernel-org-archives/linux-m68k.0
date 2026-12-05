Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796486433;
	b=scASDTExf5FJdY6R7M100ooO6T8pa4h0O0jpfyG5zssGUlZeeydamCsRA0syPW0//3Ss
	 2H3hYXK0DdallQ6A60r3mP4j/HIsEZEsOMZ8XYCYx6tHjY9GsH0TP2x5lS9TeNop3t9zX
	 dX8h2+UFwFQLLbkVqK8khHJe5pfqimOOkVDu3v5ag2EwrluSbPSUZ0Zn/GRAym85A2oQr
	 qd2ZDibYF7Bq/2Fd4Z4XB1tRqBFmm1/tjJ5QlIG5fQjQoh5CKuVPp9NEOkBIvsetO0vAV
	 8cUehNawDxeq9O8nOEvdCvQrmsO2v/L/sBgyjCDznv7cDkM/poc5FY4QDfq4DdXfiWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486433;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:From:
	 Subject:Reply-To:To:Cc:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:Date;
	bh=pvl8El8aSV4MmqFSBTM+wE6TBrP5xkUEXHl26pAizXk=;
	b=Pj6atmqeKlaa1eiE0nWF0m/fSE1da9GInDLXYjHlHRmRYkBaAQONABFKWXupUXEKRaYY
	 nxAv0HRzNtQaHkpHOkLaNyTRQLSYfggN9AgWAGWXJ4o06+X9mHArBwL6wv40JG4GYikPa
	 BUi0Vj3SelvQlmCsCLKeLK//jGZOLxoRZSuG8PS3GASt88yMmrMdvljGU4hL3K46OzTe9
	 UHC6XDiR4wx2xt7EhsRvKYFuVK7JqLe74j81f0SHkLY4upHzjtkNnpPJB6hdllatCo6vL
	 +PQb4gQUKtc19Bv7PY1NSnnuxkUd8UcyjRTy3BMKZb4/TSnQNFYwKoC4kKrNk+HqjPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkcZp7B+;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E73E606A31F
	for <linux-m68k@lists.linux-m68k.org>; Sat,  5 Dec 2026 16:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E73E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkcZp7B+
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4313F605CF;
	Sat,  5 Dec 2026 16:00:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94C491F0092B;
	Sat,  5 Dec 2026 16:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796486431;
	bh=pvl8El8aSV4MmqFSBTM+wE6TBrP5xkUEXHl26pAizXk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IkcZp7B+znTGqDNp9TwV5gIOiqzuTAx4Y2UQlvI+hNyFtZbpiFRrNCSw9QqnmemQa
	 yESjCL4+Ceg0qKXNLzhlGloQJTD+6BpmiNT+TJnirhIQZ+GKT95zM4L6lz8h93dSUz
	 YPHQiEl6+zhq7Qy140i0bzPlnVe306Cz3+6VoSWGeqU5j+f1gBvnhqTSV7LQhrltXm
	 ZAT3BN+G3UC+4nm7/h/3+oGkT5NPLJH4601rlTiogspcmUvEYkGBc5XdT9FbYjjNp9
	 Bo05DhviQsKWh76NMpeThrMzBvVJwLkrLhUG2XJ94QNv7IoVWRQvCWlLq8QZTuPDaD
	 AiwHGRKRxmnSw==
Message-ID: <sashiko-outbox-251721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicolas Schier" <n.schier@fritz.com>, "Geert Uytterhoeven" <geert@linux-m68k.org>, "Greg
 Ungerer" <gerg@uclinux.org>, "Sam Ravnborg" <sam@ravnborg.org>
Cc: "Nathan Chancellor" <nathan@kernel.org>, linux-m68k@lists.linux-m68k.org, linux-kbuild@vger.kernel.org,
 =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>, nsc@kernel.org
In-Reply-To: <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>
References: <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 16:00:30 +0000
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kbuild: m68k: Fixes trailer cites merge commit instead of
  introducing commit
--

commit 758b9e4b902b32f5076a4e81338eb88b1bff6e51
Author: Nicolas Schier <n.schier@fritz.com>

> kbuild: m68k: Use target specific temporary files
>
> Use target specific temporary files in possibly concurrently run
> targets vmlinux.gz and vmlinux.bz2 to prevent mangling and build
> breakage.
>
> A later beautification may provide a central cmd_strip macro in
> scripts/Makefile.lib and use that combined with cmd_gzip or cmd_bzip2
> here.
>
> Fixes: 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles")
> Reported-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
> Closes: https://lore.kernel.org/r/axLT1tUkIwtwx4W7@monoceros
> Signed-off-by: Nicolas Schier <n.schier@fritz.com>

[Severity: Low]
Should the Fixes tag cite 1da177e4c3f41 ("Linux-2.6.12-rc2") instead of
281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles")?

Commit 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles") only
merged arch/m68k/Makefile_mm back into arch/m68k/Makefile after
66d857b08b8c ("m68k: merge m68k and m68knommu arch directories").  The
shared vmlinux.tmp rules were already present in the initial git import.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-kbuild-m68=
k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com?part=3D1
