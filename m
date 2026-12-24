Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.205.14.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126460;
	b=4Jr3KAsLaLjIy/m8+czXwZK2HOYJQ0DBgoGYlIRmAbsroFXAd+okUiaTW+U9K5JtUPSb
	 IqCT/o+U8QlaNf9/vRLrRusID1LvED8466nvvRALusSyCvsJw5tL/KtiuhsGcP03xtbQT
	 +2yd0ml3H0+Y4IA0aNoRIjqppNvyjLTYGCtRrm378PWvtr/7SCHzl/QqljC5bJ+alytNd
	 22Ibg1jE2E7SHe1cTDwjU8q3okgJjDOcyymbtkxKSjtKJwWrWm9PvulBPgAQaJ9qI83MI
	 EVlBW3SNzhzHdLirUP/DnIKQqEQVOnACHBMh+FKbl72QpUxB+x2v/f35p9bhcIulQBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126460;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=gjPvB7gmsFclYUNUA7+BB9XOV7Chbz8WDj5j6orLbKk=;
	b=upa1iODcFFRtTfrzNZ/ovjxQCwLhPhdX5cigoat7VnGQ8R/kWGpFRIx89ZkwTXBadIXH
	 w2UZQKYRwfaLCfjDhYaKb0Nn/46osIm3ga5t6TiZsXW4vywFCtDKcHEXDURKqfM4azWTm
	 AcvrM42P8uc9o5y5TryQzaUQZxcwMExwMhDkT1oaJWpfr9UBZuG7cRahWOJk5tzZINASt
	 qXa4iu53dVPkcFW1xh3uZzVq21Bpy+5+PKimyizrsN4fSO1uqWI3AYkYqLRXMaN8Pr0pC
	 BrEApQOaPafz9JvkZ3eImSwqa9EQs5qMTs3DoY3ZszfhNQiE8RHDUoaotTMaDx6T4bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gpxsee.org;
	spf=pass smtp.mailfrom=gpxsee.org;
	arc=none smtp.remote-ip=37.205.14.76
Received: from mx.gpxsee.org (mx.gpxsee.org [37.205.14.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DCA606A31A
	for <linux-spi@vger.kernel.org>; Thu, 24 Dec 2026 15:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9DCA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gpxsee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gpxsee.org
Received: from [192.168.1.135] (unknown [85.193.41.45])
	by mx.gpxsee.org (Postfix) with ESMTPSA id E899C9ED47;
	Thu, 24 Dec 2026 16:34:06 +0100 (CET)
Message-ID: <5458eaac-0614-421d-b140-d833be7d55e9@gpxsee.org>
Date: Thu, 24 Dec 2026 16:34:06 +0100
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] spi: xilinx: Fix broken PM suspend/resume
To: Mark Brown <broonie@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>,
 =?UTF-8?Q?Martin_T=C5=AFma?= <martin.tuma@digiteqautomotive.com>,
 linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261130163715.4835-1-tumic@gpxsee.org>
 <179805738005.962067.7921125647846401361.b4-review@b4>
Content-Language: en-US
From: =?UTF-8?Q?Martin_T=C5=AFma?= <tumic@gpxsee.org>
In-Reply-To: <179805738005.962067.7921125647846401361.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/23/26 21:23, Mark Brown wrote:
>> Add the missing PM suspend/resume callbacks that properly reconfigure
>> the xilinx spi HW on PCIe suspend/resume.
> 
>> This is required in cases where the HW is on a PCIe card connected using
>> one of the Xilinx PCIe cores (e.g. XDMA) like in the case of the Digiteq
>> Automotive FG4 grabber card (mgb4 module).
> 
>> +static int xilinx_spi_suspend(struct device *dev)
>> +{
>> +	struct spi_controller *host = dev_get_drvdata(dev);
>> +	struct xilinx_spi *xspi = spi_controller_get_devdata(host);
>> +	void __iomem *regs_base = xspi->regs;
>> +
>> +	xspi->write_fn(0, regs_base + XIPIF_V123B_IIER_OFFSET);
>> +	xspi->write_fn(0, regs_base + XIPIF_V123B_DGIER_OFFSET);
> 
> This should call spi_controller_suspend() to shut down the message queue
> before we touch the hardware.
> 

Ok. I will add it in v2.

>> +static const struct dev_pm_ops xilinx_spi_dev_pm_ops = {
>> +	SET_NOIRQ_SYSTEM_SLEEP_PM_OPS(xilinx_spi_suspend,
>> +				      xilinx_spi_resume)
> 
> Does this avoid -Werror with CONFIG_PM_SLEEP=n?
> 

No. I have no idea why I have not updated this patch to use the 
DEFINE_NOIRQ_DEV_PM_OPS macro like I did in the xdma case...

I will provide a v2 next year, when I'm back at work and can test it on 
the HW.

M.
