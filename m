Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037885;
	b=sK4DsqwZ19OsiLlYRNFOP5o/WZ/fS3DrYVQfIGTfd5FrZsfEv8hc20pN8NiTNj2/tg3o
	 +0sA0eN35aoR/6JHWVMpEtuDj+b7WXYoUxun4C0KNuTHDY62E1welLMYoJYvmBNRyfabc
	 MJgovbPBmyM8IAqCxfwpI9ejyELES2k1xv6IpknJkowprQ2gs8bq6BfZWd0tE5uc3aEbk
	 pyldAMvvTvUOPa60UScBxEgtNG6pB3bcTKT1DLNn57vd276XoQqSn99IMcYLw4Jh0657f
	 +kSsOJ35F7D7Mi/ud3xj+Sn9qDmi7SgQhtkzjYQXxxhTTXjUnlUCuHPTszCo5obtSfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=;
	b=xyocni6Kbk+Cb1kP8jzPhj7kFMUQYlFfxd6fDf1Le4s+AMJyk06y0Ef4MqPrdnXn4x5e
	 p+mQh2h8xIyeAgbZaq2wKj1xjs/o7+/GC2Srr9oZ/zntp1vjFn889KBxzDAabjXhwJygD
	 DMszD9b4eeRkxqXORXrtaP5Z9HF/BbcuemL1S9jWUszsnm40Dq9d7EUjArAZlTw6XTcrm
	 kDpstZXJg08SxaHQQJ31auiBrnNyV3ZSIKwdTXp10hTx0MF1kP9RCXwuliZCOEHlgq3ej
	 YmkgO2f6AY+jHVminNNNg8rcOLns3g5ywoYO+eBeerLh3/XwTPlhsFeyj4YZ3YeVySw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=req4DFYp;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE52606A31A
	for <linux-spi@vger.kernel.org>; Sat, 12 Dec 2026 01:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=req4DFYp
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4a451915d8aso963673b6e.2
        for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 17:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037884; x=1797642684; darn=vger.kernel.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=;
        b=req4DFYpHZH3KUfoTrqk3uJb6Lj+IcA2l8F9swo6tG7cE98mzPVzDXKhEO8HABAkR+
         PIsgJGbT2MUmis03QiYWjZQqO9l/pRkAspRMzk5PT8XAwU24u7okulBkFlcX+Wgrt70K
         sLCUQQMrZo05FymJeTYKbtnIrdPiigsP5DH52HUuqHRDWufF0pFC7pmeTeQH8oqcxaY8
         HTsmlGJdVeHA7VkEBuaA+8N8FN+zL3uu0/7jmmHcsY6yUukuovubF7NMCTXft3iOubrQ
         DJHj/3J1YWm+eup0GAzFMF6Ug4McA3nIwmmbo4DfxJ7aNIMUg2hyePEXdaJJvedA2H5a
         Cdgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037884; x=1797642684;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=;
        b=ANQ5yIoqgFgBtMEVfcIrmMXoOSkRli0gJywGv5JBDeVccpLTI57rD6QedT2DuplwFD
         fewDnDQwOHfLM0sf9+e5p4suqgWfctc3QuuqiCGCy+Hl8zpSIolKVQsYLsMu4xbEZN/l
         XSctPR9Vya0w/42raGg7YIimPkoOrC43aCNMVkFU06LdXXZqWfWKzY43nqKjfpFZWgj8
         9vfrLc/RoJaJk1Kug+cSCXc061Z8pLxymKJhs8JksnL12+Wur80Ar9FymYEmeAkn/9JA
         TI2cE8yvzWYLl7C7nBBjltUUEenX6yA5g7hThR/0WOMjR+webebwhFbT5cgGJilmNDol
         06og==
X-Forwarded-Encrypted: i=1; AL+hErEoRY8RFaNse5d18wbj13wFSUXhAA9JpHFuZl81VWoG+22emfiEFLzyi3BfZ/rczlptbOo7KlsHtXA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zPPlyqMX/321SUIfG2kVrIQmxrkfQjvThjdDINn4tB4WXyw3x
	pVBQusjKJVKMARx42eL+bRViMATvDj++pijde3eObiC0dOqna6+j1wr6LHHC+nR+N/JseA==
X-Gm-Gg: AZFdTZdnTiiNnFVxFGSYFVzzFg+HTA4GyWJU9+GxcqGrtAvHVYoegouuizEQZU6sdIs
	1/IsaHaqWoBrXZbQGF1TVQxA4NgNA0mfQYo9yQAiRdEJ/wqUuexUMU+o/1RQ0F83jC4Y0G7yeO1
	cfXgR+JhArYCUOAdAIYVYslJ/PuxaSCXCadLXpb0qCqixENRCDNs5iv1TPMqu5yOswwaz01vmTt
	DB6fqDZPoQJ3A+ws2FuFCGwISmMTECLGy7OgPlq5KhC4UN9iA7l/a7ICn3hRoa6q3LlKK7CfUzV
	l4ceSse/AYCMMDy1/+9Kxe33XcplnFK9rj3qG3BIS/ybFVQWEB8t2DQGiLQEHKGi6jSxEeUR6ds
	dVDUI6BQaC3n6An7KpJ8cwWuLzhDMfAEoMe8nE2MdxTEqwwjndnJiPqbhREzITkBEy+yYOhl0ID
	E6AXiJXojv974M43LXhXjjN3fdosVGmfcqtEAdHxfXcBoR8MpttJKyUNR/4tCC5PevxWfMFgfBW
	mU+cRVUxErkEnrUYfLWN3O6B3NkEIoUTFMsgytgY5AMed2kF1TkpuWsExWTsZ4L2nYKcJL9gFiQ
	uSknMrK9fraKesroj1NPgzDcgV9EdKqEld7YQzvbk65XJgYe6a9hFxLrnrPrRFfquAZi7ZakLuS
	PMRj5Jnuu3OrJzSSwwm5eu5QuYiJWe1+Qaqlo/EHGivmQUH06irzGMQnD7Mr6
X-Received: by 2002:a17:90b:5690:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b8ba1c7373mr3917757a91.9.1797037446748;
        Fri, 11 Dec 2026 17:04:06 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2400:2410:bf75:9000:f002:185f:e0ac:bf9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm4460657a91.2.2026.12.11.17.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:04:06 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: broonie@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 leilk.liu@mediatek.com, me@adomerle.pw, Roman Vivchar <rva333@protonmail.com>,
 devicetree@vger.kernel.org, linux-spi@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] spi: dt-bindings: mediatek,spi-mt65xx: Add compatible
 for MT6789
In-Reply-To: <20261127030542.11696-1-iasnezhkov@gmail.com>
References: <20261127030542.11696-1-iasnezhkov@gmail.com>
 <20261201-futuristic-complex-koel-37ee1e@quoll> <7OBf8-EX63pSAPtqHY5XnBUbcG6tlajPzw45yI-jcCFLyElAXEW_Q_htwmvm3IEcsqPdThsKP3EabLGgsLIO88SSCwdDVxzrNPLLgB3F-Cc=@protonmail.com>
 <06979e95-93a6-41a9-b1e7-019fdb01d721@collabora.com>
Content-Type: text/plain; charset=utf-8
Date: Sat, 12 Dec 2026 10:04:00 +0900
Message-ID: <179703744063.99178.14380896636830179432@gmail.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list

Hi Mark,

Gentle ping on this v4 binding patch. It has collected Krzysztof's
Acked-by along with Reviewed-by tags from Roman and AngeloGioacchino.
Please let me know if anything else is needed for spi/for-next.

Best,
Ilia
