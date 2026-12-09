Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820641;
	b=Vt5jwsSVZdwiEqnRYGJZmqLa+lnchTkoZREMA5+jydWGmEqrVZU/pnO+eHBLDRLf5MjL
	 py0cTvs43606MvZZe5P+A8ttWmhwkLy4zkBerBDGC/SbZolJhEaZJr9n5S095w6dAds0h
	 YIoOngM95vM/jejqg3wHSrWN1usETcw7oYPJ0aFzoCUDelw8zfCTqyr0phK94H6ppkM+C
	 fRjieGu6Qpvv0LxL4LvO2Jpe5Q7YPokjldhMu4CgiPI8cDO7Rhuav+6epqxzslYnNxeN4
	 L727ZiSWfSOuRs9hCv0Hg/UgZd8M8YTIAGOakcPhBmMJnksGa9HgyxoLVvCsXROzmxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820641;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=6LoxHFcE7PdHq0BcsqssctDKXtbmkhCossaj52nLEIw=;
	b=HixfKj9rnmHO9jbXu3ynlsYd4R0uCywoHibKbcmcIhrZ+GYicOCskUg90jHhjt5m4dtj
	 VeGRxck88MxuWiVQeoymMOX3HlGKH4Kr/F4phWHF6gENr+tNzYbqxk23a2QMTwnHsY+wa
	 pew90GeEapEnONt9Xue+VwTiPg5kFIq59Lxw7uiHQgnFSAyO4cYgykDi/gXo2c/yq6atu
	 0HjztkUriJNFQ6j1ZNlbOZSNsuu5PYNarnw4vPkj7TS9SJgdiyLoL/8u83INHQKouBr6C
	 4+7TZcTgr6wE23T++9mVRCkye+IjuUbREnScNDUAO6X6kMH44UTZa2UH59Z6P5RyvBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=viutmFLi;
	arc=none smtp.remote-ip=202.12.124.137
Received: from flow-b2-smtp.messagingengine.com (flow-b2-smtp.messagingengine.com [202.12.124.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D004F606A68E
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 12:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D004F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=viutmFLi
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 51E021300DA2;
	Wed,  9 Dec 2026 07:50:39 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 09 Dec 2026 07:50:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796820638; x=
	1796824238; bh=6LoxHFcE7PdHq0BcsqssctDKXtbmkhCossaj52nLEIw=; b=v
	iutmFLioG5jVl90ySago6FDMLab1wIXGvrMPIQ3LC099YVjbGJNiVEeSk6H1LDHI
	xbL2v07Mg8SqRL/aaCRDP/Y9ZoNhki5saEGXnFNR0kHw/RqDRAlTK5bbF3vN4r28
	maLV/Xr206vrQnXxIKiWG70V1Rj2M47h8h5Dw+FNUC1omwyzRY9eo4eR79mE8HUN
	t6hX1WooW8X/Z0ZAN42ok19BAo0BVWoNxRO7EqE8POfZ1sMfIGHBmkV8/WwlnjWe
	voK05Hq+dxwdkiEraYIyCM5n7Q7hRe6C1yUcRnGd+9WC/pVMHdy5716NnfpEKcaX
	q2Oqg0dQC2QP2KfjfLP/Q==
X-ME-Sender: <xms:m04Za3udZofKjmuwskfet0TWPSQUfU63wW-HOTfz2azIydk-nnv5OA>
    <xme:m04ZazRjIItNRt4iDA8bq510SM1h2_lsvzC_eBqx1wCbs72Tobf3vTx68KYYQxe-v
    tyUMMZt3ezD3ZbsJcVIdXxfMHZblypq8bXIWjuhbE4RMh6fy7Z8g5I>
X-ME-Proxy-Cause: dmFkZTGd6bRW6ZsrTmr0NbkkFgvwPEmeROf+lqa2htKsGL3g7RB6M5c80JnOunoUny1umr
    mmDxtm95THCit4niv+mfUtT8Drmylrh13nJSvFHBwZ7/YDHhqhM34+uwZs/aETFZx6qg6a
    drp1r1h+Nbl4krwtNzbwf4ZohBGk3D/taar9I/25LFFyTBzG7XU7lE/B/2ELO/dNZoDBNq
    1xJBpjXLNK9lhFdPttmOoDIN0WB7Eaz5c+Het07r3zvgAx+I65AeCt1doLdp74zIGwya4k
    VyKjhhNocsodcWYBNldF3GIQNjgbd2+2reZ3ETcaJq7RDjuSTlI/QmABkh4YLpV+9BlAjS
    SfAgOyUU3ChePrOCHhk7OCpQuTU4uV1hA3QiENznD1feJgmfDALd+BX5G8lG3/oYLfKWZa
    q+uqBehNmFM/ha3k8WkF13Ua20UdgpZI/Xo4Li/izit0ozQbrwQGHLGCzmjAAZmNe8KZht
    aykb9iZNejMuVkfwm5lCR0EZHnOknWLwzSNxlpOPwmI/aN8A+VQ3DC8RdlMUw/BDwox3sD
    LIGuejIKaowakaTr4H+C9U6Ol/VdTVpDKiIZY7dA4kmBvZjpuc19zOGydEtWOGJoaxKi/L
    L/Y1T8aNzxfaLAlFKGHXM1lQ+3NTwZie0zMzIccQeIZFsX3Ydm/zl7QLXrhw
X-ME-Proxy: <xmx:nE4Za7N155UB9--ayF4fiiG52vuLSa7Xpoe6hji9O7sJ_JPTtokxBA>
    <xmx:nE4Zaw4OgBGV3nFhg6vnnziVbgAV7-KkqfA7VFuQYlRbUAf6OEWfLQ>
    <xmx:nE4Za5QGF6dzVxKDgOKBgHXzKUPSS08gjbTWiBoUmRhLEgTdX-aj6g>
    <xmx:nE4Za1DJ9DueGcOHKfIvIDtNNLFhpB7Oan0Axn9KGkhNdzin-m8msw>
    <xmx:nk4Za5NWagcw77t8CuGn2hR2AZdEZ4Xq1QZYh6OwGOooJBk370n5fo_I>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 52630F8009C; Wed,  9 Dec 2026 07:50:35 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ArMyTa5HppoN
Date: Wed, 09 Dec 2026 13:50:14 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Daniel Palmer" <daniel@0x0f.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org,
 visitorckw@gmail.com, "Michael Schmitz" <schmitzmic@gmail.com>,
 "Yiqi Sun" <sunyiqixm@gmail.com>
Message-Id: <4d41ae91-9ee8-409d-ac22-3387a6a3712b@app.fastmail.com>
In-Reply-To: <20261209094848.3559699-1-daniel@0x0f.com>
References: <20261209094848.3559699-1-daniel@0x0f.com>
Subject: Re: [RFC PATCH][SLOP] m68k: Fetch all six syscall arguments in
 syscall_get_arguments()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Daniel,

On Wed, Dec 9, 2026, at 10:48, Daniel Palmer wrote:
> syscall_get_arguments() is meant to return the six arguments of the
> system call, the first in args[0].  The m68k version puts the syscall
> number (orig_d0) in args[0] and the first five arguments in args[1..5],
> so a seccomp filter sees every argument one slot late and never sees the
> sixth: a filter checking seccomp_data.args[0] gets the syscall number.
>
> This turned up while testing the m68k BPF JIT: a seccomp filter
> matching kill()'s pid in seccomp_data.args[0] never matched, and the
> pid was in args[1].  A filter that requires all six arguments to hold
> known values fails without this change and passes with it on an
> MVME147 (68030), an A4000 (68060) and QEMU's virt machine.
>
> The arguments are in d1-d5 and a0, which follow each other in pt_regs,
> so copy all six. syscall_set_arguments() has the same layout in
> reverse; nothing calls it on m68k yet (PTRACE_SET_SYSCALL_INFO needs
> HAVE_ARCH_TRACEHOOK), but fix it to match.
>
> Fixes: 6baaade15594 ("m68k: Add kernel seccomp support")
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Thanks for your patch!

> ** The commit message and patch are 100% LLM generated **
>
> My setup was testing Kuan-Wei's m68k BPF JIT on all of the
> m68k machines it has access to and found this.
>
> I sort of understand what its saying but then I'm not sure
> how it was working up until now?

Looks like people sort-of found out, and submitted a partial fix,
but never followed up with requested changes,
https://lore.kernel.org/20260529094023.1428008-1-sunyiqixm@gmail.com

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
