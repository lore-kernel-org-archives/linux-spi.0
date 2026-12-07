Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667455;
	b=vLC/gfwRqvtPiEgyrLIJkRl/HvmIuS+aPIr6+K+QF//c9/3AF0iAUE4rIMIuAy1LVBcQ
	 oFMjkBSsBBDrCuW6yvPONphR/BtEljSYlng74k01s4F2x8Nj/UjZ4cNx4MFx+4C2T/PhW
	 NBltbdEq3lNs7qINOaQsgMhwOfHB4zIjmZGkx/QfliEuUvt8up42zUP130PDNP4V5IzzF
	 2GPdXM8gpbsYC5Rqw8ggP+Es2/jqOtR4Sz7htTM5zOoUTURAX0a8vBMDA8/s936NJQMyd
	 u4pEHb4B2lv1wto4CZ5B6PQ19wZACvVWxDdHG5HyvWBX3+Ms70rXEQfZixMruzvDA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667455;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Zryd9Wla3sIZRGogV2m59e1Kj1OxMtDhuqMeq+dpf9M=;
	b=o9fUwzZ0HkZ9dpLrk/lSikqVHQms2qoLmG3mQziAuNpoPkC5GG5X3vwDUkD9xAwDz+St
	 n8XZVaaBh3Fze40TJ/shdKZAVLy3zO+L/Wd6gQ5gmINozzfiNZrb4E5GfoklEOzlzglsx
	 60RlslNPF+jtiHfgeeD+FAj48opJGw8UckkhW+SprGhsvzZOL5keGdgX+RuI2RWdxs15f
	 ejC3SYJYCqjCXEUArONpsXvaxMPe/iqGNGVBbF+GlcPcPAA2cqZnxo30VtRHBMR7GF4Z7
	 fVJ51boxDsQ7PuYsPJ9ys5wxfeFtUrq8WKPnfNexX2LTNslBJXTumEkwwF5gvebQ2vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="U9iG5/D7";
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524D3606A32D
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 18:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=U9iG5/D7
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b413997581so2165317a91.2
        for <linux-spi@vger.kernel.org>; Mon, 07 Dec 2026 10:17:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667454; x=1797272254;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zryd9Wla3sIZRGogV2m59e1Kj1OxMtDhuqMeq+dpf9M=;
        b=osfc4MFyZS4F0rggHcTYdyQJ4lKhBOWCyuz5vLQkZRIyIm/J5/Y6KxYNjUIncmxnJp
         sldn93bdQI9vbjecFjfEhYGueKdY6CJSaihwDbxu2tauKByUhPM4mww9Xocg4e0l0HT7
         41bxsPolsyUQrTb0XS2nR8u55qUA//YLEZD964THFRkayszODHxXUnuN4FmuE6GFmzgr
         Jr5oH0RsnfsShtAZIHvcxi4B7T66/rqIxjhoB+ciggnPiV/dTf4/UGmzy6KzI5qYdkoY
         ei68MpzZG+Y5352HRq/Y4IGwyerNKr8bghHZhKdreKLlDdzNYpSxjVM+PeozlAZHrAAY
         4d3g==
X-Forwarded-Encrypted: i=1; AL+hErGSUy3lJhpKsXVQZEQacXYJ9gt/jFXSXjdJ1XqfsV8P9cFR6J+IgOcj5K62JN3ok9zVmlQb3isIdwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcMi/pY3Cmk9xb1JjDpWkGiiCTfgPm8JizL9CXJuJL+VaopHm1
	HqVI4WVb7yJLkADr3yQq2k1lrp9jPePjnUF/MZb3QUJYR7cf/TuRnUFAmyput64bT2WUhxkrk67
	tnDvxPlBm6LtqPOm73Xs9qzCaPGJpEwhsK/cNp/jjQ6v780zFwHUhxdUXLOKEjWdWHdrJzeirUj
	ajos4uCxAdkiZP2J0HBgP5tiNHaf5D6tYsVJ78Viplo2Zfis5pQVC1E9qEOiMnHA0liFfKWuMyM
	u845JeBjtv0Kv8m/Z6m
X-Gm-Gg: AZFdTZe26j7WnUEI1R+hx47PMBRV5V9y59ZnG8/XnjqlZ7JJUDcocsNyoWBjHcUQIB7
	yRUdusIhcYK6pubwjgd1p2HTH7RtgHRB8ahZRGF6ZQ3PmETdpakMWjOaBKjyKYeNN1BRzt8yvc5
	bvhoY06ZJ/OMG7iNlPVq6QavfiC1xs3iM9HJYC7RgERmlbs8oiH+f33b6irKFCFfK45evjJFb53
	zOD/y9V6QFyfJkzOEY740d5qP9dNf1YSIKfxHI9gDKkluOhKUnFIddqkbL/iQMGWUaMZaoI71hq
	cZcMxefzc6+w7HZjK+gKpK0U8W+wJY5A9zVEn/6IbY+0QuUpsU+2YU6lRBsCAkivmacI4117ffA
	RKYct7CttTFPQGv1j+Lh3LIXsSZLf+OMSTKcV2rPUDuFP/VxxF+IFQ/ylLdLtJudwz0ZB7hQY3X
	qyfoc1pAfmnm24AGCSYRWoD69elH5PhO1XqSkhdMkc
X-Received: by 2002:a17:90b:2d0b:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b5e0624366mr9629786a91.18.1796667454375;
        Mon, 07 Dec 2026 10:17:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84e1081f0sm43224a91.5.2026.12.07.10.17.33
        for <linux-spi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:17:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so820682b3a.2
        for <linux-spi@vger.kernel.org>; Mon, 07 Dec 2026 10:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667453; x=1797272253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zryd9Wla3sIZRGogV2m59e1Kj1OxMtDhuqMeq+dpf9M=;
        b=U9iG5/D7nIsnN9IiG64xBHtUp+4+GPpT+Tw/pS0pKJXMpqGjgDWE4ZkC+VIOoBU/Na
         w4U6UFJ1zXQyFiR2bzuQUAQrEPsupukiSB2TBV4ywViHvaMHxc777N/ft/echeOIJIYz
         KkM4SEdlhrIObvx0HR04x/UqbGI3rLARPt3ps=
X-Forwarded-Encrypted: i=1; AL+hErHCiQWsUnXbUULXMOvSPyCGsNnTAkjP2iqLQla4FbZp9i6WqVipPurgw5if3lh52caR1sJyJPbEEsg=@vger.kernel.org
X-Received: by 2002:a17:90b:4d8c:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b5e064c9b5mr9464470a91.27.1796667452634;
        Mon, 07 Dec 2026 10:17:32 -0800 (PST)
X-Received: by 2002:a17:90b:4d8c:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b5e064c9b5mr9464435a91.27.1796667452156;
        Mon, 07 Dec 2026 10:17:32 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd12359sm144672a91.4.2026.12.07.10.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:17:31 -0800 (PST)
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
Subject: Re: [PATCH 4/4] ARM: dts: broadcom: bcm2711: Add DMA to sdhost
Date: Mon,  7 Dec 2026 10:17:29 -0800
Message-ID: <20261207181729.768983-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-bcm2835-spi-dma-v1-4-8b134991ba2e@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com> <20261127-bcm2835-spi-dma-v1-4-8b134991ba2e@gmail.com>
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

On Fri, 27 Nov 2026 16:21:09 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
> From: Kryštof Černý <cleverline1mc@gmail.com>
> 
> On BCM2835/6/7, sdhost gets its DMA channel from bcm2835-common.dtsi.
> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> added the BCM2711 DMA controller but gave sdhost no channel, so a
> BCM2711 board that enables sdhost runs it in PIO mode:
> 
>   sdhost-bcm2835 fe202000.mmc: unable to initialise DMA channel. Falling back to PIO
> 
> Add the same dmas as on BCM2835/6/7; the BCM2711 legacy DMA engine uses
> the same DREQ number.
> 
> Tested on a Raspberry Pi 4 B: the driver gets its channel and reports
> "DMA enabled". Nothing on that board is wired to the sdhost pins, so
> transfers are untested.
> 
> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
