Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856946;
	b=X0a8/kvwjcs/UK/xDtuMuQHv+Oi+0pJNj/sBkBmKEpT70oGcqfwLLPAOR5QxLt3N96e+
	 JQEkXLoKnGEaH3vlP56MJcw0v9LuECDm91dfFx2/Ka2l7Hb6E2X9ID4a5ZINg3zF5NBXm
	 AoFm5ytfHj1nkw0iX8qqAzdIoaLZX/4FGqj/xWPyZNEO/FX+toAu6FKrO59ybB0ViJOdb
	 pdXewL0ub3Z+5C7GehLL1rjwfYz/6nURc/1UX6M8uywFPlKN9Cu2wgcAAMs2QD2oniRFP
	 ZgGD4B2h4Vw0igxEDMv/vwd+5MA7mu9ALnfqzUtkgb3WiVubcNGb1c3qclSW04ObCgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856946;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8p9dd98NOcx3B+RhHLT61QwsRTGGccZw59z8NP3zMOg=;
	b=iX4UbR2vN9nGWj7omHGaX4huGOeUN9NmnhIHSfvmBov+dAGqSfT2zVL++ZR5r4SRbNq7
	 r1lie+ur7ZkUNzZ9Bjkgv01cCItKY3FXwkerlHz4fvCf+oKktPOXJNzPpBcGbPBilYkSg
	 kluh9gzukiu76HUW1W7PWF8TRPjR9B/nzUhQYYq0cRpL/ltvsFiACzVfp6R5gLMg50QiO
	 gZWUV0H+QBRY029/hUlUZ/2cNK/onzpp5KEPptEc9iitpcgrN/R/AKhwSEncmehRyBB24
	 vjwVCUqZC4WyyGOnL6iQ8xsDZh6jp7Wi6bw9S9BqTMWbJjxtW9CLIb8Msf9vzalwLAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRX1WE6s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DA2606A31A;
	Wed,  9 Dec 2026 22:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRX1WE6s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F31F1F00936;
	Wed,  9 Dec 2026 22:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856946;
	bh=8p9dd98NOcx3B+RhHLT61QwsRTGGccZw59z8NP3zMOg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=BRX1WE6sJB9J3Fnk3PHZvhujFKeVKFdbkkDAZSTDx7f6HKI/3nisN5eqlOHn8B3fO
	 3X4JmJsV27tYXG3OG6gsj3heTyBmFjLvVIwik2HSs0RmTIHL8IKVmtK5JF+E5FWhLc
	 4WUrHYMhdR7o+TXbgJC3KeKUwv1JjS2MNSYGPftKSjkjEGynaRXtQQtuCJq0xs7FuU
	 OUwzloCgXhPl5FrMfqqAalDA8mHlhUJjc+v6s8nvIMmTY5kUCh9/HXCjhls/vRD5be
	 qtm04maaM+dgvGHC1fDn/tN5+BZR0/0UZNQvdC2cdglr5SIhaELZQ1Ml2w9PT6wxDO
	 EksEYOUGOh2Lg==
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
Subject: Re: [PATCH v3 0/5] spi: dw-g2: add Synopsys DWC SSI v2.02a
 controller support
From: Mark Brown <broonie@kernel.org>
To: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Siddhant Kumar <Siddhant.Kumar@synopsys.com>, 
 Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com
In-Reply-To: <20261207085728.190151-1-prakriti@synopsys.com>
References: <20261207085728.190151-1-prakriti@synopsys.com>
Date: Wed, 09 Dec 2026 22:55:41 +0000
Message-Id: <179685694165.65207.18236282763094697635.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=286; i=broonie@kernel.org;
 h=from:subject:message-id; bh=JP2VYikv3oMYLL6n9q6V0+Y6F1vTjUskDUAidZXELu0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIl7+Rdiqvbmxo/+WhwMv9uIcMP0Z/7jOabVbzT2VSq1
 nP4NNOrjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExkRRvD/+y3n++begUw7n1+
 7M2mGTPalf9fXSlyfvFzkQ2NDDp/w5UYGWaWv/uYwLOGreDjznv+Tj9mxWRHeNtLSS3acXjX+jw
 5X34A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Add a driver and Device Tree binding for the Synopsys DesignWare SSI Gen2
> (DWC_ssi v2.02a) controller.

I flagged a couple of things, there were also a lot of Sashiko findings
many of which looked valid - you should check those out too.

-- 
Mark Brown <broonie@kernel.org>
