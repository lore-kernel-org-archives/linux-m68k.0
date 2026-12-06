Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586169;
	b=03V68xVyxAA+VM4l4WXK60eWYnwORGypd9PLCdu9EvqPiKzxvYHJcvFM9F6lpRPj5yO+
	 saVZTbve/mrf+7sm64iyKvifeDyZ0ZlKViPIlqc3EWDT9A1rWl5yJH14R7RrtHlAcXkdt
	 2HbAyf9HOnMcBwT6/juA1hjefyyQchDP0m4/UkKidhQatSAO+4ywGgrMdHm/OZMTqSrwh
	 GpuqG4XhBDHHz29AAEDDupoRQyoaPWhOtIWM10WU6+LjJVcYyLXK2SPqMyvtNbyKD4Hur
	 guCqU1BPI5LrUspeokSVS1YxpU3iHNKBLwOH8RPEK3b/eqr7XlTrC8AJtMmjqHTI4EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586169;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=84NaO/Bpg8Up8LqgMZODODq8XmMgHXNeMycPpKHKmSI=;
	b=AdnPj4dFHPRGq/2WJjHMmOU7lZpII6uZGRBux0O6cxwNj0YFoU1n0h7AX7jx3wk2Q8FO
	 CAk9Khx7+04YjqUqMbe++OlcVc3J8/2kQf54yKb2uVtvbF/0OYR2OFdra+bBQmGfVtjv0
	 w0n9b5QTtNR+pzOhuwdoJFbnI/eKWDolapCLqCLpzLWpbgBJ03MwBiI7Az88jYTaQfhdh
	 iPuN9AKM6It+7iDxT6LU+H7c137oVvV7dbdSd/GbnB8rcyWx/cToVAjyZW7HaExQcUp7E
	 N5KpDOxU7Aj9VpbkcgFe/esowiw7PEI+48TnP7fHtHD/ucE+B25zQj2VfJxc7VQkp9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmf3ydpb;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0BBC4606A330
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 19:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBC4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmf3ydpb
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 43ED243707;
	Sun,  6 Dec 2026 19:42:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9AEFF1F0092B;
	Sun,  6 Dec 2026 19:42:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586168;
	bh=84NaO/Bpg8Up8LqgMZODODq8XmMgHXNeMycPpKHKmSI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mmf3ydpbd3OMpUMDnvBOMVfh6xrwfKYELjx9Q5/9m/OhRN0oyp3h+Qn4XXM2kH117
	 CgIzf/w/cL7XlXuyk0E/5wDh2pIVZE5xoN0kiJcITB5sxhexeBV0tsWU4y3o1EinqB
	 lLtJPz+Vee4CVkGWlslpY9BDf/uUaxUtkSkqxrJmyFKf7YDcMhS2oQ+lHOdJJQeQt2
	 AzQYnna2th7lcl79VZpQkNs98tkIkD/KbQfj7FZFxEN1nFFSCQ6TtTmdA4hkfdGRHg
	 cSsOG9cLfxvbA3CoCr6vuh2CDggqIczwgpf696udJIFkgtlIteKe6QZNg86yatK8WJ
	 Z9kL4rys7hguA==
Date: Sun, 6 Dec 2026 20:23:20 +0100
From: Nicolas Schier <nsc@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-m68k@lists.linux-m68k.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Greg Ungerer <gerg@uclinux.org>, Sam Ravnborg <sam@ravnborg.org>
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
Message-ID: <axW2KJXo72cUJMh6@levanger>
Mail-Followup-To: Geert Uytterhoeven <geert@linux-m68k.org>,
	Nathan Chancellor <nathan@kernel.org>,
	linux-m68k@lists.linux-m68k.org, linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Greg Ungerer <gerg@uclinux.org>, Sam Ravnborg <sam@ravnborg.org>
References: <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>
 <4e1e924c-f81c-44cc-9a2f-fe45ba311c60@app.fastmail.com>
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
	protocol="application/pgp-signature"; boundary="XSrGQ1/wOrmLlZdS"
Content-Disposition: inline
In-Reply-To: <4e1e924c-f81c-44cc-9a2f-fe45ba311c60@app.fastmail.com>


--XSrGQ1/wOrmLlZdS
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 06, 2026 at 07:38:26PM +0100, Geert Uytterhoeven wrote:
> On Fri, Dec 4, 2026, at 16:59, Nicolas Schier wrote:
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
> Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
> i.e. will queue in the m68k tree for v7.5, with the Fixes-tag corrected.

Thanks!

--=20
Nicolas

--XSrGQ1/wOrmLlZdS
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEh0E3p4c3JKeBvsLGB1IKcBYmEmkFAmsVtigACgkQB1IKcBYm
Emkd5xAA7hBQcIi6CKgLSiapnKGTjrmRRvR36EdYD5hYA5XyOKO7Mv8aXCLQva01
nAchNMOJf7TDc9gg9udZXttRtx6iUj0n1F6Gu6ZWvvOUHmJON+LAgorsZq4X6nfB
9fFZCeBTIDfIBDum6hPfhpqeQqhw3U/WxLWUaRDBnmPlM972MMYk9QcgaMbfJbhN
PGj1aptlIb1MZFDRVxKdwl/331YbfcdYQUXG5ibqb0Tcm7Qwgxw1AA5aXTGpuB3x
/Bz8sIy/n60vunl/RzHMvsTNeHb7PQAGixNnQja84OXNyV03x8Sv0BpGuoNSMv0f
5rY1FNXpviFO7W9ZlYJi3HK302ZJiRP7jp3i/aov5FtkH7Bbbb/lXwHWFK2xBjlI
iFmiFrHlSy0au9NwtTyYCiUyjb++w2aBVVIeMPTPnImSVZXoML9soQpwDwHw6QZL
/MwEV9ISmMi9U4EpNGGrnBYZCWu7iJgJZSSsR+sSaAAdkhx5pjYO0T/aNozqdwOe
mqqaN0QhaD3j9dyA8gwF5EYq3dF2U9URvEuSDf/trZYLr8ZusLL899gqyd+0ZVfR
ogKW7Us4WQ+UgVzzYSYVDFN82RjBnPjEKQvt+For2EgzMknDZfpNlHWJbiwJMfoB
78QUprabeDh4RGDThFAUsRvz2N6V/M0Xc6hQXERK7WiB/TVr99o=
=lSGH
-----END PGP SIGNATURE-----

--XSrGQ1/wOrmLlZdS--
