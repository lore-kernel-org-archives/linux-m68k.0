Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.235.229.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768886;
	b=t6Kv/W1ugr0L+FnESBCj3Cx2xT3YBBijEzdU4o170Tu1qBAw1oPstBVw5vveZ7TcjOrL
	 W8IrXCyq/z7fNjysHUWU87o+cJxOG4Rk00kmwo+K44vWYm8FOwpLymHwI6x2F2fx0B5Ka
	 cEvyK9lXmrynfo2l09UJmlpPkWCKLeBz3cAJHQ6FPnTBsXJm0xN7E4Nmd1f24v0N9yaFM
	 Qah57GQN/RvNjPysoqVYNKAFuLbpkbeF73XJE5SPQ6hHpBJ9Wf0a6TNJb3LyX/TcbOAls
	 c7ZdvB7w5JzpHAnxCdLuiwngsmQSsVOVzUnescLzBzG6SK+rVSX6ErGaB2ZH4+Zdsag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768886;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Chocolate:X-Operating-System:X-Uptime:User-Agent;
	bh=gtBPno9yt9hvJ49E14gm/ReDHaxh5S6l04Ja/B35d4k=;
	b=RVs3f4uu9ho9CrL509S1jKrg/y0mNvBrNFZMinJ3fT/oobvPBvrE21vgDVNqEBgVhksK
	 oKnjK89or+yezAI2tFD36RnPgupm/+7kXTR7b9FcZ5mbbA2CotHsacInxVlyNLytCF2AG
	 maF5xrDjW+0gA7OP2vNkh3tHPEjscduxACI+pBFf22LLlkalQOpQkkqezX62yJ7+Wy1zE
	 vCeyxJLxgEip94GD4Dgr2GYMivUmX94qYesWHVLCYOQx7uaSBJJ9gCnw63MXl6g5tJBPr
	 rq3CVTj9isRYzGoTbBVaootGXyyrbSlFUEqAVZz7J0dnLk28zP9v5KPACp1DB9PAZAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=treblig.org;
	spf=pass smtp.mailfrom=treblig.org;
	dkim=pass header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=IGmt5SR0;
	arc=none smtp.remote-ip=46.235.229.95
Received: from mx.treblig.org (mx.treblig.org [46.235.229.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5300606A31F
	for <linux-m68k@lists.linux-m68k.org>; Fri,  1 Jan 2027 02:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5300606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=treblig.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=treblig.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=IGmt5SR0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
	; s=bytemarkmx; h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
	:Subject; bh=gtBPno9yt9hvJ49E14gm/ReDHaxh5S6l04Ja/B35d4k=; b=IGmt5SR04SCoiK++
	aJjLEkSuUqXyHw5Ls6RJ0pXBHhFYTTnhHgJWftxU4HPQEP+JKoFLJccONcBzj168YCX5tI5x6mtDD
	Z6H8jgqTXGDA53jNzs0ViwMLLFOTQWiGkzTSJtBW1FKR9bgh0UzaDFtoHKDq3a2FjcbV7hS+w6X4F
	AoWiPBwt0BZPfozdX9PJN81G/BqUR2x3xfODWNNkn8O9VFB0JNMf/nVWkwlSYvLT+OwWkk9ntfF6G
	W/4DhuyM6DK28LblcsHwGR/TRP4t5PSpbrQGZc8c9nbUYhwBrIG3bzVCxJ3RggUOBn6qb3dxO+Vsl
	wZAopye9UiByAsazSQ==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
	(envelope-from <dg@treblig.org>)
	id 1xjRxE-00000000Jid-2yR6;
	Fri, 01 Jan 2027 02:01:16 +0000
Date: Fri, 1 Jan 2027 02:01:16 +0000
From: "Dr. David Alan Gilbert" <linux@treblig.org>
To: Daniel Palmer <daniel@0x0f.com>
Cc: David Laight <david.laight.linux@gmail.com>, sammy@sammy.net,
	geert@linux-m68k.org, linux-m68k@lists.linux-m68k.org
Subject: Re: [PATCH 0/2] Make sun3 work again.
Message-ID: <azcI7LMHanTFSuX9@gallifrey>
References: <20260924111851.3501100-1-daniel@0x0f.com>
 <azWiibkZHDtSAlSe@gallifrey>
 <20261231111407.075434c2@pumpkin>
 <CAFr9PXkKKh8AJSwNBHAZFPWHjchyCvWnx48Bz9hZChBw45BBwA@mail.gmail.com>
 <azbxpNJun9jDHC28@gallifrey>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <azbxpNJun9jDHC28@gallifrey>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.123+deb13-amd64 (x86_64)
X-Uptime: 01:57:54 up 1 day,  7:34,  3 users,  load average: 0.00, 0.00, 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)

* Dr. David Alan Gilbert (linux@treblig.org) wrote:
> * Daniel Palmer (daniel@0x0f.com) wrote:
> > Hi David and David
> > 
> > There is a messy branch here with a bunch of stuff the bot has found:
> > https://github.com/fifteenhex/linux/tree/intern-sun3x-linux-20261231
> > Maybe there is some stuff worth having there. At least some hints on
> > getting things working.
> 
> Thanks!
> 
> > On Thu, 31 Dec 2026 at 20:14, David Laight <david.laight.linux@gmail.com> wrote:
> > 
> > > Maybe its time to get my one working again (IIR has the colour graphics
> > > and I might still have the monitor).
> > 
> > If you get it working in the next few hours we can officially say the
> > linux sun3 user base has massively grown in 2026 ;).
> 
> I'm currently fighting with an error -12 - which I think is out of memory,
> (even when trying to run a busybox-static); so I'm out of time in my UTC year;
> Happy new year.

OK, so I think my current problem is that while Sun3's TASK_SIZE is 0x0E000000UL
The current debian userland binaries start at 0x80000000:
  Program Header:
    LOAD off    0x00000000 vaddr 0x80000000 paddr 0x80000000 align 2**13
         filesz 0x0019f560 memsz 0x0019f560 flags r-x
    LOAD off    0x0019fa08 vaddr 0x801a1a08 paddr 0x801a1a08 align 2**13
         filesz 0x000055bc memsz 0x000094e8 flags rw-

and __get_unmapped_area gets upset.
Hmph.
I guess it's time to start building some userland stuff (anyone know
of a distro that builds lower?)

Dave

> 
> Dave
> 
> > Daniel
> -- 
>  -----Open up your eyes, open up your mind, open up your code -------   
> / Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
> \        dave @ treblig.org |                               | In Hex /
>  \ _________________________|_____ http://www.treblig.org   |_______/
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/
