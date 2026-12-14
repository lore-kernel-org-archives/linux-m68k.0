Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242033;
	b=Clt2db+flVS1+NFrRWrtAn7umGmY+C/D7ezbGnymYjaGuOMP+x697GuRc/9pNrNOqg4G
	 JkGN31TgIJjnyVX767jCgxPwnKpgcHpIzw/7cD91I+ea7GruiXU881YD5liVTQIzHx2KT
	 +3j0QairJF3JqyPjp4ESVgKZ1YbIA2y0HPAGAktYmSG7/knH5h5S2H/gPYTbztoRo8G5n
	 eWtIQMCq8RRq3DFzMCfeT47ghGdt+e6lxVgeSXS1/qJC/brTH7xH4Tl8FPKGjieuAifMG
	 Z/w7ex2q4al0vyRz+ebgjKPA16EHIiResasQ+Vho+tbkwKV2mrOJz2a1RoQP3i+6EYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242033;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=+QhkP1e5k/ORnRKL7nI9hc6/scpMSRa62nudHv0pCWQ=;
	b=Gp1E5lctFcFxETWepckpxsdv+W0zrVlcLxz6fWsI9HlwqV2p44rvXuWdh3oFVmQQC3Y/
	 K4FMvyzIFCmEHdiGU7I5mNcx2d3hkbp6j0G6k3DlIR0pOe1jOiGyxIzRPzAKnsZHlwxcD
	 74uzJ+vMr8sAZDSBtrAleKk5NhJf+Fg13n0wbPuf+W29ZeNW7Lk1oOYUFAy88b9CPKHXM
	 yt5tTf57DuwsTtO6f0q0zFjQwBPcuoXmCq40N7B5K9XD9JnUlQgR3TvoXgo4vOtI59n65
	 zxoJKaukY7ui91UIPtXCB8Zq6dQ9gWHlcQzqx/3HC5GluMQ5myhqeSAKF3Y4W2eXWzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZQ7+u4aN;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E7B606A31D
	for <linux-m68k@lists.linux-m68k.org>; Mon, 14 Dec 2026 09:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZQ7+u4aN
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id C558E13801BC;
	Mon, 14 Dec 2026 04:53:51 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 04:53:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797242031; x=
	1797245631; bh=+QhkP1e5k/ORnRKL7nI9hc6/scpMSRa62nudHv0pCWQ=; b=Z
	Q7+u4aNuE4HoSdrixNgb5YAXt+uOgEgfEAMDkM76jhHdW0fMEZkN1aQoYU1thHrO
	vYNGcPQ2X5X7kHSwmu5VSY7ex7Tx7Sh1DsRYh6tsepCGAoCburQAOsJV8VlcTgYb
	kX+ZS1MtRcTyEq43lhPcMopzPHmddMkVGRVNcJdbXCiDmKkZwWiMfry2YMQE/fTh
	yl78lj6bRfNAXnD4gXH/MdvLclHduK8fx5VARtxmhKcDqsgTrYaw94nJzjnn8hKD
	51C564dyS0QyzhzSWUj/RYPHILIYvEB/uZccj8xxJf2RL3FjneGzzQCzw6UCAuOX
	CXzzPu4LVn7e0i+vVktzg==
X-ME-Sender: <xms:rbwfa7Y-t1Y7rKsFPnar7JkpZiTqEm8ImWMG_YL8RBIMgYDpikFRZQ>
    <xme:rbwfa1MLtA2IyUeZN3KospJ_lca9GOMXlAJWAxNxtFqMG8aI2_dHBWNGA0QFUO31R
    pp039d6MrApEO_TBW0QZqy4fGBl01L4vOvt8TJ8lsPO-mDmvld1GIZC>
X-ME-Proxy-Cause: dmFkZTGMFlwV+V7fyJV+4afO9bm1uWJWfQpnl/3A4fYs0uOUNL9xcNQfAXsDeCc7DOzXRP
    uODsvxSj5ANJmm0pQruU1i63lXss6Xl+FlTGOjzShgjG+lPUgWvRHOdv1kemXdc7zHPgFH
    k4zpTNqyWMaoMOniNlX0IjfEKeWQhl1RmLYp3bsUkrepFlQ0d8iE2hC/ocBlisdeKfg6AH
    99wzElSWozr2HrmoPPXMZVRKt3hQg9F3/ICXBKKtzSUx7xsZaOMZcK/XMR4o/EBrbG0Ye2
    hmLFmD49wkfIH+XGwU64PUlOuMzXv1SUEt57gc1CgAIHbKjxb26+5OmgLSrymCtrP7C1sn
    sNG+ZegY01nt9zpYy/bDGE2mhL4qKZSHkPh/FEz8q4N66dAR7Gy6qAKcylj2CT4oet+X1S
    3aVnGec1eMKPEY5uLatNxY97CV+kLLC7C9xarABkfvUAod089RAjnZ4BsLOxv7Oees9F8A
    q9HG6MC8ryQ0ZHnGcmlryJf86I0QU/fcnuqhmI7Na3tQByc0asTSVY9V3sZ/WCs3e/s4Zn
    RBo+yxXQlNRrBfSOHroN8XV+YKYbd24v9IiMp3YVsdAVKOsALsZIRlfWsIaSyX5Iaigie+
    U5r6dDlCthWNN4Th0rsFV5pKKsAxLakKkFuaHBKp+9VZgNSw/NHktuZRUBew
X-ME-Proxy: <xmx:rrwfawyioZH7FdiP15_lBmlJtrZlkL8e9OBec_RSZlvC3factx1oUw>
    <xmx:rrwfayMPslpclaEU47vSq2QkcUCw6Zjy9c-QOzKR7XcZw_t97ljTgQ>
    <xmx:rrwfa0olH90H1NndFmy0yX88OnrX3aR1EawpTj4n17BDenHmBwn7ww>
    <xmx:rrwfazG3vvaASKHwt1Lk7dd7tT2wpTllrMLWwSSEL2o10Fga_8UO9g>
    <xmx:r7wfa7rhx7kwwvoMMKirbWwv10EAJ1vFrWSO8JJKxzPT2h42q1l-0BRI>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EC006F800A2; Mon, 14 Dec 2026 04:53:48 -0500 (EST)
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
X-ThreadId: AhJMfehbdbPZ
Date: Mon, 14 Dec 2026 10:53:28 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Daniel Palmer" <daniel@0x0f.com>
Cc: "Greg Ungerer" <gerg@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org, "Paolo Pisati" <p.pisati@gmail.com>
Message-Id: <ce188c3d-c257-4460-b0bc-08f5c0f63b1e@app.fastmail.com>
In-Reply-To: <20261210102644.3643649-3-daniel@0x0f.com>
References: <20261210102644.3643649-1-daniel@0x0f.com>
 <20261210102644.3643649-3-daniel@0x0f.com>
Subject: Re: [PATCH v2 2/4] m68k: Add and use defines for 68060 PCR register
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 11:26, Daniel Palmer wrote:
> Add some defines for the various bits in the 68060s
> PCR register and then remove the magic numbers in the
> places that use them.
>
> Tested-by: Paolo Pisati <p.pisati@gmail.com>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
