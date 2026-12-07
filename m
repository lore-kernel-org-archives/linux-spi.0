Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674137;
	b=U+6382IyZdYDDc+A3Dgg/NZXFzh32Ax3i1oAA4RvI0ZhVPA0ILCFpj0dRwT9N8UK+x8R
	 QBVM7x5h8GE0FoXyLKf2Utb1AYILBFaIHaYeCG61EK8PkvCmgrxlJtIDSMPS3XIivyDBw
	 mIt+jPedc5PU7Z5RAUY4vp2yk1JOxWrMUlUPcnpx2yH7LxpWlxs18mmvyPobftCtVwfDl
	 EJM//89o2C8GnK2b1rPlRINA3vUcYOsZvllMVAaf4n2yxhxdYG6Bliqj9Jag5Ua4pjiMZ
	 sxw07rpYHnjfCptn2qjkWgvNHHBzPz8TS+xJ23wDRI6rn5s2CWeUJJKU1yJXb58dxig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674137;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gTdK4RpnvCXb0MhEDaiFWJnzvqGiZeKPultkWe//toU=;
	b=ITcsCVy1ItLkNOIgEcCrYqQ3kf9mrSsaUEt8JU5yifzjvlsYyaRs8oX8r/2wAlKT6830
	 w2jMo9tZZLjtnYevDY3t5LdDHI8BHhMesDZfKoglQkQ/G1Zo9TwDM1SWtu+e3tt3l8Xpu
	 8h4NytUop2pC57l89GJkQGLtao5hb6k8tD3bk9WxHmV2Go1nkSXIEM/BXrrtV7Z4kaEMD
	 Li3fqHUTERYbpUVUtl5TbBx9ATJq4S4/PjYXzbgNHPdpUuB8VhnMz1+qrwobgCBMZjBMT
	 DBDShRIcfxfZNHDie+5YRIRFMw/5ha6ItV7LeIfqFA23SjEjp0gdHHRZapxf4O6M7qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTxm7xfV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE983606A6A0;
	Mon,  7 Dec 2026 20:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTxm7xfV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A3471F00A15;
	Mon,  7 Dec 2026 20:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674136;
	bh=gTdK4RpnvCXb0MhEDaiFWJnzvqGiZeKPultkWe//toU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jTxm7xfVNyKQW5cPOQZd4mA49R9nFxDUb7CTkWC+/qcbOv+1hQZbDayVUJ4tbp+By
	 7f8EJgfB1TdlRjFlIF0+U50R/wX4QbvVy9lfu+YaDT6POAD3wdQad5kk2GPt8HXfhO
	 dlxXefD2CQlUUxhNmRzp6WW+ECr19DxpUqz1UCtKUi20su55Qiexsq0bkK2soMmPTX
	 QXXg+nsDYTIIE/8rQH75RD9ifap/8cqsB7LmtktG3IMQmjxlq6fHhxSqandPfXom4l
	 D38Sg7vs+5SGjJ7d72RjB7bBf05wX6yUvyD775T7FJoIN0swnWiSR6LO39+2nZGMAl
	 Mah0Rjvp5EE3A==
Date: Mon, 7 Dec 2026 14:08:54 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Aryan Sinha <sinha.aryan03@gmail.com>
Cc: Leilk Liu <leilk.liu@mediatek.com>, linux-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Mark Brown <broonie@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2] spi: dt-bindings: mediatek,spi-mt65xx: Add MT8189
Message-ID: <179667413443.2993255.15486306089404847377.robh@kernel.org>
References: <20261128151643.16934-1-sinha.aryan03@gmail.com>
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
In-Reply-To: <20261128151643.16934-1-sinha.aryan03@gmail.com>


On Sat, 28 Nov 2026 20:46:41 +0530, Aryan Sinha wrote:
> The SPI controllers on MT8189 use the same IPM design as MT6991. Add the
> MT8189 compatible with mediatek,mt6991-spi as the fallback.
> 
> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
> ---
> Changes in v2:
> - Sent on its own so it applies to the SPI tree, the rest of the
>   series depends on unmerged MT8189 patches (Mark)
> - Fixed the subject prefix (Mark)
> - Link to v1: https://lore.kernel.org/r/20261128141443.13065-2-sinha.aryan03@gmail.com
> 
>  Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

