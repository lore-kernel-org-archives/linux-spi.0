Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332317;
	b=lp/OhxP98Ibd6nGnt9lqF0SDw9hAx1O84gettaVS2FYQ4b6xL74Vk0GvzzKddZfysxRl
	 qoN78pL4Z9YUg8BOUk8Tx7suSgTkYgtvjYVeCxVLeOiTzPP5K25UkzfBd4eJxQ9sHr32K
	 GQJ5OfEofsVMTHTOZO3KUau5A9uzK1zlINijq4NNP+MNaDrSn7AOWO2Nb4NjeGnwCOng5
	 8s++/yMC8bkQlGoQ3qeNOmYLwXHvQifSVw+mHCNi/fRZkKMuShqIgQyl1Dzn8mFUMd2yW
	 I6uME4lDxJCv49uHbeTnVOtOGBsCyDVU/BVNyeqL24sdKjfUhnU7hTM8iWCQtctDtEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332317;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+1Beud4qYQghsbhfdjSOw9CmS4udDfF80pax7iDxQso=;
	b=SbGUUDS5sfe2aMlEpguDiDfQAOF8X8E4Jd4OVYIy0IZT1yXt3kClPRf9cEJniVTA/WV1
	 lMUH/+CPrxYJj72gOXRq3kVIcWbPDAXbb0qHrZBjD8xFODEXgW05T3hoK5kKIbs69OMt1
	 qZEjMYbSs+e8h8yKmLMqwr9udXadyvuEfAxDx1mJXTSNhvB0RdpAuV5MIG7SjFQ7u12pF
	 e8IvJkcK3na4/YVnIXFMTeInb0O/EcrqEmXol3AarolH/GBmkRXBlBPq1EhomW+hzcJkw
	 yNAoTyM9BABFvd3P7sJspXOfCZibx3lxSBudilmx0eVq4XmtdJrC1ND0pNXumPnWoIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRzxkD07;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2BD606A31F;
	Sun, 27 Dec 2026 00:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRzxkD07
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 455FC1F000DA;
	Sun, 27 Dec 2026 00:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332317;
	bh=+1Beud4qYQghsbhfdjSOw9CmS4udDfF80pax7iDxQso=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=JRzxkD07M20iXP53tdg9zwg5Kf3p+8CHQLFFguAgdY1s+vhzUXHE3IWVCcSmf7CX8
	 ck0suHmHwatYQxwsJrUruXVF7S8ARP9ex4g2Ga5/A/U4DLOBr2vN8kx5vl0Tm44kbD
	 ZETRN7539sjkiFR3j6jC64F8wkrXhufFM4ocaLPIn0pNHTE+cEl/96fktJRMLQn552
	 Q8Py7pKBzzdq4jwC/LsqSkyCMmYzoMBEQ5ogGbvNllyb5SEJiI0XTgBz8jEn5DlWH+
	 Moh2ylELKHcsn/1JYhL14Oe0L9yrT0qdGw14T8FfElVHP/eqreiayfxsqVl3cUWPxy
	 4/8yU76QnnmOQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 41F373F85E11;
	Sun, 27 Dec 2026 00:45:15 +0000 (GMT)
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
Subject: Re: [PATCH v5 1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC
 SSI v2.02a controller
From: Mark Brown <broonie@kernel.org>
To: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Siddhant Kumar <Siddhant.Kumar@synopsys.com>, 
 Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com, 
 Conor Dooley <conor.dooley@microchip.com>
In-Reply-To: <20261225045916.410247-2-prakriti@synopsys.com>
References: <20261225045916.410247-1-prakriti@synopsys.com>
 <20261225045916.410247-2-prakriti@synopsys.com>
Date: Sun, 27 Dec 2026 00:45:13 +0000
Message-Id: <179833231317.962067.14724095628360799398.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=677; i=broonie@kernel.org;
 h=from:subject:message-id; bh=CIkMJc31A5vb533VxrnUepxJEBjZBQXP01reGn25c/Y=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIN4mcpfT6T+PfOWylpiQvH7HSPH9d+sLtC2jvvRG5Dc
 eOl53ufd5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAivVoMf+VbeGXutHj0HX67
 Wmti/ZnkiRzlv8pCaq9Xzru8m6/OTJXhN8s9W5Ni1uwjCt8+quxZ8Ob5E51Pdk7pqgJfFuvvFL8
 ixwYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Add the Device Tree binding for the Synopsys DesignWare SSI Gen2
> (DWC_ssi v2.02a) SPI controller.
> 
> The schema covers the MMIO register region, an optional second region
> for memory-mapped flash access, interrupt topology, clocks, chip selects,
> and DMA hooks.
> 
> Signed-off-by: Siddhant Kumar <sidkumar@synopsys.com>
> Signed-off-by: Prakriti Sharma <prakriti@synopsys.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>

The signoff of the person sending the patch needs to come last, please
see Documentation/process/submitting-patches.rst for details on what
this means and how it's supposed to work.

-- 
Mark Brown <broonie@kernel.org>
