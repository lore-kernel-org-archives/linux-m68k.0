Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.235.229.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718669;
	b=bQ36ACnRCBNYT6HP8fovHUm9MbQn5SLQ93tTOpcbCBJhrvfwr7L5XtMGsyArgZsB6cGa
	 MFEQDj/kBj95rhMcKXNRB3d64r/6wmJ0mVhGxWg/mRn2WuIX9xsntJdpzWO0jLAv4M1DJ
	 aA7AteSwxJfldxUE0H/TeLidOL72V0gZMnRcsI1hUZMPNh0dwP5wGPyCUZmQtucW0hj+X
	 zvA4vASgjEAMCQlNII80V9suWCogFjNVnruYeDlH+Yi3eoKppZFXDejAzGreTuObvFCL2
	 mnZgwz72IhnoyAe+0Gb1k5x1J5SW/IKe2vgxMQG0c+vQxNXdq0eBFRXvbk41EJz6n9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718669;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Chocolate:X-Operating-System:X-Uptime:User-Agent;
	bh=swGRmYzi6CgHD/NsZ1dIDUHvUZUa9eiC8BzA8Fxehm4=;
	b=QHZmWtkFs1sRKv9gCg24fm3dZPabTjNUPkbbfR+Dxl3GNYMYCI8b82ud/l9cR6tX5iaG
	 LMfWCuYiPCFThVYFOqaxNN09yfjB15yFYR3SUchZO0wCCB0sZkGNnch0yAQxVddbCe5pG
	 rWOzLAh54YKwmkTIwJxP5sPlS/CKSPEqn0TrcWq9VrUduvBjCizg8kpKgWM4z5qiniiEO
	 lDC7Amg90z6Q1XB2jwHagmvSKB5QE7C95RFvpqcEyn1DGndZewROJt9PlZuiZs4/lAZUA
	 gcUOZSksEWwSd44vjXXjFp1MQkhHfe0qbtuChxmDsIYJqG/kTKv47DzmoZrNPjwil/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=treblig.org;
	spf=pass smtp.mailfrom=treblig.org;
	dkim=pass header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=qQEmFY8X;
	arc=none smtp.remote-ip=46.235.229.95
Received: from mx.treblig.org (mx.treblig.org [46.235.229.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92E6606A31F
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 12:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A92E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=treblig.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=treblig.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=qQEmFY8X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
	; s=bytemarkmx; h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
	:Subject; bh=swGRmYzi6CgHD/NsZ1dIDUHvUZUa9eiC8BzA8Fxehm4=; b=qQEmFY8X5fRL7pig
	t0l54i+02K30N1RErVCDmozNe9hX2hurwQkwZ/I4uG1ChgpIZoF9XSqQLZ+E6TcrBBory1jMYut4G
	ziHaXVEnkf2uVeO7JasygKYkvn9tAc4bTo/ntqhyiGEYTzwBTFoorEzj4fjveYd3IQO4KIk7LIVv4
	aVvkkM6VIy7SgRVwRUWlleLI+9GEOisuM+zVHoANPgYRH2mq7Dsp1ul0g7xXq04nw6gqveCMWJHL8
	G+Kp//fKmFPL4qXRV8qwmyVyv2MU2eH2mkoTasNFbqAgAqyIgWqHqZzyIybN1I+Mg3yj9V3AAjJQF
	5KQgw5NxpZeI6x3ozQ==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
	(envelope-from <dg@treblig.org>)
	id 1xjEtN-00000000CDE-1K6v;
	Thu, 31 Dec 2026 12:04:25 +0000
Date: Thu, 31 Dec 2026 12:04:25 +0000
From: "Dr. David Alan Gilbert" <linux@treblig.org>
To: David Laight <david.laight.linux@gmail.com>
Cc: Daniel Palmer <daniel@0x0f.com>, sammy@sammy.net, geert@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org
Subject: Re: [PATCH 0/2] Make sun3 work again.
Message-ID: <azZEydPxKz1vjJlT@gallifrey>
References: <20260924111851.3501100-1-daniel@0x0f.com>
 <azWiibkZHDtSAlSe@gallifrey>
 <20261231111407.075434c2@pumpkin>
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
In-Reply-To: <20261231111407.075434c2@pumpkin>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.123+deb13-amd64 (x86_64)
X-Uptime: 12:02:44 up 17:39,  2 users,  load average: 0.00, 0.00, 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)

* David Laight (david.laight.linux@gmail.com) wrote:
> On Thu, 31 Dec 2026 00:32:09 +0000
> "Dr. David Alan Gilbert" <linux@treblig.org> wrote:
> 
> > * Daniel Palmer (daniel@0x0f.com) wrote:
> > 
> > Hi Daniel,
> > 
> > > Short version: Have a QEMU fork that can emulate all of the supported
> > > m68k machines via the magic of LLM. LLM also fixed the ones that had
> > > bit rotten. This series makes sun3 work again. Commits are cleaned
> > > up but I have intentially left most of the comments intact as the LLM
> > > debugged it not me.  
> > 
> > Nice! I've just booted this on one of my real Sun 3/60s (log at bottom).
> > So,
> 
> Maybe its time to get my one working again (IIR has the colour graphics
> and I might still have the monitor).

Oh I threw the monitor years ago; but the colour graphics works fine
on a VGA monitor.

> Trouble is it doesn't have a PSU, I blew it up trying to get NetBSD to netboot
> a few years back.
> The 'magic smoke' escaped from the main power FET (open circuit), the part
> number didn't seem right for the UK's 240V (+10%) mains voltage.

Mine was the older version with the voltage select; it took a while to
get working after fighting the PSU; see https://www.treblig.org/refurb/sun3/

> I've never got around to wiring up an AT PSU (an old one designed to deliver
> all its power at 5V, not 12V).
> 
> David

Dave

-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/
