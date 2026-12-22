Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988307;
	b=ur0OS8WwmNvw2AoCz6rGCIYj56/+0GGehVwy9asLhoy6y2mFJ4YPt2Fg0KyT8QKn0JSS
	 VPu3MF44050lmVf/LsDEz1ZwNJNnZ+j4SpevycK/kY1ta1VOrohdgrlwfzTfSTy8U2A8Z
	 dimnu8zDGbMG2UbFZ0MabpQGb6ti2MZzMx3EtO/c8Z7uoAd/zh6fuGiP/TXbgZ1vajmir
	 XlyyxFUxIFs+bq4Clp91H6lWWGRDjNOPoUyuJWYSq9bE1tA6/PR865ZWmGeqSW0cDNfuQ
	 kh+xC41416CYi4suKtTQEpwZmzXFBxhD1IcDESHsz0I+ghM+tIgtwg/P8F21CL8saiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988307;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=yPl0VchVLD8O1H6kElFRZpFv0ztmLpHfZPXvJTTkLVU=;
	b=r1WanZDX6Y+ss6sB8I3FWWYJo0e5WNu8JFwG0RQPJTAAVnS5CMqkMFPdo8P9xHTx+tp3
	 kBVYFQ5yf04e0FB/tUk87nCOXHoD0tRV5NeV/z9tMPhynsRruQZnUUhwFDpPxKAJH+2Ni
	 pdhKJw/anenf0E+5xehMijUCQgYK0iW9J++HlRwvxCADaBhaNSntBe2K6SzuIcUWGgFsk
	 aJ+WCsvi/ipsD/3J311g1VpZIkHnMGW5Xv0SmV3OeWVxiKU25jPJ20Iezyggt7ZKYf49K
	 FuJZHmx29sYFwqrGqPpGst/qyKhsZK81xDVENQOZhco7fEtCWnC6iSGplh6JftOpq1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yrcv3A8V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DC1606A338;
	Wed, 23 Dec 2026 01:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yrcv3A8V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0CAF1F000D9;
	Wed, 23 Dec 2026 01:11:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988307;
	bh=yPl0VchVLD8O1H6kElFRZpFv0ztmLpHfZPXvJTTkLVU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Yrcv3A8VCLZ6GJDNO6RSRTj3oaSiO7negyGgHtASk6bsAPQUnHz42x64knqmf5YL+
	 v9ezRFNTxxQnEgP2aOM9vIEyWwLkNdpuD8cqieLzldVIRAH0ZrEw8DPUQxxRYlewgA
	 6ulcmVgbSFM7jvzjYeJn3MBsJeap+JP6vuU7YW9G7EuB+4rzTZJGv1fMaDS9gXM3MY
	 Na0d+P+iRbe4Ipmm54NDmp8WTXrTkv3u6SWfZNFn7ZjZq5NS8NFBZWiYMjcmP5ZfTi
	 J+Sjouze7Z0CH/LA8Iew761F56/ZuK+rxvdAJ7IHBm+7Itqz4j15mHlCOg/kTzqb0x
	 GaJ0Kl1Cq3gkw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 0C6163AC6343;
	Wed, 23 Dec 2026 01:11:45 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Mark Hasemeyer <markhas@chromium.org>, 
 Frieder Schrempf <frieder.schrempf@exceet.de>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 "Kevin Hilman (TI)" <khilman@baylibre.com>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261217-spi-mem-suspended-v1-1-5b765d3b8517@baylibre.com>
References: <20261217-spi-mem-suspended-v1-1-5b765d3b8517@baylibre.com>
Subject: Re: [PATCH] spi: spi-mem: reject operations once the controller is
 suspended
Message-Id: <179795022041.962067.5724153652723785511.b4-ty@b4>
Date: Tue, 22 Dec 2026 14:37:00 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1147; i=broonie@kernel.org;
 h=from:subject:message-id; bh=BZ+xU+Pk+xdjvfA7UZDcC5IO7Xd9HZyN8yxJQ34/YpI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK15S+Iil14fsd0ds/puJXO+QdevtrmEbBn7XuDqbPuH
 3gRVx5T1VHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJbDBj+GdUr2ZSWiuY9UCC
 x6d977WmEvUtBg+kchc6S4QrFkcn/GH4X7GqWyRBVfCOv8D/pYpN73XTPnJ3z9pZ59O2TfpzjNR
 HLgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 17 Dec 2026 10:54:17 -0800, Kevin Hilman (TI) wrote:
> spi: spi-mem: reject operations once the controller is suspended

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: spi-mem: reject operations once the controller is suspended
      https://git.kernel.org/broonie/spi/c/8f4a659d329c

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

