Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108188;
	b=EQHMcoTkfuY91KzTfZXBSjOnwj2ef3H2dCVa0tUTdH2I06FzmEDJHqZX8RgzQR0ourUg
	 /Gc7rsDDTtxrrfQKVKliVjgNqeuAYSypPBFlrJw7ZAN9qBMAoE0waw8KxEs9BwzfT52by
	 kRZ72bGaZVcJYbY9tmnIR051I+0WAvJgcycRlvI/TFVxaNG3jLcLG7Zd7ROHaYms1MHWW
	 D3YKXuJTHqiTHe0ULj03Feh3pLjo6ccN9Yloos8b9MUmlJl7HA2HoF0yRLOJHCUyB7oYW
	 3/ibRlOZweXQsFuEuIK9AhEuPiAYaVyuMQ0lVYVdgGCiOpovTEDChE4eFZvdQNZsMeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108188;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2NiLNiDbb6GIT9FE/ASh9VIFDqRSAUDidd3oynvuPls=;
	b=k9TqnsaKeQlKj+6+46OqldWF32brRVS3BKh7sPETIzaU2P6GjN0reDG1XB5uhpaE+1Ul
	 iuaWLr2OH9J+eKaiPBxMxnCmADXfpLbm1Bk5H3srjaxv1UMuY+cFbOJWjZ9AqLZxtCJCy
	 2vECxkFeR2xsxPRkeJ7AGX8HeqTDcbhT9nlOfWTbz7Nq1cCaRaEMhRb84PvOuFfxdnZ7O
	 qRqiMt/XjpEhwVSdERRMfQte3Wa5V6Fu17MLYpqVqWHkEtyur5OCmGqUYGtdn+JIpVt8c
	 EZuW22DNKsKW0Px35NPmzacuT7su/Doa+sbqisPc1bOZYfcIZPpiiiuW5BFzQ7GSSDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkLPPUCa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAA3606A31A;
	Tue,  1 Dec 2026 06:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkLPPUCa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BDB71F00893;
	Tue,  1 Dec 2026 06:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796108188;
	bh=2NiLNiDbb6GIT9FE/ASh9VIFDqRSAUDidd3oynvuPls=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DkLPPUCay/fbp4+t0KTrF0NU5LHJmE7RPpBS1K+nAeA3Nl5WScmapmrNdt+RyMWsE
	 +1sWXyzSj6/Clu7dqAMuodxpUGiXwaFte64WjVCHVw39q6jlsNrx1oTMiPoP68xOO3
	 03fJtfeKS57DVMUnCAu6g7to8SExe7ssomsm8tiXQLuX0KpNP5hERzWuynQ9uCOzIa
	 ca2wHF183poBf3cYThsEqlHTS58GsBMzIXbpLFL6M3NlzbnvA1bTcn1j3gZk1wt83S
	 cx2py8RgrQVcWtFL7DmBArsdTAb7qNVhhbd0/ZxY7onCyAX7RTeRYhNGgu+aI+hDVS
	 fc64QzF22S9Ug==
Date: Tue, 1 Dec 2026 07:56:24 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	leilk.liu@mediatek.com, me@adomerle.pw, Roman Vivchar <rva333@protonmail.com>, 
	devicetree@vger.kernel.org, linux-spi@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] spi: dt-bindings: mediatek,spi-mt65xx: Add compatible
 for MT6789
Message-ID: <20261201-futuristic-complex-koel-37ee1e@quoll>
References: <20261127030542.11696-1-iasnezhkov@gmail.com>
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
In-Reply-To: <20261127030542.11696-1-iasnezhkov@gmail.com>

On Fri, Nov 27, 2026 at 03:05:42AM +0000, Ilia Snezhkov wrote:
> From: Arseniy Velikanov <me@adomerle.pw>
> 
> Add the SPI controller compatible for the MediaTek MT6789 SoC using
> mediatek,mt6893-spi as its fallback compatible, as MT6789 SPI is
> programming-model compatible with MT6893 and needs no driver change.
> 
> Signed-off-by: Arseniy Velikanov <me@adomerle.pw>
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
> ---
> Changes in v4:

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

