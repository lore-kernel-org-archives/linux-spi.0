Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764683;
	b=NeoGuWqZubNP3/bONk809n6nHz+9kwf+OSjNtFGPF0/u59LyRPz7D7mLf3NNGHFLWd6a
	 JjuUS5xrP+NHVFfUywd/sBdzAIdI4Te+PkiIgrt2EK7HB8bnUN6qhe1qbGcxz3VrsC6ad
	 ySfCQ0Hhsy4qIgPZnYM2n2tx3usk9wwfSpo6qAuc/P47wbFm1hEzDb/CUCVUONOUVkFnM
	 lECcl45B9kG6WIoRtSmXeFpujBFeQwcG4HclO8nQvv5t+gSLWni5Mtenz+XnddTnmssS9
	 zyGfzeO19a6Jw2Y5J84yOLm6KS2PfMOPQ8rhONZM84PObjXOampbpebpgRdu693kcxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764683;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=Ua6+TupOJOptEKRkqQ85Fj97O8mlfPzx2VoIHtAFhAs=;
	b=MAnHXq6F/y31gMewHLM+ZOAEbYPFurS+4eMaOPYCxjJdxmcKOK9biRD58VoQ/Cq65KG4
	 lo24nMZ3XlYvQ+9xWo1ZprIHrmsjB0vyfXMP95wrhmNQqxibWSVOvOspBzz42IHZ/tP1m
	 tFj+gXPEDp28Q0DVMMgdhc/t20bcKXaCDvYikOnC+JUGPHNMwYDrjMWABjzlbv59/NNdO
	 ruaVOWnnDrs3AdfwufxrHTOrUbTlIUE2AOGy2TACMonugC4PyvSJjInKN0dDblm/Tjlyi
	 +0keJRBQozFP8bH05FoBEeyvWjtgZkynqPi3pW2DPGkXC3BmB3EIVyYoMBE5zkb1iSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CIND69hQ;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDFF606A31A;
	Sun, 20 Dec 2026 11:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BDFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CIND69hQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797764683; x=1829300683;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Ua6+TupOJOptEKRkqQ85Fj97O8mlfPzx2VoIHtAFhAs=;
  b=CIND69hQtj9LaYVGISY+EZEQAtqptNM6GpErCritg3kU5zzJ/s5MghvP
   5pScp1exgfhXU810peJ2+fB/EQfnLApduxmd3e6p+1bGByz8V1BPXSv0h
   lNFF2Av3RxkqdMtBFcaRUaXY7QsnTR+k56ZM7dTWz3p0ve6ZMfZwVZ7Ga
   AjwbnmEZsllJYueQVCo11DBpJe33nWGHieQ3X7G01jbV97FHthTMvIAf1
   qJ69eLoi6Lrxj5OeZXbme3laNRcXYh0LdnCoPd1XVxNts2I5Re404DAUQ
   2hzWzyMjTdDgFV5PVgKYToPsYmzB0cY6O8u+b2oFpMSF+CNVZ3DTJqqRI
   g==;
X-CSE-ConnectionGUID: 35HLGiZOQtySaQcjWY88wA==
X-CSE-MsgGUID: S9m4QjuOT3O8RK8dwp7QZA==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6913291"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6913291"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:04:42 -0800
X-CSE-ConnectionGUID: TpZFBuR8Qu2BFIk9uJVA2Q==
X-CSE-MsgGUID: KsWh4KCPQTOatTZFrGeZwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18579146"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:04:40 -0800
Date: Sun, 20 Dec 2026 13:04:37 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Christoph =?iso-8859-1?Q?M=FCllner?= <christophm30@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] spi: pxa2xx: Load idma64 before the controller drivers
Message-ID: <aye2RS7TKwmUeHez@ashevche-desk.local>
References: <20261220095647.660606-1-christophm30@gmail.com>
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
In-Reply-To: <20261220095647.660606-1-christophm30@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 20, 2026 at 10:56:47AM +0100, Christoph Müllner wrote:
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

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


