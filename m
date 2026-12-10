Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917739;
	b=hqUZy5qnr7VTnz/pLKFu6p4n9w3Ty9M6RWW1lwpKNHKvIPmQLxgW67GECzL8vflrKKhB
	 dn12SUo0g0jouOd7IMveCYNcLBlFgaJsGw2jAIBl7iuI9fi8TonCNysjHDL8/UBAYG1uk
	 zyPDBfgDqHtSUtRvsi/bIm7wLUwvgqNc0/Z0WzKBFeHinHoV0tDfzZnrFti47dVTYH7ql
	 SvtQPrJaklNk/pQ4/VmlDuJa37k8/9prTuJ4T7DaPOM+hK3P7ia4YXWtKgMGpQPfJYHpM
	 RcrK8NlS1Uyr5izJzpiwTTWrQAyhHborqTgQ4km4J1U7tSAsa6cVfPSfXocId/uWonw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917739;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=N2WU+Eu4TkiFT8QPOEE/GBOa+1BD9OxcSKUuJvpvF5s=;
	b=cSCpYZ/uQxYM3AuufkYeaxmcXRjpkX7slSgFgzBK8b6Q2hKDSGLV3FVc5dwSIpx9YKcK
	 ToloVhtzzYn7rpN3obi/NV7YLgcWdLK35cov9MUIlIwVrDu/0bKw7oJHkLYKlJtaMCYdL
	 /+2RWfCFCev8hOEJ4h4yk3IOj0WQYkVVPKxW03UgLuhw4//KygIbEgBW9xolJd0DS+RTL
	 1EG+DesLfz1ae3lpHyCQm8rnCJmaikEfTj4wtU56Yt5p0hpzVV8OQy15s3Os8D3Vy2xzl
	 aranZokOx2MDZdKW1w5bQ/XS5G9dPGwqqeYbPLNiCZiJQI8Qrf/qahDgffKhXklc3Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JsaaGTsg;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABC2606A31A;
	Thu, 10 Dec 2026 15:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ABC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JsaaGTsg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917739; x=1828453739;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=N2WU+Eu4TkiFT8QPOEE/GBOa+1BD9OxcSKUuJvpvF5s=;
  b=JsaaGTsgfwnkNoDePHcbKG6H2ndbNxUOn8qXW5U5EDfzG1bieVgXEMAo
   Ox9iMe96+bxMwgP5h25Bw0inhaIHcsJ6M17xXcntMUCZBFvbo9NVCNXda
   Z0lkAojKxjDFXPM9SZso1b5nPhzyYb2T+gaRrueL0kJEiMdhPbi7uRllT
   3wXIj7QI6WxlrBqknymzzEVHVI9OJ9yeiBt3J7oWDVLFWBlPJE8CytAAv
   RnErQIP9+wBsEP2+Nr6BMAbuinL4SLTRLo//zvoVIbMMnUhKs5bjGUWhe
   EaghHxfynBKaZqFA1wZ3TqO14CnfMGVi91xdbvxjc4ySV9jpq3UJyXIub
   w==;
X-CSE-ConnectionGUID: kpDkg4qnQ+mMQeZN4AHJhQ==
X-CSE-MsgGUID: MUTcVoggQJOiLXzWTDzVFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5917992"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5917992"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:48:58 -0800
X-CSE-ConnectionGUID: mIeoa5Z/Rne5cCLDJG4hhQ==
X-CSE-MsgGUID: GTb8a34ZTFuCILJH7uAMZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="17263861"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:48:55 -0800
Date: Thu, 10 Dec 2026 17:48:53 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Shih-Yuan Lee <fourdollars@debian.org>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] spi: pxa2xx: rename local status variable to ret
Message-ID: <axrJ5V4zJWyArDjZ@ashevche-desk.local>
References: <20261210153108.27122-1-fourdollars@debian.org>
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
In-Reply-To: <20261210153108.27122-1-fourdollars@debian.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 11:31:08PM +0800, Shih-Yuan Lee wrote:
> Rename the return value variable from 'status' to 'ret' in
> pxa2xx_spi_probe(), pxa2xx_spi_suspend(), and pxa2xx_spi_resume() to
> conform to standard Linux kernel coding conventions. While touching
> those lines, join the wrapped request_irq() call onto a single line and
> simplify the gpiod_ready error check with PTR_ERR_OR_ZERO().
> 
> Signed-off-by: Shih-Yuan Lee <fourdollars@debian.org>
> ---
> Split out from [PATCH v18 1/6] ("spi: pxa2xx: PM fixes, teardown
> overhaul, and LPSS restore for MacBook8,1") and rebased onto
> spi/for-next so this standalone cleanup can be applied independently.

This confuses me. Mark can apply the first patch in that series
separately. Do you have any changelog from that and this one?

Note, it's assumed that your series (or individual patch) are made against
spi/for-next to begin with.

-- 
With Best Regards,
Andy Shevchenko


