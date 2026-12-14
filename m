Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273165;
	b=Sv3QZGDfBuTPWzuHGqY1HRUGp7mRzX70F4xb4ih9ytPi8ikRyq76ih7nhvJhEo0Qi9lH
	 K+DYbHcKUsUMSD1wnNr5JBE/HpEpYDEIj2cpjmoalA/WGRJQtebPC32z21RIjP8FhFin9
	 +gqO7JZCIRBnYj/zesLTVwLrbxT6rHKkB4Bn12tHBF4Zvbha8rM6Wo6Pf2wCo0tb+Jnlt
	 idxMfpV98/SBeV4omd6T2phL9Z3vuhRl8v0jqy3Xidk/SYKTMoSG7jdt4HPJTXthPd/In
	 /bPSDdjMhM/oeeftSMgT17O51q96neCzXw5gfuSsv4WCBB6mPnk+O06Z+Dr6JJ/m1tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273165;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=kj7Ms/YGI8eWr7McNX0z1ubxFqUZ1LreR1rb6hp+sSw=;
	b=M3UhKy+Jait0qhA7OA05AicgJJQ/AKVm1qyOzDsqgWvWq73/fmv7M2W0Lwmn8HYZ3DLH
	 vB2GTip5W7Rs2fksU5EzWKjICRh03gWDUQixbapp7psh6evYM2khMA3o9la/Y+d+QN5YV
	 oWORnPs1KpTB1u8AXYLbi8GEzFlwCU66KFla32rGQGOee7xIW2PbUCJ0RJ5X4CxDsh2oC
	 xxHWLwU+t8oCVl+lqk/p93q1WmFLkhJUgorHkaXNG9E0X5TA0vNiWpOqW29H2MCNIPzIM
	 P8qStFRBwADC6EySPlbm2Ul33HJYTeJn4h3LfQnr6socqYK+hKOVC89oQZFmGZ5ykPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Fkgd/3gw";
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2687C606A327
	for <linux-m68k@lists.linux-m68k.org>; Mon, 14 Dec 2026 18:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2687C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fkgd/3gw
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A4F4B6128E;
	Mon, 14 Dec 2026 18:32:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50A601F01564;
	Mon, 14 Dec 2026 18:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273163;
	bh=kj7Ms/YGI8eWr7McNX0z1ubxFqUZ1LreR1rb6hp+sSw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Fkgd/3gwKR3of1g+PfTgHNrShR4XKCH5piqVo4F4I0RfvBEuZLSlv9IsWrnii1C0v
	 Jfw+++VsLtDlH3KH/8U/bkH2tYHF3fRLYeKQf+HyCq/Y7w9nM6wcpM+InML/Ggr900
	 iOgwW2GCVKrUOGewYyzLPJV5LJDbvYinLGcdI/BOMSeW5qx7WIFVDcF+dk8ijWYpEh
	 w7qw8pB8+ld9k/tus6IIKXR1xi21rUCZHMrfl4iUccP9J8nEOrMMzqbFDrBldJV85N
	 Ud2HlC0p/mQFqpgXNxtMyI1Cs7baKKlU/jyHQ+6hb8LfXQ4RL4c8/KNfLd3GofylyA
	 vYXo+capD3eLQ==
Date: Mon, 14 Dec 2026 19:32:38 +0100
From: Thorsten Blum <blum@kernel.org>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Magnus Lindholm <linmag7@gmail.com>,
	Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
	Linux-Arch <linux-arch@vger.kernel.org>,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Message-ID: <ayA2Rp77myFV2e-b@kernel.org>
References: <20261205122309.104396-7-blum@kernel.org>
 <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <axaaB18hgF0mUc7t@kernel.org>
 <CA+=Fv5RwWN0QtAxY0sZZqC2ostN1rdozHxjQrH9ngjKdGDoZVQ@mail.gmail.com>
 <e0db8b8d-5407-4c5d-8364-9860ed7f4612@app.fastmail.com>
 <axfcBLWiTMcctQod@kernel.org>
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
In-Reply-To: <axfcBLWiTMcctQod@kernel.org>

Hi Arnd,

On Tue, Dec 08, 2026 at 11:29:30AM +0100, Thorsten Blum wrote:
> On Tue, Dec 08, 2026 at 10:31:15AM +0100, Arnd Bergmann wrote:
> 
> > Could we keep the constants out of asm-generic/serial.h though?
> 
> The constants can be used in many other places, I just left them out for
> now to keep the series manageable:
> 
>   arch/arm/mach-footbridge/isa.c
>   arch/mips/loongson2ef/common/uart_base.c
>   arch/mips/mti-malta/malta-init.c
>   arch/mips/mti-malta/malta-platform.c
>   arch/mips/sni/a20r.c
>   arch/mips/sni/pcimt.c
>   arch/mips/sni/pcit.c
>   arch/sh/include/asm/smc37c93x.h
>   drivers/bus/hisi_lpc.c
>   drivers/media/rc/serial_ir.c
>   drivers/tty/serial/8250/8250_aspeed_vuart.c
>   drivers/tty/serial/8250/8250_pnp.c
>   drivers/tty/serial/8250/serial_cs.c

Are you okay with having the constants in asm-generic/serial.h given
that there a quite a few places that could benefit from the shared
constants?

If yes, I'd drop the Alpha changes as suggested by Magnus and send a v2.

Thanks,
Thorsten
