Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856948;
	b=Uf73UiXr6EpfxJAFOwdxp6ck6ta5xFd+rK3OVqTm2OcVMgelNY2+z4g+mpJgwH529fFv
	 EXHvVD7LWXmkazoKNul5Xay+iVV3OzCbyimBb0seJU3BJ0kBw1et7Axck3Uy/Ic/Lfwdb
	 y6M4BIOua5hpX8GZvyXfIifn336Ne79LvCRLrCx7cPpWvrVAlBrz/n6532mnlDmvx32Jq
	 ltQPlBR6AtkWFHsCZLRHUu53/4T2i11yQpVex+OS5/eYbVBf7sifHXi2yAB6fwNeFchLM
	 b2MBZbKhLRCCQnYKINsPz76Lg4soSqhNn0aAWUzuzDZ26eNw/jQEt4BhQ+C35kZ3eiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856948;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9XeXC8WpmQ8wr4ypxPI9fPpGY2GJanrhG/j3QsFxLL0=;
	b=oh1+/lyNj3LOBkP0pM4KVdhKlpb5gDWF8quvN7UZXKKNESlt0kERaXGUFHVGtU1DBLE9
	 ValZbvAOJ/jzQ6uIxGLNvQgu4y31EWh8yhXQ4l9N+ir8QU69kC4ZrIKKm/1BKThHPLbPA
	 Q0IIgkvktmCleaRnJACM1SP/6X23lwO5LnW2r2dSivHQzufR6ez+EcyLhSLoh8hZf0NoE
	 4DLQWOoHUGcPyP2M1H4gvqBcfS3XRnMT7AaGsxJ23pp8AX725XDPMa7wT5PoQBrUsVwnb
	 wJBNNtBMT9U3TRduCsdi/Dy8b/1D+Tz1LPQHJCHLAP5dPrS3h4Lr5z0okjE311pbTyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQs+TPru;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB48B606A327;
	Wed,  9 Dec 2026 22:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQs+TPru
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96D331F0092B;
	Wed,  9 Dec 2026 22:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856948;
	bh=9XeXC8WpmQ8wr4ypxPI9fPpGY2GJanrhG/j3QsFxLL0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fQs+TPru/Lt0Enh0LcdammT/DuYS1lU/Cty7a0SJmYtCljw/GkdyBGK+OyH4VQXs5
	 YAHECzgckCUV+jM8P/SK7+M90VvsxKBdAtIqY2hvv0z7W8TYtk6fSD5kH2LA5aqx0B
	 Yn/j7TBmIe2/Zb6NCufWPwIYQnPq3I5MjMsklH8KjdF5KPY2sbNhjxHwPoZDkmNMv8
	 AATnVikWIZuzw/9191J3O+/bjnUHKnsK7e1Dn1yiwrZ3wvPw0I7dQdCWKeoM0edA9H
	 2prIFu+RbZIAzoqOpXLQMwIcq/BXeZ5cwTnQDeYhO7fUED1+XLpt0MIJ8qlVvoHcKf
	 S3VQ3/3Se/lDA==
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
Subject: Re: [PATCH v3 2/5] spi: dw-g2: Add support for Synopsys DWC SSI
 v2.02a controller
From: Mark Brown <broonie@kernel.org>
To: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Siddhant Kumar <Siddhant.Kumar@synopsys.com>, 
 Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com
In-Reply-To: <20261207085728.190151-3-prakriti@synopsys.com>
References: <20261207085728.190151-1-prakriti@synopsys.com>
 <20261207085728.190151-3-prakriti@synopsys.com>
Date: Wed, 09 Dec 2026 22:55:41 +0000
Message-Id: <179685694166.65207.8072430929333538927.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1917; i=broonie@kernel.org;
 h=from:subject:message-id; bh=kNHlaJFGUQ549NJUi3cDgv/jYaAoQrFUTO5uPk2ZBME=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIl7+RlzfE0vC1xY82rCw6PA8I/M2+6oLpxSkvdHSHHz
 HPnfN5ldJSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiU7gYGf5uNmVZ0Xl78UpW
 /4w1fIfPNzE2sr5zWNZ/7vLOTMN7K3UZ/spmvI+LOXAm3CD5cWzKDt/2na+Xv1qc8N/8/bXcU6r
 tM1gA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Introduce a platform driver for the Synopsys DesignWare (DWC) SSI Gen2
> (v2.02a) MMIO SPI controller. This driver provides register access helpers,
> interrupt-driven transfer_one() support for standard SPI devices, and
> implements spi-mem command-only and short register (TR) operations.

>  if SPI_DESIGNWARE
>  
> +config SPI_DW_SSI_G2
> +	tristate "Synopsys Designware SSI Gen2 controller"
> +	depends on SPI_DESIGNWARE

This is a separate driver isn't it, not part of the current DesignWare
driver?

> +static void dw_spi_g2_irq_finalize(struct dw_spi_g2 *dws, int status)
> +{
> +	struct spi_controller *ctlr = dws->ctlr;
> +
> +	dws->irq_xfer = false;
> +	dw_spi_g2_mask_intr(dws, DW_SPI_G2_IMR_XFER_ERR);
> +	dw_spi_g2_enable(dws, false);
> +
> +	if (status && ctlr->cur_msg)
> +		ctlr->cur_msg->status = status;
> +
> +	spi_finalize_current_transfer(ctlr);
> +}

Does dw_spi_g2_enable() affect chip select?  We're doing it at the end
of each transfer, not as part of set_cs() or after the message.

> +static int dw_spi_g2_transfer_one(struct spi_controller *ctlr,
> +				  struct spi_device *spi,
> +				  struct spi_transfer *xfer)
> +{
> +	struct dw_spi_g2 *dws = spi_controller_get_devdata(ctlr);
> +	u32 ctrlr0;
> +
> +	if (!xfer->len)
> +		return 0;
> +
> +	dws->cs = spi_get_chipselect(spi, 0);
> +	dws->curr_spi = spi;
> +
> +	dws->irq_tx = xfer->tx_buf;
> +	dws->irq_rx = xfer->rx_buf;
> +	dws->irq_len = xfer->len;
> +	dws->irq_tx_rem = xfer->len;
> +	dws->irq_rx_rem = xfer->len;
> +
> +	ctrlr0 = dw_spi_g2_build_ctrlr0(dws, DW_SPI_G2_CTRLR0_TMOD_TR,
> +					DW_SPI_G2_FRF_STANDARD);

We're ignoring tx_nbits and rx_nbits, the driver advertises support for
them.  It's mainly intended for spi-mem but regular clients could try to
use it it.  If they're not supported in this path return an error.

-- 
Mark Brown <broonie@kernel.org>
