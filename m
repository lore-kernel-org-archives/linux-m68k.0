Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847664;
	b=Bg4icvPZ9+e8H2TPCyC54cAOTOj02PvOcvyiKvZ/kLTpXsSoDssIkkTJe6b7PMKGR9pw
	 V//F5XwEM/z5e9F57508QrNOep1Z2UyAjL0Fkag7bCxnyth5EZf+aLS5AW4WRdG1scLlf
	 d69+l42S1xxo8UMkNth88dpKEiHo/KYifqTfJYG/j2qT+SZPEY1FwS6DVjYh9Ucp9CXu2
	 B1ydRHYqLcqvG1s3l8spua0UYiXOD7WzIJdBy0TUyXaBp16F5Xf2uizpNFVOn1TTkTtpe
	 DDk7hpdCNOt9/osbgutCATj+WUBPLQxx8b8Xaowc4vixXfHsvRTptjldBPvaojdqJ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847664;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3QAZHWrncPFgk3HXNUSJi+7LsLIN9TEXy3Vm/CAf1s0=;
	b=BJ4iN94vs96jJK+2tubArkKMFjpBKB0qm5sI7mam6a8+4Nc2u2OLuF+phdrmZULloZdt
	 3+Q+XrToL+LBkScbucIBKpP1Naj4Z1pGGinGQS+toyiLgA8JsGakGt7Dsf3M0MmtdHcay
	 tu0dxtwqcVhlGcu8Z6x8iMVXvjFEAn0bIAPsg6tZIbyM2JwHA91ULLj2+VNuq1QFVPunb
	 9ncehqmRn4GAaj4wu5jroUxH/xECoPv/o6p9zNIEuON06vrvxKtB7aSnnYDidGelFrVvj
	 vRPZqn4w8qPTGXfWCTg+LcoDUm28r00F0xabX9hMO54dQM/Y5Iq3h1W4frX6Vwp4RhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEYFrq+W;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08BB606A332
	for <linux-m68k@lists.linux-m68k.org>; Mon, 21 Dec 2026 10:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08BB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEYFrq+W
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3EF88400D9;
	Mon, 21 Dec 2026 10:07:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB2931F000D9;
	Mon, 21 Dec 2026 10:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847663;
	bh=3QAZHWrncPFgk3HXNUSJi+7LsLIN9TEXy3Vm/CAf1s0=;
	h=From:To:Cc:Subject:Date;
	b=MEYFrq+WW2f0IMH94OsbKNoDGY3VAVanXWxe27iFwqdvdykNx1/VlLPCYFpmbgkOR
	 ZtJ+TntjbRtCjymYt488XG2n7z+DS6u2XtQEpcJKknAr0VbN4DD6SYUAiIHhQQvRa6
	 PpWoFv+CPCMGXX+BiIQVKnUHgq1Rgo5Muksh/iqKuej7XhCLG69lWffff/59LDc/cM
	 VR1YUlQiMaisWx76+6oLdf/CbycmCHU0xLQCrIiYCeqTngx+ZHAPLKK1L8UY/xfdPD
	 oOsaYLzfnperun2oESTCTl7bCav9wu5h2Z2aAFt/9qNGBuBfY7V1SUMZGoi9ZSa9gR
	 aTcunXeMqiXmA==
From: Geert Uytterhoeven <geert@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Geert Uytterhoeven <geert@linux-m68k.org>
Subject: [GIT PULL] m68k updates for v7.5
Date: Mon, 21 Dec 2026 11:07:38 +0100
Message-ID: <20261221100738.3168545-1-geert@kernel.org>
X-Mailer: git-send-email 2.43.0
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

From: Geert Uytterhoeven <geert@linux-m68k.org>

	Hi Linus,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/geert/linux-m68k.git m68k-for-v7.5-tag1

for you to fetch changes up to d96ad826a0b38852a58642cb77b63eadabb564a2:

  m68k: Handle all six syscall arguments in syscall_[gs]et_arguments() (2026-12-15 22:37:35 +0100)

----------------------------------------------------------------
m68k updates for v7.5

  - Add initial BPF JIT compiler support,
  - Defconfig updates,
  - Miscellaneous fixes and improvements.

Thanks for pulling!

----------------------------------------------------------------
Christian Zietz (1):
      m68k: Preserve fixups during dead code elimination

Daniel Palmer (7):
      m68k: Define m68k-specific syscalls with SYSCALL_DEFINEn()
      m68k: mm: Set min_low_pfn to the start of RAM
      m68k: Add and use wrapper for FPU inline asm
      m68k: Add and use defines for 68060 PCR register
      m68k: Add helpers to read and write the 68060's PCR
      m68k: Show the 68060's PCR in /proc/cpuinfo
      m68k: Handle all six syscall arguments in syscall_[gs]et_arguments()

Finn Thain (1):
      m68k: Handle put_user() faults more carefully

Geert Uytterhoeven (1):
      m68k: defconfig: Update defconfigs for v7.4-rc1

Graeme Harker (1):
      m68k: irq: Fix irq numbering in m68k_setup_user_interrupt()

Kuan-Wei Chiu (1):
      m68k, bpf: Add initial BPF JIT compiler support

Nicolas Schier (1):
      m68k: Use target specific temporary files

Thorsten Blum (6):
      m68k: atari: Reject bare switches parameter
      m68k: atari: Use strscpy() in atari_switches_setup()
      m68k: amiga: Mark amiga_model as __initdata
      m68k: amiga: Mark sine_data as __initconst
      m68k: amiga: Use clamp() in amiga_mksound()
      m68k: Bound writes in *_get_model() callbacks

 .../features/core/eBPF-JIT/arch-support.txt        |    2 +-
 MAINTAINERS                                        |    6 +
 arch/m68k/Kbuild                                   |    2 +-
 arch/m68k/Kconfig                                  |    1 +
 arch/m68k/Makefile                                 |   20 +-
 arch/m68k/amiga/amisound.c                         |   14 +-
 arch/m68k/amiga/config.c                           |    8 +-
 arch/m68k/apollo/config.c                          |   12 +-
 arch/m68k/atari/config.c                           |   49 +-
 arch/m68k/bvme6000/config.c                        |    6 +-
 arch/m68k/configs/amiga_defconfig                  |    2 -
 arch/m68k/configs/apollo_defconfig                 |    2 -
 arch/m68k/configs/atari_defconfig                  |    2 -
 arch/m68k/configs/bvme6000_defconfig               |    2 -
 arch/m68k/configs/hp300_defconfig                  |    2 -
 arch/m68k/configs/mac_defconfig                    |    2 -
 arch/m68k/configs/multi_defconfig                  |    2 -
 arch/m68k/configs/mvme147_defconfig                |    2 -
 arch/m68k/configs/mvme16x_defconfig                |    2 -
 arch/m68k/configs/q40_defconfig                    |    2 -
 arch/m68k/configs/sun3_defconfig                   |    2 -
 arch/m68k/configs/sun3x_defconfig                  |    2 -
 arch/m68k/hp300/config.c                           |    4 +-
 arch/m68k/include/asm/fpu.h                        |    6 +
 arch/m68k/include/asm/m68060.h                     |   36 +
 arch/m68k/include/asm/machdep.h                    |    2 +-
 arch/m68k/include/asm/syscall.h                    |   20 +-
 arch/m68k/include/asm/syscalls.h                   |   16 +-
 arch/m68k/include/asm/uaccess.h                    |   10 +-
 arch/m68k/kernel/head.S                            |    3 +-
 arch/m68k/kernel/ints.c                            |    3 +-
 arch/m68k/kernel/process.c                         |   19 +-
 arch/m68k/kernel/setup_mm.c                        |   28 +-
 arch/m68k/kernel/signal.c                          |   63 +-
 arch/m68k/kernel/sys_m68k.c                        |   38 +-
 arch/m68k/kernel/vmlinux-nommu.lds                 |    2 +-
 arch/m68k/kernel/vmlinux-std.lds                   |    2 +-
 arch/m68k/kernel/vmlinux-sun3.lds                  |    2 +-
 arch/m68k/mac/config.c                             |    7 +-
 arch/m68k/mm/motorola.c                            |    2 +-
 arch/m68k/mvme147/config.c                         |    6 +-
 arch/m68k/mvme16x/config.c                         |   17 +-
 arch/m68k/net/Makefile                             |    2 +
 arch/m68k/net/bpf_jit_comp.c                       | 1752 ++++++++++++++++++++
 arch/m68k/q40/config.c                             |    6 +-
 arch/m68k/sun3/idprom.c                            |    4 +-
 arch/m68k/sun3/sun3.h                              |    3 +-
 arch/m68k/virt/config.c                            |   11 +-
 arch/m68k/virt/platform.c                          |    3 -
 49 files changed, 1975 insertions(+), 236 deletions(-)
 create mode 100644 arch/m68k/include/asm/m68060.h
 create mode 100644 arch/m68k/net/Makefile
 create mode 100644 arch/m68k/net/bpf_jit_comp.c

Gr{oetje,eeting}s,

						Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
							    -- Linus Torvalds
