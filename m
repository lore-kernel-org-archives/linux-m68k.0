Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585313;
	b=JX7yWa30azQGq0G4P74cKvz+Q6Ugi1HoAJoxhMU1w95Slc1EUihGHcnSfXTaPegWA99K
	 iBeoc7FmPb4WvLuS7GLXqn/3D26ssg6SmW/VWhMgldmOgAMuK1o5Koz4Ghqknb4urQOVw
	 n7Le9JB2ncfLfFpeEWyicBhl7TbJTNzBOf0Zo0TztgmwvO4yv8Tg6XXmjvwruu1U2xFtD
	 gAxgiYZTfj2P2g9Fkij7r/uWbWpN1Pp5dj47ZpIZONrwrikxfNNlawYpkvYubMN3VEl8Q
	 N2ke+CJ554nN5xZmNdJsYJuthobDeVZgPmLIZu+emLdb9UhFyxBhS9Y0ZDa8Zu2qgYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585313;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=XVBr8qyIShDocErHxOm8d8GmomUI67QnOgWPN8YI2eA=;
	b=GuCM2ZONkjILImyMMejHChBGE5tv0M9oAcIvaI5uePgEUH/jiljQ3iXNlHliJYhVbBxI
	 y9Zgnmp94OTfM3PoehJueQ1Jz4LKzvqNP/7VLAbfSRTIzIzJEV+0o+Ad/2otfYTgqY3Nn
	 KYx7bCC+wMFOysbx9SitxJaja5rPtIRM8fqZESi17BRKSX/Lg2PqwXoSWrGi7c1WIRPkc
	 thKxWjYRqzOWB3o82jGEarJfHWbLZV8pwAT9p5KqzL9i9CR4djLtpQMv+vQ40aCED76At
	 8hXC3D2vUlHVehB7OzEWet3qrwcDNsrtgMS+YFQrCdlVdUqr1eKqjlUbcrp7ol6bBQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hYqtj77i;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38CC606A32D;
	Fri, 18 Dec 2026 09:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B38CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hYqtj77i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=XVBr8qyIShDocErHxOm8d8GmomUI67QnOgWPN8YI2eA=; b=hYqtj77irhEs3mYyfcqj+Qf1Z6
	4wsFTetn29KtqV2nu7z1tMsJ08Cw7hpXwZJBWcnZpdEACjyBzC0F/PjgGob+SDiRF0ehUrXwrF4N0
	87p/pF8XWt8SY1o8Ci/O2fWFmr0wAbgfwa7iBgtDj1FtZkD2sT/CIB7LuzvMCX7rlBu0=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeU3M-005qub-TR; Fri, 18 Dec 2026 10:15:04 +0100
Date: Fri, 18 Dec 2026 10:15:04 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Greg Ungerer <gerg@linux-m68k.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Finn Thain <fthain@linux-m68k.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Dominik Brodowski <linux@dominikbrodowski.net>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org, Netdev <netdev@vger.kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH] net: ethernet: mcf8390: remove driver that cannot
 compile for supported HW since 6.13
Message-ID: <05837596-ce51-4881-92aa-e1a234d2dacf@lunn.ch>
References: <20261207212759.14162-1-enelsonmoore@gmail.com>
 <ddde1e2e-7954-6bab-9a83-747105eca321@linux-m68k.org>
 <a77799c6-49bb-485e-b66f-0382848f5261@gmail.com>
 <4872f19a-6465-427e-97c3-d8e28a819a73@app.fastmail.com>
 <f6e60823-79c0-4a5a-9d95-0b946dc86808@linux-m68k.org>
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
In-Reply-To: <f6e60823-79c0-4a5a-9d95-0b946dc86808@linux-m68k.org>

> The fix looks easy enough, and I will generate one for review.
> I will update the defconfigs to better cover this too.

Depending on what your build hardware is, you could consider an
allmodconf build. 99% of what gets built is not relevant to the
targets, but it does ensure those which you are interested in but
forgotten about do get built.

	Andrew
