Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725771;
	b=nUYxHPlaK/U+DYfUYmKC4nv19JoEVVOD4esr39d7ie2u2ymzGLeT9SS2+2rk7DqeMqn9
	 Y+mrxzGPgZYF6LOGsbmpk3IDtlT2MNnYRbTg/H+4aBl0Y330IMCT/2Juh6Rm9n/FvUP0l
	 sK3SusI9HZ4C8obDo2gFt1aN+L+GXhdq5Z5k4m5dY+0XE6G7WaUtkRehR9AkkGpNL9TEr
	 58mtQ5zfNWLu9B0nPfKKa0qvYfTgdS2fIvn09g/f1YXI5GFBA7rV9vX4J9rW8S4corH3v
	 MalXXu397ApW8AYKCZkKXdmadEpTWYWZoJSMJB/1pVJGmpxBJXcNyRrHOwYTGu7T4lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725771;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=9+mlsD4JwwttJkcHuHpDH+zPQIDEjTFMax2nJuzgHgw=;
	b=GW4WxqiJCXHFE0CbIURueHtJdxJO7UdX5TWJUt0JUGsub+XhePyNO368Zvm1n6B7SHr0
	 sAzZJHGdD8/dt6nLMMjyHO6aD8DKLQIHXL88xA62BtcSiY7p7s6P6CQpz5gCsMCMuJf+6
	 FKWPw07VbyB3ohWFH//W127nP9wEhsXdzFVKhJF4n19TnxqUJW+alLqoZz33MoCt5Ar7/
	 LZEogFgkSdAXfsx5LYijCOHvOOvMfyTlxNj4ujjXMXudlhsAnc7w3GjYqr0FQ61oK2d/Y
	 7j61Ku5lqHtyvpl/XA+Yvv5V2Vmri7mVjthi/T3LIDC/3Nr8Rb1HUCsN9HDGoDMKlIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6sVr5Xl;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D62E9606A693
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 10:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D62E9606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6sVr5Xl
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 33A2D61F23;
	Tue,  8 Dec 2026 10:29:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2A481F00A04;
	Tue,  8 Dec 2026 10:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725769;
	bh=9+mlsD4JwwttJkcHuHpDH+zPQIDEjTFMax2nJuzgHgw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a6sVr5XlyjVCZTmaK/krmR8POz3W/cQ0+dEecosfMz1Qnn60QCB6jiwRMR2063t/5
	 c5qAahRLXnoWjGwbVIrfTsTcaDgfBBfSI4PFpgAnf5iPBRxUPMbXos9Y4OentiCt8A
	 nEcydMqxp+x4aT8EBP2LirHyMZygEVC7uI75w1LXVjbPlkZNwWUlEqMI6QuwH8u7zy
	 p+sif4SuBleRIrO5r2Bw6bHdtZTHGLQ2QKmdLHdgCf329dq/T/zvEC/DWr5JmJrDW4
	 /3TO+pDn8z0rnwCbQUHc8sFFa2eLk6qW49pxlX0/H1v8f9FXwUxwB+fBF9q50Z4t7u
	 e8hMX7/CgN78w==
Date: Tue, 8 Dec 2026 11:29:24 +0100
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
Message-ID: <axfcBLWiTMcctQod@kernel.org>
References: <20261205122309.104396-7-blum@kernel.org>
 <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <axaaB18hgF0mUc7t@kernel.org>
 <CA+=Fv5RwWN0QtAxY0sZZqC2ostN1rdozHxjQrH9ngjKdGDoZVQ@mail.gmail.com>
 <e0db8b8d-5407-4c5d-8364-9860ed7f4612@app.fastmail.com>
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
In-Reply-To: <e0db8b8d-5407-4c5d-8364-9860ed7f4612@app.fastmail.com>

On Tue, Dec 08, 2026 at 10:31:15AM +0100, Arnd Bergmann wrote:

> Could we keep the constants out of asm-generic/serial.h though?

The constants can be used in many other places, I just left them out for
now to keep the series manageable:

  arch/arm/mach-footbridge/isa.c
  arch/mips/loongson2ef/common/uart_base.c
  arch/mips/mti-malta/malta-init.c
  arch/mips/mti-malta/malta-platform.c
  arch/mips/sni/a20r.c
  arch/mips/sni/pcimt.c
  arch/mips/sni/pcit.c
  arch/sh/include/asm/smc37c93x.h
  drivers/bus/hisi_lpc.c
  drivers/media/rc/serial_ir.c
  drivers/tty/serial/8250/8250_aspeed_vuart.c
  drivers/tty/serial/8250/8250_pnp.c
  drivers/tty/serial/8250/serial_cs.c
  drivers/bus/hisi_lpc.c
  drivers/media/rc/serial_ir.c

Best,
Thorsten
