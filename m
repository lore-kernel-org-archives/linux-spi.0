Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057383;
	b=yfybtBjaEZ3fLEeh7FYRDJxPHDYN1Ckp5TzqZ181Ywn2ASlo2er75DXDXrZZH5n6XiCI
	 EW6opaPQOC1UUvMMwdZTxk+tZnS3zRjty0x1/E57ZVfc8NGzj99ewm4igzEss57peCN5u
	 4ul4IztdCOtpRcAe9MOqCRRshqji+blHw6KO9FoTHUp3y4qfNFLLrnHW1Qiq+1K5/sS99
	 wR0DlZmqePzJH7Bv8GpDfo2IQJ3wnHvLbECWlLpNaHgUL/chZ4Y85Jq2HbmdTp/VOUhHQ
	 0ORrrNYTbh60iSPiu4GMeuDUzB2abV8ix8PkPmfjq4hRGQ9Ar5AYwGq1Y+SXO08JRhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057383;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RdzYfr46OidJyadz9Yi8hh1LOKtub5vxUE+owTTMosc=;
	b=sOCQJf21F+OgjQbrttXZewmXOwmDoROhKaMQXzTibJoU3EBnCM+qC9eZcipfYKrGqAxX
	 AJIzL2d36ad9gHOD+6TmaWHOhHEIC3Ekl5hMa14CifvmjWwt/vTuQSsOPIh0JNETtcY3l
	 e+SPyAj+U+JWGkms1jhn6pJvnDjDPoBe8BL5QAEdyDimn9w6RVmxNpLgsWOCwM+etIn87
	 LyXGfBvdPubnsz2nwoLemmG6R0wMQy2ynNR1v78liiAN/vyfle+vGjrP6YYt3GGIF0nTC
	 3Y1lm3CuPdwIFkSKolL4RHxXSGO+n6Cfbxb6rpZDqs0V/qWptm0vi4iy7bi2y2FewqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmVdPTFO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52CD606A31A
	for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 20:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmVdPTFO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4D41F000D9;
	Wed, 23 Dec 2026 20:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798057383;
	bh=RdzYfr46OidJyadz9Yi8hh1LOKtub5vxUE+owTTMosc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=MmVdPTFOMkXEfS2/BdkNEZMV0Oi1o68Sx5PdejMY9cWm3aoDA6cSYaB975l2TtZkM
	 WGmzQt65LGWnxz4q0T8iQWTaDpWhjqMUiqsBQ42sQXplO942lW84tlgortD7yUIZnM
	 7BHm1NFRjoByPHE0Rkb39KKv7ZuuRu/509Dlhqm6wqIrwsPmaOWYaWFZRHBe/EJ5vp
	 pt3JkGND/wndX3atS0JYJH3W+K+kODYuk6GyKag3arM9hDl026ZPa94JXfylUBhdcw
	 fUGnyyKmKdDJgwSCXZ0TtYFAO21SWzk7uD9b6zZpTYqtwfHhS6u9dGKLlPsx5Fopvy
	 mgjQfpCJJ4ehQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id E59293B82974;
	Wed, 23 Dec 2026 20:23:00 +0000 (GMT)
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
Subject: Re: [PATCH] spi: xilinx: Fix broken PM suspend/resume
From: Mark Brown <broonie@kernel.org>
To: tumic@gpxsee.org
Cc: Mark Brown <broonie@kernel.org>, Michal Simek <michal.simek@amd.com>, 
 =?utf-8?q?Martin_T=C5=AFma?= <martin.tuma@digiteqautomotive.com>, 
 linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261130163715.4835-1-tumic@gpxsee.org>
References: <20261130163715.4835-1-tumic@gpxsee.org>
Date: Wed, 23 Dec 2026 20:23:00 +0000
Message-Id: <179805738005.962067.7921125647846401361.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ZjUUJjfaQkFZiQrsAJ8Ii3jeDYg3+/4J7rf6XeN67uA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1dJdMvFA915//35WLM+6dv2xWmGuZkrnggmUH1/Err
 5zjSzKFO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRlD0MfwXaI206ktO5mE4+
 qjSX0nSyC/nHJNasMquzXjQvxHEzA8MfjpVtR5brdW0OYHX/4C0WsPd5ovrlSXmTglYacXGsEJv
 NCQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Add the missing PM suspend/resume callbacks that properly reconfigure
> the xilinx spi HW on PCIe suspend/resume.

> This is required in cases where the HW is on a PCIe card connected using
> one of the Xilinx PCIe cores (e.g. XDMA) like in the case of the Digiteq
> Automotive FG4 grabber card (mgb4 module).

> +static int xilinx_spi_suspend(struct device *dev)
> +{
> +	struct spi_controller *host = dev_get_drvdata(dev);
> +	struct xilinx_spi *xspi = spi_controller_get_devdata(host);
> +	void __iomem *regs_base = xspi->regs;
> +
> +	xspi->write_fn(0, regs_base + XIPIF_V123B_IIER_OFFSET);
> +	xspi->write_fn(0, regs_base + XIPIF_V123B_DGIER_OFFSET);

This should call spi_controller_suspend() to shut down the message queue
before we touch the hardware.

> +static const struct dev_pm_ops xilinx_spi_dev_pm_ops = {
> +	SET_NOIRQ_SYSTEM_SLEEP_PM_OPS(xilinx_spi_suspend,
> +				      xilinx_spi_resume)

Does this avoid -Werror with CONFIG_PM_SLEEP=n?

-- 
Mark Brown <broonie@kernel.org>
