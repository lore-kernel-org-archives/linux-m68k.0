Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345922;
	b=osTiPWa0FSk7pDaExPrwM0Vs7JmGSAXPEFAR/x+q5nzOK0ZN10qud6m3f/p46SNhKzzq
	 G8Wtnc7LNaZqz7+wxX8xPmfOgKCv9lvt6AHXn9p6dM/FkszegbLY9OCD90sc6Y7ZyGbKt
	 0UgBafuCxUGrwNMQI2GFdh3lVufKKWTssoJXLLsyTgPYGU9pRlCgll1ONQ5IzoJeoWp0X
	 JUHseyjNaR8B4ryoUGpxtWlyBcpOMN7hcEBucn/wBACFY5BiFiLwpXlSExn7wrk3L19ty
	 2xSVZmVicys9GvM9N3kzQR4QiU3px0DpwLQLT5xuxfb0+7ukZPbkCnePn0lkbvwcGLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345922;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:From:
	 Subject:Reply-To:To:Cc:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Date;
	bh=7Tb+J2JyrzYiPq6q/xKRY8DUzw5AyZArBiXzccEzU7s=;
	b=mNPOKTpbByWOSWB4ksU2RLpvXeECdJv1XrxFd17/6ZG/2QCep6Lpeozq4jNFLQpqMpH2
	 KSFL5/1oqEVG75K6hGFIMfOaY9ablo5WqnkvPPOi76sinsbd+6xFp/K88kLIDUcsSIIgK
	 ba/E3Jolrp9g+VMfRR+sX9WjOVEYvBGksl6wzNFy1fE1cDr/2PV/QiGqqRCvksFfbTbIa
	 Fu8k9nr91xNM5IVSGjWe6GMPUA8eNjPaJ5byUXTLUCYJX+Q2DWZO8JkPxRJjWdX7OV34q
	 +RvVX+EotDyxo7RnqLlFUU7nsZhp1l5q9uagkO1OEp6Aklm9Kgb34uTVn9Nr0wvKHPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vq476Vxd;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32396606A326
	for <linux-m68k@lists.linux-m68k.org>; Tue, 15 Dec 2026 14:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32396606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vq476Vxd
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0048D419D5;
	Tue, 15 Dec 2026 14:45:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BFDD1F01564;
	Tue, 15 Dec 2026 14:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345921;
	bh=7Tb+J2JyrzYiPq6q/xKRY8DUzw5AyZArBiXzccEzU7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vq476VxdrC1Y+cBwFXfUAzSUGqSOe9RYFMAi+Zeq9gm+mo33NbHgnLSuEfODPjM5g
	 cvL/1TaovK04dslpp/+QhXbG8jN36gHDNRRK1ojDnSa+zvUCuNgylv6WfGDnFPgQYl
	 8FJrlKkMrnXWc9oHzL5r2XxOF8I5HfV4RLJZmKH51ddnJZMCbgjG8v7D//m48fnPaf
	 UN3vQdO7Weh7ywznZ7Q22QWK0kkejVglD6JxA9arPMO3xVyUGLADpz3Eu9cPeT53QR
	 cU7dcLlmS1z8YH4g8tFjwkNRa93IKVv3Z//BGgQt9u1XmJjuduiekregQbPPhjDjM0
	 JR+16j/vSJ4KQ==
Message-ID: <sashiko-outbox-270868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 7/7] kbuild: build rust crates in parallel with the
 rest of the build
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
In-Reply-To: <20261214-build-speedup-v8-7-166975741d62@kernel.org>
References: <20261214-build-speedup-v8-0-166975741d62@kernel.org>
 <20261214-build-speedup-v8-7-166975741d62@kernel.org>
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
Date: Tue, 15 Dec 2026 14:45:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] kbuild: KBUILD_RUST_DIRS dependency serializes on rust
  built-in targets
- [Low] kbuild: rust-dir-ok first-component match breaks multi-component
  subdirs
- [Low] kbuild: KBUILD_RUST_DIRS check missing from .rsi, .s, and .ll
  Rust rules
--

commit 39f680694b229cddda4527362df34f775a71fb52
Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>

kbuild: build rust crates in parallel with the rest of the build

This commit removes the rust/ build from the prepare target so rust crates
can be built in parallel with C code, adds an order-only dependency from
KBUILD_RUST_DIRS to rust in Kbuild, and checks in scripts/Makefile.build
that in-tree Rust sources reside in listed directories.

> diff --git a/Kbuild b/Kbuild
> index a6a0192dea08a..9670556059dd1 100644
> --- a/Kbuild
> +++ b/Kbuild
> @@ -115,3 +115,8 @@ obj-$(CONFIG_NET)	+=3D net/
>  obj-y			+=3D virt/
>  obj-y			+=3D $(ARCH_DRIVERS)
>  obj-$(CONFIG_DRM_HEADER_TEST)	+=3D include/
> +
> +# Rust code elsewhere in the tree depends upon rust/.
> +ifdef CONFIG_RUST
> +$(KBUILD_RUST_DIRS): | rust
> +endif

[Severity: Medium]
Does ordering KBUILD_RUST_DIRS behind the rust subdir-ym target now seriali=
ze
drivers/, lib/, mm/, and samples/ on rust/built-in.a and its obj-y targets?

Previously, prepare ran $(MAKE) $(build)=3Drust without need-builtin=3D1, b=
uilding
only always-y targets first.  Descending via Kbuild passes need-builtin=3D1=
, so
rust/exports.o, rust/doctests_kernel_generated.o, and rust/built-in.a must
finish before entering KBUILD_RUST_DIRS, even though nothing else needs the=
m.

With CONFIG_RUST_KERNEL_DOCTESTS=3Dy, an incremental rebuild after editing
rust/kernel/ now stalls waiting for rust/doctests_kernel_generated.o before
traversing drivers/, and single-target builds under KBUILD_RUST_DIRS now
build those obj-y targets unnecessarily.

[ ... ]

> diff --git a/scripts/Makefile.build b/scripts/Makefile.build
> index 696b86d764a25..626dee6862071 100644
> --- a/scripts/Makefile.build
> +++ b/scripts/Makefile.build
> @@ -381,8 +381,11 @@ quiet_cmd_rustc_o_rs =3D $(RUSTC_OR_CLIPPY_QUIET) $(=
quiet_modtag) $@
>  		$(cmd_ld_single)) \
>  	$(cmd_objtool)
> =20
> +rust-dir-ok =3D $(or $(KBUILD_EXTMOD),$(filter rust $(KBUILD_RUST_DIRS),=
$(firstword $(subst /, ,$@))))

[Severity: Low]
Will extracting only the first path component break if Rust code is added
under a multi-component Kbuild subdirectory such as arch/$(SRCARCH)?

Kbuild's subdir-ym entries use multi-component names like arch/$(SRCARCH),
so listing arch/$(SRCARCH) in KBUILD_RUST_DIRS for the order-only dependency
fails rust-dir-ok (firstword yields arch), while listing arch passes the
check without ordering arch/$(SRCARCH) after rust.

Matching full directory prefixes with
$(filter $(addsuffix /%,rust $(KBUILD_RUST_DIRS)),$@) would align
rust-dir-ok with Kbuild's subdir-ym target names.

> +
> +# Ensure that any rust code located elsewhere from rust/ is listed in KB=
UILD_RUST_DIRS.
>  define rule_rustc_o_rs
> -	$(call cmd_and_fixdep,rustc_o_rs)
> +	$(if $(rust-dir-ok),,$(error $@: Rust code in a directory not listed in=
 KBUILD_RUST_DIRS, see the top Makefile))$(call cmd_and_fixdep,rustc_o_rs)
>  	$(call cmd,gen_objtooldep)
>  endef

[Severity: Low]
Should the rust-dir-ok check also cover the .rsi, .s, and .ll Rust rules?

Those single-target rules also invoke rust_common_cmd and depend on the
crates in rust/, so placing the check only in rule_rustc_o_rs lets them
bypass KBUILD_RUST_DIRS validation.  Moving the check into rust_common_cmd
would enforce it across all four rules.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-build-spee=
dup-v8-0-166975741d62@kernel.org?part=3D7
