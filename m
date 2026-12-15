Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326407;
	b=TWAc7HS0f8LaziSTfjKEQ36TZrRoBr75rKxIYivcJtHNjQYi44+aARjmn4mDUuG/4G89
	 rrPx01oxzl6KRXj8YZ4DZEFutTnLPhBheF9dub/46f6hm88vna5gw18DIEk+uIwxTMite
	 GYw4VZDlvN8x8IO9cMPFtP6HDjFIoKY/2xmSmBwKnS/GJrQx8VV2xlkOddiQqb+1NNKsW
	 k6OA/YVJ9Qc694j6NsGga5pzRtecF4pN62jfA6OjM78t8ZDxxUSxLK/2SWKlifNWY57Ga
	 elB++ryOXj8pHA2x3+O+wpGd3tMbb/EbzOQBdqPXPHkFp2/kMAKJV+sM5yD1le+WLOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326407;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=d0ki+J+B4drCxrieXC+VxdCWCFOTlfzXxsrGlIHw50Y=;
	b=0CqqWnPR3qXZVfaR+AG3ouKobSQjpTG+6ua/o73n/OobmMiaxFKh6WfmrhOPsHYzpl8B
	 ORDPxc3PeSw8tHdz8PNwCqkoE8rAMWeg3INYubqp8+OrgYzV3Sc/rF9nuvriCQnBiWW7x
	 xRLoT9KHDljm51Z5HiqguG2v07rFoe451Y4mFBctSpjhc1b6KfkR+1rpRypmMj2OmCenX
	 1NWZSxGsBNSlnzxe4AGlHew2w1bmEiQzdoqJGbI+yeXFHv5HU1JFaDsadv55W9eVyyG+z
	 lkoqeLKnKkHsuPF2NR75yZqAqbdRjyOxgngsHVxKk8kUgt5JllpXS75GWbhSkdC+ixQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7FwU8uJ;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D855606A32F
	for <linux-m68k@lists.linux-m68k.org>; Tue, 15 Dec 2026 09:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D855606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7FwU8uJ
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 08B8C62048;
	Tue, 15 Dec 2026 09:20:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB2171F0156A;
	Tue, 15 Dec 2026 09:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326405;
	bh=d0ki+J+B4drCxrieXC+VxdCWCFOTlfzXxsrGlIHw50Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=j7FwU8uJXM8Lefp+TKDKLdNen57yNeWW2N03rvN7m9qm+Ta0Jmw2fuYc6ClhEB9/b
	 qGf27Xg2wDwuvnysRBqs+406ZFtZQYSl/606IS71k0bsRyUMVlfM4eOGIaID0RAtB5
	 8905bMQ8x5lm7cXp6O177Qi/cR5+LhcmdQY1/FzpRvV2ijrFxp2B1HUbivIfnIbx57
	 e6Hs7Z36R3X4c8zOSf94GiKSh1o7AKtS3RdW78+YnLaWFS4mOMXEdhDAbaOwqIrFQR
	 4RyvFYmDHXKui7cvG7w7o/AroZd6yPSz5xsjH5JrHlf+rJU3embaFUGTZA6B6iiLQT
	 JMoIRNQenI/3w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B92391B045;
	Tue, 15 Dec 2026 09:20:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2] ppp: retire BSD-Compress
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179732640441.3982578.14455910312939333764.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 09:20:04 +0000
References: <20261211040148.10675-1-qingfang.deng@linux.dev>
In-Reply-To: <20261211040148.10675-1-qingfang.deng@linux.dev>
To: Qingfang Deng <qingfang.deng@linux.dev>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, linux@armlinux.org.uk,
 aaro.koskinen@iki.fi, jmkrzyszt@gmail.com, tony@atomide.com,
 andreas@kemnade.info, khilman@baylibre.com, rogerq@kernel.org,
 chenhuacai@kernel.org, kernel@xen0n.name, geert@linux-m68k.org,
 tsbogend@alpha.franken.de, James.Bottomley@HansenPartnership.com,
 deller@gmx.de, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
 chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
 hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com,
 borntraeger@linux.ibm.com, svens@linux.ibm.com, ysato@users.sourceforge.jp,
 dalias@libc.org, glaubitz@physik.fu-berlin.de, andreas@gaisler.com,
 andrew+netdev@lunn.ch, linusw@kernel.org, arnd@arndb.de,
 enelsonmoore@gmail.com, alexander.sverdlin@siemens.com,
 alexandre.belloni@bootlin.com, nicolas.ferre@microchip.com,
 ebiggers@kernel.org, dhowells@redhat.com,
 krzysztof.kozlowski@oss.qualcomm.com, tzimmermann@suse.de,
 jirislaby@kernel.org, nb@tipi-net.de, mail@birger-koblitz.de,
 herbert@gondor.apana.org.au, akpm@linux-foundation.org,
 sakamo.ryota@gmail.com, note351@hotmail.com, daniel@iogearbox.net,
 fmancera@suse.de, p.pisati@gmail.com, carlos.bilbao@kernel.org,
 iacobcatalin@gmail.com, stephen@networkplumber.org, jack@suse.cz,
 gregkh@linuxfoundation.org, jes@trained-monkey.org,
 25181214217@stu.xidian.edu.cn, razor@blackwall.org, rppt@kernel.org,
 ardb@kernel.org, schnelle@linux.ibm.com, pasic@linux.ibm.com,
 meted@linux.ibm.com, sd@queasysnail.net, julianbraha@gmail.com,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-omap@vger.kernel.org,
 loongarch@lists.linux.dev, linux-m68k@lists.linux-m68k.org,
 linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-s390@vger.kernel.org,
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-ppp@vger.kernel.org,
 linux-kselftest@vger.kernel.org, paulus@ozlabs.org, jaco@uls.co.za,
 carlsonj@workingcode.com, pali@kernel.org, gnault@redhat.com,
 julius@bairaktaris.de, r.smirnov@omp.ru, s.shtylyov@omp.ru,
 lvc-project@linuxtesting.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri, 11 Dec 2026 12:01:01 +0800 you wrote:
> On an x86-64 PPP-over-PTY test link, bsd_decompress() rejects the first
> compressed packet with DECOMP_FATALERROR. pppd logs
> "Lost compression sync: disabling compression" and the link continues
> uncompressed.
> 
> The decoder extracts each LZW code with accm >> (32 - n_bits), then
> shifts accm left by n_bits to discard it. On 64-bit kernels the
> unsigned long accumulator retains the consumed bits above bit 31 and
> the next extraction reads them back. With a fresh dictionary, the 9-bit
> literals 0x21 and 0x45 yield 0x4245 for the second code, outside the
> valid range.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] ppp: retire BSD-Compress
    https://git.kernel.org/netdev/net-next/c/8bfefbc8a656

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


