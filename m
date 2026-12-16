Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380593;
	b=2W+OBHCS6nIi0nqUWobAzgTn09S6YZiL0o30EH3nYrh54ZGTRlCOZmEMhz4gv9Haq34X
	 ns9GdXsGtl6aKC4PiiDup6FP/hzmiHyJEQ+/NLkJ0j/rZB5fmQoGDgtZsPn2UA9SqOhRn
	 x6slfXlUUE4x8wUXZy6Y9+mkzVeXabPLlF8Xmbw5PoltyNWxv5ldS9orMHYwx2rdc6nho
	 y+rzrbz/n4GvX/Uxq8M6j2VIQ/S3Cm7M49pD/9qmc76W+fIsSHV6QoyCzCwYsfQUKCFPf
	 5iaMKsH+XzvuIByI0x3ErTDXGHki5OdtxMFXri+jAr9qELmQrB9tfU4d1AQuqL/q/BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380593;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=61AgZWlOD3utBwPKDS9ppAuxag+KU5wS/YDlZp+e3KE=;
	b=P8boq/5lktt8p3nXbVeatv89RK8Y5iAOCjXrctjB2KXuD6m41KQ3kjNzsASYEJ2PJTli
	 AFCT8qMFjPxR67QBfNqaBEd0jLO/IwLk9h95aGxirwMMmYu1xZvvxZdanpBOyCd34kz7n
	 Jmq8q48AystTBHCKsimRUM1WelTZrfZucqES0oAj5gQ5GUMY8j+obXmvpE7eLkSu7aIfo
	 TUL3djHjF+YcYnZjEeqa8t2ocOxmKXVTR3A9m9Kg1NoT7u4tLMH+oxAgjx5sIlQVMaamQ
	 c167kG4hD/y9Go/3Q3c0GoIxgUMr73PXx6Q8jwb4UDJAV4wVyA2U6ySA6tmKViQ9WZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MjkDVgzI;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459B6606A31D;
	Wed, 16 Dec 2026 00:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 459B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MjkDVgzI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797380592; x=1828916592;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=61AgZWlOD3utBwPKDS9ppAuxag+KU5wS/YDlZp+e3KE=;
  b=MjkDVgzIy81bb2hlD2hKiYIbWfFW9Gctycv0uO4pbKZzVvNl1nHVYBtM
   Sw8c9/J/tc9D4qYfsmhUhHagBfaHEJc5XFlGe6277qd+4OkEZCNO3eLz2
   d/X1etoDiLmdx+25IiFoO9d8JAQXrl76ByKUvpZINRR+q9NxddV91rRVO
   ZgZOpbTc6ZQ1JghLIrWsXFLpBKc/hUZrX66eD/pMCiBEkCCVwPP9x++9k
   ujBwM1psiISiK+DX9omHvFUnU3aO4rVlHJPXneVwLYWg/rh9bPAkkSAq5
   4fFdLf+rcGshZ3+pqRvlbfb9ARRqtFux3GPyEH4zIBTt+orKsxCucjx5q
   w==;
X-CSE-ConnectionGUID: 5KMyt5V+TLSQjyUEyoKfiQ==
X-CSE-MsgGUID: WHmTsTw+SdGgpas6HRWg/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6475428"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6475428"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:23:12 -0800
X-CSE-ConnectionGUID: MKFajhllQ8efADje/VFSlQ==
X-CSE-MsgGUID: YzZ5aKH3QM6hoApZfFdaHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17123096"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:23:09 -0800
Date: Wed, 16 Dec 2026 02:23:07 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Christoph =?iso-8859-1?Q?M=FCllner?= <christophm30@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] spi: pxa2xx: Load idma64 before the platform driver
Message-ID: <ayHZ6xRKswCgFldZ@ashevche-desk.local>
References: <20261215232227.2415847-1-christophm30@gmail.com>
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
In-Reply-To: <20261215232227.2415847-1-christophm30@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 12:22:27AM +0100, Christoph Müllner wrote:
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

> intel-lpss has a soft dependency on idma64, but this has no effect if
> intel-lpss is built-in, as e.g. in the Fedora kernel. So other machines
> with an LPSS SPI controller are probably affected, too.
> 
> Add idma64 to the soft dependencies of spi-pxa2xx-platform, so that it is
> loaded first and gets added to the initramfs, too.

Yeah, I saw something like this but on the platform with PCI enumerated SPI.
So, what about moving these soft dependencies to the core module
drivers/spi/spi-pxa2xx.c?


-- 
With Best Regards,
Andy Shevchenko


