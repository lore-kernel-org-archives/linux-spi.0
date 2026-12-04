Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648169;
	b=PHGIJ0zY9o7KEPeTl2clJs3/kowXKLv5yO/RXeH7aTDWN7cdJesKKrkHjGKzOPWYcGNe
	 i9sAELwm/O6lyLLnDtLpYKHfce0w/hnzsH/2vM1APIhO7OUJiYUnoEIf0seq3lNCTFI9X
	 3kZne1dS2LAr0gZk194PCoSetSTjtExbMHUkGOS2lnuFnoLC5ik2osnrtzCWPIyQCNIi4
	 mIrQGO0EI4ie8ws6gN5waa+9sjhzaOXYJE3QKXQJxnduwa2dam1a6NS5H1wzG8u3AQrXh
	 rA+dPgodP7AB+3042FNvdMKk8SbDExbVjtsftnr6bSyjlHXMj9Q/CcMTVNbuFVzV8/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648169;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=T0I+NndsflyD3lW5fbMnYnq8oT2Ljit7sjbG8ixhDqw=;
	b=sm0/Yuxp9JBobw67HTehqn7KgXwORmGXuhheRS/4fhoPoTD7YLdFvI4kb0rpBBWwsnBa
	 fWCiix4O/2C4IWLHd/i5ZvXYVKPLAzC7OevMIxFQbc7+IyuvZGIBLfNM4SzdL7TSI0QyD
	 qTKnwWZEWsHzm7iMslfjGXND6L1d1GsNI6bVHQLWliNBCpeFNqPPDcFgvjUYHZ1Znw6Ta
	 sQ+aXK+EdTLQuAVfERXgfb9LLeZJdvN3whTyni2m795F/RB5HdhzqTXeQetJ8eNvcncQ4
	 QlFSl4F/gegGgpnDFG9t6nII4F+1NG3g1GbOln19quhfTOD+KfJuxHzrS9RDT+G46dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQBwHGw0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132AC606A31D;
	Mon,  7 Dec 2026 12:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQBwHGw0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61201F00936;
	Mon,  7 Dec 2026 12:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648168;
	bh=T0I+NndsflyD3lW5fbMnYnq8oT2Ljit7sjbG8ixhDqw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WQBwHGw0vRbAs49J3pWB5GaI+4kCa+CmyYsIA0dGTkWaKLDnYxEdZ1sCbxEmCphvM
	 NRtJ4XvLHgLIsvBO94W+3pJ9MF2Sk57kdBXXTDuaGIQNjkcbKmAXg6Vw8B2s1Z24ob
	 hIzymiJd3+6up63zAV7B+49Uz9dRdR6uXW7FlJFlZb9Ax2GMckAjQP4BRN/K8YoQRW
	 FyT+KbeM5uHpRwsChhKAnV3MM2wcGkyohwQWxQgu7SJ7Qebp2iDxLNoZVoIE+KGG0N
	 WZMGh9D5QQ+al1CMehbdvqxfvU9Ke4kCqdfldSObHwiDCS0skHekmuUzTu2Jd6RY+M
	 /7xknEkCb1r/w==
From: Mark Brown <broonie@kernel.org>
To: Lorenzo Bianconi <lorenzo@kernel.org>, Ray Liu <ray.liu@airoha.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, John Crispin <john@phrozen.org>
Cc: Christian Marangi <ansuelsmth@gmail.com>, devicetree@vger.kernel.org, 
 lei.dong@airoha.com, Linqi.zhang@airoha.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-spi@vger.kernel.org, Rajeev.kumar@airoha.com, upstream@airoha.com, 
 Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
In-Reply-To: <20261204185823.3797250-1-john@phrozen.org>
References: <20261204185823.3797250-1-john@phrozen.org>
Subject: Re: [PATCH v2 0/2] spi: airoha: add AN7589 support
Message-Id: <179641153876.1226717.5137700284214277053.b4-ty@b4>
Date: Fri, 04 Dec 2026 19:12:18 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1602; i=broonie@kernel.org;
 h=from:subject:message-id; bh=5aSb2Rg0jjec7Vn/HN/TaAEiMs1cRWVCDtHxrhcqN1g=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1jxpPvRr57/e89PL7tyqeGj1JfvhjN8/Of//ezct5
 uscrwzOho5SFgYxLgZZMUWWuCzul/Ulr9fwHVzYBjOHlQlkCAMXpwBMJNuXkeHCRY1bHhe/bvc/
 UVG21lH8dNy7kD3PWRLOFhuw7pzYybaUkeGv8KKO9dMq3nNeEX/0+Efs0iLHhYt/VP6Yl/q5cPd
 JiwUMAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 04 Dec 2026 19:58:21 +0100, John Crispin wrote:
> spi: airoha: add AN7589 support
> 
> The Airoha AN7589 carries the SPI-NAND controller of the EN7581. The
> one difference is the DMA address: the AN7589 takes 36 bits, with the
> upper 4 bits in a second register.
> 
> Patch 1 adds the compatible, with airoha,en7581-snand as the fallback.
> Patch 2 adds match data with the width of the DMA address, sets a 36
> bit DMA mask on the AN7589 and writes the upper address bits there.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/2] spi: dt-bindings: airoha: add AN7589
      https://git.kernel.org/broonie/spi/c/274c076f1b41
[2/2] spi: airoha: add support for AN7589
      https://git.kernel.org/broonie/spi/c/87992caa3f3b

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

