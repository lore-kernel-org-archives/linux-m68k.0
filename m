Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582953;
	b=YhyafjU6TdhZoIlPaQu15h2lF1ZfLK7OWBT7DNEYoo5hNPYMqAV0lLN3AwVVg2qwYrHE
	 adZbtBt2f6Kc0i4f8hinQHEI8h/jurPl32hN2Ls8JNzDS2piIoXb1FZShnYR8zSx0Anjg
	 oMvzUYfvAF1C2Wv+orJBnHL/1W0yQRtZ2lXQhZ1qDIU6/Byw95gYtH7FW12azsQLrpE4Z
	 eKgk9syUnoYrWZV9/raYRM8crz/roHNuisUVoMJk+BHpCNkFPuprKHTdsF0RFfIZWH9Lw
	 WiZ51r109eBbRBNFabimB2Rtcn1F2NAUlKJqe9IRHAk12zSt5Am5skrg+cf8gj//dvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582953;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=qjJQRxzwhN4en4wqinIS5lW9UDNan6QMHZ8KQ2WUFJw=;
	b=zb0EuUlWk1Dhp/h08lj6+o/lWxrrGqlfvIq6vQzoMVmocpNWc4S1O0C5Pkxm+j6GA/7y
	 eHm8X//DtgS06CHtoOSvghbYCZsEKguI8o5co37GvXpWGrHfcZAgy9rZl4DUIGs3aOV4B
	 d1ggrZSDHXOREFxwWVwG4FQJlEE3LvRmOz5aezqkxh2RQxEAZEdQGUoPJ+geEyJJxwMVT
	 6GwU05FMDaXbkHIxNGMU6VAVcXb7mFV6Ams3gTNnxM/elu7qsP7mnmV5q1qdBCU+YwrmH
	 XRv96aRYevCmmcACpVex5f0I7JNuCXI2OnulF8g3SjTH91nVTvRsTPzaba2aO1B0GgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1QRiDObR;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EED606A683
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 18:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06EED606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1QRiDObR
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 4F9DB138011B;
	Sun,  6 Dec 2026 13:49:11 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Sun, 06 Dec 2026 13:49:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796582950; x=
	1796586550; bh=qjJQRxzwhN4en4wqinIS5lW9UDNan6QMHZ8KQ2WUFJw=; b=1
	QRiDObR5RBxNm4vS6fWZCxBDsas2PPgdAiLyVNuZWqX2ND5FJznV+bInB2leYjQ0
	zqT3lvnDgP3PEM+AKVIwIx3kXO2bC55AG26buHpI5bocwTplo9iDA4gj24fa7luB
	FqwY4cqxVcxd/ugavaPcmBfR7zwzUJUhe8FePL9MNu+CJLm/f9wcdQij1VmSiGqx
	oO/0S+G1ieaONwzyNPcUdeUe64xyNiRQT3/mmZwM9sqw3IY8r237bw/gntsWDk+h
	6WLkp0rB6aJI5hebHCf5H6edo/LGyEXS3lz4fyoDevaxTCoU2iZujXB4koZQrvIx
	BBksHhZBYmVCs+SxzVBiA==
X-ME-Sender: <xms:Iq4Va7Eq38lQzJ4lvNg4Q0Vj1sPcRdhuhRBV9j-hK46-Ui4zZqJerQ>
    <xme:Iq4VazIHGynD5D9LiKsxByLHjo9YVZbNnYhFWoWWKbDbXZAtubPM-0YULbLUSU1rY
    Hr4HxgQP1dGvHIj_H9cyi3So9E-5ig8DGW4MKrrjK6HMkFIagupJ24>
X-ME-Proxy-Cause: dmFkZTEwPh4eWqGgTYlDGSIGx/F6B9+QpIiLbZ+/dcAb3N2vShvVAcN6eFJ3Odz+glljl8
    Ce0xZdSJi6OJlndv+LcEKae9eMNuFvqgVFfLc/PNqFMPQQgXf6h95Qih4MLEsA2m1Tss5s
    St9vxkR6/8CZM7xyw77N/XCt4bHtrRv07O62HXwqqw/G1zP3pSI4PxOuaqUzXYnCwMKJwe
    gMAp7YUCzmpX+tlpH34zskIZhvzWECH2Cp/VSGj/359FmYdhYvSkg0kVG7w5Yt+ASqJBXm
    QVKJigDklmeD7mdoko7Ksr10+6ZPLc8rYrhJP5i0puEsloj+FaSL14tq19sFExey3lDEdu
    9Bz2zWFkZxBZKc+qyOJuTNDrAj+v2vUB6wPkpbhaY/eMHYY8eXGFgbJFwIv7/pPrKmJi1/
    oMsG1gRUROFzafZhLmfcKZFMIPy69hF6n+GEC+9N9Ka6SQD06WmcAhj1PVYAaH02w7vWGn
    i4w1IZxF+hXmXkUwjf3m8+pp1Wfmhn3XMCIV5nZecODc9+pdEEbHyLBYPmWSYqvUQcw31k
    LdXomMekb6ifjSWlFS2ugNzNi1TgqbI26Znto5ryuWp7NSSHP52+lWadQJ4GoE1+6hts+5
    vl/kCgE9h/5u+e3v+2eJWMhYYsH18lFEW8XSvw2EJKJMwSsYIyL7S3JPXPlA
X-ME-Proxy: <xmx:JK4Va3gLfhQjI7ZkkOoit7X26ilcf59R0U2gC1WDox8-6zX92afhsA>
    <xmx:JK4Va49nJagCXmLaJPRAzUPhaTZEbMUupZDMLfWd869YsBxYxJ4gCg>
    <xmx:JK4Va7XBSy7s7kP_kfTvN110et1BoKVzvKpF0JVpZ2A70cInEZcwpA>
    <xmx:JK4Va0DOx2DgJhIlRVgJ93JP5IHPbixBIfhxwrjEBInxIfyp3mgWxw>
    <xmx:Jq4Va1yYOl5BkeLOxqJnrHozyYD8VRBAQjZCRUYma39TLRXy_Nn8wT_V>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 6F212F8009C; Sun,  6 Dec 2026 13:49:06 -0500 (EST)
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
X-ThreadId: AfJltDZ-1DFs
Date: Sun, 06 Dec 2026 19:48:46 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Thorsten Blum" <blum@kernel.org>
Cc: linux-m68k@lists.linux-m68k.org, "Philip Blundell" <philb@gnu.org>,
 "Joshua Thompson" <funaho@jurai.org>, "Daniel Palmer" <daniel@thingy.jp>,
 "Sam Creasey" <sammy@sammy.net>, "Michael Schmitz" <schmitzmic@gmail.com>,
 "Miro Kropacek" <miro.kropacek@gmail.com>,
 "Kuan-Wei Chiu" <visitorckw@gmail.com>
Message-Id: <08fe1a8e-c62a-4dd1-a447-97d9b86373b2@app.fastmail.com>
In-Reply-To: <20261130133611.1442856-2-blum@kernel.org>
References: <20261130133611.1442856-2-blum@kernel.org>
Subject: Re: [PATCH] m68k: Bound writes in *_get_model() callbacks
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Nov 30, 2026, at 14:35, Thorsten Blum wrote:
> The machine-specific callbacks use unbounded string operations and rely
> on the caller to provide a sufficiently large buffer.
>
> Pass the destination buffer size to the callbacks and use snprintf() and
> strscpy() to bound the writes.
>
> In mvme16x_get_model(), format the suffix directly and remove the
> temporary buffer. In atari_get_model(), select the model name before
> formatting. And in bvme6000_get_model(), copy the whole model string.
>
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
