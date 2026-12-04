Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371322;
	b=YaU3S5LDNKzdTta+uP2q65JnxUlIqYTuxoOzl5KGEVk5YC4BL6XKvxc2J3/MOS6iTUNg
	 eWzn5BE4qFvHHCnN6x9fY9HJYrAzGHJeG45toXZ+wyUWqrrWCuVW27g6JR/qdz37ofa/U
	 /oNS7/CkKlXpBb7+8TR1g2mptL5i93DW05ccZfdEkAlyok65lrkJIwPhg4d0pRl/fccsb
	 2wJN6KSaOU8mw/OuU2/9ArXqJLZ5SQ2ughpl0qgP8dTpGxn6YXXvC27aPiodqu7oGfJDp
	 URiSmemuUjWPfqvy0GiyocaYVHs+Z2iEccbNABNqprpbnwZvQD7RB6my8il6FvfoQ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371322;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=6VGJ48O71ELVi/wa+3VysidB1AuVGiIdoPILypbSZko=;
	b=V1a4NAse0VC3jdBYjFI/BRQtYnA4jLb5S3gA/hOjOlmF0F88/wOM6swaP8DGz8u2OvL6
	 GCBeIZYN3lybZv8rs/EiTjj2syZX73Zy3HgVAu+bcRo93RpxUG8TOatJuU97ipjm6zxLe
	 8fkumXAIy0z6ojUL7WR0jZVD3ZhtWu6DGWqHlNlIb6kPVzgck5Dn8KLUVdmho5cIwDO6e
	 uq6nA6xmYf1ehSE4IKyQLPLsO/cJrrCqneKM+OyHJ31TVDOZxCGHaR2mECxXJgwwEmIwE
	 /Z73FGv/Y2YFmVqZEQrpIRFvR4ZuuNwaQrx/aHlZcAz8q3ZXh02QBtu+4pWMLyYrT6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rIbYVRku;
	arc=none smtp.remote-ip=103.168.172.140
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC1D606A32C
	for <linux-m68k@lists.linux-m68k.org>; Fri,  4 Dec 2026 08:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC1D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rIbYVRku
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 5B7A1138009B;
	Fri,  4 Dec 2026 03:02:00 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 03:02:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796371319; x=
	1796374919; bh=6VGJ48O71ELVi/wa+3VysidB1AuVGiIdoPILypbSZko=; b=r
	IbYVRkuE/qA6bRX9IkGPZRzOY3sgtT7sYiAPEk2lBTH3c5JppGsofB4oNnjTpKk3
	+426JWvWiEANWU5xCnIzvzvjOZTSI2LrkTaO9hPZc/orQZ2ToaVHEbp+XnpSDZ6H
	bB2U3Q5hm9902NRzalDx8vT6G1KxdWjEp4f83JFC6qdcccTCjdWWqA3MPwFo+QPV
	KGqHTlbynOrBG8M+w121fnyxExz4T3eS8lzPAiqwxGmENx7XActyAzi79oS0E0Bp
	0x+z0is7/V9al1MUrkrPu/38nFfCfwvnrEna9nhXwR72DI6GihFDs4HArd/4noSb
	hciL9oMpKy+zIicJYhzsQ==
X-ME-Sender: <xms:dXMSa3H46eCPVm065B975IpbuTEdv5AvEgs3NnFclI7m109iZJnTYg>
    <xme:dXMSa_Ihj9rHNKlPn1ro_1M6fKnD5BZawsbTElVxmgVE37Gb9fAldRacGhw3Bc5b1
    M_X3bWG92yEPprJEYeCJqQ2j6KW2i5gXcmyE8mKhpPgYE8LeZMYO5X4>
X-ME-Proxy-Cause: dmFkZTGzb0L1mjJch1ySLdz+QsCVjoC6vx+4ml7G2922QZJ/oUa1mXltG5JxZ0M037JxaU
    VQEZVjnreXUke5/KWuHG2HICi5UdhE9qB+Z4CGbOAU11+IUUhREJHRtWmPVr3NfjZEJWr8
    OIRuIiAAB4oONIjEKsJ+VtCX6EJKrBUd++k033xdSUzrYe4twTWMGirJWDWP7zjJWz7d4M
    5/MEJ9GW0s8vLqlxiZWhJ+66PoctLaCOiiO6a6sTwMPNxqQHQuhLPgjffgmGk8/a3rfyP+
    twGkO38QB1VZ7XixS1Tu/GlrwIN/kHBiwemxgOTyOUkegvV5YrxP2SjEvSQR9IIyRnQflA
    d3i3s5oi6gdUMLoMKMsCyWOsQcUyb28WLT0LtCFjPypm/4eXTcUkB0BrkZaDmAkGw4Zwgs
    f5PdJ2Y4MrJNy5WOdhREIZHbbjRv3toxcfClbaAIbrVITZSoWYXA51OVz/qqAxv3EPgVn2
    DevRsry0fhr0H7A6d538tHTshNCAvnX+q8dip+ISgT16iHHc/tMEg10vmC/5FuyFbJc1UI
    OxUjgSoru3DSFEcyQtPFWBuLvj7EinMiMDIjTrJ5cHI2i8SQkHPN6AP14kYDC7II2HhNV6
    SsG7fi/RD1/diVx9/ZphFjQFvipOqS4nmReQ0LVjRFuSaqde2DmU5pDbs//w
X-ME-Proxy: <xmx:dnMSa-P308QESziuatxk3j3vvWa53B_GBkIC6cfRnJdGKOHPeqZ0aA>
    <xmx:dnMSa4bL0Ox_ry_0EPPJ46tRsGc06EjVQBGVM_DN6KZRCeJVsz5Big>
    <xmx:dnMSa4wfNMchxdQIfAhKRgQGtXjjIHhTzsCSosuc54YpFsf3eUOlFw>
    <xmx:dnMSazIdxj0-YSZi6R1Wro34tT4nleZxE7J4k0gXyzaKAzNPwWVhfg>
    <xmx:d3MSa3RZO1a_yuZZ0iUOmHnF8M90BfJBZlIoNxkKUWgB5fBX1KShB1tR>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E7B3FF8009C; Fri,  4 Dec 2026 03:01:56 -0500 (EST)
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
X-ThreadId: A7HDwuuu0RcN
Date: Fri, 04 Dec 2026 09:01:36 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Artem Novak" <artem122novak@gmail.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org,
 "Finn Thain" <fthain@linux-m68k.org>
Message-Id: <d2b7ab99-26a4-4239-aef5-da64d84a4843@app.fastmail.com>
In-Reply-To: 
 <CAPufuhYvGhg1J5pu9E0S5g9Cx6Vwn8m1mpPsAFzbUP-L0aytEw@mail.gmail.com>
References: <20261202073219.96697-1-artem122novak@gmail.com>
 <ddde06b9-bcf9-f4e4-1837-aeca2fc78e06@linux-m68k.org>
 <CAPufuhZVOArUJUe_PQ_4a2jZ_ju1hfARdw6SVudoS_RRn2j0dg@mail.gmail.com>
 <d04dc637-544c-38b4-f4ce-ab63cdd5c972@linux-m68k.org>
 <CAPufuhYvGhg1J5pu9E0S5g9Cx6Vwn8m1mpPsAFzbUP-L0aytEw@mail.gmail.com>
Subject: Re: [PATCH] m68k: add Zstandard-compressed vmlinux target
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Artem

On Fri, Dec 4, 2026, at 02:16, Artem Novak wrote:
> On Thu, Dec 3, 2026 at 7:00=E2=80=AFPM Finn Thain <fthain@linux-m68k.o=
rg> wrote:
>> If this is intended for CONFIG_VIRT then it's hard to see much benefi=
t.
>
> FYI, this isn't intended for CONFIG_VIRT just for clarification;
> I was considering it as an additional compression option for m68k
> kernel images in general.

While Coldfire systems using U-Boot might support loading
zstd-compressed kernel images, most other boot loaders don't support
it yet.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m=
68k.org

In personal conversations with technical people, I call myself a hacker.=
 But
when I'm talking to journalists I just say "programmer" or something lik=
e that.
                                                            -- Linus Tor=
valds
