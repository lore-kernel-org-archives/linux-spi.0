Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674054;
	b=ugwBYIJKptmgQGl5PFRxTfiYalN+LBDtDpXQVDNTSWUWqJ5H1i0QsoWAd1UUcdNzg6+s
	 KMoPIGMNY74cAtv8mNfGDWwRUV0vEiGX2+/g7zwHkG52CkGYevoUfcWxBEx5AuXGW4Th6
	 aeQso3E8nIYCkb7jssKeFsDT2maqymF31hF1w66dXpRELWddgasLeW/uUCVC0WZKagrAF
	 V/M2hSdpF/TcDqvXiXnd33vVV2Kf6Z7Zr0xov+95UpthjR6fAPnv7oQefAJ+5MtnmK8QL
	 FboJjoTR6bdNwAl90VXDu92mVvq2TujptLw7eNHKQzwWDOnl67wCKtQe0MfUbG+l6XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674054;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rL3fCRTMOpVZK2tUrISIZKThIGjYTS9I+pg3v0LCTXM=;
	b=KOL81/d50YmZyeDw7fLWq+kEdXFgYirwTLQkbHWYvZDKwHeeEgi5V+KNsUUoHCxZ/LGJ
	 vxw5Y8zYilCTIMXfs3SqIvInbMKULkwFI3OvFBtvczS2g2YVILbpfWjV+fbatnWWGLmuz
	 pbEOTqrvniu9x2DgWeHVqskQIz0KDQSF5boWyKZA0BW/NvIn/wo9yx1f0/79F/Q1Oti5p
	 yFjKI973L4pPFDDJGzoVwNQyU0oaRaIQ/9Rvt0mxIOEzpt7QB3/nxcokedcHwirFJ9GLM
	 gGKn0oCzYcX32slreSXKEWyu4quZSJndD8CzqKTdDnMQGeWa6zLhtKwr9OqnCPRX/nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4snfNqT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45AE4606A31C;
	Mon,  7 Dec 2026 20:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4snfNqT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E50611F00936;
	Mon,  7 Dec 2026 20:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674054;
	bh=rL3fCRTMOpVZK2tUrISIZKThIGjYTS9I+pg3v0LCTXM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k4snfNqTF7aBSOwRQFPimCGR6am0pUsjGw6nSqY4WpTzfQVpocwI0ZlFb9hcurdyY
	 QhzZR28pWGs+vQLFIVBRVHq24uD22LUrD3heyppU0HiIEEF40dL+SIzVrvZNnVTbQa
	 a0tF543O0V3pG4F53s3YYRJzwFe1nGcTsIgZ8YDj/joSEK0JSD4fvc2mK0NW3GZm5f
	 WmJFeEZkGuXmPLqgkPCEmXzX4NfLg16MbEDibZnTAyDQwN5LxuZd3h1/uYQh6LwgQB
	 NvApAAk272GxfSlbxnD8gWtKPjGXEXYpr6HFoILmVUF96Xp/6ToRxzt8d3Y0GPJ+Kp
	 2zcwsX3k6ATsg==
Date: Mon, 7 Dec 2026 14:07:32 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Aryan Sinha <sinha.aryan03@gmail.com>
Cc: Leilk Liu <leilk.liu@mediatek.com>,
	linux-arm-kernel@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>, devicetree@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	chrome-platform@lists.linux.dev, linux-mediatek@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Mark Brown <broonie@kernel.org>, Benson Leung <bleung@chromium.org>,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH 1/6] dt-bindings: spi: mediatek,spi-mt65xx: Add MT8189
Message-ID: <179667405168.2988524.11060579767170820471.robh@kernel.org>
References: <20261128141443.13065-1-sinha.aryan03@gmail.com>
 <20261128141443.13065-2-sinha.aryan03@gmail.com>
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
In-Reply-To: <20261128141443.13065-2-sinha.aryan03@gmail.com>


On Sat, 28 Nov 2026 19:44:25 +0530, Aryan Sinha wrote:
> The SPI controllers on MT8189 use the same IPM design as MT6991, so add
> the MT8189 compatible with mediatek,mt6991-spi as the fallback, the same
> way MT8196 does.
> 
> The vendor driver's MT8189 data differs from MT6991 only in not setting
> must_tx. That makes no difference here, the driver then just supplies a
> dummy TX buffer for RX-only transfers.
> 
> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
> ---
>  Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

