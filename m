Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117884;
	b=F4eLTQi0cLK2ORFvQ4zGJ4qsD5qhsHhZo4g11EFjGzPCFL9OeHejIFWS0ZxJ7spVpMSP
	 CDF8NhU9/8or01amLzH5qAAzF9bpJo3XiVOh6qdUSEdzgIZmFQLt24Cc5Z+CHtii4fd7c
	 K8C3yHToXgfVsdkhjD56Q4tHJgo8pNxANaIQBqbdmXxGIWfg6WsKwCJDRM2gfRlbez6Yr
	 IUJy1cmREakp8dwErpG3ocDtRBL1XmhPxbGoIs2O2RD5zxAZDajz4UfAWZjAODQJrq9Rx
	 GranlIYSUOpL9mJQ3JaET/yQYC1Uo8XfC8ugZtFIWIcKCBbegWva65stvG3dpnyZ1Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117884;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=pnR3kt77ZK9j0CdN7DxoJvYLqqNzSZ9BO8EydHq6MuU=;
	b=Gqi0RYPUJjjAbGzkEsEg8AeAH99+P+NA3Dgl5NnpS2h5ZYNSqo3r068ih1pP7srtyrKr
	 mOMvZpsBTz98oqy7GlwZdRyCulStvyoW7A6X/SFZZiOEdAaGRzJs82dJsbGTia88uR7/4
	 HNfLk5X0nWAsHboNwDD6+aukqnUYjLpjIFVQI9YP3LeIqkyr3BWDoQYP9OzLg4lf6FzKK
	 smty2V3kFEMziQ2WTn5MgB3c+4ENs75ecUi1Ch0pVEobHhtp3wYNCio0oTG+6UDrjQ1N6
	 yoNxVdpDvUYkbEr+RcHOPbvh8Cng58+kquDwV1ixuqe7ZArL5qYJFTxR0NVVmGphheA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrbVPcQW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7A9606A31A;
	Sat, 12 Dec 2026 23:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrbVPcQW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394381F00936;
	Sat, 12 Dec 2026 23:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797117884;
	bh=pnR3kt77ZK9j0CdN7DxoJvYLqqNzSZ9BO8EydHq6MuU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SrbVPcQWM26L6GNOmLl5uJuQ7ZRpFdylye2zSJ0RwhtRz9zJ007PIEdWh+2HJi6xJ
	 FEN6P3ZJynECOfLo2YH4FUgs1lYR+WO+SaUYOwYdvhrNcb9ZKVrV4uXbuw7mrEhC1N
	 4+Fu6jJwWl8ZdfmZ0xttZwwuZz/7HyeuccPTUpeyyF+LIx35vUuz+GrXuncjhDSlxb
	 ti7efno8+kHOAlwZxWPceYwxWa9PpFRjTnuOknapOygiQO0OGr7bTCcELRKziNW2Q1
	 PLIqVsvfELPIs+sP4zN3Znk16mAtA8dQqm7mFggw4ZCnPj6U2qtIe87HfLtybq2n9A
	 b+/C5Q11JQ3aA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 6B71337CB3F8;
	Sat, 12 Dec 2026 23:24:39 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
Cc: vaishnav.a@ti.com, linux-spi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, git@amd.com, 
 amitrkcian2002@gmail.com
In-Reply-To: <20261210140802.2406921-1-amit.kumar-mahapatra@amd.com>
References: <20261210140802.2406921-1-amit.kumar-mahapatra@amd.com>
Subject: Re: [PATCH v5] spi: dt-bindings: cdns,qspi-nor: Update
 minItems/maxItems of resets for Cadence OSPI controller
Message-Id: <179701189946.1909172.6691603958373629967.b4-ty@b4>
Date: Fri, 11 Dec 2026 17:58:19 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1212; i=broonie@kernel.org;
 h=from:subject:message-id; bh=13BX2MJyc7PPlYzLUNSGx6C6o9ji1r8BN/CQkNWmCs4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJlr288FfmDU2b+m97MyswN1wy/FZyQvjqnYZOj6qtAj
 pMznKSmd5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiJccY/ukbpB2YfmIb8w92
 5lv6i9bslZhtOvfEVyO+RO//d04+/ejJ8N9j+yVGfoaoWRY6tbZ/3CJCDG2KmENuXv0fPTOiVpl
 LmwMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 10 Dec 2026 19:38:02 +0530, Amit Kumar Mahapatra wrote:
> spi: dt-bindings: cdns,qspi-nor: Update minItems/maxItems of resets for Cadence OSPI controller

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: dt-bindings: cdns,qspi-nor: Update minItems/maxItems of resets for Cadence OSPI controller
      https://git.kernel.org/broonie/spi/c/df90864349fb

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

