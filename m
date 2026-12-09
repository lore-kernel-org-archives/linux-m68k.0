Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.133.4.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808787;
	b=i+5INZjCQ5XG7B7YWj1/waVdgx9eRdSWkY3cezUfaHfmz7VCUFqP+0SE4OshJImGoL+z
	 AoqB0TvQWhGLCWc1lgZHCl6FseqLJAOBOKwNeAqoIwecAtw5eIP12X7U2ltj901gy3OFX
	 K4XLqMw7GMjlgFkUZ9ul7Qq80nwG3EwEr04g3xbhLPlDxdUX2JqPycmM241NEEbcEzW/f
	 T0EGVaqJHQEn54uzNhRr/RM7wgrXOvw6zvohO8vFp4ntyik5gC9Ua4L83DZw64QI8O7sT
	 iCCjoIo3XaBvn5IeU4zgakNkFOqym6lcD3IaDBLAWSboYnrTI3yOuJwl7+mT06v0AnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808787;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-Original-Sender:
	 X-Originating-IP:X-ZEDAT-Hint;
	bh=X+gia/O3RHsMC+pq7eIoJ86SrhWmwCj4tK5aqS1w9zA=;
	b=gq8zqIVGB0/BUtvcthwnmmaV5em8L9RiVTvb2CAlRTBAAZS9vmo59QUr4iMsdv7yD9m7
	 Un+yAbAvKzzAAFBdLD4xpRWFrDHsV5Wp87huCAU4ChByWDSlnLKnPfAlQUXl5zdKSqdoV
	 eDXoIb+oqpQ2J1FPlyd+uLqcDGMODbwL7ERvZBe63uowdlBsAWMzBYtnsDIqZJGfHSGWv
	 Xmm7IqnAXm56wZokKnWfS5Txb6/VilRqz8ExSO3yedjnlm82rrMmI6zDuZKBz5bnkUdSZ
	 NkY87WNTKQy5zioIOKL7eVkRIKIkJ8+V0W6S85PiruONrFFmFCLOO53p+tcCMW7LFxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=physik.fu-berlin.de;
	spf=pass smtp.mailfrom=zedat.fu-berlin.de;
	dkim=pass header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=DR54IEzU;
	arc=none smtp.remote-ip=130.133.4.66
Received: from outpost1.zedat.fu-berlin.de (outpost1.zedat.fu-berlin.de [130.133.4.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D052606A31D;
	Wed,  9 Dec 2026 09:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D052606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=physik.fu-berlin.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zedat.fu-berlin.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=DR54IEzU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:From:
	Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:In-Reply-To:
	References; bh=X+gia/O3RHsMC+pq7eIoJ86SrhWmwCj4tK5aqS1w9zA=; t=1796808785;
	x=1797413585; b=DR54IEzUQ93s4Xg+h4bgSEGNltcezpy5j94kQfAiGaycBoQxitkJlri0STMR8
	oUWbnfcExPducXTC1qNjEeS3qRLWEZg450IMZRa3M3MfzpNnTbHS+fxhhONEhEuP4xu99OSRYSFcq
	ZQ9WyZHaiMagWGuawOS+QapTwalp2R42uA1u+VA3R3INuR00Qnh70I0tSvd5eYx9u/Lx2y/7UvMCo
	1AOFDEwBA8OtxJyG0ja+oovIKu8MojQFoDqymFQ0w7dRb2KOrmdaJyssaSrrinsKoRWNN81bXjBQo
	ZJ/wTvWfttgJslFGVakruypBofXMdgeAaBs5XP9u87KgKJUa3w==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
          by outpost.zedat.fu-berlin.de (Exim 4.100)
          with esmtps (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@zedat.fu-berlin.de>)
          id 1xbE2h-000000032xv-4AkS; Wed, 09 Dec 2026 10:32:56 +0100
Received: from p57bd95b5.dip0.t-ipconnect.de ([87.189.149.181] helo=[192.168.178.61])
          by inpost2.zedat.fu-berlin.de (Exim 4.100)
          with esmtpsa (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@physik.fu-berlin.de>)
          id 1xbE2h-00000003Sxp-2oUz; Wed, 09 Dec 2026 10:32:55 +0100
Message-ID: <3e9c63d1802827bb5a5bede6dea4fe6e04c53093.camel@physik.fu-berlin.de>
Subject: Re: [PATCH] net: ethernet: mcf8390: remove driver that cannot
 compile for supported HW since 6.13
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>, Finn Thain
	 <fthain@linux-m68k.org>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>, Dominik
 Brodowski <linux@dominikbrodowski.net>, Arnd Bergmann <arnd@arndb.de>,
 Geert Uytterhoeven	 <geert@linux-m68k.org>,
 linux-m68k@lists.linux-m68k.org, netdev@vger.kernel.org,  Greg Ungerer
 <gerg@linux-m68k.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller"	 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni	 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>
Date: Wed, 09 Dec 2026 10:32:54 +0100
In-Reply-To: <a77799c6-49bb-485e-b66f-0382848f5261@gmail.com>
References: <20261207212759.14162-1-enelsonmoore@gmail.com>
	 <ddde1e2e-7954-6bab-9a83-747105eca321@linux-m68k.org>
	 <a77799c6-49bb-485e-b66f-0382848f5261@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-ZEDAT-Hint: PO

On Tue, 2026-12-08 at 20:04 -0800, Ethan Nelson-Moore wrote:
> I understand that arch/m68k is to some extent a retrocomputing=20
> playground (an idea I empathize with). However, I think shedding some=20
> dead weight can help it survive in an increasingly fast-paced kernel=20
> development process. I'm not proposing that support for machines with=20
> historical and sentimental value, like the Atari or Amiga, be removed.=
=20
> The less unused code sticks around, the less code there is to adapt to=
=20
> kernel changes (e.g. a potential future requirement that all drivers=20
> support Device Tree).

I don't see how this driver is blocking the development of the kernel in
any way. Can you elaborate how this driver is posing =C2=BBdead weight=C2=
=AB on
the kernel?

> Would you be open to removing it, but restoring (and fixing) it if=20
> someone complains? This process worked for two PCI Ethernet drivers that=
=20
> had been thought to be unused but turned out to have users (and to be=20
> working), fealnx and sundance.

This is more an argument for not removing then.

Also, please keep in mind that probably 99% Linux users are not subscribed
to the Linux kernel mailing lists. Most often, people only notice that upst=
ream
has removed a feature when they are upgrading their distributions to the ne=
xt
release some years later.

Adrian

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
