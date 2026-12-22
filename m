Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940862;
	b=ruwtcq01RYay3kksDdQQt4jEtWGe7uLW9ECnS1OSfMNc1iacwjQiyBjg8RcS+mkuuK8W
	 d5uAR3FTHQAckj0OcDHsyQaBmk/9W0B02YbMRrNCrrf1QD155wIXsRKIq3JGlJmzxHeXt
	 tZDnZCZRrr5gJutAbnK3kdmpRsUeozsHm4GPwzJVwNTpqV7hzSDKK0+BQ0xpH0GCGo6UY
	 sox+vmxmplEF5WZE7nlD4/IXi0i1NoX0ISLZYsy/G1DjWPd5o0JGc9QAiQ1vYOXildwIp
	 0ddGZV9zDtba3DSEYkVN4SIG0WqPogBtdhvrkXDAChIbqrR6VVl8+EaxBqT4VTwNyig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940862;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DGHzY3acWJOyoCQwq7eFHETSRYZrKIs5W5sb9Q9PnGE=;
	b=kaMze8rg9/Mn1e+GbTXaGkWYNZC3L4eK7fWexajAK6G9lfuj+nYjA3v/GuPgLWBFpSE9
	 xXQe8jAcM8e3RVg8KanoVhAAsOGUQB88+zex7XbBCa5+c2hVofD6oFWh+AvZjqI7Z9JJZ
	 98ImGK9J0ztNSAQEIGiz8oC8+1egjVUnKiVuvIr0P7F+YpRI2PH1WTbDG9vvChOqg+c4D
	 Yuvmo71f1fQlyVT3izQk+14ycyVEBfV/TDmrdGNvUZRTYCdrFkNLJeY7BfEeC4jAb7CgE
	 brK8yWEq+Wg6Qrn0OoihhGSSysLpcNGUNntcJsYpQ7zud63PYNJC79nRh4AyXtFVaFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jCLIAZPa;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D1F606A334
	for <linux-m68k@lists.linux-m68k.org>; Tue, 22 Dec 2026 12:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59D1F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jCLIAZPa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797940863; x=1829476863;
  h=date:from:to:cc:subject:message-id;
  bh=DGHzY3acWJOyoCQwq7eFHETSRYZrKIs5W5sb9Q9PnGE=;
  b=jCLIAZPadZ7F7WtESyKOoEu6o4Q6OOtr3EttIhSeZ8msukgEtAO7ESp2
   oj6i92hqP0AxVtdSxR0Dg+eGXiQ6GdSEz6g9tbOCTXG7tvsukIxiGGqCW
   ty1gv9+JzWLKOM5EuahQK9kkOQ9vkzAP9gGMClr+lxz1yvuOBRLYGFlH7
   Rh/1LYeKrq7Bo5s0Ma3nPaJD+r2iIGqUXAu6oXCXCxP1b2vhORNEGf8zm
   zeH0ZuwqEDuWIE1tGktw55a7iNjWPwJhQAu4wpwHv/dLrq7WSVXHzBPYo
   uDjOXUb4uB32BpcTA10vbuxb+WbC7wsxSIIhD608lUh259VU8b2kHoYWL
   g==;
X-CSE-ConnectionGUID: EmRle3i3QtiIUeASUOpWrw==
X-CSE-MsgGUID: Hc9Goz9UTByL83MrXACNQA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6945878"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6945878"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 04:01:02 -0800
X-CSE-ConnectionGUID: 1F7vgWCXQUajtNA3Tb6fFw==
X-CSE-MsgGUID: cHAEMVuDSASrWmKGnPGpQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20682611"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 22 Dec 2026 04:01:00 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfyY5-000000000p1-3ukA;
	Tue, 22 Dec 2026 12:00:57 +0000
Date: Tue, 22 Dec 2026 13:00:38 +0100
From: kernel test robot <lkp@intel.com>
To: Greg Ungerer <gerg@uclinux.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-m68k@lists.linux-m68k.org,
 uclinux-dev@uclinux.org
Subject: [gerg-m68knommu:armnommu 3/3]
 arch/arm/mm/alignment.c:799:25: sparse: sparse: incorrect type in argument 1
 (different address spaces)
Message-ID: <20261222125208.LLovKOhB-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gerg/m68knommu.git armnommu
head:   656cac8a17e47e4bb9bf74d10c9b45d5297f455a
commit: 656cac8a17e47e4bb9bf74d10c9b45d5297f455a [3/3] ARM: versatile: support configuring versatile machine for no-MMU
config: arm-randconfig-r2310-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222125208.LLovKOhB-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222125208.LLovKOhB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222125208.LLovKOhB-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> arch/arm/mm/alignment.c:799:25: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __user *ptr @@     got unsigned int [usertype] *ip @@
   arch/arm/mm/alignment.c:799:25: sparse:     expected void const volatile [noderef] __user *ptr
   arch/arm/mm/alignment.c:799:25: sparse:     got unsigned int [usertype] *ip
>> arch/arm/mm/alignment.c:814:25: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __user *ptr @@     got unsigned short [usertype] *ip @@
   arch/arm/mm/alignment.c:814:25: sparse:     expected void const volatile [noderef] __user *ptr
   arch/arm/mm/alignment.c:814:25: sparse:     got unsigned short [usertype] *ip

vim +799 arch/arm/mm/alignment.c

c2860d43f5dfab5 George G. Davis   2009-06-04  792  
1bb9fb0a147f9db Russell King      2019-09-06  793  static int alignment_get_arm(struct pt_regs *regs, u32 *ip, u32 *inst)
67e15fa5b487adb Russell King      2019-08-31  794  {
67e15fa5b487adb Russell King      2019-08-31  795  	u32 instr = 0;
67e15fa5b487adb Russell King      2019-08-31  796  	int fault;
67e15fa5b487adb Russell King      2019-08-31  797  
67e15fa5b487adb Russell King      2019-08-31  798  	if (user_mode(regs))
67e15fa5b487adb Russell King      2019-08-31 @799  		fault = get_user(instr, ip);
67e15fa5b487adb Russell King      2019-08-31  800  	else
25f12ae45fc1931 Christoph Hellwig 2020-06-17  801  		fault = get_kernel_nofault(instr, ip);
67e15fa5b487adb Russell King      2019-08-31  802  
67e15fa5b487adb Russell King      2019-08-31  803  	*inst = __mem_to_opcode_arm(instr);
67e15fa5b487adb Russell King      2019-08-31  804  
67e15fa5b487adb Russell King      2019-08-31  805  	return fault;
67e15fa5b487adb Russell King      2019-08-31  806  }
67e15fa5b487adb Russell King      2019-08-31  807  
67e15fa5b487adb Russell King      2019-08-31  808  static int alignment_get_thumb(struct pt_regs *regs, u16 *ip, u16 *inst)
67e15fa5b487adb Russell King      2019-08-31  809  {
67e15fa5b487adb Russell King      2019-08-31  810  	u16 instr = 0;
67e15fa5b487adb Russell King      2019-08-31  811  	int fault;
67e15fa5b487adb Russell King      2019-08-31  812  
67e15fa5b487adb Russell King      2019-08-31  813  	if (user_mode(regs))
67e15fa5b487adb Russell King      2019-08-31 @814  		fault = get_user(instr, ip);
67e15fa5b487adb Russell King      2019-08-31  815  	else
25f12ae45fc1931 Christoph Hellwig 2020-06-17  816  		fault = get_kernel_nofault(instr, ip);
67e15fa5b487adb Russell King      2019-08-31  817  
67e15fa5b487adb Russell King      2019-08-31  818  	*inst = __mem_to_opcode_thumb16(instr);
67e15fa5b487adb Russell King      2019-08-31  819  
67e15fa5b487adb Russell King      2019-08-31  820  	return fault;
67e15fa5b487adb Russell King      2019-08-31  821  }
67e15fa5b487adb Russell King      2019-08-31  822  

:::::: The code at line 799 was first introduced by commit
:::::: 67e15fa5b487adb9b78a92789eeff2d6ec8f5cee ARM: mm: fix alignment handler faults under memory pressure

:::::: TO: Russell King <rmk+kernel@armlinux.org.uk>
:::::: CC: Russell King <rmk+kernel@armlinux.org.uk>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
