Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263219;
	b=HYn/KrjMJ7arJwsnw481XjhICA3Dp7ChEKBPDQ5LcGI31vH+PE7p/2ty9rByJGSp/EBK
	 rLfbD6so/9ye3rPWxi5ahax8gu5YC8hu+MqfFBcByT9nYck1dwBm3XHplHu7RLeW25b79
	 5K1kfqkIral0vC5c3pIK0Xo8xZEKE4bCkw5rvdo4m73JE5DVQrrPtGv7stEmSmbK5df0b
	 +I+T6Q/rIbhrud67j8Eo7l+SwbJCpiVaUXm9K/CrbZMJzGdRKWGN2LrbjCZTlUHmvkWjw
	 u+uEvEC+BcGZ3NX44jXLVxh0Kaze+UpJRXb641jl2lRfRlOxA2bF2QSwukwKZoJsW3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263219;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=1L2iA7fhiAxVm+4UPssCwN/rkW57gVo8lXOfovfF5A0=;
	b=S/XVOUT6SxEov/USbpQE25IYOHkkmFj/p2yZaKVap6FPhG47xY+/+25nOrHsxJI3nMQN
	 1uVtsVo7xXuUyLgGq7Twx+5DmWqsr+PaRa8832GrfQurdJnPnmh//qzZUj7sHT37mXYj2
	 1/yGRUOKz3ZeUnv64lK1Xa9UJisD0wWpYlNGZKOxcfY3+DCbS+FjYllm6F01BrQk6ATKN
	 kV3645UlyZbljoi2hLmJ3TC/DljexbhP5e1uBTFw8NFRxtw/QR08lXHJM/J4TXjVN8K6f
	 SBSD7H8qaYYzUIpc3eAuDdtaeYKXwIlyvja/91+aa5CoVB/Q+fK38VSuxaSzt5AjKyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsH378Oo;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88270606A336
	for <linux-m68k@lists.linux-m68k.org>; Mon, 14 Dec 2026 15:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88270606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsH378Oo
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4AE194146C;
	Mon, 14 Dec 2026 15:46:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ABA91F00936;
	Mon, 14 Dec 2026 15:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263218;
	bh=1L2iA7fhiAxVm+4UPssCwN/rkW57gVo8lXOfovfF5A0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RsH378Oor/xn7ONbn+m5IY5P9oL0+L1N+Plumg9n9v8qftR5jxOOirxkqvzQ5RmDQ
	 qY4Bnx3QJ2VKQB/0KP7g5tb22TjP8N3R4TJSVn4Lx4IwnLvTp5ZsUd9R73aMF20GHE
	 9fJ35hMT+zsl6Cht50V4v6y8vN9PacDEFIeFaTtPIVJTpoQum6xFozAuDz/d7gwjQO
	 C5Gh129+FVfSZzonJK/XALyaeN5A++Y1XHxpJIqMg5NeraO4AgFwbCdU576PFmyKBT
	 0uiJ8Mm+fGiQMPGZxSuWzKxwbd0pDutYnglujz3QDfUNugAHrY2xE4bWLDNtdL+TKy
	 d2kdZ05qkvLew==
Date: Mon, 14 Dec 2026 15:46:47 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-pm@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>, 
	Thomas Renninger <trenn@suse.com>, Shuah Khan <shuah@kernel.org>, 
	"John B. Wyatt IV" <jwyatt@redhat.com>, John Kacur <jkacur@redhat.com>
Subject: Re: [PATCH v8 0/7] kbuild: significantly speed up kernel builds
Message-ID: <ayAOvkPr6bOMI4iA@gremlin>
References: <20261214-build-speedup-v8-0-166975741d62@kernel.org>
 <b73d3c30-d059-47b6-a282-4b007edae9aa@app.fastmail.com>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b73d3c30-d059-47b6-a282-4b007edae9aa@app.fastmail.com>

On Mon, Dec 14, 2026 at 04:35:53PM +0100, Geert Uytterhoeven wrote:
> Hi Lorenzo,
>
> Thanks for the update!

No worries!

>
> On Mon, Dec 14, 2026, at 15:43, Lorenzo Stoakes (ARM) wrote:
> > A typical kernel build consists of a frustratingly large amount of time
> > spent stuck in single-threaded bottlenecks.
> >
> > It turns out that there's a lot we can do about this and doing so
> > significantly impacts kernel build times.
> >
> > This series makes allmodconfig builds up to 36% faster, incremental builds
> > up to ~70% faster, and noop builds up to ~90% faster.
> >
> > Builds are faster across the board on every device I tested.
> >
> > Machines used for perf testing:
> >
> > * Threadripper -   x86, AMD Threadripper 9980X, 64 cores, 128 threads
> > * EPYC         -   x86, 2 socket EPYC 9754, 256 cores, 512 threads
> > * M2           - arm64, 2022 M2 macbook pro, 8 cores, 8 threads
> >                         (4 perf, 4 efficiency)
> >
> > Cutting to the chase:
> >
> > 		== IMPORTANT NOTE on dependencies/build configuration ==
> >
> > Performance numbers are based on a build which:
> >
> > * Is based on v7.4-rc1, which contains the first 11 patches of v4 (see
> >   the Patches section).
>
> This is getting hard to apply, as some patches of your v6 have
> been applied already:

Yeah sorry, there's a mismatch I think maybe in how mm typically does series
(respins resend everything) vs. perhaps what other subsystems do where a respin
might subtract already applied patches, + I'm rather used to the former.

In general I wanted to keep all of the 'not yet upstream' stuff in one series so
somebody without it could apply all of it in one go.

If it makes people's lives easier, future revisions can just do the incremental
bits + I can say that in the cover letter? Nathan - what do you think?

>
> > Lorenzo Stoakes (ARM) (7):
> >       kbuild: calculate list, composite object state per object
>
> commit d3c49492f644acdc ("kbuild: calculate list, composite object state per object") in kbuild/kbuild-for-next?
>
> >       kbuild: implement and use depcheck to check dependency timestamps
> >       modpost: cache section relocation mismatch state
>
> commit db57178ff6ff4c4c ("modpost: cache section relocation mismatch state") in kbuild/kbuild-for-next?
>
> >       modpost: emit module descriptors as assembly
>
> commit 4894ced3e513ef5d ("modpost: emit module descriptors as assembly") in kbuild/kbuild-for-next?
>
> >       kbuild: batch module finalisation
>
> commit 81593e2e2eb2dd0e ("kbuild: batch module finalisation") in kbuild/kbuild-for-next?
>
> >       rust: make exports.o depend on the headers generated for it
> >       kbuild: build rust crates in parallel with the rest of the build
>
> Gr{oetje,eeting}s,
>
>                                                 Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org
>
> In personal conversations with technical people, I call myself a hacker. But
> when I'm talking to journalists I just say "programmer" or something like that.
>                                                             -- Linus Torvalds

--
Cheers, Lorenzo
