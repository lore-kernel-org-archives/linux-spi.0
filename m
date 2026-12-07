Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667434;
	b=h7H5YLIqkwzDxfSVMXqZR8P/oEAnqu4QuIV+cy8kWcI0RGlY1t+gymbd1zVK8iJd/48y
	 o0RlO+13qh/FRw+4d3n7+UiOiY95JjB8C36hU6ONquWrSzKFpx9O/AnR/hGZIaDqO9hDN
	 qmtc69i7cXh8KNHv+6/cop0R6SKwmAtobxqx4KnU9KAkOSyAmpcM/pRF70U+tpTTUjDEA
	 UE2XZtvR8JEU8NITAFZCj3ghTQ2SWGMBftIFswE1pnMblGxrz/4io4uz7X8PgHqgg3IOW
	 4KcR2ntBZ8PHDK57q3FnWPO2AKn/aK0NYvJpWkdbewtPXVrS5FC15zxM4JTOT38Sqfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667434;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=lmbTzzAg5ZCKznL8AY/yFQoK8adTQL3sLuhCVJA2fzk=;
	b=C26Eg84QWL6ldWBjLjaVhf+wZEedwnuITuT1oyls3lqgYW9azHUnTCte3wxreU6tYJp4
	 qmd0SYwabrh9+T/28vRtrtQRRTgR9llkEt6xvXlMzevTmzmvZSV8bYg/R5j+t72pnUjah
	 uER+omhRGKvInIf4FmRpuva2oLIhaqp29U+iZ3s0MtmSqChW1fP+qEXRvXAhzJO1NOV6D
	 M5L+gc3lMKW3VAHOsaWnK183ciN6iwNiLgagoIcX8pZ9GVCBmh9YcjXSWKckrkfLvOUT4
	 +0c4leYG/lGWeVrsjGXWGi4f0dvI4fiDx9zQ3nM4+B5FIbkHDZCMNq4z+KROVTcBbdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VnScB3EF;
	arc=none smtp.remote-ip=209.85.128.226
Received: from mail-yw1-f226.google.com (mail-yw1-f226.google.com [209.85.128.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA93606A31D
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 18:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA93606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VnScB3EF
Received: by mail-yw1-f226.google.com with SMTP id 00721157ae682-8b4d07494b0so1489247b3.0
        for <linux-spi@vger.kernel.org>; Mon, 07 Dec 2026 10:17:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667433; x=1797272233;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lmbTzzAg5ZCKznL8AY/yFQoK8adTQL3sLuhCVJA2fzk=;
        b=ApqW0zjNq53aTyb3IPVfC+E2IpKaVVvYrgEtf1XoBJGv1RZXguQIF+VwervTXUosD6
         fGQkOzYt6R8UFrQ3qWcCIgxrBonLIJTyaRY9FBwoB05lPb4F/3/hMaclPCZ2xLYaV5rR
         XlKeoc/TqN6x8LezdiTxIU2l+HBJYFBACdwOaB+CNL6nNctZZF2zC3hlejMNryWRQhKJ
         yodvUqUO4TR29qaMiCEY35TRBg5NMH+2WCJFYqQnzdRPALlBOA9X/RiNsNHW1gfI1Ewo
         IHcXj9slqQ1UWII/wHfbanqNCaEXqFqrL5D/uQW7eWCHdi1olSYnhk2WLDJkemIMpJGs
         E+fg==
X-Forwarded-Encrypted: i=1; AL+hErEo1z/k/KX5neLyw8H7QC4OeSJ+8TCko60+4no6Tvh3MMyOjHehYaadJ8fEfeHw0S0LU01RCiY8daQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTRIK9BJMpntNd6SdAGrT6iYwwimdTSVGTXmfbXhTEZbrtJ8k1
	zpyY0UUSw0WcNTnFmBP/7Kxy4Mlpe6KA4C1+xR4qkmP2JlZTpnci6uelt8QRCfEe9I6+eRsqZaz
	qdXON0y0dxO7/ExWhU2UHfWzBpNQx/kyq+xMzsAUbDzvW+sYlgb9MCKtm5aPmESszT/hchbVYt1
	BEt/kCHynU54B8V00YoNE4aHV+HXvZIX4RyUlsLWVBiUxGrRpAXYen47MIwV5DQOZ+2fYesb8OE
	Jm/FPYugZ1KJw6OIrEw
X-Gm-Gg: AZFdTZdm95EDSp4STAAhi7q06oT6Eup19zvykJiMdbJk0dDuL+3nqFKRbfCYRNJ2ry9
	YIXm8kxdsxJizFBopRA8zNc1Vme1idUcH0bGIiE2GpYxj4yzYhQ4M2JbBXsnwQ53OQ6wgdseeif
	zvwgLdt8AQx3AxKSqp+i94MDayq6PF1GXbDT9QSve1oD1BgEZkv4UZXtpzPnjtsn59ykP7xDA37
	RyQyve28vytFxdjbpNtdIhWhwJvYfuG8odA1RAILb3ncOWdRW+BeiDxreuMv9E6ki+676vtIimS
	Vb7YMnUA43Wad4O3ZxeljovgBmu6BBixfv+yNJvydgEoOb1bf/0C1a2wWhcnVYF8S793it/Hw1K
	3xeSLmMiL4UW1WVjrWJpnOA4tt54aUOjLxEa5WtQPKuKzKl69BakOtRBZVxEnm3D6QSdI/b5+lN
	d0xF3Y5DoBgNoVksYg55KIHx21d6SZAkARv/TpC5EP
X-Received: by 2002:a05:690e:1406:b0:67d:bcde:a161 with SMTP id 956f58d0204a3-68018140bdbmr153580d50.16.1796667432912;
        Mon, 07 Dec 2026 10:17:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-67f0cd1bc0bsm100357d50.30.2026.12.07.10.17.12
        for <linux-spi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:17:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b55745994eso87306a91.0
        for <linux-spi@vger.kernel.org>; Mon, 07 Dec 2026 10:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667432; x=1797272232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lmbTzzAg5ZCKznL8AY/yFQoK8adTQL3sLuhCVJA2fzk=;
        b=VnScB3EFqOCjQPwPljCQVH4XKbScbiW/L2d1VugDb/CX8sfrkyeRKdR2tzoBV56rzY
         qZOznFAVnJcCEQdJCRC8fEGrxD62EvdL4PZftBcQ1H6CKCfLxcj5gTLldrrRyuvPenGA
         HEPcgHbdjMIw3k8/ptCEa8+uogjsl7pW/vamY=
X-Forwarded-Encrypted: i=1; AL+hErHo1n0PIXAKEv/vVdQPvp85qzVElBEp/iZUG7+g0476i5YuhfxLWCEehZ+KAKcE8zHCECawIb+XEHg=@vger.kernel.org
X-Received: by 2002:a17:90b:1a81:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b84bd0d612mr186498a91.7.1796667431560;
        Mon, 07 Dec 2026 10:17:11 -0800 (PST)
X-Received: by 2002:a17:90b:1a81:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b84bd0d612mr186481a91.7.1796667431096;
        Mon, 07 Dec 2026 10:17:11 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd540d9sm350139a91.15.2026.12.07.10.17.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:17:10 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	=?iso-8859-2?b?S3J5uXRvZiDIZXJu/Q==?= via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Kanak Shilledar <kanakshilledar111@protonmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Eric Anholt <eric@anholt.net>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Miroslav Ondra <ondra@faster.cz>,
	=?iso-8859-2?b?TWF0b3W5IEj9Ymw=?= <hyblmatous@gmail.com>,
	=?iso-8859-2?b?S3J5uXRvZiDIZXJu/Q==?= <cleverline1mc@gmail.com>
Subject: Re: [PATCH 2/4] ARM: dts: broadcom: bcm2711: Add DMA to spi0
Date: Mon,  7 Dec 2026 10:17:08 -0800
Message-ID: <20261207181708.768789-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-bcm2835-spi-dma-v1-2-8b134991ba2e@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com> <20261127-bcm2835-spi-dma-v1-2-8b134991ba2e@gmail.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 27 Nov 2026 16:21:07 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
> From: Kryštof Černý <cleverline1mc@gmail.com>
> 
> On BCM2835/6/7, spi0 gets its DMA channels from bcm2835-common.dtsi,
> where commit 3ce82be9ae3d ("ARM: dts: bcm283x: Move BCM2835/6/7 specific
> to bcm2835-common.dtsi") moved them together with the DMA controller.
> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> then added the BCM2711 DMA controller without any of its users, so on
> BCM2711 spi0 falls back to PIO and logs an error:
> 
>   spi-bcm2835 fe204000.spi: error -ENODEV: no tx-dma configuration found - not using dma mode
> 
> The BCM2711 has the same legacy DMA engine and DREQ numbers, and the
> /soc dma-ranges already limit spi0 to the lower 1 GiB that the engine
> can address. Add the same dmas as on BCM2835/6/7.
> 
> On a Raspberry Pi 4 B, 64 KiB transfers at 31.25 MHz go from 26.8 Mbit/s
> with 11% of CPU0 left in PIO mode to 32.5 Mbit/s with CPU0 nearly idle.
> 
> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
