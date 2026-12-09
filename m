Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852290;
	b=QCFyj+1fqLoOFjec2niMRjHQf5yCKfUjGOEK7FZurwcf2X9ocFX7VVSFBJHAAA8JN98i
	 GEBSyQTc+ThgoWWSH7BuEBENi8p1hTmLOpgcJBtnuqx/Bxsx1RqrMs1O8XlI1EdF662VK
	 FbfAspNq+Il+E4BzjeQmPpBHF48nw9l8kFlmWFH5wQl1cpaWpIUdFOyHJRmIkFTKf/URU
	 qs2+fWG3ibVXGlIaX/+KR/22NeekuRAuQGkk3JO6I3qKTH4w4DGFXXhDJknfY4kUAs/yj
	 JVHYW57DpaWLCF/VPPSO/V2xwBdVcTYakro9M00twxGKs9X5Eq7Ye0AM8crrvwriS6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852290;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=5R25Gh/nE8NeUH1SY+YFszoz3YpHNmuNJnE/f4tPncA=;
	b=Z7g6QYn5AfZ7Rwyeh6nWeNhG7G+1HE/BZvJbpEuYnRbgoiNYzElj0ZtOsDxHSElHfRSN
	 p9k5bhE0z9JKDVhhHw/T2qu/sWOh0hfdZ276cHJKKSyyTRkJlHomW3+RZ21w87/I4iiXi
	 j3KnTMm6Fl49krGl+lD9jfCHanfR6e0ipztynW+MHB5AnXl7x0zx6cTNi8eiyw9i+RXvs
	 XE3wvDImFcTIQ+KzRIwdhT1RFsmL4mt0Zy3rwLNiBFkl2iD8qvpOhgPIHfOP+z6keps3P
	 wGEVuhOjPrKgDXrTCYJMDLe/nAvDWGZq9g2COmoZBaNUzFN18P7SZNcX74fCR1e+zwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ShNRCQYB;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DAC606A31A
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 21:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ShNRCQYB
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E2DB07A02DB;
	Wed,  9 Dec 2026 16:38:08 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Wed, 09 Dec 2026 16:38:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796852288; x=1796938688; bh=5R25Gh/nE8NeUH1SY+YFszoz3YpHNmuNJnE
	/f4tPncA=; b=ShNRCQYBpZvayI3oDJCbIZJwS6kB1rSsf3ZHZsFWML51UXdfz6z
	zHKpHY46uZ/Npt81LwHK+/aPbEUYML3tlbxn33Bo5ZdPbdamI0XTb7W3fYWOi9/L
	uuluq17bHbrtchscxPSAVpFELaps0B8l8pMiuWWKa/43ZCX2KWjwA6CxW/nK0DtL
	Vcq2Dy9GJh8Z4/1+8VKxQAx5g0ZwLH2+RHQQjmxzi+/4OySITsTWRTE1bFlkEKD3
	EMwjlykNLTEyW8we0vGsIbsy5CMH9BKL7S/M0vFgVuz2q7kKnJPgWe7Ya54Iw97M
	AZa37otMTKmUuVXOxgAXanp8BzV0mHGNm4A==
X-ME-Sender: <xms:QMoZaxsA2RcEDWFYMTqpPjP6BI6-TYJjrq3A5V_ZfNarVYq4UJjplQ>
    <xme:QMoZa_qU4dBxr7ZULt4Ag5wiDkBe6mVvgx5UVAsYqc_0KnavNGrIeQb5qIExamvV5
    fR8M_tc-XOWifDWbc0QpNxOs41Ot7AE8U01wGVICenncY9Rtz3NPho>
X-ME-Received: <xmr:QMoZa4KSx920nqanMLynFucelSijloUfU8b3Z_eur6PjhWIGAf98UhgTcnIIrRDdca_uxz1ugF9GZT6HS0eLQWaaFhN0fb1oc2w>
X-ME-Proxy-Cause: dmFkZTGttTNLaU45dl1xPBejaFwdrbk8TILg+FegxVcluExty994rcTuz82+MvhrgnEQv7
    ESOo2Isy+n021NfLJ5U5+CdMVUo0ihsH1A+6bss2tBvLTCL3iLa3WuYTpFTrZQBVnpjSEe
    Q2SA4+wwMHI2BGmDRxu1EtKtObZQdyjyATH83+B7XmU4xj+WAhC6+7wal6voucMlNiNtQ0
    ycGjC+wSql/tc96d6abzVtzKa3fl+MiPASdH6FeSdUoaAsOvO09nWc5iOHsG6mvYOIa2Ae
    xvypCwZhH4Dn4VbMT3OpZ7j5uoQYjNUZNiLL1ngOZ33yqEv7oc1yZrdItDWt2sUXudjEB7
    ODg/c0WLyfpZFDBZpn4H+n+19a1+zz1jgyMJuyCVqrN1kaBAwvwTCZvSRO9X2q0ITq1ROW
    tlCnqHqW2ajzoVkMj77ieIhERzwOUUsePM21raaUBfPf4gSLJPY5BRWqyfQX17l+1XH5WL
    hjNoIkSQyHIdDDx+dGtD9eZQppbSNUjlcTTyO9VRWiHTbthpP7EcjNj6kI9Z6kUU/t98wO
    8GzUa0FI6OIz5Laulz4bdlNlGt7zsgoRkLhZpnoIZqoiSpHF8iIy6S1mEUtg5IpYWXzH4M
    WzeBvQqzephIDmpabMgbUKgvOyh6ekfhOsNDBaNR0xwxc0dG7h8ZZ30TdTjA
X-ME-Proxy: <xmx:QMoZa3tskCXHwcLFhv9TVTSpIicemN0-Ze_QkJ3Cyp5MkXuEwtiljQ>
    <xmx:QMoZa9BF1E1_It1GOvOm0Hl_rlKUKzH3y62pmHCO5OuZzuakgTrh6Q>
    <xmx:QMoZa34Zu9aVc_dKI7x9B4FscRJapMhjc0LAem6zRYTEEN5U63mfSw>
    <xmx:QMoZa9CfdI2muT9l82PFhFz3Cg3XV9XUTAJAkaYiOlu8ZxjkWp_L5g>
    <xmx:QMoZa3QfFT_3aTnfxGNi5Td9ysGvTX_IxILuT8_6tBd7dZnsqFQQ8VI6>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 16:38:06 -0500 (EST)
Date: Thu, 10 Dec 2026 08:38:01 +1100 (AEDT)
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
In-Reply-To: <37d94ca5-a0f4-446d-aeaa-1b7e10cf3e61@gmail.com>
Message-ID: <b5f73a86-e7c3-afd3-d832-e19cebef13ad@linux-m68k.org>
References: <20261207212759.14162-1-enelsonmoore@gmail.com> <ddde1e2e-7954-6bab-9a83-747105eca321@linux-m68k.org> <a77799c6-49bb-485e-b66f-0382848f5261@gmail.com> <d86bf426-f0cb-026e-c028-da32a1170e77@linux-m68k.org>
 <37d94ca5-a0f4-446d-aeaa-1b7e10cf3e61@gmail.com>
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


On Wed, 9 Dec 2026, Ethan Nelson-Moore wrote:

> 
> Removing support for these boards seems like it would only require 
> coordination between the network and m68k maintainers, which would be 
> easy to achieve.
> 

If making tree-wide policy was easy it would have happened decades ago.
