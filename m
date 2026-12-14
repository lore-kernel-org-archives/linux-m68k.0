Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241765;
	b=j1p1yGRseZYyCr1oMEYA5q4/a4UJtL9zcaisz0Pw+mK4+gZKG59ZY3oT71haOAydEagZ
	 s2X+EeQkQycRD96bzCtOXVt4Zoj18yXAHi7fWHKswq83TtDZFN+1mErHZ/11eo9ll7M5q
	 CaB0SO9aeKcQwLoiD6snU3Ugafb5S6e0oeZmYseRgqtrRpEEe4eidt065sFq8t8siBfwI
	 PCl9hzNF/ynSYAJKEDO8gdlS4ISYF31rcMAIXeGxGXmtf5oUpztUovu24ifBwbLw5Cx9Y
	 9xx89y7KIHliK0E09Cecxz0FJm4JM4ZfnqhR0pORgPdi5tO5adXarLAU5JOUMbJoqJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241765;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=HEZhw8sma1zV9v6M+/8wZPbl77Zx9m9hAE4wg01Bl1E=;
	b=peIElB5VVdzhonu050j/r95+uRMUnkduxY/3cFB1Nzs8WQ2P9sZkiJ8x0Vuj0fDCfcmt
	 v1p34s5A0HrJZJv2s97g/kyChOUDwqqlXeQd19xi7G1SwunkrzYazq0tOoqe1zhsqAnkj
	 sCPEEkczVkEAKDWBFMaMJjo3obM7DZ2V5OaM1POc8L7hJ5mCrGdHTaOTEGFW36Rx1Up7G
	 DSe8CX9P41AByvi9Ulz3McvmImeW0D5/RDDnpNT1BdFBOmTHIhOZHKzjIgyZF97WExgcq
	 8RR+OGWy8xjvfg4ZiGg30uAAPpVlEMhESQpcfB846FX4gS7k3Bt3AI9qtSdHtiQz4ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DwpTfi94;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64E7606A327
	for <linux-m68k@lists.linux-m68k.org>; Mon, 14 Dec 2026 09:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64E7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DwpTfi94
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 76259138023E;
	Mon, 14 Dec 2026 04:49:23 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 04:49:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797241763; x=
	1797245363; bh=HEZhw8sma1zV9v6M+/8wZPbl77Zx9m9hAE4wg01Bl1E=; b=D
	wpTfi94X/9LIO/zy1X3wbzFbVorv+xNlxe1ifKh1WkMZXxojxW+5YvzYu6DNXuAL
	EOyL/FGDqzHHVeP+Cw7p5yIUH4f98sJ9NSG8A4cMfJ46WnKBvOV6GinJOtsz4Jdb
	/pNOa86SB22KdkH2t0inHNowfICLjHoJnaKKnju9A3bokQo+pUgC8Sm/1GA4qgU0
	TQ6bs4eQHUuTg8m2FUbOWASnsMFei8yCm5wSEW1QpcE7WbMcwq0JYKo+gSWLC1UZ
	qc2p0/ingwd9uGWKV0du9hc7njPjuIDWKjTdu/v3Me2TxoZCZfU/ZlDI3PbVBh7D
	H8GV0PSgmWaM1t0X7sZtQ==
X-ME-Sender: <xms:n7sfa3c4Zeh2OwnumJCuGLbYMa7UmYn6WYDGEOR2S2TKFfb8HTDEsA>
    <xme:n7sfa4DIFv-ozGqQN2zLmArSts-9OY-XWhJaUNrd50ulam3RHDleIqGRS4E1hdJkC
    3-0hrqQoSgfuePH8I8Kb0bqdwzldAk_7Q9vWJf_wCfahhcfwk05-VuKOg>
X-ME-Proxy-Cause: dmFkZTEpEPXAtSjeTrXg5fFTTHpS3dqybqz4LCOPX9hZyrL9vUTqAo4WSQGTbS80PHZ2i2
    78PcVWK4pt/Bv5V0t/tZ8Bq9ZpfsPMbUSFNTl2ZtuXUOV1FcRJMOW/9LmCdOkm97aFLHRo
    8HnwR/oq+GEc/v9VPdmNP0VnWOa0ue0S6QYOyOdArz/885VXxg7VcZAIbn0RAgIn/q4s6+
    xOvHLzM8Nbc9sGXXQ1/F9hJQaNtys9uzqjhy3EGesDnNB6LH7EHWNo7gnek3eEDm6w/uv2
    ei7XM4yO9CvVe28oJG10p48t69G6AmnUt0lDqam6aQsR2TWhbUf+7rafLg1RokDsC+dnOF
    DnSr6RM1qV1YOH7tfm/F4ooR8SZ32RRWvK26NNDa2XdhNWv6onBEC1oRXCNmbjBp310s/D
    GWikYbYNxviMM68xYm7/W9VuSQykeGEuxr3E9ISR+/FQyj2P7lKE4xQftC2nW/ZOCCdeku
    NHDDDUfa45XmdkNAR0RqhFtTCTH9TnCFKVIhivvdh6ZgQgIjMIcXnglfPpZfhMWsT1RZWY
    2hznAcBjrtGHKbBv+hVRVSfIKJlR3KQSd3APnecVU4RiOzIlOJJhgPj5tyeeY8YpPstP0D
    VTugojRtzNCPDzrbJxaGDoNtiIfgVIsUs8oLXaJhrGblsIjXZi/+ayiAfulQ
X-ME-Proxy: <xmx:obsfa4_MhW-hQdjXLur38FnqaPHh6g4xZ98XEB6HKrWp3bishkajBA>
    <xmx:obsfa7qxxNbZG5O2KOi_NWb09D6AH3tRL7HVxLySRgCdILtu5GkFuA>
    <xmx:obsfa9A-7VqyhRy4LScFYo5kHKbdz1lP7XplKbg8t9wRKraCug0T4w>
    <xmx:obsfa9yiACSxRuFzbYzodWpzAAZxuJfg0AcLMbZM07JHsL972xPKuw>
    <xmx:orsfa4-pV6Lp0cNMfOj-3JJpdVWUjqta_bz9XpoUgl_9B-JoB2GltTH1>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id DDBDCF8009E; Mon, 14 Dec 2026 04:49:19 -0500 (EST)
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
X-ThreadId: As-CI54s9nPR
Date: Mon, 14 Dec 2026 10:48:59 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Daniel Palmer" <daniel@0x0f.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org,
 "Kuan-Wei Chiu" <visitorckw@gmail.com>,
 "Michael Schmitz" <schmitzmic@gmail.com>, "Yiqi Sun" <sunyiqixm@gmail.com>
Message-Id: <f657eef5-5f4f-4563-892e-c966181ca7b4@app.fastmail.com>
In-Reply-To: <20261212021124.3869518-1-daniel@0x0f.com>
References: <20261212021124.3869518-1-daniel@0x0f.com>
Subject: Re: [PATCH] m68k: Fetch all six syscall arguments in syscall_get_arguments()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Daniel,

Thanks for your patch!

s/Fetch/Handle/
s/get/[gs]et/

On Sat, Dec 12, 2026, at 03:11, Daniel Palmer wrote:
> syscall_get_arguments() is meant to return the six arguments of the
> system call, the first in args[0].  The m68k version puts the syscall
> number (orig_d0) in args[0] and the first five arguments in args[1..5],
> so a seccomp filter sees every argument one slot late and never sees the
> sixth: a filter checking seccomp_data.args[0] gets the syscall number.
>
> This turned up while testing the m68k BPF JIT: a seccomp filter
> matching kill()'s pid in seccomp_data.args[0] never matched, and the
> pid was in args[1].  A filter that requires all six arguments to hold
> known values fails without this change.
>
> Fix up the order in which the arguments are copied to/from registers.
>
> Fixes: 6baaade15594 ("m68k: Add kernel seccomp support")
> Reported-by: Yiqi Sun <sunyiqixm@gmail.com>
> Link: https://lore.kernel.org/20260529094023.1428008-1-sunyiqixm@gmail.com
> Suggested-by: Kuan-Wei Chiu <visitorckw@gmail.com>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5 with the above fixed.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
