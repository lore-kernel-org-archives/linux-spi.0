Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509092;
	b=WeGZqq6uOschWFvbRERevZOAyhwo6tcOA96o/IqcMKj8jJQ3bmapXkNYW5KFlg9cG0hi
	 R1+ugqRADrHRK3yKScWcDHhKmcVoFhfcNSMhhAEa2NslNp15mT+9lWq8d5+jpXweyDh1x
	 RjhZOHY7MRH3d+FeYyBYhNVoV4H5CVqa+zGdVX7lQ9hCDUE/Gj9WaXhrXx0h/JxtfZCyQ
	 m8q0vd/8XHyHn9R+18GY0JydoxVdUFA35jeNJp9FY4jaOsne1CntjUn5n0/BYe+zHLilT
	 lwIi+6WaQNsz9s2tyqdazQ8/OG1OY0kQWPcbBpWQDNuFneaST2oSAQ3wj5MmDaFN28w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509092;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=zkBx8id7bKINgupqWcMHDtQD8bxQkeg4gg/HVmjziDs=;
	b=wDg1KvD26I9WBPk9CKcfmf6RteHsw8+O3MnPOsWoVnjZgvAE0Jq90c8t30K/3SQaWWOF
	 rpY5axf4e83sO8t57E7eDOK4Ao5+jO1YOq9HZY6vs1w7qYVrUY6yfsyB5Nnsx10X+0NsU
	 CYSk/ltD05shGmwJHGJbaDXqvS6qx41SL1FeGoTDvkSqA809iUyvkQdiCsPynlaxIGusE
	 06WIJBc9Es1nS9jTgRKfcIxZFix31HAoPH6l0QNsnki7vugJ2/PB40d7V31bsbiUoJA3s
	 Zbn1X/vi8PvRbY7aJIul5Bdf+00obxtmzYcEn6UtEUrlAxVyPNe58A1G5wy0OvCRnnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC1A606A31D;
	Thu, 17 Dec 2026 12:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 17 Dec
 2026 20:04:50 +0800
Received: from aspeed-fw03.aspeed.com (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 17 Dec 2026 20:04:50 +0800
From: Cooper Huang <cooper_huang@aspeedtech.com>
To: Mo Elbadry <elbadrym@google.com>
CC: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
	=?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>, Mark Brown
	<broonie@kernel.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, "Billy
 Tsai" <billy_tsai@aspeedtech.com>, <linux-spi@vger.kernel.org>,
	<linux-aspeed@lists.ozlabs.org>, <openbmc@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] spi: aspeed: Avoid 10x repeated reads per grid point during AST2600 2D sweep
Date: Thu, 17 Dec 2026 20:04:48 +0800
Message-ID: <20261217120448.2079539-1-cooper_huang@aspeedtech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1797369397.series_1_spi_aspeed.02.elbadrym@google.com>
References: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com> <1797369397.series_1_spi_aspeed.02.elbadrym@google.com>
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

Thanks for this, the boot time saving is very welcome.

On Tue, Dec 15, 2026 at 09:16:39PM +0000, Mo Elbadry wrote:
> aspeed_spi_ast2600_calibrate() evaluates all 6 * 17 = 102 combinations of
> HCLK cycle delay and DI input delay, calling aspeed_spi_check_reads() at
> each grid point. Because aspeed_spi_check_reads() performs 10 consecutive
> 16 KiB memcpy_fromio() reads (160 KiB per point), a single HCLK divider
> sweep reads up to 15.94 MiB (16.71 MB) from SPI NOR over AHB MMIO
> synchronously during probe, adding hundreds of milliseconds to boot time.

On real hardware the saving is even bigger than that, as the current
code takes seconds per flash. It might be worth updating the numbers in
the commit message, and the measurements below may help.

I tested this series on top of v7.4-rc7 on an AST2600 EVB (FMC CS0 and
SPI1 CS0) and an AST2700 EVB (FMC CS0 and CS1), both with HCLK at
200 MHz and spi-max-frequency set to 50 and 100 MHz, one boot per
configuration. With a debug patch printing the 6x17 pass/fail grid of
each calibrated divider, I compared 16 KiB x 10 (current code) with
16 KiB x 1 (this patch) point by point:

  - Only 1 of the 1020 grid points differed, and the same point also
    changed between two boots with the current code.
  - The point selected from the grid was the same in every case.
  - The 10-pass verification never failed.

Calibration time per flash, current code -> this series:

  AST2700 EVB,  50 MHz: 2.72-2.81 s -> 0.23 s
  AST2700 EVB, 100 MHz: 3.67-3.75 s -> 0.38 s
  AST2600 EVB,  50 MHz: 2.02-2.18 s -> 0.19 s
  AST2600 EVB, 100 MHz: 3.12-3.26 s -> 0.15 s

So a single read per point works well on both SoCs.

[...]

> +	while ((calib_point = aspeed_spi_ast2600_optimized_timing(6, 17,
> +								  &calib_res[0][0])) != 0) {

[...]

Given the results above, I wonder if the verify-and-retry step is
needed. It only checks the point that is about to be programmed, which
already passed the scan, and it never triggered in my tests. Dropping
it would keep the change a bit simpler, but I'm fine either way, so
please feel free to keep it if you prefer.

With the commit message updated:

Reviewed-by: Cooper Huang <cooper_huang@aspeedtech.com>
Tested-by: Cooper Huang <cooper_huang@aspeedtech.com> # AST2600 EVB, AST2700 EVB

Thanks again,
Cooper
