Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853608;
	b=wc+sj9pwESg1XUmkP8uzwn4bUMDGQUX63au2AKbNYz+qcw2mnbFNH43cF35mQfm5pfRC
	 eVFlQ79v52mXPIJ668z6tbexj/lBkrFT7BZy7+tFCWFuuJJANr1GKZh2RZjKrsLT4MILC
	 I6CVKCpyG0iksnALMakmAnYr/Nlb+B6b3b7Vs1GkaeCqTLcqRq29QA9iLcrfE0klNRy2Y
	 eNqcpVnEXNoOLc9sKw/0hedjSyKJeUz5gI4n/05vMde1OYuqZRWWlQNbSmOchiIBXzBjv
	 Y/oB0jxuDAKxkFqenn6076b/pg9REB2nD9/tmw5ymPUGyUf4VEugguSAzYx3gE0nNpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853608;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=FBt95sCP4V6HYOyavGAK83TfPyRWjCAR2L53bAM3d/8=;
	b=CHQ+i+QjdoT8xBDr5LU1qilFwRMoAY3M8xKih2pwiaq/KwKoVlA5DGs6xCImswanRygj
	 QkBU853MB7wca1r31tgY/KxpZV2yuvXKzUizWkczKQL5Bxk3UbiOLb+cqM08OIYaNdQEw
	 pVYL9D4ipY1eCx88xqhC64tZw6jTYbb5v8Mfw7bC2OmZR7zH0uvNGQmRJmM4fqSL+d/99
	 y8NoAELs3zEfkUwfFqplvF/dypPbD/ohxjsrEh+9bDjWyeEX1bCv7WN5GBJrSmni59zCk
	 /wq8jTLp5n27KtrL1a1+hQbWa8mcx4GlE6LyvPBtYBYUazzPJTR2xL9Ty5Hy0Vrg8xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=e4vYQycw;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12923606A31D
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 22:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12923606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=e4vYQycw
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id EEF411D00282;
	Wed,  9 Dec 2026 17:00:06 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Wed, 09 Dec 2026 17:00:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796853606; x=1796940006; bh=FBt95sCP4V6HYOyavGAK83TfPyRWjCAR2L5
	3bAM3d/8=; b=e4vYQycwK739AaM4Pzyk0pRF8gNi+t0NgonivMwYzjtCjBlCkuu
	Hl6Mb7QGdt+cpM8Rm+1ZwnrbhTbZHbu3NUFcc2q5uo2Qpn6c7/vL7AqPa+lsZABg
	15aUIcnqnnDTXVGeXhfoeKeTOl4sMk0Ge8XIXwUyS7xW7eaFhuvYa6Lp8j+/1iWr
	Y8rLt+ewAAC0kweoS2IuNAM4Y/61ePq2wDUGkm3q8oyZmYOY3PfF4VJtsXy0g+i7
	rXBY4MF/OHwgPVnWqqfHUiLOuz3Gx9PwCjZb4DUSrIS0v5NiKaMLrg4eiGy7rqts
	1C1L/dZJ0eP5E9BDXIRNF6VdhSM/SYthemA==
X-ME-Sender: <xms:Zs8Za7oFeg3q4Fb120xCeQMc3c7VAT7GX_azkFa5G30SSsMSNbnkMg>
    <xme:Zs8Za63TESKiyi3Daicexn7jeRtyGCUVzFWlMr7c0YkYmXPJfv0_h-44tSEsN9DhY
    ZulqUb9OVF7GcXUt-mx1IS5NyCVcRlN8nf7t0EHe_B6hOgPLLTFx5Q>
X-ME-Received: <xmr:Zs8Za7kWq87AAcTO-ijxp7Oi_4jsHAfSHd6gql4tbUbgPzJMYK0xwH_2yrFc9NsZd9Cw_ZLrwQZfdHB-aWCXf26B9H28y2xlucw>
X-ME-Proxy-Cause: dmFkZTGMJm6J15NY6kMXbQNDRE8Eyvi9iGmRN9ES/lIdg14qgMq6H80ax+nK5omOYWM9Lb
    fZsCSbHOX+5lCgXUjm8GOkp5BlAG1O2tCJA44bHTwlDiAzU+HbjvW9jb3PuDRzKrv802ke
    5Z9QYNncJNmpFaF9Lg7AN4e5MJ090dyB4LfayHAl4UThYvsDvkifc03HrrYWdlCtOVH2Ob
    61UKO3y2Hg0odedJ1ZHEAmu+gQKE0laq8X089m/pQr2d9aNSJjvIksqrsRBL6z1NRfoVpl
    10X8dEuQVgZpcFmstnlGn96dO2PfcOgPb+MCAogNKKUB4nt42WY44Q5ZMYlvQufcjF5tej
    nbnR1P9ClOnOXMM9CiBTL1LX8xYsbCJ6MX7BS8HALtUdEgc88VmMWPll7BxOdbpQQfFK66
    LbEo61MkKOTegmJyO8y3pWArknDo3MExmr+FuefnK1LtPY8YM2Xn26ByXwjx1GJ79vsPAe
    T2Er0/oGcpACUbCfdCJuB6rqVB1UV4APQTMS9d8dnuz7dq/rsETm+8i6qPQz3x9eQNaiRF
    OcM+T8G2OU7W7LauRQy+5KL2E4S4yawg65TPpd/MbDy6aRcFj696WxDrDWfs9gyUJqLJYs
    n4qH6bKmLe+/AixHYR0MWVlQoUKIIgxn1liVmm3SXqNMMuVYg/sEHqbV8fzg
X-ME-Proxy: <xmx:Zs8Za-Yh7bNCCPMxMfkKn3XFdDoLKqXYTmYSBBgMn82gGHpEoE-XUg>
    <xmx:Zs8Za1-m7z66978J67SpGqMhGhwSKgKIRNtooJU-d6FY3XGBOtMt4g>
    <xmx:Zs8Za2Gw9x15_gVF9m8EhtEq7mYwfWQRiIWLN1I3zQRvuMl39NPkTQ>
    <xmx:Zs8Za3fQFEWZauCs2VTfocLpsqEKIOmyWiXHVGop7M09p0LryGkf4Q>
    <xmx:Zs8ZayGskf2ipb-tFJ3tO9iiJIR6WFUI87OCjtaR_oQ9UBuwnfmsU87g>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 17:00:02 -0500 (EST)
Date: Thu, 10 Dec 2026 08:59:56 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: Arnd Bergmann <arnd@arndb.de>
cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>, 
    Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
    Dominik Brodowski <linux@dominikbrodowski.net>, 
    Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
    Netdev <netdev@vger.kernel.org>, Greg Ungerer <gerg@linux-m68k.org>, 
    Andrew Lunn <andrew+netdev@lunn.ch>, 
    "David S . Miller" <davem@davemloft.net>, 
    Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
    Simon Horman <horms@kernel.org>
Subject: Re: [PATCH] net: ethernet: mcf8390: remove driver that cannot compile
 for supported HW since 6.13
In-Reply-To: <4872f19a-6465-427e-97c3-d8e28a819a73@app.fastmail.com>
Message-ID: <a47faa8b-425a-5f1b-8c40-b7772fca24a0@linux-m68k.org>
References: <20261207212759.14162-1-enelsonmoore@gmail.com> <ddde1e2e-7954-6bab-9a83-747105eca321@linux-m68k.org> <a77799c6-49bb-485e-b66f-0382848f5261@gmail.com> <4872f19a-6465-427e-97c3-d8e28a819a73@app.fastmail.com>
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


On Wed, 9 Dec 2026, Arnd Bergmann wrote:

> 
> What I'd love to see here would be to move to a more formal way of 
> describing the supported boards, even board files would be an 
> improvement over the combination of board specific #ifdef blocks and 
> defconfig files that define what platform devices are present. That way, 
> there would at least be a chance to determine whether a driver is used 
> or not.
> 

AFAICS the only thing special about boards and drivers is that behavioural 
emulation doesn't cut it because of timing sensitivity. So testing needs 
physical hardware (or gate level simulation for those who can afford 
that).

You need to look past drivers and boards if you want good policy. IMO, for 
code to remain in-tree, it should have value to someone. That means 
someone must be willing to exercise that functionality.

MAINTAINERS doesn't offer coverage except by pathname. But what's needed 
is full coverage, in the sense that each token has a purpose, and that 
purpose has a configuration that requires it, and that configuration has a 
workload and an end-user, and that end-user provides periodic regression 
test results.

So I would add a USERS file that maps tokens and symbols to end-users and 
testers, and if that isn't sufficient, keep defining new symbols until it 
is.
