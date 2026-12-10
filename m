Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922570;
	b=kT0DSOgPgIGvNdL2L6/pvUaa0ynLb+SZTksAG8iBpQaTTQCIy5hTvu0kr4jOc57Cozx+
	 RkFm/yFewfUMyfDF7XM952MuTrhlzUyc4AzKl1PE3c2uo0KcXt9T4EW7T//j3CoZ4ZCPH
	 F6CfCofibfWsd7gQVY6qjHTNjSx2tLzvRQLiEimzvCZdYzgo9nRtCXM+FoBlC8WUdTj03
	 qGO0poHBe6qKjHg+LQstKWCnyZXpEk1suGbTGbB4swQK5DERqVv1CwWHRlcrAhKDQ2taQ
	 5cIeZeTcpWzzk30iKEGWNuyfdyjcWP28rppp7MuYgaqyo5GyWDH3fOCgn06/BGmd+6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HKO5fArd3KDf9p28kKBl+THaSpDK1psZzw4Df5kb0ec=;
	b=yDg04FsE9ptXzR6oSuWGwa/e7y04AhNrtmYcVPH1yyeOIft+YmVNCoaiP535oa3J4V/a
	 keB8hYweX0qc9fYu2JQKEK192c1R9P+F60QLa2tjSXujF5oTOZZYXCrIqOEBz958eY8CJ
	 rD3oJ/GME5GgOypVgYwhTbJot/YXkyJouM4RLXZlxym1xN4/8yPjZ7uLzt0y1x1n7bbVo
	 BiFwl47TGDCAABAs4NfZBw+lqjoZSNWvbJc1ssSCRw6zUE1Uc9o+ipA7/ns/oLXtCI459
	 KrGA5MxOQy+otc51d2aXr1eQVQTTBOG/0N8CvqyQvPFGqIPIZalQ6DEYiOF0VlMVHMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MCQJcx+A;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C08606A31D
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 17:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MCQJcx+A
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso499895e9.1
        for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 09:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922567; x=1797527367; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HKO5fArd3KDf9p28kKBl+THaSpDK1psZzw4Df5kb0ec=;
        b=MCQJcx+A3Rm+FRQtuDCofplpJTcxvWy2PI6Nd/yN/K8B5gOUwFNicqmg61IqkMTedx
         S15f+EBFAOsjfc6nPNP1qJr4qc+/jJMHwPYKdZtFv90vVJ+HJsnj3dpr4g8Evt1ReMoH
         R86C8wX1E3ex2fIuH3295hgk7q5V4fP69nuOkckpT7SsXCbTfcz1ASYm/Lpczw/+k63M
         O2rRtuQRpPLYgRXCvWiH8vXyjh0dB121O2wPsbXTO682GL+JUg5KKzyWWxyRoxrimAqG
         zHXe7gtAr2MZGz/v9PPi/52W1lGd547qUOnKwwFCwoGxBKrMFoxlWgq0Hxow/R3H8RyW
         7mXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922567; x=1797527367;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HKO5fArd3KDf9p28kKBl+THaSpDK1psZzw4Df5kb0ec=;
        b=RXYDp9MsToqJ6CMvVfP0ivhca2WExYXbs/3sud/dENdusucfughPJK5xb3QxW/tziC
         4UAZQZL9hhL/iYLqq8aPfBGVDyFAd0jzrpkBWQt/B41LcGjZzIv9AoZKut/xLc69W0nQ
         xmrtFTeholPEboE0qn3AsxJ7XF+y5hxneSa+Ll4JBJS03n3NIfQn8hJExBtWyUNN+viz
         f4hoIWAWQWIDlyKmdc9vCb+ZLVBT+lvLQS0mjZsRkS5JS0N8qxa8Ojho+KkMOQ+1XkIm
         z18AySfTs5X5eHVAKgyVLLcGfM4boRz8oD36Q7E377Oe0veRL8ICEZYlmE2VFAt8sru7
         kP+g==
X-Forwarded-Encrypted: i=1; AL+hErFUuvYSNXmgdOukKe+mQTMJihRZEgisu8hQCIdYKpJmBD7EIbT+ZKARDKEI5RFolu/ODjtqAsHH8Uw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FGEYnhHsv1srpQBM0V5B8OuM1S9FQ9uDKgLlGZPDlkTnpMfVC
	7+5fslx+ITLu12FTouKrzy7m10h3ixYSR45DsAvYO6TTLcQrPlBSDSgiGCxQGP67W5E=
X-Gm-Gg: AZFdTZeaulYXWQtO1W1dt6BW+rP3cTyA4c8jD7grC6azbLlyV3z9Ef6k5tL2AWx5hFt
	o5oxU/u8Uiesi0adWD8RH0fZmuXuCGnYkFvv/PYK3l12IoRTO5wcB81BoJB0dYTpp6kTOlFoO+w
	s4aeQyPQK/7LzFGrU1jRGHN8R9bloxpILI8prcONLVKhI+d1Hojujspkae49hkFt59KINFbtoTS
	NlnZa5o+yoDpLmQ60nX7sNd3g/hVUTqWQxctOXdX1fBzvSuXAl8s8wePUpbl+P7Ko5xo6P530Px
	VwV/n84zOfzqVJnAR0PWR2+X+jbfxFS1HOUlGg/OAYQgJVnREHQwZQjs12OuYwKlNcwPhmhFvfM
	uMc7guhDZ1xoLOXtxUlRGOC5vYN9ujWXkHhocoycFjPbUsrvwxE/nervOo9G/g5nUhC0JMkwD3W
	pccMr1evEkgZclZGaDavMA4nLN0PdjXV/n3gr/nRRzqphAMDe7iLNq6ifOXCIuaxlz3o4t/6X6D
	9M6TeAxzNf/EiKSRkwCPTWh7Z6Y1gOqRArrYej02YIL8WY4Ugy1/lIVlLfAeunRNu2F81Zb1Ib3
	YqhlWUWRNeRfOZ54roHihKKPPvPP
X-Received: by 2002:a05:600c:698c:b0:4bb:ef0d:80ea with SMTP id 5b1f17b1804b1-4bc0ed14adcmr118078085e9.8.1796922567348;
        Thu, 10 Dec 2026 09:09:27 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2704c668sm4281445e9.4.2026.12.10.09.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:09:26 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:13:29 +0100
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Subject: Re: [PATCH v4 15/28] spi: bcm2835: Pass the CPU physical address of
 the FIFO to the DMA engine
Message-ID: <axrduQnUtOfH5HYd@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-16-andrea.porta@suse.com>
 <axDnQnO-R2jQOxB6@SMW015318>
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
In-Reply-To: <axDnQnO-R2jQOxB6@SMW015318>

Hi Frank,

On 21:51 Wed 02 Dec     , Frank Li wrote:
> On Fri, Nov 27, 2026 at 01:22:05PM +0100, Andrea della Porta wrote:
> > The addresses in struct dma_slave_config are CPU physical addresses, and
> > the DMA controller driver is responsible for translating them into its
> > own view of the bus. The driver instead reads the untranslated address
> > out of its reg property, which only happens to be what the BCM2835 DMA
> > controller expects because the DMA engine driver used the address
> > verbatim.
> >
> > Now that the DMA engine driver translates slave addresses itself, use the
> > CPU physical address of the register resource, which also gets rid of
> > the open coded parsing of the DT node.
> >
> > Also zero-initialize the slave configuration: the TX channel only sets
> > the destination address, while the DMA engine driver now maps every
> > address that is provided.
> >
> > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > ---
> 
> This is correct direction. Does it break bisect? SPI function before this
> commit?

Bisectability is preserved, patch 14 implements bcm2835_dma_legacy_bus_addr()
which will pass the bus address described in the DT as it is, making the old
SPI driver work.

Regards,
Andrea

> 
> Frank
> 
> >  drivers/spi/spi-bcm2835.c | 27 ++++++++-------------------
> >  1 file changed, 8 insertions(+), 19 deletions(-)
> >
> > diff --git a/drivers/spi/spi-bcm2835.c b/drivers/spi/spi-bcm2835.c
> > index cc5748973281..c40157e4516a 100644
> > --- a/drivers/spi/spi-bcm2835.c
> > +++ b/drivers/spi/spi-bcm2835.c
> > @@ -24,7 +24,6 @@
> >  #include <linux/kernel.h>
> >  #include <linux/module.h>
> >  #include <linux/of.h>
> > -#include <linux/of_address.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/gpio/consumer.h>
> >  #include <linux/gpio/machine.h> /* FIXME: using GPIO lookup tables */
> > @@ -888,23 +887,12 @@ static void bcm2835_dma_release(struct spi_controller *ctlr,
> >  }
> >
> >  static int bcm2835_dma_init(struct spi_controller *ctlr, struct device *dev,
> > -			    struct bcm2835_spi *bs)
> > +			    struct bcm2835_spi *bs, phys_addr_t phys_base)
> >  {
> > -	struct dma_slave_config slave_config;
> > +	struct dma_slave_config slave_config = {};
> >  	struct device *tx_dma_dev;
> > -	const __be32 *addr;
> > -	dma_addr_t dma_reg_base;
> >  	int ret;
> >
> > -	/* base address in dma-space */
> > -	addr = of_get_address(ctlr->dev.of_node, 0, NULL, NULL);
> > -	if (!addr) {
> > -		dev_err(dev, "could not get DMA-register address - not using dma mode\n");
> > -		/* Fall back to interrupt mode */
> > -		return 0;
> > -	}
> > -	dma_reg_base = be32_to_cpup(addr);
> > -
> >  	/* get tx/rx dma */
> >  	ctlr->dma_tx = dma_request_chan(dev, "tx");
> >  	if (IS_ERR(ctlr->dma_tx)) {
> > @@ -926,7 +914,7 @@ static int bcm2835_dma_init(struct spi_controller *ctlr, struct device *dev,
> >  	 * or, in case of an RX-only transfer, cyclically copies from the zero
> >  	 * page to the FIFO using a preallocated, reusable descriptor.
> >  	 */
> > -	slave_config.dst_addr = (u32)(dma_reg_base + BCM2835_SPI_FIFO);
> > +	slave_config.dst_addr = phys_base + BCM2835_SPI_FIFO;
> >  	slave_config.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
> >
> >  	ret = dmaengine_slave_config(ctlr->dma_tx, &slave_config);
> > @@ -967,9 +955,9 @@ static int bcm2835_dma_init(struct spi_controller *ctlr, struct device *dev,
> >  	 * RX FIFO or, in case of a TX-only transfer, cyclically writes a
> >  	 * precalculated value to the CS register to clear the RX FIFO.
> >  	 */
> > -	slave_config.src_addr = (u32)(dma_reg_base + BCM2835_SPI_FIFO);
> > +	slave_config.src_addr = phys_base + BCM2835_SPI_FIFO;
> >  	slave_config.src_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
> > -	slave_config.dst_addr = (u32)(dma_reg_base + BCM2835_SPI_CS);
> > +	slave_config.dst_addr = phys_base + BCM2835_SPI_CS;
> >  	slave_config.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
> >
> >  	ret = dmaengine_slave_config(ctlr->dma_rx, &slave_config);
> > @@ -1355,6 +1343,7 @@ static int bcm2835_spi_probe(struct platform_device *pdev)
> >  {
> >  	struct spi_controller *ctlr;
> >  	struct bcm2835_spi *bs;
> > +	struct resource *res;
> >  	int err;
> >
> >  	ctlr = devm_spi_alloc_host(&pdev->dev, sizeof(*bs));
> > @@ -1377,7 +1366,7 @@ static int bcm2835_spi_probe(struct platform_device *pdev)
> >  	bs = spi_controller_get_devdata(ctlr);
> >  	bs->ctlr = ctlr;
> >
> > -	bs->regs = devm_platform_ioremap_resource(pdev, 0);
> > +	bs->regs = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
> >  	if (IS_ERR(bs->regs))
> >  		return PTR_ERR(bs->regs);
> >
> > @@ -1394,7 +1383,7 @@ static int bcm2835_spi_probe(struct platform_device *pdev)
> >
> >  	bs->clk_hz = clk_get_rate(bs->clk);
> >
> > -	err = bcm2835_dma_init(ctlr, &pdev->dev, bs);
> > +	err = bcm2835_dma_init(ctlr, &pdev->dev, bs, res->start);
> >  	if (err)
> >  		return err;
> >
> > --
> > 2.51.0
> >
