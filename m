Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643341;
	b=FVA9rbn1AtbmPE4qdG3Ob0SjxL+NQdtAi5ji5E28QvK7+dg2WVIkTVDAURtdKoQpJ6sw
	 ELZwccL8T5BuvNi35ZPZtInrxPzqAe8Bbb1juyDDXD/sGEdFTmnWZ66PUXBwW50jHd2gm
	 Y4reOX+VMBv6e05tAtxR9SWALvJhtPF+VLzsa8dWFFZdllXvnJBDnuiBw437kGYEhLcQG
	 PZxKX/uyD4GkbTbykSZVZVnCaqQSuG7xBTe/kpKg2fM0bbryMGvGYeBLHHwgjtCfZpcd9
	 WwvmHuLvskyifzRoX7FlXJBAjt6exjAMFqZ+1SiCxwTujLeDr/FqTW3db8QR19OlaSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643341;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hkhKGvnsbg33eg3p8mAjE0Vg5ACvf6NxybKLDabeqg0=;
	b=T9a5JKvZV5U6OKE51dzVUrxuL59rYKgundya8KwUEbsEskzXqVU83kMYNNf5b1BSnYL/
	 MqSs3eqCml8hJFix9Be+0siNOgoWUqacX2DQUtvcGzyeDjc30pRgkTEoaKflv5N6BbUQC
	 4oSkVxb/ESNjksy0ni6np8UnJu1rEFDa7k6/YGUgPJB15bI/Iu3oyydNyFttCfW2gTc6Z
	 6+Li1A5XRzfA+SBK0emORPiTY0XHqPiV5CEBmy8Erm7tsjcF8LwMCNmdpXOZaLjagvtuP
	 GOhpI+04myB1lbyKHPkOp9Kru7q48p4yVOnQm60q5ZbVnP27utpcpKaOAf6TH6cmWCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DDD6d2e/";
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52510606A326
	for <linux-m68k@lists.linux-m68k.org>; Mon,  7 Dec 2026 11:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52510606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDD6d2e/
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E125F450A8;
	Mon,  7 Dec 2026 11:35:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6C7D1F00936;
	Mon,  7 Dec 2026 11:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643340;
	bh=hkhKGvnsbg33eg3p8mAjE0Vg5ACvf6NxybKLDabeqg0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DDD6d2e/wROFXse5co2Mu32ZxMmEejWyzPGdhBGOLYMeT+bHG+vqAJ9nIgddQNfxi
	 /upSjh058L0olXisi3jmcHnpSdIEINv9KvvZFdu/JlaQiPwm49gftNxoagvtVqH+qy
	 1obljcXFzw2bJjMd9jWMVEqMdfbzEIPuenK2ao2lzPzRZbnif01idfkY0atdjJ1a1w
	 wO0/qSIuxZX6CxfSm7ZSnA12bYS6XmNA/C5PC+aiqaKwcpuYVpBmsvii/15aF78CTZ
	 9s8qo+hZwZoNA5NubMPhJ6JW2E4Bcadng3pTf8TQYHi0xCb2yZWU+WXzOUIwUHhlEJ
	 eqXN7cWe4YIlg==
Date: Mon, 7 Dec 2026 12:35:35 +0100
From: Thorsten Blum <blum@kernel.org>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
	Linux-Arch <linux-arch@vger.kernel.org>,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Message-ID: <axaaB18hgF0mUc7t@kernel.org>
References: <20261205122309.104396-7-blum@kernel.org>
 <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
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
In-Reply-To: <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>

On Sun, Dec 06, 2026 at 10:19:52PM +0100, Arnd Bergmann wrote:
> On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
> > The legacy UART I/O port addresses are hard-coded in many places,
> > including architecture code and serial drivers.
> >
> > Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> and start
> > by using them in Alpha and m68k code.
> >
> > No functional change.
> >
> > Thorsten Blum (5):
> >   asm-generic: serial: Define legacy UART I/O port addresses
> >   alpha/serial: Use shared legacy UART I/O port constants
> >   alpha: Use shared legacy UART I/O port constants
> >   m68k/serial: Use shared legacy UART I/O port constants
> >   m68k: q40: Use shared legacy UART I/O port constants
> 
> I have looked at this a while ago and I think we should remove the
> macro entirely.

Hi Arnd, Geert, Magnus,

I haven't caught up on all the details here yet, but removing
SERIAL_PORT_DFNS should be independent of this series, afaict.

Should I drop patches 2/5 and 4/5 and leave SERIAL_PORT_DFNS untouched
for now, or keep the series as is and have Arnd's patch remove the
macro? Any preferences?

Thanks,
Thorsten
