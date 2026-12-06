Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546443;
	b=KMOn3FFRyCuwLBaSJgm7EPB19yIgcePQC29oypfRrDmquPsLvHjB2i1XFnxyEpDoe6OM
	 ncr2sU+NbMmoxMzNaHIMhQrPfz5DKZhP/8CTfJf0/U/R8jwhULg0h3HYLdxszckADLH42
	 bnLaWcB17/omduHhoEu49yTcAfPGm8vXZNqGzBpx7EFGsddlGjdc9wGtoPYc10P1/Lhgu
	 Kv3J1ybnZ/OeC95zO9xCiWS82b+PXVETXMMwhs0Z3dWuty7NQJ9uCw7sEOqnlmhkQUOgW
	 GSmtXgqAVlGx28YnRyHHyLuCxbfdlj4f0wEz3SCCP1jNDVGNYHSB5FCwv1rgPLwcsLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TluJSlOhDyCHLq/GncX3Az8fYo77U1kysblXQ9FRlbU=;
	b=Qbp3bRTw/U2heVF4Y0Fbt2/MnvyBT1CEE9ZRYKo5k4k4/A/MnCTT82srcVEttwI1pje7
	 /p8Jix/j5xQgRtOYOxqwquVz9KPtm2GYYMcbs04L2KI8L8nObeAJ+YYEsrsoMQucKiWXN
	 dPjuH71I3UmyjxIDKFg34VWELSzq7yVgXptcqgS3vGOLK4uJwMnPIZg0AtBswoF9h0QPP
	 bBaOlfbS44/IUzB8B0OUTltv4ug5dWG7QkqAHfWa95kfB32HJ3TWF85XYiN+evJo2JLmk
	 b/+VU3T93l6XW9/sMhUatwojysjn9Tp8WWLvGUv7hNdUu9685DBh5R+5pVUp1ODgQOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MU3beruW;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AE8606A324
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 08:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AE8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MU3beruW
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso23118215e9.0
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 00:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796546441; x=1797151241; darn=lists.linux-m68k.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TluJSlOhDyCHLq/GncX3Az8fYo77U1kysblXQ9FRlbU=;
        b=MU3beruWueRHdBFI6PEHTyy+PK0rI1skIiQP8CVotXMgXRgifPVo1r6fQQvq6tgWlq
         PZuAXVdOlTajuYGQfguMHVMltI0TuBn/Rp2Z4QmxKJUYxTSBXrQXO+onIK4stUMMSYZr
         Tiq95CbH3r9kqH3RBVWrSB3L7Ewa2BBwKe8seiWcpPYdz7Q/IZNa0VNdgJEDwGLnRTR2
         umaNlubP6k3QipN2P5Hrj55My2B2plYo8ujlo0SofnN1iN/Q0KwzgFrn7NerOolXT8xe
         54AVqQjyKDSYwQdDv9oeNX2qsBEf1D+Nbt7fenvi57nl9uNM7AdwSlBcJfWVKrXPzpSv
         g3JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546441; x=1797151241;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TluJSlOhDyCHLq/GncX3Az8fYo77U1kysblXQ9FRlbU=;
        b=NF+yGfvpgV+Ga2eQhXLzMAEkhyBz7SkKr+aHhGJLqMBKp18y8WBKxOadpj1V6bXhxy
         Oyd98Br8yewCzfoK02/2aZocVGQufhtTqBoqyrg1SLfuRH8EXc5YFclXAwoFihMlpul1
         hJJux7DeCzAupgd7TSum/sTevrvGhVACuXtT30BnwqOpj+XkC6WWNIxxGxliRtvx0ZvA
         YBob8Hh1l4IococSyZLjXHewDZbuv52ha1vpqHHLTg9yPK9Cec0/M6Aur3UyKtQztJA8
         /k7UcCNLbgB4IAeguhJaA2BLY4I1rf6TscffOfPYKuNdoIe4pm2bWZaQzAH5TgsoCqSq
         h/sw==
X-Forwarded-Encrypted: i=1; AL+hErEfR+BFyBO+aDEjWdC9dWUDHSml33gcAa2bRCpotx00Xy1CCj4l3iG54G7wST1+o8ipZGM3Bea9m2n+@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z/w/CyWM6kfpcj5wY6uqogkR4XMEURLc5vprcUZ4CYtRUzl79mo
	+qHIu6bQ1pQOwCqaNODbIDM3gb/EMCsjrS2EBgMPtwG2DZ5B9NBuGrYkwWv7idQQGe8=
X-Gm-Gg: AZFdTZezPEAN/xS4EtG0w7r9Xr9nmTiwfgNeOSiBES+YyljPLh11ct+NrwjLsY0KBzu
	18cCBDDXojoIK7kRr3z+0+UHa9fxW7jp6qrOBSsv7ns6KlzLPb9qWSqGdS4vV/FwpGYjWDbh/8V
	2OWolrFDYaUQ0IOAL9WeK5GyqmZKigi2jrsbh5yJAsSehkLatwz/kkclfPBTqXQKiyvFGZkwWQE
	Nh4VXt46UvD167Z1T9Zqly/F3kNDNQwyae/ve/Xd+WbUy35qP9275dqzwykuB+Zv7CUCuHg4be0
	Vke3C9iV01TfduNI2uTk/sKGwNqpc1en9RvsxUkO1SgKZYnG34XF8Bg8A/momZ05Ll42leKYQSI
	BOe+p8wHUArU+Ov4JO6Hv44fbzMm7SgLeixYuTxPPxg/Yvc3zXFxZSbmkLJLPGkC3TN0Qgnqjut
	siofrj31qcEjpz2GS/aNEx4QNfFlLihYjMLxD7I/4B7mBzdwhICoqFKhQZbaRCyX+bYM9WVqvCA
	/wzDak4420Ec9oNqb3A1Dh9oLSK96m2RZ4OpRUY16crc2C7T97DcjK8rvG5p0gQ65yKfOT47thh
	WqdaI490L09gZL3yD+yKzzC22P+lcsE5
X-Received: by 2002:a05:600c:1391:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bbeb8b9ce7mr148592185e9.19.1796546441042;
        Sun, 06 Dec 2026 00:40:41 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe06edeb7sm496949875e9.11.2026.12.06.00.40.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:40:40 -0800 (PST)
Date: Sun, 6 Dec 2026 09:40:38 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Nicolas Schier <n.schier@fritz.com>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Greg Ungerer <gerg@uclinux.org>, Sam Ravnborg <sam@ravnborg.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-m68k@lists.linux-m68k.org, linux-kbuild@vger.kernel.org, 
	nsc@kernel.org
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
Message-ID: <axUdTMwqtxHSXJzn@monoceros>
References: <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>
 <sashiko-outbox-251721@kernel.org>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vc763435hkjfrqw6"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-251721@kernel.org>


--vc763435hkjfrqw6
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
MIME-Version: 1.0

On Sat, Dec 05, 2026 at 04:00:30PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] kbuild: m68k: Fixes trailer cites merge commit instead of
>   introducing commit
> --
>=20
> commit 758b9e4b902b32f5076a4e81338eb88b1bff6e51
> Author: Nicolas Schier <n.schier@fritz.com>
>=20
> > kbuild: m68k: Use target specific temporary files
> >
> > Use target specific temporary files in possibly concurrently run
> > targets vmlinux.gz and vmlinux.bz2 to prevent mangling and build
> > breakage.
> >
> > A later beautification may provide a central cmd_strip macro in
> > scripts/Makefile.lib and use that combined with cmd_gzip or cmd_bzip2
> > here.
> >
> > Fixes: 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles")
> > Reported-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
> > Closes: https://lore.kernel.org/r/axLT1tUkIwtwx4W7@monoceros
> > Signed-off-by: Nicolas Schier <n.schier@fritz.com>
>=20
> [Severity: Low]
> Should the Fixes tag cite 1da177e4c3f41 ("Linux-2.6.12-rc2") instead of
> 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles")?
>=20
> Commit 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles") only
> merged arch/m68k/Makefile_mm back into arch/m68k/Makefile after
> 66d857b08b8c ("m68k: merge m68k and m68knommu arch directories").  The
> shared vmlinux.tmp rules were already present in the initial git import.

At first I thought that Sashiko is wrong here as the two different
Makefile snippets merged in 281eff5322fd cannot be active at the same
time, but indeed arch/m68k/Makefile_mm has the two conflicting targets
and in 1da177e4c3f41 the same issue exists (in arch/m68k/Makefile).

Best regards
Uwe

--vc763435hkjfrqw6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsVH4MACgkQj4D7WH0S
/k4iOwf/UwhAtHZVRumFSVsFgjdGkhVk7bK1D//NJpzeBkB+dz/R9xXG0gjlJ3E3
F1Of3bPfgRv5PUxVY4AVGOi0oJNQeFRVX+S+jQs6kaOnuWn9paXNy8+MQgdXJ8Fd
2oAGMsmB9GMK2HOjQot7wiTjQLkr6Le5PoaOMpnF9bnomOv2m0YRnDoWHn68AtyE
IvAX0CJY/jnqn6wm36J+0REpAC6/Qny0ruLnoAlxcg9c37p0OohsVWOT6UcVyl/6
GMZvoOjcPA6M/dBwLwPaSHeeQwQ3CkiNCXLzx8OMsIHv+VBJMEVnUaBvC7oQokKY
9UsBvacl4n3wBzWrPnrT3hDzRMSWTQ==
=wIll
-----END PGP SIGNATURE-----

--vc763435hkjfrqw6--
