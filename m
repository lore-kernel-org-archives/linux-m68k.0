Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729112;
	b=hrAJRiW5fZpiSh/OMeCCtl8gyKXZZB577aY1ZPnIjj4X0kNqnSIo5eNTX0E6qvcvgW+r
	 eVZI67Q0y3vJij+UA7dHeg9l4ypXk0ck4V5EEXm88s4/ESlSCIUeKAH0kM+33dRMaCYVF
	 adlNJ0ws1ET7YGfHtnsnfvsemMSqJl9z3hrGALFF4xsvuO4rWbo0ttcCrnkxKMZbS+2Ge
	 uANs6+Y48XG314UrRTBL/1dsTdjODQ1EyF+5HrUsJ9PSi5AqBMtPLHX5UvJGNrNyZienf
	 MzW1kcTj5M20v6S6CQUlLfT4gkYeVQuuApxiKXy59Asnl+oKHZzaavU4nTlXezqAwyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729112;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=QuE4BAoAalswqeX/p4sZxnRbyUH4KHktuf3nyJVKBGY=;
	b=tZ9YyFn4DfIN867oem6lKsgbL+521hy2S4IcdjATFgFvLssQl7hCcdnryGQMEqxEWmeR
	 mb/8OCwlep7GwPCzKFNcTxbgsore6B9hM4tzNR4Ju1ZobadZ9nPEJywlR6aCbXeDOWilA
	 ghq+lZ/kjSI9bSkM6BLtV+N3NF+yRdaPbAdyeKgD9cpwwVjwBWM3Fq7Kq1krwrnOQtbCw
	 W6R/a8sRtSS/I+19cUhBge5hi7QDPMeEbj8Y5a5OiYAjsbA/AogdE3tqIpFV3bGJdQ6oI
	 XpSQY1CKanuWUqjKP/fIh4DGyc621ZPaVjC8vffGRJbFlgTUm/2uFhFB29C0BJm7rSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="iUR4/Imd";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8B7606A680
	for <linux-m68k@lists.linux-m68k.org>; Sun, 20 Dec 2026 01:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8B7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iUR4/Imd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797729112; x=1829265112;
  h=date:from:to:cc:subject:message-id;
  bh=k796jjMrVHNu4egV85rMnK69NcEy7kDnKbTxVoO6CjU=;
  b=iUR4/ImdIdLv8oa1Ih6XWuJT2Vgc4nD2qbk9/mSX57jBkJV2IA8GJeEz
   ldfTRF6gzVv6Hhv+AlPMryY+v6kGD/ieUxCkdvxnVSsF3h25PDzXpli20
   t3pgNukD/IV/RSjoHqYZwbJio2LuXC9qNnNx0yvCvk63swv1l0FqmkVkj
   sMKsehgyAoVe2kd174I+qg11jJTt1Hg/AKl98eiq+4NgoznUv1ZnwvH99
   KtlQzepeQCa/eWNlDrOC5539upFMEOJtxw474Y1yT/PtmDp4mvGLkYlJe
   dTxx3l3JNcAPrNMVqa6qYoWbW189R1GxtNIlBb6tFTAUFwHP8PH4T/H6+
   A==;
X-CSE-ConnectionGUID: cVW/OJ72T8upctL7yoBRtw==
X-CSE-MsgGUID: o68k4B4tTK6N8lZ0Ki8Ncw==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="906764"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="906764"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 17:11:51 -0800
X-CSE-ConnectionGUID: tpIJFmgYQeuGoa36zpfnRQ==
X-CSE-MsgGUID: 7CvODOjNS3a/c/2f3X4Vpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="20082926"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 19 Dec 2026 17:11:49 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf5Sl-0000000059p-03NE;
	Sun, 20 Dec 2026 01:11:47 +0000
Date: Sun, 20 Dec 2026 02:11:13 +0100
From: kernel test robot <lkp@intel.com>
To: Greg Ungerer <gerg@linux-m68k.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-m68k@lists.linux-m68k.org,
 uclinux-dev@uclinux.org
Subject: [gerg-m68knommu:dt 7/21] drivers/gpu/drm/tegra/hdmi.h:122:9:
 warning: 'ACR_ENABLE' redefined
Message-ID: <20261220020709.dGP4erfO-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gerg/m68knommu.git dt
head:   025b3142940d444f882500dc0bd514fb1e8ee1f7
commit: a657e594b53c8c60d41b339c3441011d3bb105dc [7/21] m68k: coldfire: enable common clock framework
config: m68k-randconfig-2200-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220020709.dGP4erfO-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220020709.dGP4erfO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261220020709.dGP4erfO-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from drivers/gpu/drm/tegra/hdmi.c:36:
>> drivers/gpu/drm/tegra/hdmi.h:122:9: warning: 'ACR_ENABLE' redefined
     122 | #define ACR_ENABLE         (1 << 31)
         |         ^~~~~~~~~~
   In file included from arch/m68k/include/asm/m5206sim.h:20,
                    from arch/m68k/include/asm/mcfsim.h:21,
                    from arch/m68k/include/asm/io_no.h:35,
                    from arch/m68k/include/asm/io.h:6,
                    from include/linux/io.h:12,
                    from include/linux/irq.h:20,
                    from include/asm-generic/hardirq.h:17,
                    from ./arch/m68k/include/generated/asm/hardirq.h:1,
                    from include/linux/hardirq.h:11,
                    from include/linux/interrupt.h:11,
                    from include/linux/kernel_stat.h:8,
                    from include/linux/cgroup.h:27,
                    from include/linux/memcontrol.h:13,
                    from include/linux/swap.h:9,
                    from include/linux/suspend.h:5,
                    from include/linux/regulator/consumer.h:35,
                    from drivers/gpu/drm/tegra/hdmi.c:17:
   arch/m68k/include/asm/m52xxacr.h:47:9: note: this is the location of the previous definition
      47 | #define ACR_ENABLE      0x00008000      /* Enable this ACR */
         |         ^~~~~~~~~~


vim +/ACR_ENABLE +122 drivers/gpu/drm/tegra/hdmi.h

edec4af4c3d6d22 Thierry Reding 2012-11-15  119  
edec4af4c3d6d22 Thierry Reding 2012-11-15  120  #define ACR_SUBPACK_CTS(x) (((x) & 0xffffff) << 8)
edec4af4c3d6d22 Thierry Reding 2012-11-15  121  #define ACR_SUBPACK_N(x)   (((x) & 0xffffff) << 0)
edec4af4c3d6d22 Thierry Reding 2012-11-15 @122  #define ACR_ENABLE         (1 << 31)
edec4af4c3d6d22 Thierry Reding 2012-11-15  123  

:::::: The code at line 122 was first introduced by commit
:::::: edec4af4c3d6d225578290a9acc38c78147df55b drm: tegra: Add HDMI support

:::::: TO: Thierry Reding <thierry.reding@avionic-design.de>
:::::: CC: Dave Airlie <airlied@redhat.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
