Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220640;
	b=dJh6qYSE9ZTi9x1HDKerYINUtS1wmCNoGt38SCEm7vROM3risaFltQ1QgNCcrb4rjlSG
	 j9ObMG5aUDKTVzg9k0PzwhF4mWHnwCb58o+bMpah/5llA1no/FpZyCD8CcYLf8gdg4E+5
	 yVm2bVeA4gU9rixBu1rQPS+Cle7Gts92DSzPmqVXs+Ge6UtBtpzWCTmyMKCm1Ri+Z8JTH
	 wYNMUBNV4Mc4d1MEhY/a8+duwDm6KF5R5/k5p7LvCoF4okdG9gXV/oP4zfYpycsd+hOTt
	 hBv208cMM7RUcHJscxIsGbYKAAaGb3a4G/DTfr+69uM1mfG5HbDc4uopll1uglO0+pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220640;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UnRtoQ/EliXP6csMD96fZJjKnNBZFHnsxXXFgZOfMVo=;
	b=RF7HD+uutmxeJSZIF6z+drF73HYvn1MrbPJcY0ShlM1GL+XRQj9dmMGEbFJJ9ZIIfO+O
	 7PstPWu3A2EQ6qxhmbf+X2OOFAotZdXxJ/vHpvnD4HKAOr1WckBrfw4XgdEdO+rmLEyA2
	 Q6SUm//E0Z5V2KZGTV2Ud2iksIFxZOf/F8QFk+RmbqdPqGUVSm0JQyi7okpsIw9f4zFVO
	 tds9f/iaoxvQfpNAHowFnPYT4HxUpq+gONApf2ckN8AsArAkEtnUUq2haMyfAUPUP4NX1
	 wM6i6O/ZLMvuEDvFXNPMzjxgbrm/BJQZ8ru1q+A9F87n5DJ7eD80cBFpk5ODTNjZ2hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tt4p3KqH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88DC606A31A;
	Fri, 25 Dec 2026 17:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tt4p3KqH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A01941F000D9;
	Fri, 25 Dec 2026 17:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798220640;
	bh=UnRtoQ/EliXP6csMD96fZJjKnNBZFHnsxXXFgZOfMVo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Tt4p3KqH/BIDaV0muPEcJxdjMxINS9csOjm5TkFgZ1xw9wgygGbWWd3yRr5+q2mPS
	 KLgHYtQtJzu/wLzjR+KMx2GvTNV/ERhI+w9F4iKbQBRtpC7nDWZ20HYWy16FKpTeLE
	 KEqV07QRS7VaQOaI8s9GOLfqwQbeG9kx48DRVxrTkyH+YeKNhO9IJrN9ZdYenzN8y2
	 BJvrTKMWCFp4TAYZtvRUktiS1sOVf4NcTO2koFSXiISXtlZ8qgjs9+C87GWKr6pp58
	 6MAod6nAYL0VoH3+rFGuZZmSgQzKsv/6BXJSB6dWDHr1n0efZnplGXfzOAvrj11CM1
	 lOmMHbk9LoMAQ==
Date: Fri, 25 Dec 2026 18:43:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	linux-spi@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Siddhant Kumar <Siddhant.Kumar@synopsys.com>, Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com, 
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v5 1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI
 v2.02a controller
Message-ID: <20261225-dashing-realistic-lorikeet-cc8a9c@quoll>
References: <20261225045916.410247-1-prakriti@synopsys.com>
 <20261225045916.410247-2-prakriti@synopsys.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261225045916.410247-2-prakriti@synopsys.com>

On Fri, Dec 25, 2026 at 10:29:11AM +0530, Prakriti Sharma wrote:
> +  clocks:
> +    items:
> +      - description: SSI controller reference clock
> +      - description: Register interface clock (APB pclk or AHB hclk)
> +
> +  clock-names:
> +    items:
> +      - const: ssi
> +      - const: bus
> +
> +  interrupts:
> +    description:
> +      Either the combined interrupt, or the four per-source interrupts
> +      (RX FIFO full, TX FIFO empty, TX FIFO almost full, write status fail).
> +    minItems: 1
> +    maxItems: 4
> +
> +  interrupt-names:
> +    minItems: 1
> +    items:
> +      - enum: [combined, rxf]

This should be rather oneOf, same for "interrupts:" property, because 2
entries alone are not valid?

please also look at Sashiko review.

Best regards,
Krzysztof

