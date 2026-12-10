Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878133;
	b=0eOBQI2w3uakeQnQ7r8p8Y21AbATNij7PhjgIeDcbW3YtIeAX2rkLkXiV7xPNl/a2VAZ
	 0UUabPOIsRJJaY5MWZu39jUMiBOTxDEyTtl7ljthRidGHRe/GYigJUPTvUaCSWp0HrYpF
	 XrsKZRUg7LvsS8kEKy1g8bh5w4Vk9qOGPipZ5YyEtjuvgUGo1qNvyqi48xp0V54EyZdxl
	 91k3R8yCT3HFANSeJnS19IFShcJM4xOnISUUU5Eo1t5fuyiPAsz6QsIQT0Y0Viidtcq2U
	 CuCymK0vzN+x1ERbhCy0W+zb4eWAs+p+g3K/cfOrH3KRVHvrs4A/r6bFBvSoeKHAW8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878133;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=6sKFHsmsrZ7p0GAhNS2VoE/e+MEhEvWbCRPddemewYQ=;
	b=Ta1PoLd/KWW6+N7OywctbFG7Hs1coIAGxizcdxxC0tQvwz4UmdVOg7I7dZluxxfzoyg8
	 5tWadP+js9pz+A5Z3wZvG2wIvbcarp8yqJdCJkCEwLeiPGMl8x1oBO7G4mzXwZzdOxawL
	 iwghV8FNTISNx43hSu08CpDG4XGzp/4t3YzeIsxVIKTTiMXMy3XU+EGIErAcrSP5EBXNu
	 2eq7EWftMaV74rC5Xakf1aRPHjw+D0tR5AliJ2+Hbs67mPM/Jv+z0e+dgPx8E7VmFsvlP
	 huhWEpT7bcRS6MGPh/hxmkA+sJ8XfyFdJOqZ6RyB4oIpxw/jz9mpijMW8eicT7Df5yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MRBr5W1+;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFFA606A31D
	for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 04:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FFFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MRBr5W1+
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id BC817EC03F2;
	Wed,  9 Dec 2026 23:48:51 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 09 Dec 2026 23:48:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796878131; x=1796964531; bh=6sKFHsmsrZ7p0GAhNS2VoE/e+MEhEvWbCRP
	ddemewYQ=; b=MRBr5W1+YwcxHvo3mof8Di6o+T3hHa0Sv3WIdR9jJSnWhOTzzwW
	7TSAqF7C/Z8Rz8tew/vK4DVECbKfQbtNkMJaIIESKj6vkEtdW1OWNrnLF1ROBgnX
	hY6E+V35SMvshCkBj1JB56XnkxzXipkKo6855E+9EtPaAi1ur6zw2Bt45O7pRcs4
	G5HmrWgycMW88X+c21q9OEF67RGTV1xOK4QvQ2GNom/bztpNXk3ODGLAMm8yJrzE
	PBW9xiY91s/4SsCx+MBHdzHS5oWFEEP2s+FoaU+p/yLrmi5R1++k7tKcmYRjUJw7
	7ILGoHhE0OIojnOJ9CnHYxwYnHLcNs1odiA==
X-ME-Sender: <xms:My8aa9-o6B5dfjb3rLJuGb_fcRMcnYX0sja9OWV6i4qk-LIBv7Am1A>
    <xme:My8aa4kniVso3eIhL2hbEYv560M2ZByehgF348uopusTWd1Lg2VdKqusuT4eG2t0Z
    JItZu5YIL1zHB_egYnsNGyuoWqJiMQ_ab_80GqgXHqqnBmLtIpbyWXZFw>
X-ME-Received: <xmr:My8aazV-SRZDqWfOAf3wpemAtBKIYPOu_4sYBybUDiwfbu7Wvx1t6ADLrps2Mq5G966DhNmVG9Dmw8vBq5CG-IW_O53Bdxoy4S4>
X-ME-Proxy-Cause: dmFkZTF6mgcKIfhp7hS+ZIh9qN6gHsole9uGAsEa/AS3hHzbPPh0rEQfxOgXemKcLYWihL
    U0kgDufgxhqEVubg09mj3nkxuHRjW6x7DOFl4BLHcg+SnvsOoJano8YoyQA39E6ki+swXG
    V+IRPWPhi3kNjXWo4dNS9PC5RjoGP0eBDL35NtWJP/SAjFfNbyOlnlKFb9vcXr9QtZrqE3
    eXM5pKy+cu/ksHHMOZsDyK7EFGzH2Z9q6Szb152hl4eQcnY5ENTD2b7yF0HZQZ0DxnEzhQ
    L/GGq1SNOn/HvkQXHfENeoF4YsFyrEkIOu4a3qaL55ckBoNKVRv7gZkDFwKeJ+BX52EYsN
    NdrxmhHCMrPIMuihq4OSgfH5m+7NZqWJr4A5jI5xmxCVFbsCswszhhWJlnMsDxj4ajzey/
    Rgrv+sgxSF77Vh+/Ioa+IJHOYlXQKwLkMr7VSnIYockdbJq98V+1BDQB/foTqIYwYerb5K
    ee/AU2XEiURI7x/uPi5s2mnny9XXgOFv3bbz3eB/elLHAJTjM3XWfpiSDUMigcMIqHoePX
    Uiq97o8DpplPW6V+wt6hflhUBffFmPZZXv1u2pVHlXjQhfR1b/TjFNHUulqUcbhJMupQZr
    7CSw2y3VL0WORJexRrPyc4wONpnHAhrF9S36Iu1cW5Iv16D2Ii69CFcJnn5w
X-ME-Proxy: <xmx:My8aa9GEK1ljXIrN4OG3eGAaPCE4Rzdz44ccDIK5ni5Fg3B60Kgnpg>
    <xmx:My8aa_cPnfRHZu93cGX9FfCk-B83lkURHmBOUx7j2ZIjaSzLNUPz9g>
    <xmx:My8aa-IP6DDJPu460a9wm-aE0XmSK6piuxVy-AZk7ntxNwkO4H_mOQ>
    <xmx:My8aa0EXpUexlNN1FlxdcWvH-t9dy5PNaz7Abyuk7u6oFyQnuEGGtw>
    <xmx:My8aa7deUo8fbrzJWYijKizVbwsNpHy6QnGdz40rHnvlSEp7j3ZAyKaE>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 23:48:48 -0500 (EST)
Date: Thu, 10 Dec 2026 15:48:44 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: debian-68k <debian-68k@lists.debian.org>, 
    linux-m68k <linux-m68k@lists.linux-m68k.org>, gentoo-m68k@lists.gentoo.org
Subject: Re: Python 3.15 FTBFS on m68k (alignment again)
In-Reply-To: <92098a7b854e63a7ed4c2ffa5480d4441563ea03.camel@physik.fu-berlin.de>
Message-ID: <4be410f9-681a-c607-32fd-c55e834cc6d0@linux-m68k.org>
References: <92098a7b854e63a7ed4c2ffa5480d4441563ea03.camel@physik.fu-berlin.de>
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


On Wed, 9 Dec 2026, John Paul Adrian Glaubitz wrote:

> 
> we can switch the alignment of the userland stack to 32-bit
> 

You'd do better to ask an LLM to help you port your packages to the 
existing m68k ABI as that's more memory efficient.
