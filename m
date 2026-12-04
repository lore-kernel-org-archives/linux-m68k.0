Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396174;
	b=f56EYgXM+JXK+2psd0G92GOD9/F0LQPzHyKOsTVS+IOhEYOjQ6QgWWpq5hMZV9sNCrgq
	 bPgPhpYsiNI4Kv3gJsmTWcSuM3NOsaaMUHds4WGqHXZvp+SGxvyqQFejcsIR3nNHvekIq
	 HHgSMQO/xP6jhkuvHdMtie21RwUBlFBCRs+w+tcNy6vAtP4BCDHe4htzEOpGiY7vl9K52
	 MsvICyOccJgPt2LyhKPYnY0hC+erwAw4tte9zbOL6s52WEAXIGzgOPXq91tC5DroKQK/V
	 y1wOtt1NQCCtk1Gt4iK3Jhx3k2QKGMAVMiNKpeL8cuZ4BgLt6vqid3RqxsRV8JYbZUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
	b=igvFBVBruFH5m10b41CxilzrrtzeL5RTD06a+wSVFA564aiGJmXcQbL+YIxtFo2UeAJ7
	 m1bsNKC1V4AyybQlQT2LQ0DmBwP7wJywffimi8z8B78zBXz+nzbma0z2lhHEQ4W7UcLWL
	 yLlcCzJB9eRazJQKi7Py0+y41dvlrv5tEe4pSHZ3Rx09/VNYKybMOceA5fmx5RKNsZMFf
	 HgkSGot+AtXjAAmkbOJ9A58Y6ntZdahpsYVgbqQBiXmXMXD7LIVZsXLFrsh818JnNCXLD
	 53kz/XmA+YO3eLkPDL45stpTcP9VH+XaHk3A06NrPEUpLGbwUHWtLecH5xeqPGdxMqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mFNg2b2o;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC58606A69F
	for <linux-m68k@lists.linux-m68k.org>; Fri,  4 Dec 2026 14:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC58606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mFNg2b2o
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso11855975e9.1
        for <linux-m68k@lists.linux-m68k.org>; Fri, 04 Dec 2026 06:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796396172; x=1797000972; darn=lists.linux-m68k.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
        b=mFNg2b2o6fYU4+6bZ25/3R+2T6YRO4eFfxFuodrdTITnIH3LWCjjNRnB6TiGgfB/XD
         nCSTzp5OXDJESFiHqvZVBYEa7cKwBD4eL1yQUuBNq7A2eI9pLhUHJtV8SXMbRJN+YU99
         +jyOh3IdkVn9r6H6kGxS1KJVI8PmjVv+IV3v6MKIc/Hsx4XwfXJ3m25fmjp1p4hwjkVE
         YVyB9Ppy8t+LTbhKrnCAS9gK4JjaRMkcOQjxyGdhKj5gk9EjGab2WIt+Ow7RGY/OrPz0
         ETiV/qwz6UwZjbQCg4vLU65WjKq1SO6/oobcJ2EffwbgEGKu5a7iJNkJZS4unL0z5R1K
         gxBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396172; x=1797000972;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
        b=mGtaddIwXGSpq1Pd+mmm4deJgxbDIufJEYUCcASNQN+MLpCCfiAPukEEgoMnf720Rw
         DHqRdbiNcn+uXy5C9N8AmxWJgraR9Ot5Z2phxXqsCHR1JV9V1C8JvjD0jH2wcohd9gRJ
         vxuDqj7JT5GjVVsUtOQ30fd9k8accYnrnxcSs9JqxYlgXcOuzXkMelekoxYbJ1pZCFLn
         MYBy8FKBlpc1Sese4I6XaQiqvXu7XD8VlXk3c2XDewhcYQHk/ftv8lNgHjKZgVi2zUjf
         3cPxqtdbqWGadyRaSzpDyppAT+F5DuoxQtW7NrLucyPDXRwMysqyVoBJv84ND/d5y6or
         I4Wg==
X-Forwarded-Encrypted: i=1; AL+hErGBaK7JFuUVyVBuN2JxwzUPxWJEwgc24PMcKpr72RuhP7eYS1UljzQyyC6clS5mH+ALmchR9t7KKSDz@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z9LNO6YQGVgk74AY3/ZD/aJDqTqJ96LEfLjU6eH0zgHp45TLLxF
	VLfnjkYAEiZ0HwRzUcwrEacgtNX3mv4TH8B8WO+pslW96InGUjdmYGRqc8lJ4vA0CqY=
X-Gm-Gg: AZFdTZc6k+6q7//IC5SMKCTtAOm/k9IFsYtK6a/CRsqKj9Rz1K7EZucKkULDj2pFjIV
	1rZRbgFPqLFNSIx+6RcJzwJ3G/WlqfSoFqWBDmsNAqDxr3DHqMxCsqpNI3UY895YDevE/z70X9X
	JODvtOs/pOZ0PFo8T3OmNYNg5b7HFApl8q4JhGeMZnPMD0B5CGc4zkOEmBcMP5xw/rFjr0yNZ4q
	bplYAFgz6Rd0q4voN3CzAjXpFGmVX9eYVWzqXCHieMPZ2fZ6wF3pnljFlorNjpGrfBaHcfKP0lY
	x/qhd6Wae3MiPt677R4jJloPdj3rF2CnCEjtIWazEvRLdqsk4UgokpiqruLga1Dxm5YypvEUxvf
	QzyPL9qnQGDwVWuQGcSgD4DMKg0FhsZZvEpyeKK1vYvEGvUNUmSEibk89TADFx63XlffdMtFwYE
	XiieIKDf9Ff8KI58JwYBxTsoJ1bpolm7OIGmpNKoWJzuuOwFH5LSFmBRybSv1bZTaI31aKZQcp2
	l9OcVJZE6GgFZbRMVtVHV72cg2hKxzVCIqPt+PcDkh8E2zVuK10X09RDFaw3DOCEr+Nh6hybp+M
	vhg4i+Km+8ujKARVdh9+n72dAIJ+P8E7Wg9BejI0g8Q9YCRt7P5lfDzXS03soKB8C94KmRGjt9A
	YhvWX7kZ9mBE9UUy78iybxOe2+dl4+pqqoI/T
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr46150975e9.27.1796396171586;
        Fri, 04 Dec 2026 06:56:11 -0800 (PST)
Received: from localhost (p200300f65f125a0859527fc260e5ded0.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:5952:7fc2:60e5:ded0])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbeeef5176sm26952705e9.0.2026.12.04.06.56.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:56:10 -0800 (PST)
Date: Fri, 4 Dec 2026 15:56:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>
Subject: Re: [PATCH v5 00/11] kbuild: significantly speed up kernel builds
Message-ID: <axLT1tUkIwtwx4W7@monoceros>
References: <20261104-build-speedup-v5-0-0f6018be8dae@kernel.org>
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
	protocol="application/pgp-signature"; boundary="ix4uzfxd66drmf5n"
Content-Disposition: inline
In-Reply-To: <20261104-build-speedup-v5-0-0f6018be8dae@kernel.org>


--ix4uzfxd66drmf5n
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v5 00/11] kbuild: significantly speed up kernel builds
MIME-Version: 1.0

On Wed, Nov 04, 2026 at 06:20:18PM +0000, Lorenzo Stoakes (ARM) wrote:
> A typical kernel build consists of a frustratingly large amount of time
> spent stuck in single-threaded bottlenecks.
>=20
> It turns out that there's a lot we can do about this and doing so
> significantly impacts kernel build times.
>=20
> This series makes allmodconfig builds up to 36% faster, incremental builds
> up to ~70% faster, and noop builds up to ~90% faster.

On top of next-20261130 a build test with ARCH=3Dm68k of mine experienced:

	cp vmlinux vmlinux.tmp
	m68k-linux-gnu-strip vmlinux.tmp
	gzip -9c vmlinux.tmp >vmlinux.gz
	cp vmlinux vmlinux.tmp
	gzip: vmlinux.tmp: file size changed while zipping
	rm vmlinux.tmp
	m68k-linux-gnu-strip vmlinux.tmp
	m68k-linux-gnu-strip: 'vmlinux.tmp': No such file
	make[3]: Leaving directory '/home/uwe/work/kbuild/m68k'
	make[3]: *** [/home/uwe/gsrc/linux/arch/m68k/Makefile:107: vmlinux.gz] Err=
or 1

It built fine on retrying (which I guess isn't a big surprise).

I didn't try to bisect, but it seems to fit the other errors reported
here, so I just throw in my error, too.

Best regards
Uwe

--ix4uzfxd66drmf5n
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsS1IQACgkQj4D7WH0S
/k4pVQf9GaknatzHtEUZLl4OcA0dZad5ZhSE0DcQGKQjU1atSYzwbnkhKNNTWYnV
QDDyHPl5FOSQO1BFWWkoscGCVJ87EvIoNisfqOXlXaZpAtl1gVNFIupPnq9NqH+I
WCosWrGBwRvZ6PN2pNppvrC1B94T8IibjcPZ0/bkFJUIybx9C/1/1Q6P16yYjxZp
yUGzTCQjauKkwdxPVfuwj/gRsTPrOF+rDS4PeVgiCDTwEaX/JVH7Zk9zA1NEVunm
DPC+J+kT8nmTSTHuizukjq4sLi+/I6MS7fYTdvJb8rQVGkjw3NZiEg5Yp8RZ1NBK
0Gs+BJa4HyMF4sdfz95cMgv314gLqw==
=BbP1
-----END PGP SIGNATURE-----

--ix4uzfxd66drmf5n--
