Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667442;
	b=4o+cgIDNq/R4DH6qEGkPp5kisoLt+/P5D+i0jxG8TMrUfcDiNP/m1CfDDmpKg/LkmGtc
	 3PmgpoPJpP3QYl6sLcyry2XAzg26ZHfioCKR0sAFfCh6Pt6JqBjv1pfs2IsyG8QE6ciqt
	 K5L7WnCpjrmkjidO9P3SFYpzPCRtwDxPJ6AM+5UB9pIyJMzLdip0bLZr9U9o7/0zhNcNX
	 NCtS/8LBTS6C08tKI5PxvT8L39W8VOT3+EJI3JP1y3997I2ok9qQq1Njufx4VjJK54yXz
	 TxngEXSo91CqAfbpodoavlJ0yLSzWeZPlTiQKXQQDAHqstlGrbFyKRSQYIpkYaUoA+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667442;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=2k7DJSts7mtPBeXXez4RXfiaIZWJRYd7qbO9IkvMqMo=;
	b=F11wCOHezHS79Miw8jT01ivXeyrBW98BeW4gcq3y3hdZvCIhojN8OKA7xWUJG3kvTqaw
	 Odc19I6ISk7JTplyZw/jFdQKSzfzMMKh2O663W4EEFuUyidjc1MAOD9EswlkFMVh2Cv1i
	 zhJhN3lqqQ1vJRkUXZNo3o8kyjyPo8xVkoVRLBsNQGcj5SXYcAjjjL4ZopOdYarcOLTHQ
	 TPvVQ6g0osWQogLL0FfQia73pAT48QNEbQB3j3hIvtNEbosp8ko8ehjg6SQ6FRb528bQ/
	 rXVZptGOkQ9SAigofv0k66omJCF8YFEw5MzSuyeQRODPhsyL5EbUHxsnO0MTIdRzW9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VnbEUbCF;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A89606A32D
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 18:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64A89606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VnbEUbCF
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8b271e573adso1639331b3a.2
        for <linux-spi@vger.kernel.org>; Mon, 07 Dec 2026 10:17:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667442; x=1797272242;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2k7DJSts7mtPBeXXez4RXfiaIZWJRYd7qbO9IkvMqMo=;
        b=AqskKw2fS3glakx3Xf7jQMOwiP8ElIRi3INSLRLFtkYPUMxYEGrpnbukNFgjL2TlpE
         GmsUAPIqJLLMen+fhtbIl3XCL5nX+iHSCiInJ5M6/7I//43ndjN75o8CI0hmAazQLo9Y
         lPG4QESYy89cyAz8H1J/qvfmbO/C5xRZX22wYhFX6IicWlYPeluic1FXSkuU2I3dJoLC
         Pdiitp63MJiUOC0PQRpGWljdngr/Wz+37o6RcRTFAgfZF9l9aBtCKm0fODRn5YB4mKAN
         Xx63DlEfyPjRqnfxbmk3qD5TqCzNmcYHaZrh69DrR4eNUg+VuuRje8r3dlRWIjckyeCw
         wR1g==
X-Forwarded-Encrypted: i=1; AL+hErF6gSvikTVJ578d+saVNeAweKXLIv80EN2Lu1YogM3HV12ROha1hP1BGVEQUZM92Q6L9HspNkQ4tco=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4Dhb26AK/H07AOgpzCqN9cdXu8o37AAQiJ2JMsmyulROyFpvz
	89ApaJem9anwv+vhyFaKw8yWwfXstCTJmwKBlrwhsDlsc3br/1lFaJTmUyabRKtHd2zpCNR8Jp0
	oAXTVVXbeCfIUNC4EfXd8/tDkMe9oNd5yDJ62cW8nYAy/UT0f2wHLdRQqs7vR2C01sS7KN1lLtX
	Xfq2GdhJqlyO58TjRtihCLRxTZszQvVgo1yzDT3jS79kNV6LLdR7s83xjpHhf8HAfrbYeen4JIl
	b1DHJFF5jHLZNFHlj91
X-Gm-Gg: AZFdTZfagJpWGLKai6PyGzQV8kR02T5b+pGKt9Z5drJN0qHU6XeXNQtNKbwayj4qXJU
	y+9oJA2Dc+dDCk/+0b3+5jWlScX2mVka5vwo7RFIe3xniiNsuRpOfRvLxtbmrhqcRaFxPt+DwBt
	smi2ZLlbb1d+eeijCKpXAKnqUMpCiRpDP9E9mj+4EJ4Jp1Loc6VY/kg9pNb9XqE+E00xc1PlGCm
	lyhOXENnRCwB5jEZvsxIp5HFSwox3sclZQlbgvdwmWQnmhSPk0aUAnvLrH6lego/i9N7QPnHVbT
	M2WpKkMRjuBCECqmxgb3QF3RyDXFX2YZ0jAwW8WpFMfIWv28KDXRPhHXSxrmmC50gQOkxMjix66
	jiMV7mv7wEg48D3/mujlxK7JtX1Wp7wO0P4SSvcovLNyvx2q8Mw/ZdXVMt0iAub32oa9r8PBNEv
	ptVpbnX52DlOqnYaPb3aF4P5rc16rVIVjhwMRg0Dvk
X-Received: by 2002:a17:90b:4d0d:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b5e0536d9bmr10567251a91.5.1796667441477;
        Mon, 07 Dec 2026 10:17:21 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bbd4b42sm169093a91.0.2026.12.07.10.17.21
        for <linux-spi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:17:21 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd652c0385bso2291145a12.2
        for <linux-spi@vger.kernel.org>; Mon, 07 Dec 2026 10:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667440; x=1797272240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2k7DJSts7mtPBeXXez4RXfiaIZWJRYd7qbO9IkvMqMo=;
        b=VnbEUbCFnpa+bIvuZguR7ihNRBbMhnWk15kltduvjUUAqwRvoWrvzyVKwZWuibQVaX
         Wq0Hpo+ckPzVwnI4uSIuSbxG/w62npUlizYeZXH2UDytQ7aKl3HISGPrvmcKdEJrPV/6
         GWTeiIEEjaJIsArj1uvHArRKzl60yrmIrN0/4=
X-Forwarded-Encrypted: i=1; AL+hErHRdPpvrX6aQvO/dJxQkfls6Fu/Vefecog7xFnjP8iRegd8QzsCJ1r7STMF4lkaNBWsKICaMn5RfeA=@vger.kernel.org
X-Received: by 2002:a05:6a20:1105:b0:41a:c764:a42c with SMTP id adf61e73a8af0-41ac764a5dbmr171495637.34.1796667439698;
        Mon, 07 Dec 2026 10:17:19 -0800 (PST)
X-Received: by 2002:a05:6a20:1105:b0:41a:c764:a42c with SMTP id adf61e73a8af0-41ac764a5dbmr171460637.34.1796667439085;
        Mon, 07 Dec 2026 10:17:19 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355c744sm5604315a12.8.2026.12.07.10.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:17:18 -0800 (PST)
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
Subject: Re: [PATCH 3/4] ARM: dts: broadcom: bcm2711: Add DMA to i2s
Date: Mon,  7 Dec 2026 10:17:16 -0800
Message-ID: <20261207181716.768889-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-bcm2835-spi-dma-v1-3-8b134991ba2e@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com> <20261127-bcm2835-spi-dma-v1-3-8b134991ba2e@gmail.com>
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

On Fri, 27 Nov 2026 16:21:08 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
> From: Kryštof Černý <cleverline1mc@gmail.com>
> 
> On BCM2835/6/7, i2s gets its DMA channels from bcm2835-common.dtsi.
> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> added the BCM2711 DMA controller but gave i2s no channels, although the
> binding requires them. The driver has no PIO fallback, so on BCM2711
> i2s fails to create its PCM and no sound card using it can register:
> 
>   bcm2835-i2s fe203000.i2s: Missing dma channel for stream: 0
> 
> Add the same dmas as on BCM2835/6/7; the BCM2711 legacy DMA engine uses
> the same DREQ numbers.
> 
> Tested on a Raspberry Pi 4 B with simple-audio-card and a dummy S/PDIF
> codec: 48 kHz/S16 and 192 kHz/S32 stereo play without xruns.
> 
> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
