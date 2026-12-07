Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686666;
	b=jEq+Z1Vxt2PVlGWj00U/hl6sx9zAPGnGpil4WckVJ1mWZY9o6+bp8X7aWQF6PHh+xAXf
	 JA2QkUL0HwncnwOJ/4oE/Jxa4YobjRbFQzAkxg1Jd+CNwdqUkCXT5ralgmbUHQA9apHv6
	 Zwe7lRyDH6172hUajSfPCIlKu0LKXBDxWCzKjQ8UHzKH2hyD1XZBQ2hXa9BoJNqd/VLBS
	 krKM+VQ//k+Xbnu/8ADZbacOUMC9QJ+TGx79iCmm9o6CEBrdhqz0Zmw11C/jcUFODAnHN
	 454ttgIUXwRmqMD//MN9M3pU6tdJ5T0zz27hU3wrka6MlGwaeCe7/XI0L/kzNLPKTPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686666;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=uObAFsNMB4NgN+ZpsoiqNp3OYONv0x1YD27JaFs/icU=;
	b=wY8mB5lWU5D2c1FH5vuXqCV2dRZ8jQknFOUcV53tjKfHAsqQ++7CBpWfi+NgtUxhxXJg
	 Vqy5geHK7xbNCcSTpjBv4HNKpEGW/p//+WSUzT5ZqKHq9zeZZbcSFXGJM8Uvof/NzrIcj
	 2aLG/O0Yo/QwqCCmK4g/1Mm6e2mnixGOQsPjEFVRGAkh1sgm3LY8PKtT733v1N6jbYxcA
	 1ts5XO+NISuuhwpSc53NFkqsXAIs9rr7eJorWKr2xTaWyiet/965I9gVGlmBVtPM0+MMp
	 ubGNpbyIIcfuPfMA9DGjCozGupcwvowWxLVYXYSemMJQOM6bmglod7FVl8B5if0yhog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ykPIRYKE;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1A9606A31D
	for <linux-m68k@lists.linux-m68k.org>; Mon,  7 Dec 2026 23:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F1A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ykPIRYKE
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 01A85EC012C;
	Mon,  7 Dec 2026 18:37:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Mon, 07 Dec 2026 18:37:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796686664; x=1796773064; bh=uObAFsNMB4NgN+ZpsoiqNp3OYONv0x1YD27
	JaFs/icU=; b=ykPIRYKEXNRnM0i7kbnI7djbVljEd2/LWae9OE8j/vljaO35vnm
	YxiGdWfdtddaKsJbXtD3W30hUWX2O2pfGNFjYXQNNjuBw5SHue3wS7HitwdBxgpC
	NmWjTwYl+Mfp58I98UoQFxqm0w+7xe2tEHZAILoHo8CgabwDEQXLhhL9/Zh3jOue
	kkXRKP3D5S28wrElZPfXJqdwSuuqisoxiNtwnAgqmeIKsVA+oMepvFOrlpWYTVmR
	7xd1vPYDE+k2nXKyvxpddNnFw9eCpgOfcqxXzONYUigY4v8FsblbkOkMmTBWPLxh
	FzShk//pLTmqjHmVNhAK/pPH8XopKN/ZtyA==
X-ME-Sender: <xms:SEMXa1WLfSXtgPX9lch06deO9JkL6uDr1m6oTfl9Imq8QQzVLYYqyA>
    <xme:SEMXa6z4fhrpOAwU41NOr_5ge6GwZv_Vw9TrS-TpoqI-UMdVsHYChQrDE12RAVKc4
    IcRJqLKGBODJufBq5YX8eII3OTyWAUO74Do57Tl1npRJlLnlQtR3m0>
X-ME-Received: <xmr:SEMXa0zxdOHOHxeCNICzvOAmhAiWYC4jCrQPDfb9b0zakMhKJwqLKNvAO9zNiIfwRG5OMnvCiYJ6QRf67VxYRBW5WCZMZX9qq8w>
X-ME-Proxy-Cause: dmFkZTGSgYQlPOytETvUrQLXv7JKpsrL3HGJYa51BtM9UPyN7Q+hv2icdl+bn/Ut6151Uy
    oHC3VmXubZhilbKYUL6Zl9xQ46QdOChz3M7znZlbMnqop2RVcyIGzDQvsfY7xmEcDwwhiF
    3RrVSYuHTscf2DUnLklmQ7fToYSgGb10u76nP3KvR8TW2ZgMIIyTqrbUL2kBVD4czGW9SX
    hUprKqjRhOOqMa90GJIJtE5LUoHvx3bqI8WwxFhAZNQJ7ecFdhAO4iizXMmxkJzFVgZOd0
    cXGYrJtXuI/F48Y+LLvMLUT/iIjveWtsTpDsHv7uvlsgF7UwtJbYdGv4zQeh6jLpgrS9My
    lrDvqBzPJULiCbWdbltCVOSvBR9Wh2ICG8JCjl53+5kwt3rQBDQJr9FmTobYllY8SCfR2T
    VznAxD5rLRAgdMLsI5rOH5cxjHHjyTdbTPC77CsAp6sEt2hYjH2Xiv/0iHJvuBhhNhfNSe
    MbUE4b3ab+mwjO0UOCzIG8SgFCldbiFEfIZVq7MNbl4e45mxVeJAwtkD/vE0PTALhF1pJl
    3VhTnrkD9C8mROaNnp2m/HIyL3ic8E6IaB/V/EsfE8Jzadv5mA7j0/+h24hcONOIDGGycO
    u7SXHNH/Eb4SlXwVwOe8YxvOD6k4zcUEt24omq65B5vle6KasKo4mzXq4THA
X-ME-Proxy: <xmx:SEMXa31EwwdSjtXMT1b47xbdGtrn-jkDOgf7wfIP6NFhBEKnLd05Jg>
    <xmx:SEMXa6oKZClWRRaHGGjcEZD-vbvNM9qwRW_L7pqwx3lFMlwun92mTg>
    <xmx:SEMXa1DGxQLWrNQUlo0ty2e0G4sMFgRgp8h4NMthFtL4NuqPzSTzuw>
    <xmx:SEMXazrh3FJTU-HN1or5Bqgu_Q5WRyNMdygFkf2d6pvwmCKvC9mKJQ>
    <xmx:SEMXayZIHNT7UBCVx0KPT6x9kcPom1IwJ9r9A6yoHYhliWbfOLULdJyN>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:37:41 -0500 (EST)
Date: Tue, 8 Dec 2026 10:37:35 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
    Dominik Brodowski <linux@dominikbrodowski.net>, 
    Arnd Bergmann <arnd@arndb.de>, Geert Uytterhoeven <geert@linux-m68k.org>, 
    linux-m68k@lists.linux-m68k.org, netdev@vger.kernel.org, 
    Greg Ungerer <gerg@linux-m68k.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
    "David S. Miller" <davem@davemloft.net>, 
    Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
    Simon Horman <horms@kernel.org>
Subject: Re: [PATCH] net: ethernet: mcf8390: remove driver that cannot compile
 for supported HW since 6.13
In-Reply-To: <20261207212759.14162-1-enelsonmoore@gmail.com>
Message-ID: <ddde1e2e-7954-6bab-9a83-747105eca321@linux-m68k.org>
References: <20261207212759.14162-1-enelsonmoore@gmail.com>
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


On Mon, 7 Dec 2026, Ethan Nelson-Moore wrote:

> The fact that no one has fixed this indicates that this hardware is not 
> being used anymore.

Apparently you can't build it, but that means little -- absent A LOT of 
flawed assumptions:

1) All users build mainline within 2 years.
2) There is no stable branch that pre-dates the breakage.
3) Users are unable to fix broken mainline code out-of-tree.
4) Mainline users replace hardware when the mainline driver breaks.
5) Mainline users will not resume using the hardware once the bug is 
   fixed.
