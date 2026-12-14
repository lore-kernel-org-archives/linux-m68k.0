Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262590;
	b=BopMlRFLItPS+bY34lyM78h2qp0xS44pPjZwaYPBJTB31+y3MzH4pmbOy3UeUZDdEzF1
	 Q9cPk3qjGE+gF59xQOgUXAD8ZqMB9epU2dfRFBbCJ0UKSxPrfzFmBitm9kpHSkH8Bw6CR
	 FrNq4JABfQ/VTEt1ZU/+Ij4RhjbHaktTEgKpLBFA4yTiBtbgOXfNmzNQ/G16x5QuRIBh1
	 YMyEK+moklrfcdlabqCJrLx8LTjrPKtBpkJG5zpz0xMtNWKPkwocjO6TTY+ErEY6jgr7E
	 JwJ1iBLRH/DaX9PHWlJ8ojLQKtwXDANmC8m50vjKuldAlrOtLTFyKlu8TbgOVL6auOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262590;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=iNEWn5fzN5RG1F9w3b+NdfpVsYPo2ArhhpZcE02Yo50=;
	b=4RYqgQk9ksSu+8Ez794WuZuvzOgqGtp9BSg8+V6UI7tAh1nsnwhiDBgN89LcJNXcLcId
	 osRkkEpw/BVmzQ9cvKstJlyuQtA//JKAWDRDtlJO1mMYsisthU5tDo3hjs7HbU3aWQVMG
	 G9LhDwy5+Hzb4pNCAn5JZ/jWLr7pWLqvIVviPHgFiVkpIrMk9GWuHbtEr5PmDuqOdq5AX
	 EWTi02pey6+GOFun3ofUXEr26wj0d5sgJ3vA03vovVrobTq+d8gB+BG8ajon0v4dml9w7
	 vp36pF7gq8F15SzjY/+G4gcYZXcVTAE64om+PsYKaLm/EEwjpvWDrJUhyaZkZwTpo/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sTFnic22;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0085A606A32E
	for <linux-m68k@lists.linux-m68k.org>; Mon, 14 Dec 2026 15:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0085A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sTFnic22
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 7C0D013802C1;
	Mon, 14 Dec 2026 10:36:25 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 10:36:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797262585; x=
	1797266185; bh=iNEWn5fzN5RG1F9w3b+NdfpVsYPo2ArhhpZcE02Yo50=; b=s
	TFnic22Br/1mv5Kz9PIvbumxJli4G4X0tvA2Mt9DDx4jYUdTICbEh48UwE+O5cSL
	4sdM4uQtgWykd7swZ1Fa7A8WqW481PWBxAmh+qAXbjQ91aYePFMGD1r9Dp0+ocd2
	aVQSd/eS/CcxcKA7K3rBYQbtyslUspwlYAjLFkvVrnCn5gG8gVvsPUUFFdHO2UPc
	HRkm9KiLHRWX38L8BxWF7kM6GsTN6ydw9R8alHkOsgRlqVG7n8oerXqJ2zaPowrv
	3lB2q/TyxUwX9HfqsUxSSk+/S24zvi0PE/z/zyxPdTC2VoE5ukExx+AK9DW1Gn19
	6Iac3btNY3+I0FvGJ0D1Q==
X-ME-Sender: <xms:7gwgaxMhTxUB5AB9RjdK6tSQBoVEV00vW_FIlqhFTWc7QcFbgWl3EA>
    <xme:7gwga-z6ev0fk-VSCklD21wxo_yYKj5t8wnRqz_Ea7Cr-wotmcLRoeTH1cim6_5Yl
    5i6i9-Uk0HRO_gXjd1q_bNpadmI38voYdIw_-zvcyHTo7WrfvHe33oTzA>
X-ME-Proxy-Cause: dmFkZTEXrNMm7lh9t3UuAr1TsWDUk96ziq5Fkud3F0yZ8dE7AUFfylzXO/cGyXVo38qBmZ
    DS0i8yOwiEbynO2lSRzRQAWrGJS0MNjBtvi+CqSRkvtc06RVm4L3aQX17xtcg+HJHwYlu5
    jkgyilRAdlmK9++x/OesPnT9bfZcTJ+Mwu/VrRGXCdnZqFTRihcaYJcn8wSKiWSuO6ZTeZ
    M+eSsfZjpubD128wHNOJdSOG3rDR/fUGbXWclqxwLLUjWMkmCzyJDx58SB3+GZJNFRhHzA
    Cw2fVbTpNwiDUDECKFz6myv4ZWSogkKZjedXaquzF7OUiX+RdEGl2t96eS2UmcHA6llOJa
    qrb0mteR9KWwOMeQF1ff0nMwXiVztl0aQwj81xYVAOlM7u9BMG2Z0BZIk689lor/7U3ZHt
    O0Kns/JA5lpBxLSlM78VrXMCofleR+gLz7wo7c8syRZo68imfcwzKpUm0x4KSaZOtNUNxL
    W/wGw0zMdxWjKpibm3g/YSsXVCFJ+evl6oTv9rCEaSW5YJwAarjJXLEW2wMTmZYCvphU1C
    t21dCI4uqaIVNpohfu4a5845kUXmOQPkS4DeSoHdj6PXXG9+7zf+VAHS4mr2L950o5Yokf
    bSx7yvB9bWQFFs5Wo+ICHo08TY0ka8TGVjEG5Tcr/eGOf0djsDxRDFL/CEoA
X-ME-Proxy: <xmx:9Awga7-Sedc_O4RVl4jp-TdRGazceX-1pkuPdwNZzEt0CyHGfgH-Hg>
    <xmx:9AwgazLH4Kx2D2cBi6NjLhMbhrTGpsYzPQoUEbmVoWV6-r3nhQhn5Q>
    <xmx:9Awga8lRXF37hKbUP1xY91nM3lRs13E7rLQkINDtHWisNXY92E-0rQ>
    <xmx:9AwgaweIHDgWKa6PpgSV938hGUh3O1912S_TBp3j7tvq5jGiCzfidA>
    <xmx:-AwgayphvmEBLlu79UEjTE6lgHOvTBtS4C14c8tzyGDJYkz3NBD4y-KE>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 63B8AF8009E; Mon, 14 Dec 2026 10:36:14 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AlW93yuX13f-
Date: Mon, 14 Dec 2026 16:35:53 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org,
 linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org,
 linux-pm@vger.kernel.org, "Linus Torvalds" <torvalds@linux-foundation.org>,
 "Nathan Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>,
 "Nick Desaulniers" <ndesaulniers@google.com>,
 "Bill Wendling" <morbo@google.com>, "Justin Stitt" <justinstitt@google.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Daniel Gomez" <da.gomez@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "Aaron Tomlin" <atomlin@atomlin.com>, "Josh Poimboeuf" <jpoimboe@kernel.org>,
 "Peter Zijlstra" <peterz@infradead.org>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 "Benno Lossin" <lossin@kernel.org>,
 "Andreas Hindborg" <a.hindborg@kernel.org>,
 "Alice Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>,
 "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>,
 "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Nicolas Schier" <n.schier@fritz.com>, "Kees Cook" <kees@kernel.org>,
 "Thomas Renninger" <trenn@suse.com>, "Shuah Khan" <shuah@kernel.org>,
 "John B. Wyatt IV" <jwyatt@redhat.com>, "John Kacur" <jkacur@redhat.com>
Message-Id: <b73d3c30-d059-47b6-a282-4b007edae9aa@app.fastmail.com>
In-Reply-To: <20261214-build-speedup-v8-0-166975741d62@kernel.org>
References: <20261214-build-speedup-v8-0-166975741d62@kernel.org>
Subject: Re: [PATCH v8 0/7] kbuild: significantly speed up kernel builds
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Lorenzo,

Thanks for the update!

On Mon, Dec 14, 2026, at 15:43, Lorenzo Stoakes (ARM) wrote:
> A typical kernel build consists of a frustratingly large amount of time
> spent stuck in single-threaded bottlenecks.
>
> It turns out that there's a lot we can do about this and doing so
> significantly impacts kernel build times.
>
> This series makes allmodconfig builds up to 36% faster, incremental builds
> up to ~70% faster, and noop builds up to ~90% faster.
>
> Builds are faster across the board on every device I tested.
>
> Machines used for perf testing:
>
> * Threadripper -   x86, AMD Threadripper 9980X, 64 cores, 128 threads
> * EPYC         -   x86, 2 socket EPYC 9754, 256 cores, 512 threads
> * M2           - arm64, 2022 M2 macbook pro, 8 cores, 8 threads
>                         (4 perf, 4 efficiency)
>
> Cutting to the chase:
>
> 		== IMPORTANT NOTE on dependencies/build configuration ==
>
> Performance numbers are based on a build which:
>
> * Is based on v7.4-rc1, which contains the first 11 patches of v4 (see
>   the Patches section).

This is getting hard to apply, as some patches of your v6 have
been applied already:

> Lorenzo Stoakes (ARM) (7):
>       kbuild: calculate list, composite object state per object

commit d3c49492f644acdc ("kbuild: calculate list, composite object state per object") in kbuild/kbuild-for-next?

>       kbuild: implement and use depcheck to check dependency timestamps
>       modpost: cache section relocation mismatch state

commit db57178ff6ff4c4c ("modpost: cache section relocation mismatch state") in kbuild/kbuild-for-next?

>       modpost: emit module descriptors as assembly

commit 4894ced3e513ef5d ("modpost: emit module descriptors as assembly") in kbuild/kbuild-for-next?

>       kbuild: batch module finalisation

commit 81593e2e2eb2dd0e ("kbuild: batch module finalisation") in kbuild/kbuild-for-next?

>       rust: make exports.o depend on the headers generated for it
>       kbuild: build rust crates in parallel with the rest of the build
 
Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
