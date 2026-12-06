Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583597;
	b=unHcdyWYFp/m/F2xxmfI1YBfsiCpdaX/7ITEtQt6SSRM/KBEOOoT7dLTH4e8kKEZb0Zv
	 kKIcCVvAE4JfLxXP6vY+nFVilKma+FbJdBc7nPqkSDGCVc4RXJv57SoJA09vA9AfWztEe
	 bzCx1H7vKKpIx6qYtk6IkqvIiAf3ZIa/koPv0ZSF7oArc4ln4wpcGfPLAkTOyakPVtVOf
	 jnQOexFyPQXoS2mIDSdqUlKCvtqxBuRgiO/nvdIGzVHUR8LER9tKkOflyLDHD5UmXoa4x
	 ro53JtWDmFFg74BOT/aOonJlig6qnZaM3G9W7KwbUNJC7WV020VQdJYSHjN3e7foVvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583597;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=SmeAIb3HmkeY3cLK3qw7ZWgTFPVqKpIeuiD9IFULXpI=;
	b=moz66zvkri/LuZha7PUpwaH2xp42Pyno5gLOOM8E7ZEwr3+iCD0zSM3UX7toVV5KkSRy
	 ZyXtAfiid7ErU/+AtcCUBoUOABUVvaTRAqg/zj9KPU1QeJwQTGxuWcxK11TWjEhwiRGf9
	 Hbuoz8OF6TXuKBSKSgZ+mBY4bsaBBImk4GnLiS+Y7Z0MFqQqaJW7aahDhlJbYxmMRE64J
	 ixGTEN4k/yG7gdzl5TX9n2r7z98J/reZvPHHgL5iYI8vqIBJJMIcoU6o7qyteDmmDsOi6
	 YMypkDp5W3RXZ+IAM9jNbmjEVbJouH7oJN7dskvj6m9Uc2FLYUe1ekmz5+5Iu4QC+4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="aVUDR+/u";
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F37606A6BA
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 18:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F37606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aVUDR+/u
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 7C4DD1380200;
	Sun,  6 Dec 2026 13:59:55 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Sun, 06 Dec 2026 13:59:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796583595; x=
	1796587195; bh=SmeAIb3HmkeY3cLK3qw7ZWgTFPVqKpIeuiD9IFULXpI=; b=a
	VUDR+/uG05JXL0Zbi/pLCfJ4SUoDhLHVIor7Wm78HdNKPHVGwYtVmiF6aK7W7vhx
	8bS2lyIboPLigoBGL5p3WUHaLviwUk61pr0W39cvjp5jqqKA2UwiFBVbcmm2P4n4
	el0bzqN8GskyUIwpmCu0KuHZmNZtrs8/0Xd/QMZWOWXIqbae8qs0zWYVOA1mbABS
	AdBsGhh1MIX+KimZ5VfhFTvpo2TeuEDKJ3mAkhLxQfVk6EtJOnPOUGJ1/EB+FlJP
	ud/H1zOPPbXVuphO+5WZgYVHNmzwcBWM/mmz/F9cuv0uEeR6oA3acDQY3ioHXsBL
	aLhtBBfhhCnotQUTgUr7w==
X-ME-Sender: <xms:p7AVa4ZO9YTIiWbHb9PMIW_97CLOBbK4n8TO7xRJGfdmzIdFJQHu7g>
    <xme:p7AVa-OmFXQWs0hJcBNWMjo6HmLiOgPEzbySrMWvewnyAy1oT9ZD0FZ69TYbZwY0x
    81qZhhknUivH6O0HGB8bFDfH8aODCK9GcK8dGHBZOSS_4Peax656w>
X-ME-Proxy-Cause: dmFkZTEiQmTcJzo4dVqS9k5ITfZCq0LAS41hBlQPuHFbSZa2cRibeQD3Nk9RsLK1BfKPrO
    uBuEz93y5yDbdRect6swrE7/bFkZh8EZwvpciIAUWSnlHSGzBFdlK1OJE+X3c+t9ggpv95
    kxTx7/ign1lOVtZw7Zmuq8fihIfMINEc6R24FzmxRADDTGZwcENdAEFZ3aU6fwpTKgloB0
    lbQMmNV6Eiyj50Q2Fb+vvf6qS+HvauFYLuhT1jn3ZTS6tj/ntIXUTi/UrVpz0H1cICcaGa
    SMfx7y2CShkW8lHcTirZ8ClxjymNB58MBaiiIjQTQu6gHIUfdX+fd3RZTp9U4JdoP+wqN5
    jTYMLEgDotPXUZ5NYPACmAAsDOzuKVOt/8Bac4feN8VJ2kOpW0jRZi3xlj7PEOnKfU28lS
    IBumXevhHLvEW66QtzMCMOWd4vvDD5U7p67wG5OfLV1PvTenF+eHef85PX3rUja5537nNS
    rqonCz+WXpg2QCRMei+RMAGmGEk+tL24xKCDZ/OixUlgxjSQxsi6LP/HoJVFo0b/Q1Ebk0
    65GyDRyzzZNI9SlW0iVPTZhUsNL+mb/xF7ecp1JKmsLyS/7uvudHHtRsI+RlsHeiPuDcri
    0YwmBDpQJW4OCZXMPs0qpY976JV3DTISHeCitxa2icSt7SnXMQ7tniAnpisQ
X-ME-Proxy: <xmx:qbAVa1m9pk6vm9K_zlplNR3p11-eaBG7473Ktz5wEuR3L1Jr41qnOw>
    <xmx:qbAVa5zuJAta2D5ZyBFrub9lpgj1Eop464S_ED9B09DeJILuLAzdxw>
    <xmx:qbAVa3MII4OOsGYN17TEs2Tv84BRRoH5jN_Peaxo8UMcXfaxzjTjrA>
    <xmx:qbAVa1os98oTqzlXhwlLZ9qKmpsE1XtKTtBxaSHnyPck88to7EmK3A>
    <xmx:qrAVa_Uz9y_-Kbosq9Ne_a0LxPzVF1_4xSan-jJBaT9NPr4WSovAaWRP>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 89446F8009C; Sun,  6 Dec 2026 13:59:51 -0500 (EST)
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
X-ThreadId: AmpOmyr6eVJw
Date: Sun, 06 Dec 2026 19:59:31 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Daniel Palmer" <daniel@0x0f.com>
Cc: linux-kernel@vger.kernel.org, "Arnd Bergmann" <arnd@arndb.de>,
 gerg@linux-m68k.org, linux-m68k@lists.linux-m68k.org
Message-Id: <2f1628fc-882a-4c8e-8cc5-4099b5007923@app.fastmail.com>
In-Reply-To: <20261125014737.2421722-1-daniel@0x0f.com>
References: <20261125014737.2421722-1-daniel@0x0f.com>
Subject: Re: [PATCH v2] m68k: Define the m68k-specific syscalls with SYSCALL_DEFINE
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Nov 25, 2026, at 02:47, Daniel Palmer wrote:
> On m68k a syscall handler's stack arguments are the user's registers
> saved in pt_regs, and RESTORE_ALL reloads them on the way out. The C
> ABI lets a function reuse its incoming argument slots, so anything the
> handler writes there ends up in user space. SYSCALL_DEFINEn() stops
> the compiler doing that with asmlinkage_protect(), but sys_mmap2() and
> the other m68k-specific syscalls are plain asmlinkage functions.
>
> With GCC 16 and a kernel built with -O2, sys_mmap2() becomes a tail
> call to ksys_mmap_pgoff(), which builds its call to vm_mmap_pgoff() by
> shifting its arguments up one slot in place. User space gets d2-d5
> back holding addr/len/prot/flags.
>
> This issue was noticed in nolibc programs that are using mmap() and
> I initially thought nolibc's m68k support was to blame.
>
> Define sys_mmap2(), sys_cacheflush(), sys_atomic_cmpxchg_32() and
> sys_set_thread_area() with SYSCALL_DEFINEn() so their arguments are
> protected, and make their prototypes in asm/syscalls.h return long to
> match. sys_atomic_cmpxchg_32() gets an additional small logic change
> to fix how it gets pt_regs as the hack it currently uses is no longer
> valid since its code is wrapped in an outer function by
> __SYSCALL_DEFINEx().
>
> For consistency sys_getpagesize(), sys_get_thread_area() and
> sys_atomic_barrier() get SYSCALL_DEFINE0() even though they don't
> technically need it. The generated code doesn't change.
>
> Fixes: a90f590a1bee ("mm: add ksys_mmap_pgoff() helper; remove 
> in-kernel calls to sys_mmap_pgoff()")
> Reviewed-by: Arnd Bergmann <arnd@arndb.de>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>
> ---
>
> v2:
> - Added a fix to sys_atomic_cmpxchg_32() highlighted by sashiko.
> - Converted the argumentless ones too as suggested by Arnd, I considered making
>   this a second commit but that felt like adding two extra emails for something
>   that looks fine squashed into this patch. I assumed Arnd's reviewed-by would
>   carry over so kept it. Shout at me if thats not ok :).
> - Follow up work: It looks like the same lump of code for sys_getpagesize() is
>   in multiple arches, I might send some patches to deduplicate that later.

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
