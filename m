Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294676;
	b=B+R+DwvAdVKb/a2ATIf3X7UIeg7MLb7rGo1+nh9sSMI+LeCmxC3B+pdhHgHyNlCwSAQ4
	 b2TDvOqY2A8Os5mTnnqFqSkIxWga/M64LtIqth1t4mIQVvlgvqMotadDhMTpg3gY5p8e6
	 /Bii+OOhbLm+bu8zuRbMdGGBhzRXid9C9NfVL2pPCu8eLcGKkyYb0DFR7qoYp5RnMT/Eg
	 80ATU7kTVpf38xkr/eVN2CQs1YEpX9NxEpRVsf8RdyFVrWoYvXToO6zSkRnzIl5CYF699
	 PW2scwAUxC78SRaJ4UD64HcOxzmEw1H1jKmTUloU+mUJJlPYvk9y2IdwipPcXdJbeAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294676;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=J4jm4JyFtzL2Bf2i2t+CL39wxfkbZ0hPlDk2kzEz7Pg=;
	b=FNuSG7JZDML3OH3ir3Q6I+qCe7jgYBp6HAOeXVwQRH00PIHvZ+JAKRA5+NQEd3ycTEva
	 0nm/SBN7apQvzFi6loDV71hT78sssTjJpkPtLTYk3IhINRT27uoEQk3JvdKfphmDvfdQc
	 c0TsH7R3QRuSoBEP4whhMMnJlYpFvO3otOcEH2vFkgabZFKtgWL+yQWGtGgVMsnwwDsd0
	 L+CKWYAnZBNZExfCfr7NaCkzR0eofL+UisvRerfBHIzTxAs9ssRtG7ipbkFD3GLdBgSek
	 lgW2HLgnRyLAPqUrvKkz8JpJFWuLPNMVKYkUp3Mkvr+3a4Qf0Uf6rjhMcN78iZKtG0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=3OsoCLXz;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F140606A335
	for <linux-m68k@lists.linux-m68k.org>; Thu,  3 Dec 2026 10:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F140606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=3OsoCLXz
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 70EEA138013C;
	Thu,  3 Dec 2026 05:44:29 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 05:44:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796294669; x=
	1796298269; bh=J4jm4JyFtzL2Bf2i2t+CL39wxfkbZ0hPlDk2kzEz7Pg=; b=3
	OsoCLXzLbPJJav7MDmj09CVvGxEnBQXhwP1pCoaDsy1Q5p1E7IzY+b+uT4cKoc29
	2reJqSqLRIoSbFCrYeVq+mAsvmwWc9IN2Jial67VIrD8l8Ap+Ho/ahUnClR+fGHo
	UO33mWxBPkrLvicI+kss/x5+7x51rD9F4Lb5M42EmOZGB2o7iKe5xnSf1E/V1we0
	PG/EbVjJkVr9TAYTByr6U6qZOgCmNyZe6Nd/oLgwqRCkZy6i/eRWEzQUUEpAQ6fz
	1wi3thc5oKo1eKeQQA6YBnjDQa39cuqhIQSnLWUhjVMRH2MXNUHylxcGudC59S4f
	I+u8IfGWH5UTvP9iTM80w==
X-ME-Sender: <xms:CUgRa-qlK7yMvq1FiTcjehHVSX-8896InRWTEWkagZZ1bTHBk2FDaA>
    <xme:CUgRa3e07BB2xU41Cw1Tcxj3gbjZ77084d-RvsY6L7VPx4vuX9H2KXNlG-e5ZjOfk
    0QuxkCNmcq5kgfUGwHPUx94DcYwab1uiXtLtg-nn5wm_iyq9yblZSo>
X-ME-Proxy-Cause: dmFkZTFBIs/i+jRsEGCJefTwOZlIAl1wybhfcjlDb5OscH3UUafHqSLfqfSg3Nr3G26bwI
    aUGEWQfhRM10rfYxtFQKU63EFBgObJYD/TtfbhPrE78CE85DElI3GEdCPRfJctAIOYFP0n
    /JYlUYgelqByXt6R1nFtbo/Xz+jyxUlg1IA4N8SClQNNEDThpOA74Py5LoSRdAm2zbiDLN
    +Ld5HT3vhVE7h2AC0Kn/EWNGorHGbt8KqaSoh5Npei2JG9Bz2dhCB4WAL6kZIqYRxKuEOy
    6UtYs3R/fNTiVVhCJav0B9mSklsrd2V6xsRvJ5tV1ifJ+WZoy8cC/UJBgFNhtCLs0xtbk2
    hnob/jRJnos2aL+R0E2qZycdeQ1qSy2eakXgFrtHn71HwjSXs7Jmn7fGizGFh10Q9FDLx0
    unAAIi0okZbIFyG2f9eEEInEDJxcRZtHVLlb/7LjjInPzXP1MizIxdd/uBB3J+KQZ+X8FU
    3Ilhv+x8JxjgIbvuOmaNsHqw+/QywUjEeUVzQUznxrQi4sErH6Pb0iClL1TymVp4IXM/rW
    3CocrKcvW02DHirhuMsMtIq04grnGwRCZL+YLVR9Wc34ZImn11FckleHXu2uhFcrCMbm8o
    1dvy8ibHDeqGyRaiABhFsH38twN4fmHBWRUh/7FIfNRk+Ai/KDZVsYdAZNKA
X-ME-Proxy: <xmx:C0gRa_1I6vyDVPC7_ICveKyNAjaPNFhPcdyXRvR5fbf5NJfum6FtSQ>
    <xmx:C0gRa3C7jOABZpSG_5iPuByRjQtASeEpyzTOqXMa9YPzvuE3wQzvVw>
    <xmx:C0gRa7e2y0370SymlgVIwo34FYXkjpL2RFQCQjNaRtWrhcukMHyL-w>
    <xmx:C0gRa053CkAggYdtxkG5dFS_bVm1HXO8k3u5FGhq3KRDiu7K7CTGUg>
    <xmx:DEgRa5SF1VYaFN2oxyYPx-iQUv5Acrr_rQjQ_MSgGq9RErQxbAxDbxhR>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id DD9A6F800A1; Thu,  3 Dec 2026 05:44:25 -0500 (EST)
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
Date: Thu, 03 Dec 2026 11:44:05 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Daniel Palmer" <daniel@0x0f.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org,
 "Finn Thain" <fthain@linux-m68k.org>, "Artem Novak" <artem122novak@gmail.com>
Message-Id: <37337b56-494a-4933-bf05-5f668f961bed@app.fastmail.com>
In-Reply-To: 
 <CAFr9PXmM_9BOnzrswXShPJwvcBtsxA4ZaXFHeE4K7t+4NFsq+w@mail.gmail.com>
References: <20261202073219.96697-1-artem122novak@gmail.com>
 <CAFr9PXmM_9BOnzrswXShPJwvcBtsxA4ZaXFHeE4K7t+4NFsq+w@mail.gmail.com>
Subject: Re: [PATCH] m68k: add Zstandard-compressed vmlinux target
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Daniel,

On Thu, Dec 3, 2026, at 11:15, Daniel Palmer wrote:
> I think I even sent patches to add lz4 a while back, some of my m68k
> machines are booting from lz4 kernels...

Waiting for v2, apparently ;-)

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
