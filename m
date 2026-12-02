Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218107;
	b=TUVA1zJPoZY53YzkpvPzurn9G6EZeuOTHpGnw40/PyQWwKNrDRmxeyVTEnt1AzxS3L5x
	 /VzO7hAbDlQr0Z56kAKI5bkeDIdAXo4RgBKQqaZYPN2FtTT3MjSqtF0Sx1yGOQh8Zl/aw
	 k4xM1ftOQ4sSMEP9CHuMidM/SHkdkv8QBOgpE9LbbNRjJBqCntu/nFGwoAqaT3ZOdNsMF
	 MnC48tuXlWcMRabXnKcqLfOCUMAxS+xUPLcd9Ock/jS5/AovFSq/EAyyy8oE+UQMPKTkE
	 qIFjp6Dr8qZK5rosdWsJVnf7ZYabWgZPqXdqpyeOzPqgORi+cZK+bSoIN7/FIpSNWZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218107;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=89VINFttjmFBkrb4NUWIwYPQ3vI03EHzgOOYF0lDw84=;
	b=M1yVCcsfCVIUj2cEQByoy4Vp//3I1GZkIJ1WIDFRqiTHYcn7iQ/hlgep+we+I+qJ/p9h
	 gz1UHTpn1AuD/n6Xbv6NYGB3et5crLbFhzwi33DRM8YTxAN3TXHG2mVoh+z2U7+osnQqm
	 nguH07ZKkIQ4cszQ0WtHw+u3/7cjucojrmRIZA7ZWNP6E9MgKkZe9vgSZdOTFV1w9DdIO
	 AGmBhuxSaCsx8aQo6rrKtRvGP2+77W+dO95NiacFWiHnT3x00WKoql0NgWd1drZM9lVYh
	 eesbjxtkPADQTnl6llSN3xPElGAVZ226i3yIPBMjmHhxXV16BKmFpwuiNjOD3gloVhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UMmoYoYD;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6CD606A31A;
	Wed,  2 Dec 2026 13:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A6CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UMmoYoYD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796218107; x=1827754107;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=89VINFttjmFBkrb4NUWIwYPQ3vI03EHzgOOYF0lDw84=;
  b=UMmoYoYDlUHb8emcZQCsMIE9K+NZNcEGJQEZNteLDLpe93voCbOj+Yvp
   EcT5qaBZizXSOeWJH0lJ3kiVQdASNJbewi+ozPRx03TounnBOaJaYg2G6
   zH3Rm8ppfmTW2606PNSYlI5g6NTDAK+vTiZk2i9o0t6JrVqcmDOBMuObf
   j06nqmQBriayNcwop6au2Hbe7TY/BZaCPDyxtSqFBHrH8V7gP/yW5QHst
   N7E9RzUG2u+gqk/S3ML2BKdWdjVn5ZINnPk6QOOPJWkiZsT+VN91drEIY
   mqsyV92Ws56ETMpIec8zN/8rj5LCK3nMPc2+AIOyyL3BM+L1DfqEAR61A
   w==;
X-CSE-ConnectionGUID: SYVf7Bf7Q1e5V2znVJ57/A==
X-CSE-MsgGUID: xy0ONo8fTgG9aKsqH7x8mg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5023257"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5023257"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 05:28:26 -0800
X-CSE-ConnectionGUID: KejuqWigQL2TM5indCtu/w==
X-CSE-MsgGUID: PhQr/y4LTDyUMmI8gl41uw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13340609"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 02 Dec 2026 05:28:23 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id ECEA098; Wed, 02 Dec 2026 14:28:21 +0100 (CET)
Date: Wed, 2 Dec 2026 14:28:21 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>
Cc: Mark Brown <broonie@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Lukas Wunner <lukas@wunner.de>, Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v17 5/6] spi: pxa2xx-pci: restore LPSS private register
 state across S3 resume
Message-ID: <20261202132821.GY953667@black.igk.intel.com>
References: <20260930160629.1822-1-fourdollars@debian.org>
 <20260930160629.1822-6-fourdollars@debian.org>
 <20261001041301.GC176164@black.igk.intel.com>
 <CAAT15mPZnOd+kmZv-SuM6QHTqT_s5aDAs8j9Re6PnbuLWtytWg@mail.gmail.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAAT15mPZnOd+kmZv-SuM6QHTqT_s5aDAs8j9Re6PnbuLWtytWg@mail.gmail.com>

Hi,

On Wed, Dec 02, 2026 at 07:15:25PM +0800, Shih-Yuan Lee (FourDollars) wrote:
> Hi Mika,
> 
> On Thu, Oct 1, 2026 at 12:13 PM Mika Westerberg
> <mika.westerberg@linux.intel.com> wrote:
> >
> > Hi,
> >
> > On Thu, Oct 01, 2026 at 12:06:28AM +0800, Shih-Yuan Lee wrote:
> > > On platforms where Intel LPSS SPI is enumerated as a bare PCI device
> > > (such as the Apple MacBook8,1 on Lynxpoint-LP), the LPSS power island
> > > loses power during system sleep and powers up with the controller held
> > > in reset. Because the device lacks ACPI companion objects or MFD
> > > binding, neither drivers/acpi/x86/lpss.c nor drivers/mfd/intel-lpss.c
> > > restore the private register context across S3 resume.
> >
> > Hmm, how is that possible? The LPSS is a single PCI device that only the
> > the LPSS MFD driver binds to. I don't think it is any different in Apple
> > platforms than any other regular PC platforms in that sense. What does
> > lspci -vv show on this system?
> 
> On MacBook8,1 (Broadwell / Intel Wildcat Point-LP PCH), the Serial IO
> controllers are exposed as separate PCI functions under 00:15.x rather
> than a single multifunction MFD device handled by intel-lpss-pci:
> 
> - 00:15.0 [8086:9ce0]: Wildcat Point-LP Serial IO DMA Controller (dw_dmac_pci)
> - 00:15.2 [8086:9ce2]: Wildcat Point-LP Serial IO I2C Controller #1
> - 00:15.4 [8086:9ce6]: Wildcat Point-LP Serial IO GSPI Controller #1
> (pxa2xx_spi_pci)
> - 00:15.5 [8086:9ce3]: Wildcat Point-LP Serial IO UART Controller #0 (8250_lpss)
> 
> Relevant `lspci -vvnn` excerpt for 00:15.0 and 00:15.4:
> 
> 00:15.0 DMA controller [0801]: Intel Corporation Wildcat Point-LP
> Serial IO DMA Controller [8086:9ce0] (rev 03) (prog-if 02 [EISA DMA])
>     Subsystem: Intel Corporation Wildcat Point-LP Serial IO DMA
> Controller [8086:9ce0]
>     Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
> ParErr- Stepping- SERR- FastB2B- DisINTx-
>     Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort-
> <TAbort- <MAbort- >SERR- <PERR- INTx-
>     Latency: 0, Cache Line Size: 256 bytes
>     Interrupt: pin B routed to IRQ 20
>     IOMMU group: 3
>     Region 0: Memory at c181c000 (32-bit, non-prefetchable) [size=4K]
>     Capabilities: [80] Power Management version 3
>     Flags: PMEClk- DSI- D1- D2- AuxCurrent=0mA PME(D0-,D1-,D2-,D3hot-,D3cold-)
>     Status: D0 NoSoftRst+ PME-Enable- DSel=0 DScale=0 PME-
>     Kernel driver in use: dw_dmac_pci
>     Kernel modules: dw_dmac_pci
> 
> 00:15.4 Serial bus controller [0c80]: Intel Corporation Wildcat
> Point-LP Serial IO GSPI Controller #1 [8086:9ce6] (rev 03)
>     Subsystem: Intel Corporation Wildcat Point-LP Serial IO GSPI
> Controller #1 [8086:9ce6]
>     Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
> ParErr- Stepping- SERR- FastB2B- DisINTx-
>     Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort-
> <TAbort- <MAbort- >SERR- <PERR- INTx-
>     Latency: 0, Cache Line Size: 256 bytes
>     Interrupt: pin C routed to IRQ 21
>     IOMMU group: 3
>     Region 0: Memory at c181a000 (32-bit, non-prefetchable) [size=4K]
>     Capabilities: [80] Power Management version 3
>     Flags: PMEClk- DSI- D1- D2- AuxCurrent=0mA PME(D0-,D1-,D2-,D3hot-,D3cold-)
>     Status: D0 NoSoftRst+ PME-Enable- DSel=0 DScale=0 PME-
>     Kernel driver in use: pxa2xx_spi_pci
>     Kernel modules: spi_pxa2xx_pci

Okay thanks for sharing. Yeah in this case it would be good if you could
somehow take advantage of the LPSS code on the MFD side.
