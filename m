Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667414;
	b=LKi95fwbW1HMNJo9medTYxKAhF/n0XZ0GzgTW6jxdmu+HgYfhYW/eE+2DiA1mbCDKUNK
	 eLqJAS9oZWsIHVlK7E7e8q71roazZcNZCrV+cLw1dyB8ogiBtS7ZkRrnH0+gdWmdzzJjn
	 7B/z6+dmDP9Op6CK3p+3MDWgItVnEjO7mxq97jPM3dAmutSdOWmlUQcTIEievnyT6S3+O
	 Vfo+5EyAXsC9r4TD2GDIQIpiLow5IsmSmmma68neBJTGVBBNy5SdMRlu2erZKwXGzsNVX
	 AGl0OReNGGf0o89YQYqSyAa1lE5VrVrSToYln69xd48GvpNJb/FOvXlGMhNH1CDfdlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667414;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=6u3qpc1fyRB6GgtoP0eI9BUhzCo5MnRr/pGRGvsqvbU=;
	b=FH3L+m5moy06PeVViLTEA2842sJ2PkJ/S70SkHtqRgUcRrunlUrOfR4pXlpJvc3E2Im9
	 Ib7DBodeXH1ocWItxJM1UWK75np4lEo9cGWM3qMurfuehJ5JMV4OfOkKfRfpUBA9nCLdx
	 WDjwIgg+KxvxNJdkcHHgeyshisSYQe6buffvfUsT9b6nxzU90curDa1Vr4U+7QUoQAQqp
	 Sz+1QbtC1m6ybT96U1TJG1e7r4Pm1TC17Nt/obkmz0aW8IRjQ4lOMO4y64+e3D0jkgpHJ
	 mfvXWPYa9jMNozgmK3e6RWFdGwMSRA12QuIfeeWzS52HWMVnK2Eym+2VOc5ssjnk6Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TSrsvC8B;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097A6606A31D
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 18:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TSrsvC8B
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f04e3bf46dso32345425ad.2
        for <linux-spi@vger.kernel.org>; Mon, 07 Dec 2026 10:16:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667413; x=1797272213;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6u3qpc1fyRB6GgtoP0eI9BUhzCo5MnRr/pGRGvsqvbU=;
        b=TW7q8qcKuV27sJxDoxkbL5bSsR1bGUu7Hb3faYm9A0PEcoAvgOkxts+Zeor36oQxcn
         kdT2g4t6g78ZjJm7xOrVKWX8bsEVvNtlPQpeCfLx56qhDMfIINWoPYlSzl0nubyPCz3i
         yVs3fEAq6a0+pksJ69iXC4rAP9sNoZAd7fjNdgnUgIbLfULnqV51Fucr3aRJF+9u6sgz
         fZp5T6OCKnk3EFvUg2nD+lgHQm5E9NJpPTz/5+2jSIxeqjzv6rboyU63vXnq/AqKbRk2
         FaiAxjfhrQBNU9pomgZsWjFVotZKdDXSckU234fjMZ5L7A4x/8kQ3BktciLj+i6ekcpo
         wCtA==
X-Forwarded-Encrypted: i=1; AL+hErHvyfczEkzciKSdxkMx3DuLAFEte6wAsw+e7fRO1SNeyldCb8HgAGZAn7vDnlFHuOok0aEYXqmWIew=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJJYR/h6EJRklAvSu+hPJ98zoJ5M+nSzhwaUvh7TC9dDp90/qN
	rsSlnsgAqkPe2cYNx9LnIwBbRQUs44RrKWGuXi/7SI2zGGKgRWKTWPLiNhxR8zbxy0WVV6BhxVN
	0ZQu28A9gMJ2kNFX3t1u/m4yJXxXixH1Qlcsf/XMZU1+DVbbHPEmZdS0BQoulThPPuJ6pZ98hGP
	r5ASHZmx4Ypb297ojT0D7hUTQUYiO+i1ZxA0wTEuTOr5rChLEgjAfjHXIJOt02vjcA1W4RVLYy4
	+Glf2yJOoVYWm+DRrX5
X-Gm-Gg: AZFdTZcJx7LBOPLgskUAlFYFMG1lJlyWcea1cdMEMRNYUfWjV5FamRYoyxWmH/ZNhze
	DQ3OiS7F+mMixmWJwm7JCSYqVsAD3pzipyAq5JN4DrXNBqr1yC0efCHbc6kx64jZPKEYY0XexEH
	WqAfJjwLpqhbr+4cFbTrwnY/pfv44bC62f5ycC8k0rin61ix1xdo6KJqJqHsmxAuYDuLAkzv7j3
	gBnp2APGKkU8kgeDdZ2ZSONShE0/DEh5MzRKViwHjliB08cY/lh7K85Loihw62Sw4wjbQQ3EzwI
	Z3i5XyUyAN0GFv91tEKTp2h9CxwvDgYaAgkHPOJx57yiy3zxQroucnN88HLEWKPE/xAHZa+jMzd
	5aTbPrN6yHktFfaSHKNKUeERCQvqK5Sreci5GgI4L3p/2tooUkUewDOKRgOm6iauy5aesLbojVm
	7g5tfDZr13vYX0tUOPoRFbbvgVV8mJR1NT5bHHpPQ0ejo=
X-Received: by 2002:a17:902:d50e:b0:2e5:98d7:8202 with SMTP id d9443c01a7336-2f1ba131cc7mr119133855ad.13.1796667413236;
        Mon, 07 Dec 2026 10:16:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 41be03b00d2f7-ce123445161sm62575a12.3.2026.12.07.10.16.52
        for <linux-spi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:16:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso3758274a91.3
        for <linux-spi@vger.kernel.org>; Mon, 07 Dec 2026 10:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667411; x=1797272211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6u3qpc1fyRB6GgtoP0eI9BUhzCo5MnRr/pGRGvsqvbU=;
        b=TSrsvC8BT84sNmWn6myOjeXc0UvTIvvmZiZbuegPHWWAd0Xi+S5QdQeQQr143LWes5
         rx5qTXKCY3aaSQoWl+DiFKmZPt4c7GQfxEhqcJOwunUjDKMZSBzENoMk9I7KwD5DbcxM
         bv8jQ21tcddOjdRscyijegNLP5FGYKJVNeaEc=
X-Forwarded-Encrypted: i=1; AL+hErFz1ZFdaKwc2U7Bu440Y45Lu4M4/B5xSKUn2eiS+amWLFhrCm5nWXBRIZr1TkMuHFyRB8oe7ViSqEw=@vger.kernel.org
X-Received: by 2002:a17:90b:5403:b0:3b4:10c3:c1b6 with SMTP id 98e67ed59e1d1-3b5e0651871mr11227361a91.25.1796667411237;
        Mon, 07 Dec 2026 10:16:51 -0800 (PST)
X-Received: by 2002:a17:90b:5403:b0:3b4:10c3:c1b6 with SMTP id 98e67ed59e1d1-3b5e0651871mr11227321a91.25.1796667410754;
        Mon, 07 Dec 2026 10:16:50 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca88sm372988a91.3.2026.12.07.10.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:16:50 -0800 (PST)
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
Subject: Re: [PATCH 1/4] spi: dt-bindings: brcm,bcm2835-spi: Add dmas and dma-names
Date: Mon,  7 Dec 2026 10:16:48 -0800
Message-ID: <20261207181648.768692-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-bcm2835-spi-dma-v1-1-8b134991ba2e@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com> <20261127-bcm2835-spi-dma-v1-1-8b134991ba2e@gmail.com>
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

On Fri, 27 Nov 2026 16:21:06 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
> From: Kryštof Černý <cleverline1mc@gmail.com>
> 
> The driver requests optional "tx" and "rx" DMA channels, and
> bcm2835-common.dtsi has set them on the SPI node since commit
> cbbe88333062 ("ARM: bcm283x: Enable DMA support for SPI controller"),
> but the schema from the conversion to dtschema does not allow them.
> dtbs_check is silent only because no in-tree board enables the node;
> with spi0 enabled on a BCM2837 board it reports:
> 
>   spi@7e204000 (brcm,bcm2835-spi): Unevaluated properties are not allowed ('dma-names', 'dmas' were unexpected)
> 
> Document both properties.
> 
> Fixes: 85ce0dc28ffd ("spi: dt-bindings: brcm,bcm2835-spi: convert to dtschema")
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
