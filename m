Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804999;
	b=K/svaJzqEY9TRHU6CPP+LYEkr4Gxi743yFe7+rKHIOBlML79VSQiZfFmJZK3bJ86zdBb
	 4aqVwwmqFM4JGcfb45Q67PHBnnvjJgPd3RYynVI3d7dC/boB9HYr0VVG8R8qhpGvHakS2
	 edTPbuvUsDn9T1+7mcZ5mLGaEyU73eiXJrQ+EZs+e+P4O1YckJMN3TY1aQET1CXrl/+yF
	 rHHUWKL/eI3/aqa3Mjy0lA7iwSowdhtwiZraEa3YFazBr94DxFig45Carj2aGU3HHmD+6
	 WRWvradIX7s27YRCvRaZtRdL35NRQaDGTbv+cd/emV0o+mQzdyJs6FcPVrjgZXYwrJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804999;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=avCnzw0ABOoeYqjcZZ7lidFN319yagR6GWz/QA9hO2w=;
	b=xAMdVv46SjZHThPVPJKgmQDVHRDH3O+WbJiggyshI3fU7lrDQbbV6CFGfN9VEZWYs/Jx
	 A0RJUvRzjBtt/7K6KL23/ccsSeytBCA8irEDV11WRMlGkhWlMtzmI2QIz+vS+0dsyekjq
	 SWSKgKvGnRS7ls6L6Cgkiu53PU9OTErRAayuE4w+yKL8RKUGYqf88y36lm+RT4TAR7gS9
	 IIpAU3IsVswhGr6cpSYdY8bldcSgPM5nHKAIiKAA2FhwKCv7PNTl2b/gLRpvqsoq6QcyL
	 Fzqqt7/2zXCO+FA7UXbpcb8/GcuytZciqqoJuxnzSD00DUeNVw+7mPSIvhH2QIZFh+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=K+jfwQVa;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E23606A32D
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 08:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E23606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=K+jfwQVa
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 0EB4314000F1;
	Wed,  9 Dec 2026 03:29:53 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 03:29:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796804993; x=1796891393; bh=avCnzw0ABOoeYqjcZZ7lidFN319yagR6GWz
	/QA9hO2w=; b=K+jfwQVa1C+4jpW2fcNvH4SFulEPw/b2/DQ+O0sELLZ4Rtn93f3
	5buhlQZbKGAlr1Yu4WbZ6GBrQB9WgHMQrgKnXDv/6MNQlLSo/7NoXOGajkZR/7KJ
	tKKwaDBPdkv3UXk/gUrn7vAPvqFlZlpBNG2vOaBnUBWvEimF70x0BwbzlrXCOw7e
	t0Jc5f297MzRIbhuPmshFWfVvSp9y0KAnJjR/tUBDTNNWv8Ssjrd3ztnAaHmU6f0
	Ylk96rAmooT7lP0tpCyioAbx04TbtGbx6sUANPh3+oXNbqu3z3FjPTpPKZp7Slpf
	p/n5sDleTOqnY+WM/KJ7PmeBZgFdKZ4v05Q==
X-ME-Sender: <xms:fxEZa-dwB19rqp25AvulxcJInV6yTXw_v_8NSw1GXk8z5R624SNniw>
    <xme:fxEZa9bjDr07VS3tgqdg9-I7IxoFZpdFM-UPm8v7Vhdz1mGNu5Zxv9MWfgFThGoXD
    HTXULkvk6BQ4SMk-jf242REazzxA97FQv9RL75U-EiAs86UeJkl7uEr>
X-ME-Received: <xmr:fxEZay7Ou5zO3u1bW-T1JQZZqpAX7pk_HO9O5B73L-gFjHTnQKDktiPkKEErY9RdATyQUabBXMBLoO0ruNNg8FoxvDG7AoNXq7M>
X-ME-Proxy-Cause: dmFkZTGM+H78ElSyP6WKO0fugv/AbxmuVtfSfT/K2jR/bm6JrmHU/DgHFKDvOKKPDf1Nj6
    OV7qg2wi+OkwHqngOZ2RDXWCJYaMOa39IvKNgyAISN4Qwh6yOSHjIBeRwbsA9AN08LMDSN
    pWZp5CRUkH0SFXZYK489KE0J+BPGqo6aqA9L056VUwpLPgsxktw14caR4NBmYudZd3HTT3
    YDwXGtJwzne61L766IXCeYO/GxgCleWvCRbhZ3cFk3hIYpkvY0MdM3092AQ4Qpw94UUuFY
    +35DYDBTXmgHxkU6HDCtxKCol/vKBwutUyMPKpSlyFzng7vohpZB04wOPuqpxQhxu6mFLr
    JZ0KawUfa+z3yGuswixBhtCrfKJnzYdwmfYu+AkLm+Jp0LDH9lacdJYXN7RAujqatuJeN1
    qNuyguu5I4udkhPxb7pUEIKtRTUV9GOUipqiZFKSEKm9rd1UKu/Z3BXXm5bT74c4WPQT1U
    3q4MD8s9Ly8L93NVkt7rgDjhjtrCYXVCTqFGSP8luTvXz6zo0WGXw40n/5v96YPdTPkLKy
    9oIcVNB+jMK5e0DQyjGq3ZEPaVLqrCeU9Bouqm/0cjH6pIJ7aBFg5p3eZYzmQqZ2yJkfcY
    zgITNwIGLYWADL/ztV38vVlHvvqncpJUW+liXP/AhlcP4ADx7YNzTE3B0Dtg
X-ME-Proxy: <xmx:fxEZa7dcuguFMW7RgcGcN-KPssvF4NjQtdbML1Mlg-PDtAvrIKA2Ng>
    <xmx:fxEZa1x31XqF5DOAcfbgEYzL5_kgJ0bRVvb6Q5X9XpEV_ir7K8JWmg>
    <xmx:fxEZaxr60Ceocdqs35J_nw9iJYViwtC5Ebs0w8omq3ai8MPGabTTtg>
    <xmx:fxEZazxqYRPP-MEmQyzvEwmOrJBSoYxuHJagU6He1-vfZ7VUXSUnVg>
    <xmx:gREZa1CEN1GBI98O-Hw3rp_iJ3B9qx2CFf5SrXb7D9FmxyKbP5RsrZPV>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 03:29:48 -0500 (EST)
Date: Wed, 9 Dec 2026 19:29:43 +1100 (AEDT)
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
In-Reply-To: <a77799c6-49bb-485e-b66f-0382848f5261@gmail.com>
Message-ID: <d86bf426-f0cb-026e-c028-da32a1170e77@linux-m68k.org>
References: <20261207212759.14162-1-enelsonmoore@gmail.com> <ddde1e2e-7954-6bab-9a83-747105eca321@linux-m68k.org> <a77799c6-49bb-485e-b66f-0382848f5261@gmail.com>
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


On Tue, 8 Dec 2026, Ethan Nelson-Moore wrote:

> On 12/7/26 15:37, Finn Thain wrote:
> > 
> > On Mon, 7 Dec 2026, Ethan Nelson-Moore wrote:
> > 
> >> The fact that no one has fixed this indicates that this hardware is 
> >> not being used anymore.
> > 
> > Apparently you can't build it, but that means little -- absent A LOT 
> > of flawed assumptions:
> > 
> > 1) All users build mainline within 2 years.
> 
> There only has to be one person doing so for this to be noticed.
> 
> Don't you think that the fact that no user of any of the nine board/CPU 
> combinations this driver supports has reported this in the past two 
> years suggests no one is using it?
> 

I think this perceived suggestion doesn't amount to much at all.

> > 2) There is no stable branch that pre-dates the breakage.
> 
> To me, the existence of a working stable branch provides an argument 
> *for* removing the driver: because kernel 6.12, where it was perhaps 
> still working, is supported through CIP until 2035, anyone who happens 
> to still be using it can just stick with 6.12.
> 

Allow me to explain what I wrote. You won't get bug reports within 2 years 
from users on a stable branch. So your "indication" signal is bogus and 
the justification for removal is bogus, and none of that nonsense belongs 
in a commit log entry.

> > 3) Users are unable to fix broken mainline code out-of-tree.
> 
> I find it hard to believe that someone would do this without reporting 
> the bug, especially since the fix is quite straightforward.
> 

Sure, I remember when that was true -- 20 years ago. But the bar for patch 
submissions has gradually been raised quite high. Hence, everyone 
increasingly carries patches out-of-tree. In that sense, Linux is a victim 
of its own success.

> > 4) Mainline users replace hardware when the mainline driver breaks.
> 
> In the case of hardware this old (note that newer ColdFire CPUs have 
> built-in Ethernet controllers), this assumption seems fairly reasonable.
> 
> > 5) Mainline users will not resume using the hardware once the bug is 
> >    fixed.
> 
> When embedded hardware of this age stops working with newer kernels, it 
> is often just replaced or left alone on an older kernel.
> 

If you are an end-user of this code, then sure, I accept your opinion as 
informed and useful. Otherwise it looks like empty guesswork.

> I understand that arch/m68k is to some extent a retrocomputing 
> playground (an idea I empathize with). However, I think shedding some 
> dead weight can help it survive in an increasingly fast-paced kernel 
> development process. I'm not proposing that support for machines with 
> historical and sentimental value, like the Atari or Amiga, be removed. 
> The less unused code sticks around, the less code there is to adapt to 
> kernel changes (e.g. a potential future requirement that all drivers 
> support Device Tree).
> 

For me, this isn't just about m68k, it's about writing sane commit logs 
entries, and finding a sane process for maintainers.

> Would you be open to removing it, but restoring (and fixing) it if 
> someone complains? This process worked for two PCI Ethernet drivers that 
> had been thought to be unused but turned out to have users (and to be 
> working), fealnx and sundance.
> 

If it was up to me, I'd put every orphaned driver on the same removal 
schedule tree-wide. By "orphaned" I mean, no responsive maintainer with 
ready access to relevant hardware.

Moreover, if the products using the code in question are not minimally 
functional (e.g. a cell phone with no driver for its camera), then all of 
the code and drivers tree-wide which exist to serve only those degraded 
products would also be eligible for removal.

Per-sub-system or per-arch policy-making isn't going to work because a 
working product requires co-operation across the tree. Whereas, unilateral 
deletion of one driver under subsystem policy can render the whole product 
useless.
