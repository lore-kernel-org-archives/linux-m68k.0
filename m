Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413243;
	b=kq3HHfAjHyJbJmo2DywsRawKfNqL5SAPEBiulLMmrmUion5fOgwLMJ40LI5vVLwkonzz
	 0Lw5N0lzldxaEg0A9vl06UyfofQmwcLenhXKpY0+Fsd8LgtZiInslrDY/DV+g6PuAcRKq
	 8M8xRDCeiZSZZ1ehpxPGvgpv3/bjeC1Jpg0+UZrA+QcEJsHBEEOMtkQvS2l3FtfdChtrk
	 uBPTNIaqS7jSXXhQP5fgGmni1BFy57+vXeKeT4PwqFb0uBmTX/7gQejnaOFswTWgook2e
	 qJuYOYd2LEVQItnOAvIOmleoy10n7By7HY0K20qrqC+LtuoFAbJ07o7dlQcasKgyHEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413243;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=J5qJ08As+II+JOErXdLHwn1qGYJa0TuaFuoCUURamWo=;
	b=sDUXgNRLGENkBKuXZUfTv6Yr0bGN/eJKZZumEy2usoGIK/CwG8pGszGv197ejJXd67rR
	 gaUk8oiO+glSxZPvJ1gB+nuNkL/Zgq4y7tqpH86o5WxOAIts0tgHn8k9ji1hGqy5qTRQC
	 80bpzFZj6qt/BUY4QxD31PWgN0Ho4mZMxqmPdFTeVuupTmgYRN8hHCtWGzgBLUlbIaRox
	 MgqBpB+ZDDFrV0gyfA0Im60fQCBgMxeP/6//1eLzP3WuEWkaSHtfHYYW6B6r/O7Il60u7
	 mP63JPRZdE3lAka6bjCPaR/awjg2UO1oh17VVGRaFsds+GB4DkKLI64BlPrShPm0p2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfQ7zo1I;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28D3606A688
	for <linux-m68k@lists.linux-m68k.org>; Fri,  4 Dec 2026 19:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C28D3606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfQ7zo1I
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5780D4082C;
	Fri,  4 Dec 2026 19:40:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 984B31F0093B;
	Fri,  4 Dec 2026 19:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413242;
	bh=J5qJ08As+II+JOErXdLHwn1qGYJa0TuaFuoCUURamWo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YfQ7zo1I687+SIC32v5F0/Tgb4aAfO8gnKEeIwMQCFieaJAI+swvvUUR9+2B88tEj
	 53r7RNGXerkA0i77hpeQ/PGrlDpaaGi1Byrwxj5EcG/ZgiX3a3qfQ0U02D10mF6SuE
	 vSfdqm+JmjU10JckxkZbiLnPgL0OoMPdOprj1LT9NRNYQyiZcKAnTsIrgpat0C9LSX
	 /oQnkQEdD9icW4UL15Ws8TD98OAuOQewKO47LLs0ZiNgLR/4oM9uTqSFEhY2JI3OkZ
	 UMChYNMXY5Fg060O5ulj5PWX/skWGdv8IXfgcslTWnp1E7bPN4qcvSdCz5g7Gd+Wjr
	 Qz15nU0K0Owjw==
Date: Fri, 4 Dec 2026 19:40:31 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Nicolas Schier <n.schier@fritz.com>
Cc: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Nathan Chancellor <nathan@kernel.org>, 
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
	rust-for-linux@vger.kernel.org, Kees Cook <kees@kernel.org>
Subject: Re: [PATCH v5 00/11] kbuild: significantly speed up kernel builds
Message-ID: <axMXEU_VJ09KEgLx@gremlin>
References: <20261104-build-speedup-v5-0-0f6018be8dae@kernel.org>
 <axLT1tUkIwtwx4W7@monoceros>
 <20261204-impetuous-just-chamois-7df3ba@l-nschier-aarch64>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-impetuous-just-chamois-7df3ba@l-nschier-aarch64>

On Fri, Dec 04, 2026 at 05:02:47PM +0100, Nicolas Schier wrote:
> On Fri, Dec 04, 2026 at 03:56:08PM +0100, Uwe Kleine-König wrote:
> > On Wed, Nov 04, 2026 at 06:20:18PM +0000, Lorenzo Stoakes (ARM) wrote:
> > > A typical kernel build consists of a frustratingly large amount of time
> > > spent stuck in single-threaded bottlenecks.
> > >
> > > It turns out that there's a lot we can do about this and doing so
> > > significantly impacts kernel build times.
> > >
> > > This series makes allmodconfig builds up to 36% faster, incremental builds
> > > up to ~70% faster, and noop builds up to ~90% faster.
> >
> > On top of next-20261130 a build test with ARCH=m68k of mine experienced:
> >
> > 	cp vmlinux vmlinux.tmp
> > 	m68k-linux-gnu-strip vmlinux.tmp
> > 	gzip -9c vmlinux.tmp >vmlinux.gz
> > 	cp vmlinux vmlinux.tmp
> > 	gzip: vmlinux.tmp: file size changed while zipping
> > 	rm vmlinux.tmp
> > 	m68k-linux-gnu-strip vmlinux.tmp
> > 	m68k-linux-gnu-strip: 'vmlinux.tmp': No such file
> > 	make[3]: Leaving directory '/home/uwe/work/kbuild/m68k'
> > 	make[3]: *** [/home/uwe/gsrc/linux/arch/m68k/Makefile:107: vmlinux.gz] Error 1
> >
> > It built fine on retrying (which I guess isn't a big surprise).
> >
> > I didn't try to bisect, but it seems to fit the other errors reported
> > here, so I just throw in my error, too.
>
> Thanks for the report.  This is actually a long-standing issue that
> shows up now.  'make -j2 ARCH=m68k vmlinux.gz vmlinux.bz2' was able to
> trigger that before.  A fix is proposed at
> https://lore.kernel.org/r/20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com

Ah nice, glad that this is being looked at and obv. that this one wasn't me
:P

(Am sending out a respin in a second anyway)

>
> --
> Nicolas

--
Cheers, Lorenzo
