Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319675;
	b=bjEneaKy1ABAfHG0ZFRjsID39B9/+zfqMD3auVEKHNNvboc0puI6IlXJWQTTmESj6v9q
	 VPjJR1DCyT8cWTUzJvAGN8MkkJX+NNrjCyeAtTx1+CJFl3QFKoFbTynqiCbmrShGXvU1j
	 ZnuGOwncNy8M3pC5IM/hNFWKE0k4V0uzbfHSDd3EfjTVVRKRaDBSWMNp2bOPQArBLelLa
	 kSdQZ8pzlpam8cbL6Y9+idGpxcRWuHbCKpr0P/4ZTAIABUuvz02L6bdbe778iiwLO98UQ
	 7lYul7n3ePYABSGJbgBP6DGr+o4mssC/WRxm2HHO3ofAySO+lWDYgjMSuov6CGWnGKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319675;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=rSw5njdm+a9mf2I/zSU8RQJdcpCUz4Zj7+N1cnHFJe8=;
	b=3MCj4wRXflIVCFT9cD1/GVoT2kDNIJ+8GteYKq97a/0e7z5/4LSi7ICjeluaiMrvKAVa
	 uiiSf8+qhnK33xZh4ER4IG+YW5EM5STXhOxppRWBZESOjU8TBhkjwANjSddPw30QWaJpo
	 TlCaHur8WYGKZcIU83psciHL4lcWVLfmZz1VPxYpIz160LAlDBWb5LT8sv8w+CrjYWm9Z
	 Tz4yZbDnK4Uvj3oUIYF6DMozDZZT0CXMrbpMLc9TcZfpuyQthPATKtV4/pxI7KgNIXwbL
	 7FUkIFjdUWnJ2xoJYHn6kLf76EnE01wWz2499u0UeCThLjPUgxnoBuDWDGKqT1D4+Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D93b2kVc;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59906606A322;
	Thu,  3 Dec 2026 17:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59906606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D93b2kVc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796319674; x=1827855674;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=rSw5njdm+a9mf2I/zSU8RQJdcpCUz4Zj7+N1cnHFJe8=;
  b=D93b2kVcYBvFBLVo+hlx1erdIAIKB3ax0kjqyAuqj7X12itMHkTF2+e2
   v8Uk8CQJYAingtJNiOcTWQ3Hj/Tnu6mfVel3yDyDhYXCaaEo6halkqZiV
   zi2VNHwnzJOAXdy4Fg0ykfhMiSNSBafmtwTiYEOORs5C3EJKTqXmYGnca
   Pjj/388k54stFd4Xzh6iklFircBW40AtryxYKm/kWoV0YonnhKN4TwIn+
   jdcCrnQo1ByQHuU+yz1TE7IuDMoHsc1ysWWnx9zXoqX4wEVUnqEE78sTu
   EQipshS20+rRj3zCulH74iPSdSoiwIsvjnI3xm0mKqKJd7oYHxrxLNcGQ
   Q==;
X-CSE-ConnectionGUID: Q0FRdy74SRC7qNcTmTjzbg==
X-CSE-MsgGUID: 2uNdLuI0SGGmq091sC9W8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5286525"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5286525"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:41:10 -0800
X-CSE-ConnectionGUID: zxp3Clr3Qu2qEVIbLEAlBw==
X-CSE-MsgGUID: 3YMfnEOPStiew3dGh5cTFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15629565"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:41:07 -0800
Date: Thu, 3 Dec 2026 19:41:05 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>,
	Mark Brown <broonie@kernel.org>, Lukas Wunner <lukas@wunner.de>,
	Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v17 5/6] spi: pxa2xx-pci: restore LPSS private register
 state across S3 resume
Message-ID: <axGpsdx7JlObLsFd@ashevche-desk.local>
References: <20260930160629.1822-1-fourdollars@debian.org>
 <20260930160629.1822-6-fourdollars@debian.org>
 <20261001041301.GC176164@black.igk.intel.com>
 <CAAT15mPZnOd+kmZv-SuM6QHTqT_s5aDAs8j9Re6PnbuLWtytWg@mail.gmail.com>
 <20261202132821.GY953667@black.igk.intel.com>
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
In-Reply-To: <20261202132821.GY953667@black.igk.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 02, 2026 at 02:28:21PM +0100, Mika Westerberg wrote:
> On Wed, Dec 02, 2026 at 07:15:25PM +0800, Shih-Yuan Lee (FourDollars) wrote:
> > On Thu, Oct 1, 2026 at 12:13 PM Mika Westerberg
> > <mika.westerberg@linux.intel.com> wrote:

...

> Okay thanks for sharing. Yeah in this case it would be good if you could
> somehow take advantage of the LPSS code on the MFD side.

Not that one, the drivers/acpi/x86/lpss.c.

-- 
With Best Regards,
Andy Shevchenko


