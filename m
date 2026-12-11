Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953520;
	b=Bzhwxfey4SK7aGqp10FA2sOOHRJwevvStndUkcjA4rULJWalr897v1py/QsgLzSFhZkv
	 OFVHz9hp0AOTMTvO1YgqnWE8VHcc3HI9PmXVv7vXY4l5P3dfRB3uKJwSHNEzddxDpuWtV
	 IugyfEmNMz4ZNZ1B5Xb9SJyAB/eQy3PywlVtssNDyQWz72hMDsfUMPiChQxiAwlWmV84A
	 0eIE2rcpkccf5qEoG0O4NEjqn2UxG6U62DmSCDcYBmNufqHIFMLk0LyReVWjQ7qziGGFa
	 qBxBSfSykn0QASeooL48y4kYppB+XVnegsDaJmGsYi0yhakazyJGck6A+UjBOAmcTPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953520;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5RqzW+4KHphJ7esZ9PWziPx6as8c16iLHFeMhJT/0m4=;
	b=4E35vSW8KSQN7BST+MCO4/4hxQ9GKS70M6etuJRyTlwVJRsdZrLjWb6Gx2rWALf4jl8R
	 XII8iyVqXiv1MRsBlbZHI5WO06PmKUXWjDgoSPdAxalK2fS2W+/tVcl50DbnB8iB8BUjM
	 YdPoP9+w+SDzlYZUd5WKxdcnep+NlRBi5VAWVAwyW6jlQdgHXbhykr6sZGaJi+rjwSUhB
	 49xswuazeVYVboq9N7jzdsvKsWk7JbLAfhTpVtfuZFulb/e1i4+wG/FIaPufzzF8thRBB
	 UkCYH0Z2oQ9GEcfCvwAKD5gdYMtKsEjYvTdMnr7KzEcs/p+PXQyyQflasEMyY6CLV7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etXiazLz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A824606A31D;
	Fri, 11 Dec 2026 01:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etXiazLz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96D841F0092B;
	Fri, 11 Dec 2026 01:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953519;
	bh=5RqzW+4KHphJ7esZ9PWziPx6as8c16iLHFeMhJT/0m4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=etXiazLzpMnOjWD8b+3lhqGNYiXtVpdw+M60HHM+YENtMqZ/6oHF+X87nIZXWIvcm
	 xSTiDZprsMhO9tcnX2ZNpoFyfdqx7nBJV6VL+mTRjPRezNOD1ZdSU7or6ahh2zWklo
	 IJwiBts60a2LYP89oxpIZlLHdQs4tgJ68BbQh8G14QtHB3Iwoz8U+D2gtz0hiRk40t
	 aBTafmniwFSgDcOoHEC4X5YPH9WCOdccTQ1EoVBZJYA0AkkN3TrfQ/UrNlbsqif90J
	 EFTIYZYSSy8MK0BOPc3BPAZpMWamlE3+twAodl0IQ0Z9I092Bma/TBJSyD4oDnGEkQ
	 tbOQlK+LcAGpQ==
Date: Thu, 10 Dec 2026 19:45:18 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
Cc: conor+dt@kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org,
	linux-spi@vger.kernel.org, broonie@kernel.org,
	amitrkcian2002@gmail.com, git@amd.com, linux-kernel@vger.kernel.org,
	vaishnav.a@ti.com
Subject: Re: [PATCH v5] spi: dt-bindings: cdns,qspi-nor: Update
 minItems/maxItems of resets for Cadence OSPI controller
Message-ID: <179695351763.115476.9330768450826250067.robh@kernel.org>
References: <20261210140802.2406921-1-amit.kumar-mahapatra@amd.com>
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
In-Reply-To: <20261210140802.2406921-1-amit.kumar-mahapatra@amd.com>


On Thu, 10 Dec 2026 19:38:02 +0530, Amit Kumar Mahapatra wrote:
> The Cadence Octal SPI (OSPI) controller on AMD Versal SoCs has a single
> reset, but the binding requires at least two "resets" and "reset-names"
> entries for every compatible, so a Versal DT that describes its reset
> fails dtbs_check.
> 
> Lower the top-level minItems of "resets" and "reset-names" to 1 so that
> the top level covers all variants, then constrain each variant in its own
> if:then: block, listing the compatibles explicitly instead of using an
> else branch: Versal takes at most one reset, named "qspi", and all other
> controllers keep their existing limits.
> 
> Acked-by: Mark Brown <broonie@kernel.org>
> Signed-off-by: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
> ---
> BRANCH: for-next
> 
> Changes in v5:
>  - Replace the if:then:else blocks setting the resets constraints with
>    separate if:then: blocks that list the compatibles explicitly.
>  - Updated patch description.
> 
> Changes in v4:
>  - Restore the top-level minItems of 1 for 'resets' and 'reset-names'
>    and keep the minimum of two for non-Versal controllers.
>  - List the Versal reset name as an item instead of an enum.
>  - Updated patch description.
> 
> Changes in v3:
>  - Updates to 'resets' and 'reset-names' removed for non-Versal platforms.
>  - Updated patch description.
>  - Added Mark's Acked-by tag.
> 
> Changes in v2:
>  - Removed "resets" & "reset-names" from required properties.
>  - To address review comments, removed "maxItems" from "reset-names".
> ---
>  .../bindings/spi/cdns,qspi-nor.yaml           | 35 ++++++++++++++-----
>  1 file changed, 26 insertions(+), 9 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

