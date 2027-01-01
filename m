Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779586;
	b=HnO5Sr/2nPnwNorC2NBHGXAyi6ahS0hyaMllU1BI3GAXYYcFHmX/262zS04f/Az+pJ9x
	 mvfjXmHlACXIPRIz0gSnzZDm/ReC/E8Y03Do+8WOTT6y0fHwfgCW0oVlBQEpTu6pPQCyD
	 5SHOvaezfI5TCGuAZ/6xVu3CJmdirGExHerdNeBsbQ0dfsFRrpbN/yxpGTE8l2UAXHCf6
	 /dqCBLw9L1hu52vpp3EoXfk2r/NKg7d3OlkcqTnhee8ghi4oi40kL//9VqNHoDCjiRI7J
	 M5FLEDHHuaHgNswgf1MB3fKvxAAU4hOj6CcoNYeIT66QzMwzJH2FaJfEWuaOGTubm6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779586;
	h=Received:Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=EPn9I3QTOAfaGioyRM8tfiH4WtiR5IMPyBQTkvHYCKc=;
	b=1ml0rGfYdO2FaPKRYPUaVjPK04HnhaXRYOuIVWQEcY8qC1fMQwpXulAiED6YZUbTXXmV
	 1Vj7tYsMBVnURfBTCw9ZJrznJWqqOy3Hyf/pseNuf9HS4gCUbpwUzQaZHYSnTlbRykWqq
	 6/yY9LO/NttYrjF+3+Nc+tYF6S0PFUuxudDZgYYTQDZyPDngSgjqn4Jk+9r0WyeJuI7Wn
	 5ZSRZ+0uirWRIIPvybFTsTzUm+JkF7QVMXhGlCFr5uUp89iqufCxnkiI36htcdj5RZUJl
	 YsOxX/wt23Yyk7B7NOEj6NR3Sdb07dtyEPZ0eQom9KGAr9D++gYPYMdY2Im0VoQNU5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91235606A31F;
	Fri,  1 Jan 2027 04:59:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DBFC1F000C4;
	Fri,  1 Jan 2027 04:59:44 +0000 (UTC)
Message-ID: <8236d875-94e8-4cff-8f9c-ddc893423f44@linux-m68k.org>
Date: Fri, 1 Jan 2027 14:59:42 +1000
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Greg Ungerer <gerg@linux-m68k.org>
Subject: [git pull] m68knommu changes for v7.5
To: torvalds@linux-foundation.org
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Linux/m68k <linux-m68k@vger.kernel.org>,
 Geert Uytterhoeven <geert@linux-m68k.org>, gerg@kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Linus,

Please pull the m68knommu git tree changes for v7.5.

Just a single change to use the ColdFire's "ff1" instruction
when available for the standard fls() and __fls() functions.

Regards
Greg




The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gerg/m68knommu.git tags/m68knommu-for-v7.5

for you to fetch changes up to a2e6cfedd7d98c72819423b573df4e1cbcbcc0bb:

  m68k: coldfire: Use the builtin fls() and __fls() on ISA_A+ and ISA_C (2026-12-14 13:53:30 +1000)

----------------------------------------------------------------
m68knommu: updates and fixes for v7.5

.use native ColdFire "ff1" instruction when possible

----------------------------------------------------------------
Tzu-Ching Yang (1):
      m68k: coldfire: Use the builtin fls() and __fls() on ISA_A+ and ISA_C

 arch/m68k/include/asm/bitops.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
