Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242067;
	b=ExTYB8NLKv/KHnjqp/78R2WNdQn7FVUEbfehgF8C4JiSswPxWQJbXsG4zQnzU7S0gJoT
	 mB/6ItbDcYJlyIQymx8JhmdqPukE8vwmXVW5LnP+Z/XcmSWguBhC4zG0Y7vpPXwFZkbZo
	 WcqD6w2MPUYpI/g30HOHAbV8EpYs7x0xn7LZgnR8ML8YhuED7nY6vHdGf9551AeJayZVg
	 xSUKg+Qakn7EBuSJVvpCCAaVRYbbyBv3ZVKujid0w23s3XgVJ3mW2nMHGVUULe7puKRV3
	 AS+INz42cQTYnFu899YofIQEsx0TeEhGdMe70w2bvdbp4zyX8DSZBAz+9QqxszVrkZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242067;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=GD7PZWqvnwyTwHD3N73oHRzSpAXhsxfjvYmZu7lytJA=;
	b=kqmWfJMZtJYLOvR8jK0kFVktJV2VQbXl7rPj9OkECfpwFGoe71c9JVmySlxjI0JNCFK6
	 31Wq4oa0396DXc1iYo40yBw6o1hzs3bxCgJsC/f4G8lo/S+6r1U309NWvOT3CMeUaUHVb
	 AZayaAbyxfYDgcgb+h3gfMf/7nTv5tH23bshLLLS5tbekXSTMMAc5fHaHAN3A7FK1aOy8
	 LGW76bTm0Nt7EpcBIXoX3W8994K2tzTqUvNJjekQX3AoF7/W53HVxFSL7SzCLQtN5kQ//
	 hEl4VGWbILOwkn2Q0oSzmte65gKnQlmdi3duM3K8NCWj492PFaHQ3JZjy7r0JuH6otQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Cy4lCcpk;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71B4606A329
	for <linux-m68k@lists.linux-m68k.org>; Mon, 14 Dec 2026 09:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B71B4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Cy4lCcpk
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 5262813801B0;
	Mon, 14 Dec 2026 04:54:25 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 04:54:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797242064; x=
	1797245664; bh=GD7PZWqvnwyTwHD3N73oHRzSpAXhsxfjvYmZu7lytJA=; b=C
	y4lCcpksaW6XcMlZr9pviO8aWzWioNRphNZ5f29wpOIlN7BAFS2V/CAhYF7nUVyy
	QIoS9CcRtXLeW58O47N/B08Dr/sJLoAEMXSKW8waWC33zres/SoPURzo2mYf9ck1
	/BqdQ/aQM8xy+FJUswtj5Jk1ZbgzdUxvJSaBiclBGSP1QyrNHBvgNzCjJHlo1Wu7
	2ILoMys91xJlSAt2dZ2WFajoFG2VPg6UmnwgEbFSVZpjwmdCNdMuhyIUn+HcHgo2
	El5YuA02mG5EwqJlo4ma0sty2FCeq2hhJNggVdLbZdU701EnIfuOc6nZYn80H9HD
	G0viddW2mjvHvRU3WhQhQ==
X-ME-Sender: <xms:0Lwfa3PSDLgrxoJfdVluBTv3P9LMTRWkM0BgHsvXFiPZwj8ddPDCIg>
    <xme:0Lwfa8zAG3pCH1wPep7-mJGSXgUsTStjgjSOwJwfrolh8eYSYZ4UbET4MohpJjbzK
    MKoQwsvYSgCUDNOapAQ2yNwAqtdSPzLld6Euxv9_j1LNB2zMOTe5OSe>
X-ME-Proxy-Cause: dmFkZTGyOtpAwft0d8WAZLb5USvg9MulT5vAoiT5qRgXj7N7BE/Q3+H6FzPZ9Wc2KD1Rk3
    aK0ezbRyNbh9xnh/zZWgeL1QGF1Ek2kBsWS/EwZ3EdmPl7Qn1Zoi8rjjI2w3pAfvngE8hJ
    MM9ncPCirmwXuuzrvorbiQvEpxvtwd7R/BpXvmJPK3IorV6xI2JEuq+Ek4GDZzprgvC1CM
    /ObrjMwv+PHSqgZX1bdQZC4T8MyfGV8CmVou4xApfZvDeqBQhfYjG5menikH8kEs1BlOic
    lgMTLu8/uxJC29UYF5D8lzHIQ09o3wRZHdGxVXiB1Q716NEU/VD7+a5chqPhLKKsts80EN
    JffuAWZmM+d30UVnM6uoCLcUDGhLxeH7uW4WNdgxmqazP0ZeLVCJyIuvhWROTqe2uCFHjR
    3ujic675PdGaKpIafO0pjFqFb8CiR3zhBNgy3fZPYqNlAm02N6iHsrM+hfh4eBqfjxAXns
    2nOL/Fnydq+vnZ3sFAHcbLPCd9j7ZouibhJ9UzzFysKxQuD3kX/3VRk7i5x2JFVAbaPC3e
    FPDvcU38hbSIowQKquF5gg1hjqAVHyTwBr5RtR/sg9zhGzOjiE8aP/sUrmCTe5uUZvdlI/
    swAF0boNtsD+WUrg406nODCHlaAR5ZR32GSeAPAFpIJQQyUTtbjwAYiv8XOA
X-ME-Proxy: <xmx:0Lwfa5YVbtW99YCAzao7yXFkYX06oeh5va1kwl2AWGPz1xUiOEyFmQ>
    <xmx:0Lwfa5VOiMWjfQkXF9NOlLvQtztWyRoobIQAnZ25UOjEAtS8TqXdYw>
    <xmx:0Lwfa3ibOI-QSf1Pazsjv4z5ZK2BlVZo-gO9VC34NCLmle6NO6Du1g>
    <xmx:0Lwfa3tD2TC9v9KaWkQ2JF-AK78lRPntb9aF6Icv-0zkK4UfrbV0lQ>
    <xmx:0Lwfa4nho7-qUmLmwezH62S5ZBrit1ZMBGCYcorYQD9Jg_EgYxgbq2Md>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 15C5FF8009C; Mon, 14 Dec 2026 04:54:24 -0500 (EST)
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
X-ThreadId: Aq8KwOa1gP6w
Date: Mon, 14 Dec 2026 10:54:03 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Daniel Palmer" <daniel@0x0f.com>
Cc: "Greg Ungerer" <gerg@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org, "Paolo Pisati" <p.pisati@gmail.com>
Message-Id: <66ddfb2e-6c3e-473a-b608-6952bcfc6a2a@app.fastmail.com>
In-Reply-To: <20261210102644.3643649-5-daniel@0x0f.com>
References: <20261210102644.3643649-1-daniel@0x0f.com>
 <20261210102644.3643649-5-daniel@0x0f.com>
Subject: Re: [PATCH v2 4/4] m68k: show the 68060's PCR in /proc/cpuinfo
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 11:26, Daniel Palmer wrote:
> Add the revision information etc from the PCR to /proc/cpuinfo.
> This is useful to confirm the 68060 you have is actually the
> revision written on the chip.
>
> My Amiga A4000 with a full 68060, revision 6 looks like this:
>
>   CPU:		68060
>   MMU:		68060
>   FPU:		68060
>   Clocking:	49.3MHz
>   BogoMips:	98.71
>   Calibration:	493568 loops
>   PCR:		0x04300601 (ID 0x0430, revision 6, superscalar)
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
