Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309864;
	b=T28lROBP/RiaNq10NLZxjrkPgDP+4DTmaZBlQiE9BzDiu+/pB78rUGaNCVsSs0oN0Xfx
	 qmp1JiiTOdRomXR+EvrugPQBxPeiBQKUEnOr5NWE/Zc+IEZv8vvqS8f9iTMGwsrzvYoYw
	 /XOtKaYqa86Ei22LiNrG/JoV1AuB+vlJUkmhxCZqOwRAimQO4FlDQVSQQBJYABBKd3PxY
	 pJwmHN98xUMCBmcRs7sJmqaWqu798M1/xGH6ITauSl2tvyWBeBZ8PLSpaYZLvbg3JZOkp
	 Yk7HMpZ2mui9/28TyhiqsSV/5PrhgIIVDAXrJuwz5L5Gc1xyntMi3/UwkzOFW00mR7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309864;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=lSIUUb3CAHfPDOHQQ+MIzL0VqJepB1ZKU2R0CNPrBd8=;
	b=EmBiXSC6HQOsqMSXpbAdVNBSgNfMneXHCKcLSSTR0x1DPri6vNlhDA+gNzZSWI30JUxS
	 HnWlVeZ06ITbKfPs1TZ9zKJvUSmrtqCyQLUYuwX5MmUhQgGLzA73XvakcxieCmp+0JFKK
	 Hy/UEZIcmC+2zILq4W4kOsU4VkhRJlbOVnX2lLOx3JfL4Oz4o9rOBnfjsqsqo/rO6T/4l
	 dhhHLR4kScqa7HmsDgJlFgkvEbwciYgU0EQce6GsHs33Hs056YVjA4IfuLXI6ZV0ZCKsD
	 /cFEdzZ7bn7mWdQERH9BrO3Vc0F6xXZgsxSjX3C+V4m8pzUwWLHpY8q29tXyPnXb7aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5JKQFlW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB24606A32C;
	Thu,  3 Dec 2026 14:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5JKQFlW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA4451F0089A;
	Thu,  3 Dec 2026 14:57:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309864;
	bh=lSIUUb3CAHfPDOHQQ+MIzL0VqJepB1ZKU2R0CNPrBd8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=H5JKQFlW4wN2UFFmr2N4j8YJdHlg3vuPY88jIWTQgdvFJ7+QCWF8Qp1GHi0kHlaOJ
	 Pp3QV06lj8IV1cw7cwt+BMcgFbophduA+4YNMCbBOu0o36pjzBt3GT4sD9S16GO5Px
	 vDFWf24dYkWSbb9E64XKlDIvCud+Wput6LZmFe9GUl26St6ft8Vf6+0gFMSRnk8sl3
	 VOzbMACTbptMFQiDdGqNq/wyuWDTm7wtdeDDiOb82oppcOdxdyydmdJHIRySi3Dwn5
	 KgdcqluNN/PHRVIZ/2bT3cC3yb8dSef6+zQz5wo/e7+N//sJUZN7t/OABaP9GfixXr
	 wyYlmw+bW2DAA==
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
Subject: Re: [PATCH v4] spi: dt-bindings: cdns,qspi-nor: Update
 minItems/maxItems of resets for Cadence OSPI controller
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
Cc: broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, vaishnav.a@ti.com, linux-spi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, git@amd.com, 
 amitrkcian2002@gmail.com, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261203053315.1473235-1-amit.kumar-mahapatra@amd.com>
References: <20261203053315.1473235-1-amit.kumar-mahapatra@amd.com>
Date: Thu, 03 Dec 2026 15:57:40 +0100
Message-Id: <179630986019.127483.14405477942679316579.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-03 11:03 +0530, Amit Kumar Mahapatra wrote:
>      then:
> +      properties:
> +        resets:
> +          maxItems: 1
> +
> +        reset-names:
> +          items:
> +            - const: qspi
> +
>        required:
>          - power-domains
> +    else:
> +      properties:
> +        resets:
> +          minItems: 2
> +
> +        reset-names:
> +          minItems: 2

There is already other if:then: setting this to minItems: 1, so this is
all quite messy. You should not have multiple "if:then:else" each
setting the same property constraints. Which one applies?

Nesting if:then: is discouraged as well, so I suggest to list all device
compatibles in multiple if:then: cases to set the constraint for resets.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
