Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026124;
	b=TiQGnk5rkxE4WGNtpOXksGe1Z8MEzjgiowaO003brhrgjtcqpoAssRgVJ5o/VGMP1CRk
	 I6ehbP+hJaAVub+aM8E7lHhik+qLBhoKH7MWGaUxdXR1ws/5o47ByHJCCoLk//p1E6GUf
	 aNbfCL/YKJ64d6JfQmZ+MtVh2U8Cc6l374DNj3x5mdqeSzXYt5koJ2fTGBh9gEjjIEubc
	 gfjpxlqo9uLcpkLeDlrGEMIL4tMl5nReTx/QX1ZVEzjq+hfhjjEZmiQzh6jpJrIxELPX9
	 0CPsHEcKNGkV9tGKPmAt82SqN9WBXrx4OdquHm1J80iZK+TGtO8pM0vNUnAS4IKnAmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026124;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5K6ZNsPG4YXOabs5yPF3A3xQwbmxBpcicev2Dl86D94=;
	b=uW/ZgP0giRuAcTJcmMUpHjsLHnvZPH7gdyHSuOY76lXMRihGm6g75AvVfzUtse/ZVQRW
	 S3ugVdzYxXKNfHscDJAMS+jKCBe1xB8VcxrLrzvwUXh0SIIFqydziLlrs3s55g7u3Vzkk
	 9SmXgsuHlgpgk7e+9VsH5NN+nORjjUZLpWCQjo8D9DhxgiW45XD1KQiMgDNoUQbkbdSU6
	 7CVVWefY4aw1PM+1x3aX4PstxAhay7Z0VPR2hjc8FdjzIdL6g9zFUBu9kzvDj7SfaHE+s
	 Gcg0C4KdDvv78k/VOlT/osNCKcg7ARsYhlet1k8C6lLxwfnukfNwY5JQ88z+S1o3ZyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ih3TcxPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2B2606A33B;
	Wed, 23 Dec 2026 11:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ih3TcxPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 556C01F000DA;
	Wed, 23 Dec 2026 11:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026124;
	bh=5K6ZNsPG4YXOabs5yPF3A3xQwbmxBpcicev2Dl86D94=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ih3TcxPBt14yJnsxKMeI4OsT8i/ldUPitAyncveYDyAAurj/5DhDFf7a7F6MhTvHM
	 v1DLCuHpMqOuosFj3/PbsqD58XJuM6z/mO66lSF1FbdFfZuIaOu/89yhJfifmFJXql
	 K0mWf7aqjGmQWwQs7OmgZl60btXTXZKwrLLS8SOnlbZr9S7c0oRTI6X3LCj57ilNxR
	 LJmBwVoYDckvQ6U74DoHz/uqcI9V2/G6I1+cn8zFv+1L9oZwGOncyRCylPw1V26VDp
	 gHurlhhynfSJTOheSf9qZVHTgPyCDGNNJIKXuOOYzaHeso0NGwVFH9z56oMS/+il/s
	 UDvwJk/LxjQJA==
Date: Wed, 23 Dec 2026 12:42:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Santhosh Kumar K <s-k6@ti.com>
Cc: linux-kernel@vger.kernel.org, grmoore@opensource.altera.com, 
	u-kumar1@ti.com, pratyush@kernel.org, marex@denx.de, linux-spi@vger.kernel.org, 
	vigneshr@ti.com, devicetree@vger.kernel.org, srikanth.boyapally@amd.com, 
	linux-mtd@lists.infradead.org, takahiro.kuwano@infineon.com, richard@nod.at, 
	computersforpeace@gmail.com, mwalle@kernel.org, sebin.francis@ti.com, robh@kernel.org, 
	conor+dt@kernel.org, broonie@kernel.org, m-shah@ti.com, miquel.raynal@bootlin.com, 
	praneeth@ti.com, krzk+dt@kernel.org
Subject: Re: [PATCH v12 01/19] spi: dt-bindings: add
 spi-max-post-config-frequency-hz property
Message-ID: <20261223-debonair-fair-dalmatian-0abddd@quoll>
References: <20261222203126.648930-1-s-k6@ti.com>
 <20261222203126.648930-2-s-k6@ti.com>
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
In-Reply-To: <20261222203126.648930-2-s-k6@ti.com>


On Wed, 23 Dec 2026 02:01:08 +0530, Santhosh Kumar K wrote:
> Add spi-max-post-config-frequency-hz, a generic property for SPI
> peripherals that operate at two distinct clock rates: a conservative
> rate always reachable without controller configuration, and a higher
> rate achievable only after controller-side configuration.
> 
> spi-max-frequency remains the conservative pre-configuration rate and
> spi-max-post-config-frequency-hz gives the higher post-configuration
> target, which must be greater than it. The property therefore requires
> spi-max-frequency.
> 
> Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
> ---
>  .../devicetree/bindings/spi/spi-peripheral-props.yaml | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




