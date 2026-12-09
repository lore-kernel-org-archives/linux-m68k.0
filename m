Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843489;
	b=IYkC9BiPgr+L/xfw7roGrgdpe7XFR+JgHpEdXWh2dkoFvG0/LTe1zIlggFTcL8Zf0m3s
	 qRS8RIRWFd+bC6wV1gmZvqYBJgH4WcgkKW2dthhZrxdgXpCrorW9Y4CS5B+so6hCSMTJr
	 +pcUgsg83pw5uCjcGNKp5mgzZIZU0xn5KWlhklvrgA0aBT9CeybV+brBW1M2huCZYAa0k
	 VvNK8kX5siwnZjYoavy9BBeGSZgRAQtbb6G4IJwzLen+nlRATtbO3fA60idkFc06SCE82
	 FZByUwTtUrtnehcVwjYEr+g/Zlm2thJ1VPXoRmRo+gB2djD5D//JRQQ5eXoaAgnFtAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=c2zorjT+mrjHQEVglAEpgOY8BL3c7jQovoYFJjcHJOc=;
	b=TbmSYQHa8pp49vbJsM7vcgONVzUmGq4t0BEn//RWRsDXn02s8Dg57yE6SVSCNZCHqJU0
	 lAOtXDNrkYYAavA884heCxqRgY9OFCH8CSk8Bl1rzupwrEgyrZMPptnCQX94Prz5+Js6q
	 BI1/0hbydyMRNWb3Yt+4HGMchRM7GEdKXgrb2oAf2lyzdfhOyRePQTVEKCuib/XdK0dE3
	 aNQxXcJAn78U+KyFmnSrmDZkcogVC5MzocLU2p2m9hJ0tkL4SrEyjvTH/iF4L3eDoztPn
	 toymwa+RwS0S+aL6EoAwZfGRCT9772DNYx6TB84F+U/wpKY3ivV/W9F2dYpBmq3YYeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0H8Ti7D;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9E9606A31D
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 19:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0H8Ti7D
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2382bf051so761272b3a.3
        for <linux-m68k@lists.linux-m68k.org>; Wed, 09 Dec 2026 11:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843488; x=1797448288; darn=lists.linux-m68k.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c2zorjT+mrjHQEVglAEpgOY8BL3c7jQovoYFJjcHJOc=;
        b=e0H8Ti7DcaFZo0P4P92s0fgkRjs8suUV1Vaw8fLPpdjSPJVdBsg1DBDsBYgkxFQ2Vg
         /sIA9YXSp35MuamXHU5v7/vAstyI5KYljFHdvNsIIFmU0DWwTMrmjqPsEn844qq6phLm
         MgEiH3JOhzE2PStAEBnpHPw8zBAgNms1W6oOdIBNaeP2I/GNIGNwzqMi52uTNj8mQWqm
         IXK8PB73GZ0rfqe7Ge/+i6D8y87X/YjUJ5tzv+oStlGFofZ1xPaPsPzz4MNz7G79TFLk
         6t1ZQrE4F5tRb2SF2AoTrmg7O8KDowespMuYYOaSAMLGOYKoqfBhe73JYME78z8i1IC9
         Tw3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843488; x=1797448288;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c2zorjT+mrjHQEVglAEpgOY8BL3c7jQovoYFJjcHJOc=;
        b=ezcGR0TzHLR22GqIv3CJlk+Dpn2buv3T2SyU4cqBIgTYvXojJv1RoisYq24Yf6CfX3
         7wkuhZcxVBEzgCev2yZgDHwbL3y6LUFWJ7ntjQ+jrhalYNDdgkCeKcBB+Tt7574idL1+
         jeK9MupmPxJVOWTa3S2X3pWRog7QFU3Uk3CwOtC7YEGDAXrBvVDNkILxTO7K2/7APqlX
         8BqHPStd66Lp6/LZZcM55rw+HGQnu2llXN2T4IRXzS1fwTzch0QzVrNGY2UeBTx1HTd0
         hzsDJXQ5Ud/JGXToI/OckqAgvugdBBllbMvNdy6ez9Er/+DGQZyif/jAV13GxWddMMLA
         utvQ==
X-Forwarded-Encrypted: i=1; AL+hErEzdfGPxXDfiUhDkOHMjxryc/jMOceocw+09lisN3awV4XwOUpyAptG2otX91m9hnyXumC4Sh33v5d7@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uE1QoTX7lQ3wrGZOf13rNRawg/cmtl+YdJhiDEaNYcKLg1iJerP
	5JR0jfsKUDUSR/BGXPtgLo6KAQoMWqRi6QKEeXBfNvtWvOYNXggWSYQ7
X-Gm-Gg: AZFdTZcsQcxCs7Gdm/yrhuDIY5knigfUg2W3/FulzcAxCLJ8FfV+RYOiRV9WYygeDwq
	TIcjG9H6AXgXy31eqy5e0YuUh/FwKYxrYvH9JvcAv2fO4MPBCLRvaijjwepcRvQ6Eb6C2oQqiC1
	7jbPmZbudP3CigzCMFgFBwL9XYOlHtTyXN0soYd0JqQNNfp4KuAgPTxHlRuRX0u6YuuSC6MEGbL
	R0SxtxG7aZ88aUJMbS9Zr2lSQhGXjmW5xVzqEhrd3CNqr75W1W1BKg/PFVgHWtQKJ9X6nFZOiu3
	gYlETkpMJ5hkhTVJlgPZ42xaVACQpeAmx9ULepZoXcaEP+TCUefcHYQpX7APcK24zH+oKYzxVw7
	trZGy93E0HfHcQuM/ilvHvE1nPA6Pdo+weILRyK3CE998Qx2gzBwYR2m3ZPhBI7N3uVE8atxgAQ
	6xXAf7mztuLjt5UqdWU19yrYQZ3osnHuntcducWujCmoUTN9s4iCWcKGN2tOIwAry+b1y26DhnU
	uc0tkW9UaTJNyWbIQVUK7y1fWuRdH6WFgqfxKGKKU9KGthE3MIFruZkkvEgQ8Asnv3NziLL24o/
	XkEG0u6dFrWXL9cc1TYUXkLkR5KLsQ==
X-Received: by 2002:aa7:9067:0:b0:8b6:594d:7031 with SMTP id d2e1a72fcca58-8e5009934b1mr3636141b3a.59.1796843488466;
        Wed, 09 Dec 2026 11:11:28 -0800 (PST)
Received: from google.com ([118.150.148.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc17cc5esm2289352b3a.36.2026.12.09.11.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:11:28 -0800 (PST)
Date: Thu, 10 Dec 2026 03:11:24 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Thorsten Blum <blum@kernel.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Philip Blundell <philb@gnu.org>, Joshua Thompson <funaho@jurai.org>,
	Daniel Palmer <daniel@thingy.jp>,
	Michael Schmitz <schmitzmic@gmail.com>,
	Miro Kropacek <miro.kropacek@gmail.com>,
	linux-m68k@lists.linux-m68k.org
Subject: Re: [PATCH 2/2] m68k: Remove redundant extern keywords from
 config_*() declarations
Message-ID: <axmn3Der2oyzjEcI@google.com>
References: <20261207133100.360566-3-blum@kernel.org>
 <20261207133100.360566-4-blum@kernel.org>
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
Content-Disposition: inline
In-Reply-To: <20261207133100.360566-4-blum@kernel.org>

On Mon, Dec 07, 2026 at 02:30:48PM +0100, Thorsten Blum wrote:
> Remove the redundant extern keywords from the machine-specific
> configuration function declarations in config.h.
> 
> No functional change.
> 
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Reviewed-by: Kuan-Wei Chiu <visitorckw@gmail.com>

Regards,
Kuan-Wei

> ---
>  arch/m68k/include/asm/config.h | 24 ++++++++++++------------
>  1 file changed, 12 insertions(+), 12 deletions(-)
> 
> diff --git a/arch/m68k/include/asm/config.h b/arch/m68k/include/asm/config.h
> index 9296cdc3b1de..1f73d72742b0 100644
> --- a/arch/m68k/include/asm/config.h
> +++ b/arch/m68k/include/asm/config.h
> @@ -21,17 +21,17 @@ bool mvme16x_parse_bootinfo(const struct bi_record *record);
>  bool q40_parse_bootinfo(const struct bi_record *record);
>  bool virt_parse_bootinfo(const struct bi_record *record);
>  
> -extern void config_amiga(void);
> -extern void config_apollo(void);
> -extern void config_atari(void);
> -extern void config_bvme6000(void);
> -extern void config_hp300(void);
> -extern void config_mac(void);
> -extern void config_mvme147(void);
> -extern void config_mvme16x(void);
> -extern void config_q40(void);
> -extern void config_sun3(void);
> -extern void config_sun3x(void);
> -extern void config_virt(void);
> +void config_amiga(void);
> +void config_apollo(void);
> +void config_atari(void);
> +void config_bvme6000(void);
> +void config_hp300(void);
> +void config_mac(void);
> +void config_mvme147(void);
> +void config_mvme16x(void);
> +void config_q40(void);
> +void config_sun3(void);
> +void config_sun3x(void);
> +void config_virt(void);
>  
>  #endif /* _M68K_CONFIG_H */
