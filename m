Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308135;
	b=OX27MGBwuuxDuLaqYFrbl/EpF3/RHB7uq5G5ikrjdeBXSLNkE7K0DIj1W4HuIx9GeY7V
	 W7Ern5wY8CHGaGnXxUxeVxsEw2iquDRb8tMgvFddCvk07i/dCcXVEvUPLYGiZjwoE19DX
	 pv8Z1hI7weMRH+be2hN8NfqaXVWD97TInaRq2CdSB0QRzqhkajfNqYBGGA4gv4nkMr8vK
	 7v9TmjUVv/4BthmJThvOkv+SuFHgEcPZzGEppkd8IPcW5telo17p7ZglT8Jt7Lb2b1576
	 C74UId/cvGpqouhdZdLMASsSnpHH2qvpAnqKDwU4NAUypXwavovaAoxW2B3YBctYYEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308135;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=YNwywkpp5R7wKaUOzJDCjV6vLtYW+IrCjvF0YHFwiMQ=;
	b=f6G97OVdcUrGxnUaqUsEKY7m78Csiy34V3ik7osPF1aQSTrtCgtHFt0cmXXThV7dAv0R
	 vlV40A3FSCfX3ERq5kUKEkOYS+2gFeNPwifQKFCiOMGHJ3MD6j9931fPA7G23L8OCC6UN
	 0KKOw/xHPLK/lS1PSh2RRLIOJR8Dq9ntZZQ7tk43KL9mS58zjFcRy/6TDHuN4SuGfaBOL
	 besjOdQroBJGRGfDRCxVdYxEhDZGFRj600GijdbGE5AvJzxZ+QpFmYQEr/8TZtlP7dua8
	 P37iZkjDeC3jnuJDIXUgyZ02epJU+ZRnpc1U7LmdlqIcT2Hq461W332ne18DVQHwMdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPxgoZ+b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897C6606A32C;
	Thu,  3 Dec 2026 14:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPxgoZ+b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03B31F00924;
	Thu,  3 Dec 2026 14:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308134;
	bh=YNwywkpp5R7wKaUOzJDCjV6vLtYW+IrCjvF0YHFwiMQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=nPxgoZ+b+7M8SCzN2F11zTi12ghVlbwY9qzj5F5OctCK/pAo+9kccbqXlB+x4AsqQ
	 NJxhGsKXnCr7hxBHzo9OhfZMbWZcmNAJ0y7ZVIlxJ2DQm75X9U7GcfzidJ8OarGAqR
	 907w/gPnJCBPEMiHc4u9p+MDkvH6OdfuNzLQioFp2zwROHN0m/Cf8ks1FZOqd0RJko
	 VCqr3rH/Ht/3yx/OjSp52GXEjL1zaapmY6DLgOL09ClxgaaxHpEr3f18ZPZVZ+bro9
	 ET98OYxVz1id6FTZ1wn4FsW/h/ChsjL8NZDNcbEUJUIEDP2lUNjvnJ9CRzW41zoGR1
	 y8zHaZFJRn+RA==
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
Subject: Re: [PATCH 1/2] dt-bindings: spi: airoha: add AN7589
From: Krzysztof Kozlowski <krzk@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Ray Liu <ray.liu@airoha.com>, 
 Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Christian Marangi <ansuelsmth@gmail.com>, devicetree@vger.kernel.org, 
 lei.dong@airoha.com, Linqi.zhang@airoha.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-spi@vger.kernel.org, Rajeev.kumar@airoha.com, upstream@airoha.com, 
 Weifeng.xu@airoha.com, zhengping.zhang@airoha.com, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261202180735.3591430-2-john@phrozen.org>
References: <20261202180735.3591430-1-john@phrozen.org>
 <20261202180735.3591430-2-john@phrozen.org>
Date: Thu, 03 Dec 2026 15:28:50 +0100
Message-Id: <179630813091.127483.13240011966374833495.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 19:07 +0100, John Crispin wrote:
> The AN7589 SPI-NAND controller is the EN7581 one with DMA addresses
> wider than 32 bits. Document its compatible as a fallback pair, like
> the EN7523 one.
> 
> Signed-off-by: John Crispin <john@phrozen.org>
> ---
>  Documentation/devicetree/bindings/spi/airoha,en7581-snand.yaml | 1 +
>  1 file changed, 1 insertion(+)


Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
