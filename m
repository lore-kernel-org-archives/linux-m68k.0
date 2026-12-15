Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345922;
	b=mksjNfz3ea1nNxp8IYib8yUGRcC8AdPLX1CX2X3CGW7tP+lA5SvOVyaTrBCnSMCUxdWJ
	 Q7X/WUvTY1z3LvBy9ToGS35FIV5KJIMqryGEv4eppSwGGhnJsi2B67rvFQACVFe6Bx0kh
	 cr3M+tpV/32FMY6GalPghLFY/Ery18vNuj7tRFjXCCDo0YVpvklL3wtVgWBf7amp1/F7d
	 ZWZ2VZLYIYCxrwowKZEkV3/RAYRasI1ONivxNNDpq00ho0dVA2/g4nyZK7xqBgOlBGpns
	 +qBI8lAkX4pipJP6I2l4cYqRaa5QZoNinoA83u1pCSX1a1EnPhOiOfbqKSfPfDtr36Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345922;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:From:
	 Subject:Reply-To:To:Cc:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Date;
	bh=fyjYdqOiWCadCz54VvFK69yvE0StRbOho3MRJy4kTys=;
	b=DzBnoaWPYiDM4gnfpMpkMZpILO4sOojP3C21qIRUi33NliDGQJp1BFn3gp+4OKmkVtwT
	 O7M3TSigwq5eZL+glYIX+gekV8PAk3Y3ee1veR58yXIQTPbgCfkKGlYkPkai86SFF+GuM
	 otNsYoRgFVeDMrwXQ3orngo7TS8OPpjqgKRFSA93bNzSi2xc8d0X/cYP5OVWjkOdHhONT
	 9Ht/5uBsX1boitaqVub3BdJoNvLhvD29tqiNeLmLZgBBdX+UCGMrZI/ke2bCJvNQ7jXK3
	 dqseyWqqzZqncNcHkaIwM5hfAyBiXwKGHhpB2Li8jO7mSkEQnetYsfPlPigFglgU7Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SARgmWHN;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A991606A31D
	for <linux-m68k@lists.linux-m68k.org>; Tue, 15 Dec 2026 14:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A991606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SARgmWHN
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4645A624E7;
	Tue, 15 Dec 2026 14:45:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D4181F01564;
	Tue, 15 Dec 2026 14:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345920;
	bh=fyjYdqOiWCadCz54VvFK69yvE0StRbOho3MRJy4kTys=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SARgmWHNWDLQfogFpHMKEl6XTDWMH7nID13R+aajPi4u1rKXgKb09W3xbWtDB/4QA
	 VHizppSa0KVZ7MSgVRCkY8epauyYl7OcvYB78yY+seAEsEMWcVHSivRhurS2E5ySrr
	 eiO2DtMmFEpqGBtBak15BtdnZpQqU5pZz+EydYp2hBnlWR0MZJrbJlBy7vnTRf5wdc
	 9fiACh2h8yzhJkh483IKqVgCB+IGg3A9cPvyPMhnL4RKvRudO8UzvPey6c0apvLSo7
	 UHRx3ps8A/lrgekJFC/QB8LC6PColsHaRatx0c4ORY/UAzY/d0iZrS/iEk/6YUppje
	 9XUSdXokrMNxw==
Message-ID: <sashiko-outbox-270866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 5/7] kbuild: batch module finalisation
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TG9yZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>, "Linus
 Torvalds" <torvalds@linux-foundation.org>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Nick Desaulniers" <ndesaulniers@google.com>, "Bill
 Wendling" <morbo@google.com>, "Justin Stitt" <justinstitt@google.com>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Luis Chamberlain" <mcgrof@kernel.org>, "Petr
 Pavlu" <petr.pavlu@suse.com>, "Daniel Gomez" <da.gomez@kernel.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>, "Josh
 Poimboeuf" <jpoimboe@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Nicolas Schier" <n.schier@fritz.com>, "Kees
 Cook" <kees@kernel.org>, "Thomas Renninger" <trenn@suse.com>, "Shuah Khan" <shuah@kernel.org>, "John
 B. Wyatt IV" <jwyatt@redhat.com>, "John Kacur" <jkacur@redhat.com>
Cc: linux-kbuild@vger.kernel.org, linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org
In-Reply-To: <20261214-build-speedup-v8-5-166975741d62@kernel.org>
References: <20261214-build-speedup-v8-0-166975741d62@kernel.org>
 <20261214-build-speedup-v8-5-166975741d62@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:45:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kbuild: unconditional seq fork and sub-make for small or serial
  module builds
--

commit d3f632fccd3e2114376472a1fc1277dc4233ece6
Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>

kbuild: batch module finalisation

This commit splits module finalisation in scripts/Makefile.modfinal into
chunks of 128 modules, dispatching each chunk via a recursive make
invocation while building .module-common.o only in the top-level instance.

> diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
> index 75e9effdf02ce..a02c317e06453 100644
> --- a/scripts/Makefile.modfinal
> +++ b/scripts/Makefile.modfinal
> @@ -13,9 +13,30 @@ include $(srctree)/scripts/Makefile.lib
>  # find all modules listed in modules.order
>  modules :=3D $(call read-file, modules.order)
> =20
> +modfinal-chunk-size :=3D 128
> +
> +ifdef modfinal-first
> +
> +# this instance handles the chunk of modules.order starting at $(modfina=
l-first)
> +modules :=3D $(wordlist $(modfinal-first), $(words $(modules)), $(module=
s))
> +modules :=3D $(wordlist 1, $(modfinal-chunk-size), $(modules))
> +
>  __modfinal: $(modules:%.o=3D%.ko)
>  	@:
> =20
> +else
> +
> +modfinal-chunks :=3D $(addprefix chunk-, $(shell seq 1 $(modfinal-chunk-=
size) $(words $(modules))))
> +
> +PHONY +=3D $(modfinal-chunks)
> +$(modfinal-chunks): chunk-%: .module-common.o
> +	$(Q)$(MAKE) -f $(srctree)/scripts/Makefile.modfinal modfinal-first=3D$*
> +
> +__modfinal: $(modfinal-chunks)
> +	@:
> +
> +endif

[Severity: Low]
Does this unconditionally fork seq and spawn a recursive sub-make even when
modules.order fits in a single chunk?

For single-target .ko builds (and small configs or M=3D builds with at most
128 modules), the top-level instance still runs $(shell seq ...) and spawns
a child make that re-parses auto.conf, Kbuild.include, Makefile.lib, and
modules.order with no parallelism benefit.

Non-parallel builds (make -j1) of large configs also run every chunk's
sub-make serially, repeating that startup and parse work for each chunk.

Checking in pure Make whether modules exceeds modfinal-chunk-size (for
example with $(word ...)) and handling small lists directly in the
top-level instance would avoid the extra seq fork and sub-make.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-build-spee=
dup-v8-0-166975741d62@kernel.org?part=3D5
