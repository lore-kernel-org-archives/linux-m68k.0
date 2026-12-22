Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797917460;
	b=UDK8nT/vWfPKR2FFN5K2RRfWgIJ/lLUoFYzh2hHHxqyCNXAawAC3gIuzYLNwCZa9gcXb
	 KQ6Xs4eZS9FOg3SJbCJGmb4H3IhlCVyAOXNm6NT0ksEds3gTT/IQJn7Qs7Rcq0/Z/Wuro
	 soCThirTeLUtuLgo0zC0gEgsm7ZmEqtvghTGoR4Qk6q0qcTxMvgH4rIfCon0L7GPK75hh
	 7Yr4Yb1NU5uWW6mnR5EZvxPEXNcvzu39x1c0A9z+PU/xljdWf09IaRCU7xFwaKVrhmm5u
	 BqiD19vi3jasw9QgJgAm437uq46omPSQ8zKHI6MUSn7MM2MYNu65VFnw5bCo4VYUvaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TMSES7noJGN27rttUyPYDF6gNDLH7Eq6EHwpWI1RlnU=;
	b=n+XH/wZn7VfHl4t74d4bbccNvnkK0MCKMk7K32Z5mRoMrpdOS59MRTDguWZjzRyWcVWG
	 PPrLUviICrQJUjhTii/Ov/huFnGWS6aPKJPXQi5Q8SP+DgPbOx+QbL46HN8TO/zIEvpMF
	 xrjow+mirK4LIn3EqIExRu7KQEY5bWVNhwEnZrBofPA9XGy0h08il3oCJeXRuVpcoWD0r
	 qo5a+uRthIn5nx+0qZn7qZqGX4w4amo2Ufn/X9hzHC9S9YSmjuOFSPMlEtTthQOaJYO3s
	 lx2J3A+OG7cgTF1LhljnJwqz4CffARZQIWeVDmZZlxpexfIGDzDm1LRGR7njcDf4qJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Id5Y0UqP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF54606A31A
	for <linux-m68k@lists.linux-m68k.org>; Tue, 22 Dec 2026 05:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Id5Y0UqP
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so966432c88.1
        for <linux-m68k@lists.linux-m68k.org>; Mon, 21 Dec 2026 21:30:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797917458; cv=none;
        d=google.com; s=arc-20260327;
        b=gV8aZN4TXeBD50HL0W2elFTTWA8Zs6FEpdb7W4UgqxRec/PbO2rqR5u6jm5PQYqTcx
         YcrOBsiCwCdSRe+3z08EmWzJArzaUFH2a+rLQwJJhvJc/nG936PFpsRiyBT5c0yGahDD
         GUbkh1TsUb1xzGIr8ueJdAgAnbORR1Q/V4ZmulOHir/SnFrSOlXluTea+uaRkYQIO8d1
         ayGytEVHyeRVep4cV5T6Z9ShY9Q4Jo+3jMOcohkccFVCyZZ1QEcOoC2umb1px2hDJH3D
         jItJqCIxdYvVKiwqbNI1n4HlxM4eFykTD/K7pTj/wQxcX9NjWjKO6DfMaQnG0vSdttS7
         kbpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TMSES7noJGN27rttUyPYDF6gNDLH7Eq6EHwpWI1RlnU=;
        fh=XzwEjjUnh7nud5QD4SH6AsF5rriBwR5aWhia+gL+BSc=;
        b=spczp2Twv/W0Mt/sc9/7+YhDXPvcpgEB3S5bpeU+e4J0t3VLi+7H9lhSRRsc85ZTJe
         uziVqJvX+opZ775IN0L0ReweSnisW2AqdLdbWZRCZg8KeSfiL1SRo2FNoRj4kZ+pS7hO
         9X8QCyWeCJlI8hUL4n6ghzKThuxnZPxIv/POH188HuRv32hGuCvJ/sMutvNY5LiWoUuG
         ZejIKwV5WYi8E19zaeUqWRjg5lOpI78PqrW0DuY85CKCfFlq0UxacRM4j/kroFDuLZdC
         +Ez8mja7WZtI9s1LjlsKh4fk4/plsVFxNzNRM5TaDSkCUdF+pqBFl5tj3CG5m4k/6BCR
         0Bvg==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797917458; x=1798522258; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMSES7noJGN27rttUyPYDF6gNDLH7Eq6EHwpWI1RlnU=;
        b=Id5Y0UqPj/a4rtGTYzM/us80Zxq18EoV8T5XUu3g8V3+F0Mc1WQ07npBmsx+fci593
         5dxVF732NVTsDy73QwxJysX7CCsC/gValQEOSahZh3Kj1WuBVr+6cVtt+M4DIFGkHv+h
         xaZIozdPpjg9K4aHHhKmATrEb9KR/ScERfZD8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797917458; x=1798522258;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TMSES7noJGN27rttUyPYDF6gNDLH7Eq6EHwpWI1RlnU=;
        b=gr0kpbnkrrzKKslitdex2bMoIfGRDNuERep5lNFZLPLljehpDWBjI/glF+WPWUAN2C
         Lolj2npgk+I2h+kgnrVIxbPxaNp6WUybzyN5fACPWvkpBdo+HHdL9GzyYak7aED3OniJ
         wwzrCHVmws21+Ph3HsaywGWctV48+2rMz0MSTHWFsKxjEu86H2+0t3UF656diCvEfpde
         zkbUoa4JabLilMcj9kTyF6dIDgXC9vT5awADnCysCAv5mDLBosSgX+xRXD1sqCkOsxEC
         DvIeEyxJlV/fG0QYUzpaoUGouQNqU7mJ3cSKV6XGDz0p/E/OrR3Egi661+Xm7VKJCkBP
         qjZQ==
X-Forwarded-Encrypted: i=1; AL+hErHynfDej8FujVQJbZw8ijiXSKRBijg1mchnpiK9xFva6I5HVpvzTe2tjOPZMkaY4GjXxLvBV/t7j4Lw@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uHC85u3yAM3bu0Xo+YPbbipowcui2ja993JfK2+6bqEPiNMpyFS
	RSnUJdhjBLIG54tyRyDQzsXubZMAVbC3xWWYuklyJRxuk2cYVV41oLMIfEnv/mlnIBivDnRLob+
	D4W2x3NrCneviBSzX3z8MLASKPn/auUDBYGfP2397Lg==
X-Gm-Gg: AZFdTZcjs/J5CxbQaWz+i+crC7GhBVVVxVHpPKquaN5JVn6muybwyjMnh66byJvtcAJ
	+EnmKqIez35hFu7V0soEM+k3N/ePsfneHqgUcO/BdxG9XMq0pQUul8JZImUTJh0+BaDsfkIsGWi
	tGp+S6EKPsEn1XFPc+XNqrHkVqATgJOXh/E/IxtmeViMMi+IPcQllSEqVo+Ees6bCa8fF34yyTg
	wnVXij4CY+qk/rIp2UV0UdXmTeZSDIkCtVrNUIwWZNP9DAhc1csqKVpWp5nQj+yq0xC2NopWtFJ
	EwUtPaBFHcubnpLTzT+a25xEQD3Kv8I6hj2HgQ0XI7If5EGU20Pw5Xg5/j4Bx0qLuZVZWcb8Efc
	eTp9pbj6VxWXU1YtTmvfh0pO8daj2S00iviM8e+AV7rkWEI+sO13E2wGRFsSKG2Q7v5GteOsVAY
	9EaKtDs7Ht5V4tJJyF
X-Received: by 2002:a05:7022:b192:20b0:1b0:4272:4282 with SMTP id
 a92af1059eb24-1c9b7db2b97mr955362c88.17.1797917458473; Mon, 21 Dec 2026
 21:30:58 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221153550.50992-1-olivier.2.smet@gmail.com>
In-Reply-To: <20261221153550.50992-1-olivier.2.smet@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Tue, 22 Dec 2026 14:30:47 +0900
X-Gm-Features: Aa3M54rVhyQVuMahpyzrozA7sBnYfQEfBm4a8JP95IeQctb_QRXIi40dZdo5gAA
Message-ID: <CAFr9PXkOpYNFOk9r88QNK4ZQcdTReBqgTDcFKy_erEmX5O1J=g@mail.gmail.com>
Subject: Re: [PATCH net] net: 7990: do not wake the TX queue while the ring is full
To: Olivier De Smet <olivier.2.smet@gmail.com>
Cc: netdev@vger.kernel.org, linux-m68k@lists.linux-m68k.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Olivier,

On Tue, 22 Dec 2026 at 00:39, Olivier De Smet <olivier.2.smet@gmail.com> wrote:
> Not tested on real hardware.

I let claude test your patch on a real MVME147 for a few hours. It
says the bug is real (it reproduced it) and that your patch works.
Doing that it found a second race and spat out a patch to fix it:

<clanker>
The second race: lance_start_xmit() sets OWN on the descriptor and
only afterwards increments tx_new, with interrupts enabled in between.
If an interrupt lands in that gap, lance_tx() sees an empty ring,
retires nothing and clears TINT, and that frame's completion is lost.
The fix is to
take devlock before the hand-off instead of after it.
</clanker>

diff --git a/drivers/net/ethernet/amd/7990.c b/drivers/net/ethernet/amd/7990.c
index dc709e4189d5..710989075bd5 100644
--- a/drivers/net/ethernet/amd/7990.c
+++ b/drivers/net/ethernet/amd/7990.c
@@ -586,7 +586,11 @@ netdev_tx_t lance_start_xmit(struct sk_buff *skb,
struct net_device *dev)
                memset((void *)&ib->tx_buf[entry][0], 0, ETH_ZLEN);
        skb_copy_from_linear_data(skb, (void *)&ib->tx_buf[entry][0], skblen);

-       /* Now, give the packet to the lance */
+       /*
+        * Give the packet to the lance and account for it in one go: an
+        * interrupt in between would retire nothing and clear TINT.
+        */
+       spin_lock_irqsave(&lp->devlock, flags);
        ib->btx_ring[entry].tmd1_bits = (LE_T1_POK|LE_T1_OWN);
        lp->tx_new = (lp->tx_new + 1) & lp->tx_ring_mod_mask;

@@ -595,7 +599,6 @@ netdev_tx_t lance_start_xmit(struct sk_buff *skb,
struct net_device *dev)
        WRITERDP(lp, LE_C0_INEA | LE_C0_TDMD);
        dev_consume_skb_any(skb);

-       spin_lock_irqsave(&lp->devlock, flags);
        if (TX_BUFFS_AVAIL)
                netif_start_queue(dev);
        else


Cheers,

Daniel
