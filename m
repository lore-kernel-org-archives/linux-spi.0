Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634805;
	b=WxDl3wcWHI5GON/29tjPdngD7uBc9CZl5u39DLN96fkbIoErzUEMV1/pzJ15OFzu50Wy
	 WHVTG8442V48JpleChxMc5DCBxdmyHlpLvT7bYr4FJNZ0BjDArMbdD4K2tavN4XD5KVvQ
	 nRxXQdrfsSxncYhpq/mWrVUxTZ1oErmm/ZCGTNnQX/Se6UMZU+XUqFcemeW07Bj1FH80Z
	 WNMa41qQ4/vJXCWiKJYtE1fxcO2jvG3LACtqbojUu9cXZjfug2j1CF779IVmfmMrH1X0j
	 FfjAocY9KBnc5norj4JAK0mxnSelzqEmzhK1qcVcnhRYdYeJVoDyX3ioePxJ1o9lK1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634805;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=oL9eLqrPGuOIjNbT6np37H6/OWXnDyHgx6zmhPrHVfA=;
	b=ipAX2d09PwKPtX/sm998m0/hZNkxRjPVlvwMbdISDxcFnAfOfjZsLFDBdlSEsFhTs2K4
	 AKe79asSAsugp1k8WdbYyB1CyHNUKTOJU4moRZBxzvkCzWfQ3rqTKKePU5ChyeWRKjb/O
	 uT1UyZx637NXelEHiXJ8N9k9zMbh0YVYECsiaa1jsIPBWEWmMU/zTdkfbsg42akIXt72a
	 Ky4rcl6edUrQkdOPeAB1l32fJLoaL67iothDjvuW0Ot6lIxfmTRtYJ0iKwL60qzuI1Ncu
	 hduRHXZl+KU4NLNXZVAhGD1xFq0IepGEvdCTfI9Sd+ZX+2M4P7ztepO2pXtrNfX6Now==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cjSqDPKN;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A12606A6A8;
	Fri, 18 Dec 2026 23:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A12606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cjSqDPKN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797634805; x=1829170805;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=oL9eLqrPGuOIjNbT6np37H6/OWXnDyHgx6zmhPrHVfA=;
  b=cjSqDPKNU+35/Fi5yRgDn96yhIXABNAblUsfpmB9ayboQnm+WwHArE0u
   4E0DQyW3QBeSVm5F9MoajRClKGiKYsTV0vGBnOuPZWax7hwaw1ZOB4bSt
   vkWb0aFyDcm27XOZq5UojXdxb2BYdpmbWRjxa+72e2XHuzY4Nfkm32iwJ
   fSFjeVhkvMyPLq5r44AcFEtaOLM2Bs8YRq42XIFUbokXBQCRs3IlnP8yT
   aE6Hw/e7/DcTt67hEJvGn5dvdV4MjdWErKioV/tyCBPPAMe2Uozbx2KRB
   s0q6fKoEEIUs1N5E+fHL98xLIZ1uZ1iud5+BLTmx/MF7Np7fk0DtRkKUN
   w==;
X-CSE-ConnectionGUID: d4X836LnQJKV9TrtaoVFOQ==
X-CSE-MsgGUID: YsJ2XFhoROKx5rbVpoXAxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6849807"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6849807"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:00:05 -0800
X-CSE-ConnectionGUID: jeOt1b19S6uAnzA8yqbHwQ==
X-CSE-MsgGUID: ABzmPsGjSYqszEFh8B0HPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18309510"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:00:02 -0800
Date: Sat, 19 Dec 2026 00:59:59 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Christoph =?iso-8859-1?Q?M=FCllner?= <christophm30@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] spi: pxa2xx: Load idma64 before the controller drivers
Message-ID: <ayW674MzTdIzyERb@ashevche-desk.local>
References: <20261217194157.10786-1-christophm30@gmail.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217194157.10786-1-christophm30@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 17, 2026 at 08:41:57PM +0100, Christoph Müllner wrote:
> On Intel LPSS, the DMA channels of the SPI controller come from idma64.
> If both drivers are modules, spi-pxa2xx-platform may probe the controller
> before idma64 is loaded. As it requests the DMA channels only when it
> probes, the controller then stays in PIO mode:
> 
>   pxa2xx-spi pxa2xx-spi.5: no DMA channels available, using PIO
> 
> This happens on every boot of a Huawei MateBook 16s (CREF-XX) with the
> Fedora kernel: spi-pxa2xx-platform is loaded from the initramfs, and
> idma64 about three seconds later from the root file system.
> 
> In PIO mode the interrupt handler can't keep the Tx FIFO filled. On this
> machine a loopback transfer takes about 4.5 us per byte at 5 MHz as well
> as at 10 MHz, so at 10 MHz the clock is stopped for most of the time. With
> DMA it takes 0.8 us per byte at 10 MHz, which is the time on the wire.
> 
> The fingerprint reader of this laptop (Goodix GDIX51C0) needs the DMA
> mode: it drops the end of a reply that is read with pauses or at less
> than about 4 MHz.
> 
> intel-lpss has a soft dependency on idma64, but this has no effect if
> intel-lpss is built-in, as e.g. in the Fedora kernel. So other machines
> with an LPSS SPI controller are probably affected, too.
> 
> Add idma64 to the soft dependencies, so that it is loaded first and gets
> added to the initramfs, too. Move them from spi-pxa2xx-platform to the
> core module, so that they also apply to the PCI driver.

> Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Hmm... But it was your idea and a fix. I just reviewed it, not suggested from
day 1.

...

> +MODULE_SOFTDEP("pre: dw_dmac idma64");

For this we have

include/linux/dma/idma64.h:12:#define LPSS_IDMA64_DRIVER_NAME           "idma64"

So, add the include and

MODULE_SOFTDEP("pre: dw_dmac " LPSS_IDMA64_DRIVER_NAME);

Maybe we should do the same for dw_dmac, but that is unrelated to this change.
Of course, if you add the one, I will happily review it.

-- 
With Best Regards,
Andy Shevchenko


