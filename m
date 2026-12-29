Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540041;
	b=kHptQFNohC0X6TI6+df7mwM2dhlHPJyMy/+DsBGar55QU17sVB3qRqwuwv12Sxg7A8W4
	 /TAiRuTIWH722l0ambAtO7DjIBAB5sNigZHUI2WLKzJStpXcWa90f0sZXXXzurIdTWq+n
	 fp7+huHCe/fda3WzyGqMaLA636akqOXB5+u0Q1mxyDheR2GhYUzUEkJYM6KpKt5Dis4cM
	 Pm3zjw9vM+hBPrFGadvdvkmO+Ec08o21ae4T6GkaiNH/ED/PM5yGCSXuYjA479HARlVtO
	 UTxCwku0vsBEWhnp1E1lpznqI4zJPM7Fzk2w3b8Ou1P7FoY/6DqaLW/y8b9hE4gHGng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540041;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=zNUaCAWSDXIsjXthTUCkUv8W1T+OMDeJuxIz7zLcWlg=;
	b=B3RkXROn+dtV0IL5vZPQ2xIFgtuE8L7lEaeZhO/VLkDRzw/lJuchq1qE0PKnKjNjNSMb
	 xZ4aSuUB2bKuDEkuNE6c4gL81HBDpXAXBPtdoXzYM2nMqlRhddf7VVVehplT4zAVmEIgq
	 jG9DVbh0VsnA0/84NTJw719sgA7JuzMv/XE/cSsFhuQIw4x75taQFCApnasUL009iUQ7/
	 0NFW3NR0PsY47x3LVCV4/RwGw6U6vFOF264mLgyojwhpCF+zvkK8a7BGj5AS2C3eJTfIl
	 hYXar+6io0MSJ7YKxYSYjzxj0A4/9zR0cGppXcPKjcJlJzaWQZZpaXfANxWbfNIDPGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YXxKK3mQ;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB83D606A31F;
	Tue, 29 Dec 2026 10:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB83D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YXxKK3mQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798540041; x=1830076041;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zNUaCAWSDXIsjXthTUCkUv8W1T+OMDeJuxIz7zLcWlg=;
  b=YXxKK3mQ2gZAZ26NxsnPIhn3YOU8lx/eQSTQajAPVpytfrhV95Fhx7hj
   36j3BA2gK99XQiTkhryNIXJ2AHn2QaQdEgeq8SyPWafUBod3AsYh7hoVM
   LcrM7r0kYbzhgQmTkSPIy0rU9hClAUMCm9IeAsB2fQ+JLLg3ohNitaSxV
   HdPuvT+QBDeOi9c9JWKDPho99Mgbj4oP52NLw+dFirOSkZWpjkB/Kb3I4
   BoBz0Q9Bw0lCXLxVquTZTpnV566dXOx/5++etnhGTNmfjSRkCClVlccNi
   c6GXBhvN4HZihStMsFyOU/zsRGUZ6KDNez/D08xqYcPEvwIvdEhunhDbP
   A==;
X-CSE-ConnectionGUID: wMn0u6NJRqGb5ZKOI0vyYg==
X-CSE-MsgGUID: aBIX2tx7Sha/D5i8AtEiFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7609486"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7609486"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:27:20 -0800
X-CSE-ConnectionGUID: /ULk5QMiTp6zEVxFyFszkQ==
X-CSE-MsgGUID: o6SSD2JHTsWXFrb6Z4kcdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20195331"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:27:18 -0800
Date: Tue, 29 Dec 2026 12:27:15 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: Re: [PATCH] spi: pxa2xx-pci: fix clock leak on unregister
Message-ID: <azOLA5iiiO2HYnze@ashevche-desk.local>
References: <20261219041447.272337-1-26031212453@stu.xidian.edu.cn>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219041447.272337-1-26031212453@stu.xidian.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 19, 2026 at 12:14:47PM +0800, Xincheng Wang wrote:
> pxa2xx_spi_pci_clk_register() registers a fixed-rate clock using
> clk_register_fixed_rate(), which allocates a struct clk_fixed_rate.
> However, pxa2xx_spi_pci_clk_unregister() calls clk_unregister(), which
> unregisters the clock without freeing the allocated struct clk_fixed_rate.
> 
> This leaks a 64-byte struct clk_fixed_rate whenever the device is removed
> or probe fails after clock registration, as reported by kmemleak during
> driver unbind testing in QEMU.
> 
> Use clk_unregister_fixed_rate() in pxa2xx_spi_pci_clk_unregister() to
> properly free the fixed-rate clock structure.

> Compile-tested on x86-64 with W=1 (no physical hardware).

This paragraph may go after the '---' line below.

> Fixes: afa93c9017fd ("spi/pxa2xx-pci: Add common clock framework support in PCI glue layer")
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
> ---

Otherwise LGTM,
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


