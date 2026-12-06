Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534472;
	b=gPK8LYFApNt0ju+vRJwTJrHwTVgK5oNNa1gk4HEQibJEsKlmkEbXbegRWbTDSdhliAK3
	 OThTGKO4/1zUuh5pWknUnhAtIO2Uj1t8/sA6G2vHWwjPeCnFprZmCdJh4ctzBYvQ3+5q2
	 rXNYzNDwjINQtozo8SZuC0Y37p/9ARHLWf7WO+RlNHv36yVgfmbwOfIRCaDSY6GddRTBh
	 ZsKGvxLPcMDszrb56LZsYUFzpWg3w8I2AVQvVbilAgJ+09ITaQCG1ta5oswEEFfuVs3Qv
	 pVESZYEmUROD9KKRtGgEBybIpALywyc/ciQsjsif505vPji2c5oQqJkdiqvpm8gYAsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534472;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7QB25ijklwAZ72RoFevlWIhfIxtvQ22XR3+NYU7c1NY=;
	b=xaDeLBSa1jJ6l43IbUv3VK0cQSdYAc/05j8TTgCtbSlvXTgMY8W0mjkj4n5atG/ZHa7L
	 NMlR9yHgfeakSWf5ywor1DGw5wcAtMe5ZUhiZtSl6uMSYG2rvvfM7gwlWQ88ciQK3YsKd
	 yACScI2PK7f2DMPsU5Nag2XDANGxiUMEPouXPlR6jfAbDtJNIz+1GlK+g0wbm2MR9QAVi
	 s6rFFd20AD8fxgQfCoGuRnA79vONAUpY4kHVnyOWAcTbFO94sTKK4nzgF77MSnSSN+PAC
	 /ZpfCV88n5jZr2d+8Fej2HjT7wEQPIxG7gyM9wz6jXoq/GzYtJpIp8QaoNkiS6ph7YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G+WmAv0/";
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D0D606A680
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 05:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D0D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+WmAv0/
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 98D0C60252;
	Sun,  6 Dec 2026 05:21:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB6A21F0092B;
	Sun,  6 Dec 2026 05:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534470;
	bh=7QB25ijklwAZ72RoFevlWIhfIxtvQ22XR3+NYU7c1NY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G+WmAv0/GlRs0YIcc7ZeuiGlKjm8MI9XrEvUK+4iu9abln8cXTAfnbdgQqzi1u9BF
	 87U1D7IKBB/7l/dPBhlSScWGo8SdoD4CJ9uJFIPhQLbwSPXZK/QXTf3C7l72dNm2ik
	 Eu7+65q1BRzsjc+gM9obkQO1TuGP1FWlf32hzWT+9/3/oDaAsAHCBU68i8ZR3JD100
	 Ow752GfBR6Fsl37sYjBU2B5As1KhdEGgaFPwp2dGMwB/j54YSlfaJq3JzIKLMcqxxL
	 K9YIIdSarUQ+hFZw45zqMl+t7vu51LfZPuNwarUZutpqjRRn02CaC9NTOmv0tdted2
	 b+/Ral/vrkAEA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Nilesh Javali <njavali@marvell.com>,
	GR-QLogic-Storage-Upstream@marvell.com,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Finn Thain <fthain@linux-m68k.org>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Gustavo Silva <gustavoars@kernel.org>,
	Tony Battersby <tonyb@cybernetics.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: qla2xxx: Rework BUILD_BUG_ON() assertion
Date: Sun,  6 Dec 2026 00:21:03 -0500
Message-ID: <179598199052.702944.14016446085097778716.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <4808a5dc1a71528ffa3360868561009744277450.1791502886.git.fthain@linux-m68k.org>
References: <4808a5dc1a71528ffa3360868561009744277450.1791502886.git.fthain@linux-m68k.org>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Fri, 09 Oct 2026 10:41:26 +1100, Finn Thain wrote:

> The LKP bot reported a build failure with CONFIG_COLDFIRE=y together with
> CONFIG_SCSI_QLA_FC=y. The failure is caused by BUILD_BUG_ON() but there's
> no valid reason for it -- the assertion in qlt_queue_unknown_atio() is
> simply checking the wrong thing.
> 
> That function uses kzalloc() to obtain memory for the following struct,
> plus some extra bytes at the end.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: qla2xxx: Rework BUILD_BUG_ON() assertion
      https://git.kernel.org/mkp/scsi/c/36528e6e1933

-- 
Martin K. Petersen
