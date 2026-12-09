Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806872;
	b=LGeby65Uv0isaKnzdchByzDmmvq9UNH23EAtSXfnhDxs4K7LUdekwOGNxBqMt3aO4rr0
	 fz2W+My2KcsTk5J8h+7Hh/ZA/vMzW41Be62Odvzu3z2jNF2VsB1SiLyk5BTEHQU9PXnZC
	 eIGo6qVbF38lLNkAFuPvFHiNWImqvdJQvhj4SCRnevCA7Bmkh0/OaFVhgr9Gr5ysu4XzK
	 J9w115aEXbsFe6GpU80vPO7ujVvxNrh/Nv1JUKVZOH8uDVGVVNN8vNXVkima1AF/Obbxd
	 YhrDHcxclTyNiOf4XFpdrW0bChf2wjwSzyCKTecu5Vj7v2z12fxRFhEyJE1EANbHzpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2IfQIqlMwTIbpxVCuzD0LApZFvY9aYndI3aEPDMWLHw=;
	b=BxlL4IqhMXy0xRunO1qMQi9vBYUNm/9hyhq4t+ZgX25ZGe8rlY5mjLHjd44vg1vrBpnl
	 vEQ344caIrqAZzr8QpfBfZsatHT1Rbj3CT6B0WaiM2x2oNnTi70pfG8cp23ARylgzPh6X
	 W+T9ku8B1x1EIUp/pavodUNX3EFeETwBZQv5vavSAS9IguEC4p8omwV6qHmMhENMzdd+A
	 q+4560gZ5Qit5AubuSB4lT/0H9xyxLWVJP29mwVAnmPhfjZny2aTnin5E1ZiSb3ZGxllY
	 8JwRK7zBI11oS+wEopGxMrsdyjdwbbiTrCO48AXy4zFGhkvJXN0REmpbjog2N3B6AgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWsfzrlF;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1DD606A32F
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 09:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1DD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWsfzrlF
Received: by mail-pj2-f0.google.com with SMTP id d9443c01a7336-2f14313e64eso3149015ad.0
        for <linux-m68k@lists.linux-m68k.org>; Wed, 09 Dec 2026 01:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806872; x=1797411672; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2IfQIqlMwTIbpxVCuzD0LApZFvY9aYndI3aEPDMWLHw=;
        b=sWsfzrlF00esFtJDcElbdWa867HbKYojMqyjZhz96PJttZE/z2fUe2tMA9tJx1L5IR
         i1Z1grZFx518OK/LYrzo+UC8jg0VgwUMmsI6XKSNLrwi5ky6isMPMfkeFZKnEhFX2CBd
         aul0EWQpV0usSSffWTMY6KCrEO5I3smRGA3BxA6SE1/kDeFXTFtJpaZcwwerviW2lskM
         +owDEdeRrvzVEPfP9USiZuWyt+N6w8qY5+xv4n+9n4JP1+evpTHvJxuY2aNp73Uh2BSo
         n084Aa+6rixY8bO4qIG/Cjv2ZUmxHuXVDKp333jt5IuzOlqF3I4U8wC+E+gVDo3ijv+d
         NICw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806872; x=1797411672;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2IfQIqlMwTIbpxVCuzD0LApZFvY9aYndI3aEPDMWLHw=;
        b=ssMQ+puvnQuuo3zneXD0JlPD6wSMvlXeMS/FyxxEodn8gceqcHrjmKMkEyTdN7Aezq
         0tjI8Q4VjmVBCU8Khv+jmEurBKJUC8PEe6BUMzuFViH2jfX14caHXIljaRCk+r/OBmxC
         FKZayNKyGWNNtos8+St/Zjh+Yn44kNw06jZELjYNpYpySraurKPD2/Pgm6E+0jGnDP/1
         IGdPLYE+fi0qlkSG7+mjieir7AFBiaom6ez2mJAk2LnmrF3Gm4Ib9qiglp4wG8mahuuI
         umARmV2EACXvIosfJS54phE2+e8HowLQ3Rg0nddB6EDMDjSHCpZnh5er7LMEH7fVYxt0
         7eLA==
X-Forwarded-Encrypted: i=1; AL+hErGv5TzgfUigO9noxdSnktg1zd9Qc7fzGmmanJ5/J8Q3cxjBvjdqp6zwPCd4uZt72p1FWXWDgCtjlILJ@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uHMNFwlrV8g/gXE/8gnHaA5kVFBXPSjTAhn+1l6kcnz8v9XKisk
	JIQygcN/uSFxpyq6BqAUmmi9XMfVdHmYlusH5jVGpTdyd81m21hEk/86
X-Gm-Gg: AZFdTZdNttPa5du1q1zqBn0sNk7qUhyNYb/5jC+BDOVUhagju6tz100dDsBcVNDtEDk
	p7Gcq0Wex/uAm+tSFSaEGXQ8I21KEBrCod8qtSlVhXidjBMlrq9dC3rq0gyD/uFMt4u0eomn8kO
	r9E8OZSpNl0QqL0kCh2LSGMWFCXw854X8TG4NfVHTDC7GrhLQYjo7S5qUR71/mgwp2FvitYEyNG
	7nS+QtR4X3rPGWJ9/qBWdUWAt4iXWCA32XZRCr3jSDuNeYh1oLsVdFKaJHgNHgDc/kQhIX/M7+V
	QmqZV76ZcHmblAUT734nbA6jg0D/8lnvd8QrxYez8jEs/5GtoI66Xw0JXPxBvz/fd5B+Sn6xMu8
	sRWmYdDYKA4LCBDh9oqvByBXMgQaEufKYsWiKqb1iv0t46en8A+sYqvTIqJPytbuXMVaNzc1TLv
	XzMN/iutGN5spX1A1+gcMIlVEKNqcjn+Pyk+7ApzLRsi9O7A3U1ayfrrPiruiQCTVDGIg6iMFTS
	P6ZheWffs+l0gkOp/BhcOxJlpi70g5jzq9PROWegDElyEvkuNljho+Fs3RqE9Uc1vEMrZhZeO4X
	E3Uife9uSosHVBM94ng7+AZuMG9pZe/5v6Ak3Uk5Eb4BNUsSYfprVEsXe9lVTeJJXt15D02O6PD
	q+F5FtaFcpPLGpIvEuVR6AFhLubC4zDH4RslRlDIr13rf14ZBgfraoxRfSUXfbK6Kg6rkpbKIpj
	lyUjQirXbugA==
X-Received: by 2002:a17:902:f641:b0:2f1:5c05:f967 with SMTP id d9443c01a7336-2f42c56a354mr20371995ad.54.1796806871705;
        Wed, 09 Dec 2026 01:01:11 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dcc3fsm12081005ad.43.2026.12.09.01.01.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:01:09 -0800 (PST)
Message-ID: <37d94ca5-a0f4-446d-aeaa-1b7e10cf3e61@gmail.com>
Date: Wed, 9 Dec 2026 01:01:07 -0800
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] net: ethernet: mcf8390: remove driver that cannot compile
 for supported HW since 6.13
To: Finn Thain <fthain@linux-m68k.org>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
 Dominik Brodowski <linux@dominikbrodowski.net>, Arnd Bergmann
 <arnd@arndb.de>, Geert Uytterhoeven <geert@linux-m68k.org>,
 linux-m68k@lists.linux-m68k.org, netdev@vger.kernel.org,
 Greg Ungerer <gerg@linux-m68k.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>
References: <20261207212759.14162-1-enelsonmoore@gmail.com>
 <ddde1e2e-7954-6bab-9a83-747105eca321@linux-m68k.org>
 <a77799c6-49bb-485e-b66f-0382848f5261@gmail.com>
 <d86bf426-f0cb-026e-c028-da32a1170e77@linux-m68k.org>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <d86bf426-f0cb-026e-c028-da32a1170e77@linux-m68k.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Finn,

On 12/9/26 00:29, Finn Thain wrote:
> If it was up to me, I'd put every orphaned driver on the same removal
> schedule tree-wide. By "orphaned" I mean, no responsive maintainer with
> ready access to relevant hardware.
> 
> Moreover, if the products using the code in question are not minimally
> functional (e.g. a cell phone with no driver for its camera), then all of
> the code and drivers tree-wide which exist to serve only those degraded
> products would also be eligible for removal.
> 
> Per-sub-system or per-arch policy-making isn't going to work because a
> working product requires co-operation across the tree. Whereas, unilateral
> deletion of one driver under subsystem policy can render the whole product
> useless.

That's a great idea.

I think "not minimally functional" would apply to at least some of these 
boards. The NetTEL is a network gateway/VPN appliance [1], which would 
be useless without Ethernet. I'll check the others later.

Removing support for these boards seems like it would only require 
coordination between the network and m68k maintainers, which would be 
easy to achieve.

Ethan

[1] https://www.linuxjournal.com/article/3742
