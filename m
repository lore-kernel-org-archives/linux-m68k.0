Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582597;
	b=27cwme1gCvDx6G1lN134cY27p1QZd+bglcXpFb+rwkwodftzG8R8xIjRGUS56cexFB6E
	 3pzyjTS1UKZjVFFxTkHDEoFxKxF7IFUSPA7+zdqOkD3D2iZNQbbPXcUK2q7xyIg08mGWU
	 FoA3Tvp8Abqec+cqQFsDvlyizarKIRzGenibX3YEeBEctkw0plyaChtWbIYMSVaggEI8V
	 WJn48MwI12X2fZPeBJh0x9MJxYH2IK8JGDcYaW9g5hmTm3k4CYi8y+irHV9AHxoKtyjTB
	 x1hVbobYpPtukBxt1PzJR6hD5fnadgDWW96MjabwI0Pv+72X6YDC7GsWlOFv3rkkoGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582597;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=SarUQKYdiAptZreLSab2/l/5gmpEC3sBuP1bqmrHsIU=;
	b=3rXSrRWu+U6uL9YXa2DX3uBs6eAT3SkDVjeFfY12g/Kwu6PdKYqM7poFyXH+kj6gP/Ny
	 4iRhWkg0u1dMKUZFPoRP0DEYDy2UNjcnEbWg8KDfYvc+Uc9l6cw6mc3STAZrajcgKmh1z
	 wYtV8umYxYsJREHPi0ZAud3FU6W3e2jx73usPb/KFo8fbtI+p1+BaPXroQtl1MGpy7Hzd
	 S2ybVNwxJL2JYPXmL2FR0Z8nPObV2YICUP3uU5qLE2zy9nYUjvWhU/XzveccibdPEPIX4
	 QIo2oecVNuJmLhhFQyrEx0h2tL4epvAOsDU7Szeu2LlAm/IdUoS2c1iyOk6aGSssS9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FFB606A322
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 18:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FFB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f0207f83a3so1321467e0c.0
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 10:43:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582596; x=1797187396;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SarUQKYdiAptZreLSab2/l/5gmpEC3sBuP1bqmrHsIU=;
        b=Ij97VO5WPD+V1t8j6tbzQisuivxPeEg2au2VKiwhwvNwaGzzxylfEoRw84p2YeKQQ+
         e/uI26NwyKSnntKGpCJcHatpG/V6smRa7IK8h2uyK8NOhe0nPC8UBuUKi0yINWqaZm0m
         H/bAubHKEpaETgXIgWf1x15W9snvTopdLph6MDbKbstqRsK7C8RY5jAMK1sES1SNUPJN
         6X5T8GcdkFlmxTByWoBZ1aFotoMhYYCfj9+O+KYJVP/0KT1ShU0tYL0YZpuVMadJyRhX
         9AfbvL5sPyhBOPu1zZd0YpZaekxOpAzyNHJJw7i5/U9j5DxGo1qNFsCpdMDPKPKKo4B1
         9HgQ==
X-Forwarded-Encrypted: i=1; AL+hErFygnx21LVeCKww9x0Bqu2FWZ8WNqp6qY8mhB7Cp4Jhlh01lM2ToCyVJSb0Dub3el1R/FDgFGgChNle@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z8IR4G++0wK1p9IEjVReOBUyZ4mkX28dVLhvHKnqac/Mlp3hZ7z
	KJz9mohzrb0++fdB4refUXRfD3Vh1wPn3cNzTf6mpfllT5v2216CdngiEmfI7dE3
X-Gm-Gg: AZFdTZefjfjMjdmOqyrdzDlsq7ME3SST76D04S7wRMEH5wgnT6Nfruvl4K/a9g8U7YJ
	+fDPsM33D0geNm744oRMyB/Gvf+35b59TAYTTVe9lXx5u6z6yiIIMsztXH2Qu8gYmy/4lKE6jBQ
	3TQ4foPz5MOwPaVc6/NWoaKbdUpmmoyOwNuOviYJ9EJhGElj0CsnGit1apjYJqUEpPt/YZiPssH
	Gwbn/NvdvUXHF+8ZMa5TLkPjMI0/VPpA9Aw4W4ssXDW/fmjNxUV3JkIBJRYewznPLYkVO4aYPRd
	qGwvVTKWyGp3A6tmcsPoHbJOTo1aMfnzwGb/cHDybnjoy94OF8PWR91VoKtGFSh9+4TCVIbHmP5
	jrq2lga1t1Nq16NrUEhhB521MOsi/tHpoukkcB5Beor6qzPxRxw9lnsAclY6vovMzwt+0h/9Ebv
	LQbp8P+LVuCm7AqDzASGltnjdLbRHROOOXQKf8jklxdcU/IqmMtEu2AaY/kqkW9B9Hs6X6/Msk7
	7q+EjaZuoYsXqOEePEaE0djaXRPWsi5b2UwQzcI9ReJp6DRjtdo0CF+91DNMJYtaUcj5tFD5PIv
	I8+1Te4OleV61JOuv/wSA4/fmeTIE8L0rEWS7OG1IXtnS6MV8+uN70OgocfEcSB8H/jVDdNDXFT
	a0gmXW9pKRK4=
X-Received: by 2002:a05:6122:468f:b0:5ee:5a50:be0d with SMTP id 71dfb90a1353d-5f01cdfe33emr5769595e0c.1.1796582596372;
        Sun, 06 Dec 2026 10:43:16 -0800 (PST)
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com. [209.85.217.46])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d50a31csm4799445e0c.17.2026.12.06.10.43.15
        for <linux-m68k@lists.linux-m68k.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 10:43:15 -0800 (PST)
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2d95c5d81so2035483137.0
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 10:43:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFzNo1+ye7XIYI+0rXHbDiSQ3/6NuGz3HW6DH/m8DsJ6S8y5cHRvwn1GUBiA4oKuuM+4HvVZXADFSZN@lists.linux-m68k.org
X-Received: by 2002:a05:6102:a53:b0:7db:1b97:9798 with SMTP id
 ada2fe7eead31-7db1b97a77dmr567029137.16.1796582595429; Sun, 06 Dec 2026
 10:43:15 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126170538.3471057-1-visitorckw@gmail.com>
 <0eb06d3a00f2e4d56c2f25db16eb8b02160387281fe455b0e0e5d7466492657e@mail.kernel.org>
 <awiK1SMNCNxNipjQ@google.com>
In-Reply-To: <awiK1SMNCNxNipjQ@google.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 19:43:04 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWH6W3czaAkrfrQ-3A3bYB3u2V-JNZj80+jd0CEVvD3DA@mail.gmail.com>
X-Gm-Features: Aa3M54p6MFU_fbn5bOnMqFEnKqVIMZcfoK_OXhhOrL-7YHLKS_r_OdKwk9TGTOU
Message-ID: <CAMuHMdWH6W3czaAkrfrQ-3A3bYB3u2V-JNZj80+jd0CEVvD3DA@mail.gmail.com>
Subject: Re: [PATCH v12] m68k, bpf: Add initial BPF JIT compiler support
To: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: bot+bpf-ci@kernel.org, corbet@lwn.net, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	gerg@linux-m68k.org, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	marscheng@google.com, eleanor15x@gmail.com, jserv@ccns.ncku.edu.tw, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-m68k@lists.linux-m68k.org, bpf@vger.kernel.org, daniel@thingy.jp, 
	martin.lau@kernel.org, mason@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 26 Nov 2026 at 20:39, Kuan-Wei Chiu <visitorckw@gmail.com> wrote:
> On Thu, Nov 26, 2026 at 05:45:05PM +0000, bot+bpf-ci@kernel.org wrote:
> > > m68k, bpf: Add initial BPF JIT compiler support
> >
> > TL;DR: Nits only, no bug found: the m68k JIT hardcodes the tail-call limit
> > (0x7021) and the 44/48-byte prologue jump offset; suggests named constants and
> > a check so later edits don't quietly break tail calls.
>
> I'll hold off on respinning just for these nits and fold them in if a
> v13 is needed.

Thanks, will queue in the m68k tree for v7.5, with the hardcoded
0x21/33 replaced by MAX_TAIL_CALL_CNT.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
