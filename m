Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798848418;
	b=p9nMR6NfGbUxGUhY/MN+hxhyDvINMGwIohq4SefxuKyvr+4P/N6Se3iLuwT0bIFjyKgb
	 eNYtpvHQ9Nt6WDySbJZ78G9BWNVIacUUBHXXFhS/jZn5M6uXUcSEtPW2aDHjo6eBZqSBk
	 pE3ysOz9H/aoehAz4afzp8TcyplM+ughJQ6M9U0jZIR8j3xszrP0ZlYXoiKYJLeTxRVcW
	 2bTS0mkjCoQDqa0T1KDsdcGuNSw0uKvXWdoyU4v92dvO2FYq12rO81c/uFUJG/inUZBJO
	 waJVMuuJEWZyQacsgO6c911YLtimwzpjOGzxK6OqbhbIiuZ12N18g9jDG/k8lF6iPJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798848418;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=4CxeD9uraMOvhz38FfVqzfzf/UtYCu0TsYkOvgWuwxY=;
	b=VUH50nYzXU/OQQlEqzIb8pXUkBCb5wMV1We978dukF7REr+YzC30YSs3ALNXn5cdEMRh
	 MxJly9YfGSVnj5Pp6VYV7MFqUFhSEVByiP5nzuRpX0rJBJmXptZBN8EFQEXdutSTzW+CW
	 UTAVjMFOE9PYEonqNDIIJM9HEF5/Upxt/PB0MUytullKIlyNlVm0yViaoPK+Wgsi4fbCL
	 SiVsqqTpyJuVlw552lPD92naZH60Vz+SCZPIFx+CxcPElcaFavwDIxg03aqHYRr0fD/0t
	 05cawRf+g50jKYEOk9aJ6G9UdWCBW1LNiaohDMIZI96j1m14m//8GsvvGd2VfAsnPZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DCDhYbZZ;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE20606A31F
	for <linux-m68k@lists.linux-m68k.org>; Sat,  2 Jan 2027 00:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE20606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DCDhYbZZ
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3242E14001AA;
	Fri,  1 Jan 2027 19:06:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 01 Jan 2027 19:06:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798848417; x=1798934817; bh=4CxeD9uraMOvhz38FfVqzfzf/UtYCu0TsYk
	OvgWuwxY=; b=DCDhYbZZPZ/7k/Xp9SOp9ZyBxDCKmmCk3hWekJZxJEUQQlpHlI0
	FgMG7peM9P5IqiiKonlpiaNyGtZ+4e3ymFVm15dNKnSDNc9p2HIshqmAdg9w1JCt
	lIeDbQt6117NQKBztlHpSgmeJQm8m4K3eGeKEH7DiqCLdd5fHIvbEaugzbBpPTG6
	fsvUx7+SQl4XHW3MDWmxeF+oGkcMZ/YFxYAxlPmgC1Sv0uOkaCotre17gB66AvAe
	gKsvVl9zO69H7RXmxeXbv3/3x0F+NnHhvgNTM0KfKpd3DGDJdfpx++oI5Uo5JxUW
	dD2BwElvUkGwluo9tZIpYEX9nhjGgeUI0CA==
X-ME-Sender: <xms:oD84a-4sdBql2SuJxpT9VqaHBomvzkCr8jnAetvvxOwkDXuLFFzF0A>
    <xme:oD84a_XsDiXJPAQyfB0hVNcBJ_4AbjVnEpPlIQHaEAoZW6zOrRB1oHFTCJ1RkMaZr
    bhw5QWBs7zg9_e88K6ijhSC1yN4j_7zbQ6A2SRcuollrTPAQJ87uqA>
X-ME-Received: <xmr:oD84a60KmUy4DYBUu077qgCyezTi0iGorIx3PiMHFjHtfZ8t4h3CXc3ZEy4m2SEx2VejBMfPcZX4sOVnmpqv9xpaz2loX6zVBT8>
X-ME-Proxy-Cause: dmFkZTFwqisMbjeJpJCSVlOYQNGGUM6mqx7toKncoATeN/oWdaIAVy+ULSIrXdyjIwaWQL
    R8VJ9bI7dC53eE4WbKrzop09MTE6kpuf7SxdRnxfIZouOwIoV6aSqtLhoCrQQMRRmrr8qE
    d4Q8Lws6V6Tj4CNGL5N/ltXPyfp9/h8kLER5bkn9ryxiZnt4rSRUVO0AHpW1cSmTH3MfXo
    OHHxF85WF7Nd6yH9R+JGUGoMK1PxI08cSyKxpcYYOKXpoym1aY65iCZIwlwnDDnZ38CdTk
    FgbFUH0KEhsIMpDGEU62Q/rrdRucPz/LvYcX3OpZZlrU57WNNY0I/QYieFZ1pbwrBO69hB
    eLqABoODg5HuiShG/YBBS0O7bB9qSutnzWOWY1KPJQXNydUQnMuxf99NNEY8X3rspi262h
    eL37Sm7zJi7biUBNyBV6qUo+yc9XXNhiuZ2MOwxiIlYJckTFN6iFAofHzOguWpwKdi46B9
    TzgVIFwX1E/XIWUlES3+g5eZ4BU2LPu9zotb1MiP7tBWDp0C1eh0Sqfr1HQsTywFgN+jqn
    ILbSvRZYBS35XjrRBSBtqHfrFcBYZOcrHn4cnnsSOxdpXfBqKHDCxzR0BGjdEUEvnL1GAx
    SMGQuV/D9K16uvWEO6Dx5vhfip6hmv5JuBH+C9DhWf5pVVEqpip+TSsy7GWA
X-ME-Proxy: <xmx:oD84a019B-OgVwqFUtlwCfcQH869BfOCy26P93oeFdX4HNxbXSpYPw>
    <xmx:oD84a18DIRiH_YiQOjabdHRZJPUyXgQM-KW-LWBcQ6jE7I8L4YKuSQ>
    <xmx:oD84a51KO3f4t-_NSY_z1zLRZ8xzzUqEdGkGmWiHxzy_KaWRYsoSmA>
    <xmx:oD84a6_c1mWEUftPGAyLiAu5GMVijRfTxuSFOJpdF4Ina0qYm5Lr_Q>
    <xmx:oT84a0DDzb5bQZkaZPYIERbEImQSh0w6S91lGKHNzdawl9nTjDVjWR0S>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 19:06:55 -0500 (EST)
Date: Sat, 2 Jan 2027 11:06:49 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: Thorsten Blum <blum@kernel.org>
cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org
Subject: Re: [PATCH] m68k: atari: Use guard() in mfp_timer_c_handler() and
 atari_read_clk()
In-Reply-To: <20270101121927.44918-3-blum@kernel.org>
Message-ID: <40479fc5-d010-34cb-e588-8b66d7681b97@linux-m68k.org>
References: <20270101121927.44918-3-blum@kernel.org>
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


On Fri, 1 Jan 2027, Thorsten Blum wrote:

> Use guard() to simplify the code and remove unnecessary local variables.
> 

Please don't retro-fit this. If the maintainer wants it, and thinks the 
patch is worth the risk, that's fine. But it's not "simpler" so I suggest 
you find some kind of rationale for the churn e.g. "fewer lines of code is 
more important than readability also SSD prices are high and git 
limitations suck and guard() is fashionable and whatever else".
