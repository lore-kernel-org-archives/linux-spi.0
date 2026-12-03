Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322667;
	b=Orh+fuihBFxy6eG2/Lirm34vvB3ihIBnf3dDq52g+FgzwOGXyZUP4BNIr7wwe1EyBbOA
	 6OyqPV3bGaaDQLjMlns2u/a3SYRRqWrjEdyFpFVxdOXqY3DjW+ygwbRoe8I8Zz3dGHhNP
	 at/t0pKsFdqouf9gPXvWbRaLrivWv2iagJhko/QJqe/baKQhOdUMfu8Pnrhn2CCcmOXfQ
	 fSWkMmABqYs4Xa7xZu4dOAI2Eu7WgFKXUk1lr+lKLg6P+xqQMyRnlXISS/ku05GS53HGI
	 i8ex+du1/5SThjOH7aR5+eKFIYFDRAs3aV/GozTkXAZZB+xcu29v1Q0QDGmcmqHHCBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322667;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XvJvvEWhfR2XtaucLu+b1tCiQf37iuCJNxp8aEUGoL0=;
	b=ATAlawVouHIO7BuKFjEqampr4G5P7PtHOtMz7Sw/50jpWnLPifDzKVeOuzcEMttzN+o4
	 nH4XABqmtHgJoLvBI4pnFPS2/C9NvZcGs3xZGlEoz959k9X+nFAKclrc/bQUhaTgVtsKS
	 GIHlQr4a1+p9k6oGkVjq/xLAFWMDCjFV2Xai2uUCrEZqVpSYneXOnkGMG3T+XRheOncpS
	 MXr8Y70m2Lo4DIEhwiVpePyMOOKHqqKk5geTEiiPtrkKi3zbtfuSx+pAapCe3ZKgbWtcA
	 HmMjgjJHB7nP5ZxItxy37LoWw7nhSdBgGs1K8A73B+EfGVtKLbNxRLuSyvekLYef2PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BvJi/6zh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D83606A32C;
	Thu,  3 Dec 2026 18:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvJi/6zh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCE621F00893;
	Thu,  3 Dec 2026 18:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322667;
	bh=XvJvvEWhfR2XtaucLu+b1tCiQf37iuCJNxp8aEUGoL0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BvJi/6zhuuxafflLDYfB+dRb2IAy/UF7gTG/TMeNjeEkB+pU4Vvi4+m4zaPg/9lQD
	 9pzQr4HwxS18R/uGKy02VMm7tti4X1CLb0x9MwBa5YRzQtFv7D1WWTLJu+TZvrrKCd
	 6PXaOMJxeaDFjuDMDgSZiCLRhaMomh7O/hSqXm8UD7TMYItN/jCxhh2jsqLjR91Pj/
	 99ix3PLuMRKm5IjRThAczbXqQcFOfWz2ZZVGTkO4/RXIfdFY3HwOdx2kAL9oTaxQaK
	 Bv/729OnfP1xXvflzPWmRtcYcXH8eiTvwwjkHZqDJQmM+P5QWTjcVxgrOpPRTMO9f6
	 73WwGze8lYbLw==
Date: Thu, 3 Dec 2026 12:31:04 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: "Guilherme G. Piccoli" <gpiccoli@igalia.com>, linux-spi@vger.kernel.org,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	devicetree@vger.kernel.org, Tony Luck <tony.luck@intel.com>,
	Tanmay Jagdale <tanmay@marvell.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Kees Cook <kees@kernel.org>, Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH v6 4/4] spi: dt-bindings: cadence: Make XSPI's IRQ line
 optional
Message-ID: <179632266322.120896.17769406217087891902.robh@kernel.org>
References: <20261203091112.9449-1-paul.cercueil@bootlin.com>
 <20261203091112.9449-5-paul.cercueil@bootlin.com>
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
In-Reply-To: <20261203091112.9449-5-paul.cercueil@bootlin.com>


On Thu, 03 Dec 2026 10:11:12 +0100, Paul Cercueil wrote:
> From: Tanmay Jagdale <tanmay@marvell.com>
> 
> The spi-cadence-xspi driver will happily work without an IRQ line
> registered, which means that this IRQ line is optional.
> 
> Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
> Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> ---
> 
> Changelog:
> 
> v3-v6: No change
> 
> v2: New patch
> ---
>  Documentation/devicetree/bindings/spi/cdns,xspi.yaml | 1 -
>  1 file changed, 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

