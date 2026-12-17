Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509087;
	b=ZICUtR1I17cG0IX0hN2Ax3t8XOTJonuZnlJ2XwO4n78zUlRiTOFkOu2j2hwxsPLnHJLi
	 gmXMLdXDdcCcYdjLFSN3rkLB854mmDKUvA5l/+KxQcyqluoebxGd9V7pLTAnkmZLnezQv
	 jTyUg3Rb/ptnMHRunnmYLN0RpEhXvgwCnl8pSWyfZphDQSqxCwHt2cVn0wicdzjor8pLS
	 2+Z6kXgOxbm3QIy9egGAjkJqDltL9zySYcqhVvfn+2HZZJ3s7dnqJvbmzlabnew9j77Ug
	 xjaIm9tW5SJZpG3k+VPphFbtzeem70X+ZqYSElZdukDpCzJDW9Zf5JooSbu19Uy3+mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509087;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=zLpcBPHRZvUoCwT8GiUWBJgsPFSmYqjdHbdSngwn09Y=;
	b=nj5vqsXio/GN3uhYNMFSSX9iwFc+RDe5MBa7MQbrfQpyIs7F7IsguUW8GkuZ24VO0WXY
	 JT6xp0pilj2M9wQv5PFhr/rXkIMTj+ABSsWblP5rtZZGIeKqkatjLI1W6HRBKY0ksMpv8
	 +Bqd6Oo8gYcCjcW8+5uxflM/fn1SK5dJXdJr+hCOmJuVwImCOSnaEjixfV57cDBnYksM4
	 R4/Tw4Ym+lgkfyyWvOh6EYDt3KISlaDu72fgbggagh2Q0BvW6ZJjl9s1FXX9TK04F/zRX
	 hbSuw7ll2EPs84WTjnabJSqv0VODldfolbJ8YiIIL5FqSMEJYHyzaRUJVMNMwDvpsIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B38606A31D;
	Thu, 17 Dec 2026 12:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38B38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 17 Dec
 2026 20:04:37 +0800
Received: from aspeed-fw03.aspeed.com (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 17 Dec 2026 20:04:37 +0800
From: Cooper Huang <cooper_huang@aspeedtech.com>
To: Mo Elbadry <elbadrym@google.com>
CC: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
	=?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>, Mark Brown
	<broonie@kernel.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, "Billy
 Tsai" <billy_tsai@aspeedtech.com>, <linux-spi@vger.kernel.org>,
	<linux-aspeed@lists.ozlabs.org>, <openbmc@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/2] spi: aspeed: Iterate HCLK dividers from fastest to slowest during calibration
Date: Thu, 17 Dec 2026 20:04:23 +0800
Message-ID: <20261217120423.2075873-1-cooper_huang@aspeedtech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1797369397.series_1_spi_aspeed.01.elbadrym@google.com>
References: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com> <1797369397.series_1_spi_aspeed.01.elbadrym@google.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain

Hi Mo,

Thanks for working on this, and for the detailed analysis. Stopping at
the first good divider is the right fix, and we have the same change in
our tree.

On Tue, Dec 15, 2026 at 09:16:38PM +0000, Mo Elbadry wrote:
> In addition, on AST2400/AST2500 (aspeed_spi_calibrate()), a subsequent
> failing faster divider leaves its last failed sweep value in the timing
> register after a slower divider already succeeded. On AST2600/AST2700
> platforms where aspeed_spi_ast2600_calibrate() performs a full 2D
> HCLK/DI delay sweep, calibrating every slower divider performs 2x-4x as
> many calibration sweeps (1-3 redundant divider sweeps) during controller
> probe and delays kernel boot unnecessarily.

I think the description of the register problem could be a bit more
precise. The last failed sweep value is written to the field of the
faster divider, which is not used afterwards, so it is harmless. The
actual problem is the field of the slower divider: both
aspeed_spi_calibrate() and aspeed_spi_ast2600_calibrate() start from
fread_timing_val = 0 and write the whole timing register, so the sweep
of the faster divider clears the field that was just calibrated for the
slower one. If the faster divider then fails, the slower divider is
used with a zero timing field.

This also affects AST2600/AST2700, not only AST2400/AST2500. I could
reproduce it on an AST2700 EVB (HCLK 200 MHz) with spi-max-frequency
set to 100 MHz on both FMC flashes. HCLK/3 passes, then HCLK/2 fails at
every point, and the driver ends up with:

  ctl 0x406c0e41 (HCLK/3), timing 0x000000fd

The HCLK/3 field is 0x00 (hcycle 0, no DI delay), which is a point that
failed in the HCLK/3 sweep, while that sweep had selected 0x9c. With
your patch the same board ends up with timing 0x00009c00, as expected.

Would you mind updating the commit message along these lines in v2, and
adding the following tag?

Fixes: eeaec1ea05c0 ("spi: aspeed: Calibrate read timings")

With that, please feel free to add:

Reviewed-by: Cooper Huang <cooper_huang@aspeedtech.com>
Tested-by: Cooper Huang <cooper_huang@aspeedtech.com> # AST2600 EVB, AST2700 EVB

Thanks again,
Cooper
