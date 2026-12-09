Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857217;
	b=3dlzijfNjfp86QpPz+bbJedYSmtWO2HFFh8rGlIdmIgcQZPaBz0SaHTAAcqmY1Euun4m
	 /nQAGkp53zV6Jr0P/5+I6hop9zFqUrSqnDf9H1LLlfzSJUqMI0TDjP5vu7j3TTbZByJsm
	 UoCTnb58jyjqNP/qO4++vBvs4BVQpjMARU/jhBc7zjmPgekE+GURmxTF23GNsDHp3+V95
	 LkRmq7WIJWZqfdlrDhl+Vn5r/zdCAVwqftrnH1tQ/5xTcajnLhrmva+wNhqHvjc1rMou7
	 B5tq3i2lFlBK1EuO7utbiFT8EF2pMI5iFApXritK9cRtDvxvOj5X9C1KCtnWOnw6rww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857217;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nODzDOEQELBuW+MQAwHuOGhBAo5jTVMSDW+IEMtrfDo=;
	b=TzTxt4COA7JBxQ5kjN9GUg2slOimOWEkTyy7OhbZm3VtNStishZUJixfFG57qYj9vaTH
	 WR1BR0AF/JAXqiuQbaC7u07sQGMjthkQ53sRErpOTn/2NZEOJKQMhru71SZpuJcIYmsK/
	 iyMfinsI3VHPrAP/yKCWBx0hdzPnGh0c8Fc7wRRVxChe2Fa+gAfeju2+r9cz7EPnFKXSc
	 nydhnT/T7QPbRURR5ERyxtSfVcP7TIiTlSP4kwr5I0YNd2Z390Olz+KMGmnZ4OqhzXfQC
	 JdSDQXPvD1WQ0g3cn18sArb9X53ZzZq6uHt8bW5oEc/fNGOZ0LRy0srVvdwK5OtrnCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qb1SS+f9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A677E606A327
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 23:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qb1SS+f9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D560B1F0092B;
	Wed,  9 Dec 2026 23:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857217;
	bh=nODzDOEQELBuW+MQAwHuOGhBAo5jTVMSDW+IEMtrfDo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Qb1SS+f9c4oGjXqaBNMHrMFg34j6TRZhPC4EQw28ETcT38atOqOCizBP3qJ18hSt2
	 U1336EvAlUvrqhmrdz0aSeO/yFcMlRf6YxT8xfkC2jwoYckA2mM0i3qATDy/i97oK0
	 7qmImyYKgAEBuQc3lbqJLZFvdbGYJLFX3R69Z2bvG+xMDuwN/t8YF2HdQXqX5DlaBe
	 rls2vYfqcovxX272G1WBylIoOs1uSZS5YHsTWDlTMkPYtfVBux+ph35F+Aa64vxeUU
	 bhGavbTWCgMLFwFLvfKnrJqVEmqQPCpOGovOM8D5lHw6Bn8r4yyEN9Cy5MfdAEJQD6
	 JiqZu5/RaObJA==
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] spi: cadence-quadspi: Stop controller on shutdown
From: Mark Brown <broonie@kernel.org>
To: Srikanth Boyapally <srikanth.boyapally@amd.com>
Cc: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org, 
 michal.simek@amd.com, git@amd.com, srikanthboyapally2016@gmail.com, 
 Mohammad Zeeshan <zeeshan.mohammad2@amd.com>
In-Reply-To: <20261209-ospi_shutdown_v2-v2-1-702659172ad7@amd.com>
References: <20261209-ospi_shutdown_v2-v2-1-702659172ad7@amd.com>
Date: Wed, 09 Dec 2026 23:00:13 +0000
Message-Id: <179685721351.65207.2601171712675196841.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1464; i=broonie@kernel.org;
 h=from:subject:message-id; bh=FkcVHznrOCLnijJnBt40yaVmRH5n3D6JtQdCUMYeD5s=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIl79a5FVqsSDVsyfTuPMFeeYo/emF5/g92w4s6Exfkf
 9386+SljlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExk2xeGf1qus1PKA5YI73jy
 Kd7utxEnS568lrvqFeXqOcmL30fMzWNkaHzT0Wq8QvT5mi87VweLzZV6dibdxTCu4HpU+eXbq39
 08gEA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Stop the Cadence QSPI controller during an orderly reboot or kexec so
> the next boot stage can take over the hardware.

> Take the SPI bus lock so that a memory operation already in flight
> completes and no new one starts. If runtime PM has already stopped the
> hardware, skip the register accesses.

> Wait for the controller to go idle, mask the controller interrupts,
> including the Versal DMA done interrupt, and disable the IRQ line
> before clearing pending status. Disabling the IRQ line waits for any
> running handler, which accesses controller registers. Then turn off
> the clocks, except on platforms that disable runtime PM
> (CQSPI_DISABLE_RUNTIME_PM, i.e. SoCFPGA), where the controller must
> stay powered across a warm reset.

> +static void cqspi_shutdown(struct platform_device *pdev)
> +{
> +	struct cqspi_st *cqspi = platform_get_drvdata(pdev);
> +	const struct cqspi_driver_platdata *ddata = cqspi->ddata;
> +	struct device *dev = &pdev->dev;
> +	int ret;
> +
> +	/*
> +	 * Take the bus lock so that a memory operation in flight completes
> +	 * and no new one starts. The lock is never released: the system is
> +	 * going down.
> +	 */
> +	spi_bus_lock(cqspi->host);

You should release the lock on the way out in case something (eg, MTD
pstore) triggers another write after we've finished here - flag that the
controller is shut down and fail future accessess.

-- 
Mark Brown <broonie@kernel.org>
