Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843754;
	b=WfhZEvumbzigaFVoi0gx0Z9Uhf9YMiY+9JnU0sG1/qyZweO4sYErMKgkPMOFT6G0ViaX
	 WAgReRayKUSk3e1MtNlUTEywBe9uIv6E/5tXfCQ0QJr70BuTlcmoqf/zyMaezyRJmTs4l
	 Tzpk7eU6MvVPVnisOt4pqhe16tojfcYZ/1eC19n+yrA3IpUqVcbHpBWNeP90T3GtTqvKO
	 N6TIRGgRoVRUUge6F3vugLZAgK1amcJ26iWAeBRMC9STpZUOeEfbL1uEuQT3oC8NrzBCD
	 FDo2yWvh3gW+OcEcObdaNltBuPsAf9XQySLmUFCG4fzeLwyaJym4lrDYHLJ1WrMTZKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843754;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XOuh0DLc9SQVqYkhGiCnCB+w7X9CcEyNbWV8PZ48FTY=;
	b=zywrlvQgvRprgbBLldEAGeBEcUT4yi3FwTpKQPTfutDSDIqK+gHUb4hVKQ4scRgNIs5H
	 sVKtB2uQ8fUceXgE67NDA7ar1qAx9tNkjWonRfW9HUe3sAo1Fgf0k9SVsjTIDqqt2ikeD
	 IdFNuDbe8nSmge4I5rX8q8pvoku2RALuo14UncbCVJeOlNrskf6HyAxetQOOU57jGnhXe
	 4JMbfa9NS6KDIJAlqWxOEzEsy00VI7/Pn9i4udrsN1MVfPauKhWbhEyVUwuw0H8AJezY3
	 Pob2DfBs5RskfF1O022iiWsPnV88ICsCPPCAzEcx/cixJwv8d4rIsQSpfCPWVoJA/oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7C63dkl;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1768F606A31A
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 19:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1768F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7C63dkl
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C8CB40847;
	Wed,  9 Dec 2026 19:15:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78CD81F0092B;
	Wed,  9 Dec 2026 19:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843753;
	bh=XOuh0DLc9SQVqYkhGiCnCB+w7X9CcEyNbWV8PZ48FTY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V7C63dkliQGZp8mCzqbfTuO2QHp3epje60eivkZtlUl4CU8fOhynJop/STe7X7Mb2
	 QqSm0rf7H5KicoS2NYIH7wiKocGqC7eDxVdBWyc7EZQKMcVYR1WBrdbd3rkAtqO3Ds
	 MJzFiFF/V+aD+j6yKhZ4YiRwG15tHc+T8SPTQejon6GhixhAc5xMgqfaQ9+iv1Dd6L
	 xxm5Y0adaMYe4DkXMxGN9FGoEmD485i3PMPe9AgkMhHV3Vd0r/VCAQ88uh59yhuD2E
	 9XBGxXHjcpTGqGtbhqShSvUxTHPPyTw/P8zdIzBt06HV4TLDjO22UmswAVrPsRwDNj
	 80AT3FmMg4lzQ==
Date: Wed, 9 Dec 2026 20:15:48 +0100
From: Thorsten Blum <blum@kernel.org>
To: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Philip Blundell <philb@gnu.org>, Joshua Thompson <funaho@jurai.org>,
	Daniel Palmer <daniel@thingy.jp>,
	Michael Schmitz <schmitzmic@gmail.com>,
	Miro Kropacek <miro.kropacek@gmail.com>,
	linux-m68k@lists.linux-m68k.org
Subject: Re: [PATCH 1/2] m68k: Return bool from *_parse_bootinfo()
Message-ID: <axmo5Kav4HykDG9m@kernel.org>
References: <20261207133100.360566-3-blum@kernel.org>
 <axmnnKi7p5eu897f@google.com>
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
In-Reply-To: <axmnnKi7p5eu897f@google.com>

On Thu, Dec 10, 2026 at 03:10:20AM +0800, Kuan-Wei Chiu wrote:
> Hi Thorsten,
> 
> On Mon, Dec 07, 2026 at 02:30:47PM +0100, Thorsten Blum wrote:
> > Change the return type of the machine-specific bootinfo parsers from int
> > to bool and update the local "unknown" variables accordingly.
> > 
> > Also simplify the VME parsers and remove redundant extern keywords from
> > the bootinfo parser declarations.
> > 
> > No functional change.
> > 
> > Signed-off-by: Thorsten Blum <blum@kernel.org>
> 
> Thanks for the cleanup.
> 
> One thing that feels a bit off to me is keeping the inverted meaning
> after switching to bool.

Sorry, I didn't really think about the inverted meaning, but you're
absolutely right, of course. I'll send a v2.

Thanks,
Thorsten
