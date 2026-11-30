Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128023;
	b=YbKCFkhomOjluelAl4C7cfZ5tRUjxiQOhhuZcncgsEWsspcFS8xdjwHg7VhkSbNQyWUx
	 LzQe5q3e72+Ev53hfUVrqVD7RzgnUqqJMnr9LJp22uBoY4271uH56nA+MP7b+F8JUulI/
	 IpHTTUIof0LIjAyCoaNJwN2p/FQc3+S/8uImRMt+Z9DhH95LJyVqsXksjgV3L12+zaZlJ
	 ZTaT7GZec8+QMNk8NuaIZ7/9RqmmSPizciiGWF+tlZQnhzx9E31aiVRbilu+aVlPQ6SYd
	 UmqQYwhRAsvSyd2d3H15s49K50ceFCXzHP4nB6yiTGsIU6Ndb7ox9hGucU1H4s+Gb7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128023;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=u4IzKZPbzBtG+mbzU/S2iw8wWgdG2djrYkzBl40aCtk=;
	b=yl/qS+Djd6OuwrugK1Wj/yDoXh1uwl6i60cKzGyrnto7/eUp2AFlBGIBU+nq94/8GIG7
	 C2IH5oMA3yUGXTbUdpO20pN0yTq6Ed4zix0f1BdcoG9L4HppnHPupXhMpx9Kthofk4Oyj
	 9I6r5CzukPsVJDfq+DLZUFTH9xsJRMGvlie8CZcK+sSB3qeYAl2iHbnCA7krEhQgzmZig
	 xpxpBmoV/TmBy1ZfPVievET4nUlHD9CnjyUMajG8JQVvVxfNt0Qjd7dft8AupXmvNAsND
	 aO8E2k3/WeXl5msanZrguqqs6onCxmnsUQkBVx9PMxaE2aDwOnTruEBZ9k/PT/rt3ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iM4FEIUS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAED1606A31A;
	Tue,  1 Dec 2026 12:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iM4FEIUS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069231F008A0;
	Tue,  1 Dec 2026 12:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128022;
	bh=u4IzKZPbzBtG+mbzU/S2iw8wWgdG2djrYkzBl40aCtk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=iM4FEIUSlClbvePKblp9fmrjkG9Kp6Xn1F4sNrcuHO7j+ow2lFrM7o4dkL5dR8VPn
	 N0AFQL7vFHUAbuj4b92xSM5ZpdRdYO3zhVy8cqyPHZZfk2vsWmhUYDRvtPbDh+fU0l
	 U/ol3fkEtGWp0ck+6JPSI//ZuWfVgeAuILbt7enATVMJi8s1wvsnv9EdIRgI3qAfJs
	 Fzk63lZAy/P9e6NkRSl3v8cfuIOAoWJzoDohVKz0uIoeFUwBzsV5pecmXYFyMcZ0X+
	 mvlEC5lUXpSYarGkAzFS8HAw+mQ1oBhA3Y0BPJWYYUGKaRrFLbkMZOjVGI+KnoApsa
	 PisDT5B+x2nTQ==
From: Mark Brown <broonie@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: cl634@andestech.com, linux-spi@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130132320.83331-1-hppiscas@163.com>
References: <20261130132320.83331-1-hppiscas@163.com>
Subject: Re: [PATCH] spi: atcspi200: select REGMAP_MMIO
Message-Id: <179606468999.253439.15348322558927087745.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:51:29 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1082; i=broonie@kernel.org;
 h=from:subject:message-id; bh=enpV07TkaH94AVVNoECIOjvkCKFp/hJs67uOmvERd2A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL59oq4ZPAcrXqvNDs4xYvZrvHA7dMqSncyQgMlIvjdN
 mTzSWzvKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwETYFzAy7E2fvJlBPI3NxWv+
 rg5bvrCmde42Kr57dvA8VEu2WWT3hZFhZqCZ3sYDgTxbtE+FrFm5/UOjgJvj46IHLbFSlu5/oj8
 zAAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 21:23:20 +0800, Pengpeng Hou wrote:
> spi: atcspi200: select REGMAP_MMIO

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: atcspi200: select REGMAP_MMIO
      https://git.kernel.org/broonie/spi/c/226a245ec5f6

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

