Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040857;
	b=x5hMjxuuDq9GWxC59fNKG9CYm7gh0+1MayhkQr3tDT81sEuexsSX+rWhatuFUIpUj7nF
	 f0uNASMHd7pM9N0JvVLDYh9EFKgBcHCacVgao0Xe5hVLBcmorknlnrKlNhrOOmejAsjp6
	 YWbSXVSTxzl6Y/K2S/eQxiQp/k9lG/qoL8dWiYGoIocfgLLozt3w4ZvB7w3e0jFEUsmIS
	 iFSREyrDElCsxiEWrqO6jgB/TAZDObklSstBNTekpi/i76njEAxqjLJR0pLuhghVF4iAW
	 HPm402dtrsv9j5gIZc1aCAwDIg/TSOmioZ3XNd4s3sZT/IbkMml82K7kKszg2J8LQDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mDvZeiqqOJYzrS51nc8sVlHDvZLifx7LRZp6gaQ/e9Q=;
	b=pO8iiEAZJL4NJQKoOgs5OfvlWtjNVoRS3nKhll0pGrJgjbXmyucoWsSsntf0AUPd8J/3
	 aW15i//5wxz6NEivrvPTcWqoYsVP3P3HeSo06ZgRl4p+qi55NhasF60woI5fdZwP0MTE6
	 oHwRfvNmDCUizWW2e6MA3bjVcaxvi7rnrgbsKyFW32lmSythsAFLPd9Npa8N0//wc3r4M
	 xwSXqp1fkU9hyjkK0fJEUyXh06N0ikLJu8A+1fOkaankouBTALf2m3PM6+Yvfkk2G2jEV
	 XWYsqBT0kxigL0C5/D8rvJevx6vRmObW2cMYYDfpUTi4QqH2Rf+zLhfnHI6FmA0QVAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIplYQl+;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8B4606A329
	for <linux-m68k@lists.linux-m68k.org>; Mon, 30 Nov 2026 12:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD8B4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIplYQl+
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so7010639b3a.3
        for <linux-m68k@lists.linux-m68k.org>; Mon, 30 Nov 2026 04:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796040856; x=1796645656; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mDvZeiqqOJYzrS51nc8sVlHDvZLifx7LRZp6gaQ/e9Q=;
        b=nIplYQl+dIYivZmjpm+w6kewYOLDiNjUOt9qdKLEtc6k12W9XRxtsbsKxTjlzN+y4d
         f+xERwLvwzhSWb8wRF3YevD3pwod8gDaUi/jMZTxxpkBib/f9HLdDX5X+Va3jaNQjnez
         P1nZko8xPwwUVWRptIgDHXRR8P7kVpgXp1DlHS/ziEFzFSPcJQZlZe3Pv9oPEALeDATz
         rdNMZadPcGcOpyWGZWCssIBDsPFna1cxi669CAYom7ioWaxCOxgG8kq2b2CNLNY6S/52
         jCApzOMaGqijFbN+V0x6m149kxl7PjoJItO6CntlWgiCAXAPbFqgqIvXSUPmYKzPgjY5
         YQ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040856; x=1796645656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mDvZeiqqOJYzrS51nc8sVlHDvZLifx7LRZp6gaQ/e9Q=;
        b=GzpdsbQGuSbDcRBYL4mHH7dPnmPzCewHUndnnFZXHVNk4XrfhA03GM48yROvMCeCD5
         Kpy7qzqDq1e4Y+gWQc+4secP2D2KgjQ+p1EmNF2eXw8liyf6fXq7y0I7/lGng0QPfTPv
         XBnuanR1eMf1F/4JQsmiLyZ1Kr+gATSL3NepxSHPvEFFyGux8jfYz/vi6v7s9rt2RBqk
         I7pPbyj9osSU4oV4QUmdtGfy5KHMjHbazWvUvYTH8cV46B5VnYjzUOFPxpQCeYQYIBv2
         o4g4Acah0f27dQrqY27yHAWo5qbb3R+ms/GnYYrbyMtx8FlCiic/zrhjBwredHFcJazg
         9MSg==
X-Forwarded-Encrypted: i=1; AL+hErGb5hSEOYsamAWlFKwdKcIrlRaZTk2LEXQjanvuBq+6H5HKxsT02c39WopTsC5rlxMG5wK4VCGNTPhg@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z/g6g3hgLJ7f1MJEm2mpYjfVV0LCuTcRphvy9sNab/HezbY12+V
	Si5us/CVNKF62M99uKC6IU7tmGNYXrEGGljTycULbaG1oNSNtqGHOTFl
X-Gm-Gg: AZFdTZcpyU1dQ7gXfgZcdXGzmTzhrjfPcOGlzyt3vmS+lGHp/A4CADuGFNObhIcy/9i
	iNz440qKAI7GaBf5SdTmWCfEb8hba/myklJrrmpbKaROtSZ9FNqCYm2iREUFihU+30Bqk0r7mVZ
	FcprErcs9PGj8JI4tZ2CEPBmGRAz9H112aR4pW1sfBuJm43faNzAu1UZGxSiQW12ZUloaMrABp3
	JmX6gq6ChYFyDa6VpcuKZBMahvzSPpWH9eYIxbVWR0r+x8dSNs/5m8/vuvK8vpFwCEQXDJ4Njrg
	3Q3sbo58S8o5sBV41X2OG4pM3qAYv3I/FkuY11ISx+7dPT9X5+TbuJQa43jEhmixrd7fZfeAwC9
	1fgWOjeWtrzMF21fspPsHi5c7LH2IvWNX9pGHgY8MkIYzKE7xc6EoIK1mqrFhgRyHb2V4rnAzm6
	kuA8suPSxIHTy5vOM7vDm65XaxpctujJCFGJWqNDMQMSYsT2K+Ww0tfFbzZvmKbxzcwDjYsWoOR
	O0cKa/+5QcHYyEYnYyphkNciWvIcOfuLw0UZ9CgQlvUOKtQ4T02M+fFaIppe9EWceclOjNcSs61
	LzU0+fUhoOFqKQNqRAr0BW8Ti6fwKsIxog==
X-Received: by 2002:aa7:8882:0:b0:89d:e6e2:b2a6 with SMTP id d2e1a72fcca58-8c87ce33acamr32962389b3a.45.1796040855975;
        Mon, 30 Nov 2026 04:14:15 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87344184fsm18062273b3a.35.2026.11.30.04.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:14:15 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Angelo Dureghello <adureghello@baylibre.com>
Cc: Greg Ungerer <gerg@linux-m68k.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: coldfire: Use the builtin fls() and __fls() on ISA_A+ and ISA_C
Date: Mon, 30 Nov 2026 20:13:59 +0800
Message-Id: <20261130121359.3686507-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CALSJ-wBL_LXxmEYouPNbvCyEuG5ShtaZX4LgOpPam8HiVV2XNA@mail.gmail.com>
References: <20261123131101.639643-1-shingekinocore@gmail.com> <CALSJ-wBL_LXxmEYouPNbvCyEuG5ShtaZX4LgOpPam8HiVV2XNA@mail.gmail.com>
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

On Mon, 30 Nov 2026, Angelo Dureghello wrote:
> it works on mcf54415/stanmrk2 board.
>
> Tested-by: Angelo Dureghello <adureghello@baylibre.com>

Hi Angelo,

Thank you for testing on ISA_C hardware.

Best regards,
Tzu-Ching
