Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155436;
	b=etRbi6/lur6dqNWNwgop3NsX2MxhMjm6jMvYChQMLtpoXiiiSFLwKS/1dwQjOjogXG7P
	 96vCLvcfgHz7S1hi+lnZcQagg7bTARy/S1ecJPXmihkR9XYjqJwNttFU5z44axV1JRN//
	 AKMia4yZEwSyhVWygJLej/HqimL982TCxPmc8wHTaJ6YB0b9gkrxifoFrxXiwzwnw8kPK
	 POemO0qAN4oddUnPm8/m+impbRRrMBpNHC4baXrfPu4Efr++N3/7GznVl9etCdi924I6i
	 nW7XopAvgZv/zynqZRg/p9HIKLKaIZbnF3WplcKxjcHaoPNvYFMjdHgpw2QnOc3x29w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155436;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=0paT6c/3p51t1ZGqhq9e1skkPJYxFhIuQ0tpeX2FwOM=;
	b=v0LGPZlhhI8hECgLc6re+v8ZQNSPLrGY5LtEoZPiY4e7ml6yCpum3A/HgjI44GsOdkNr
	 bYmkt0gsEBHtt+ExH6+UwcdaoLwSiDDmfgnjD0IMqgNoSBzbiTw0kI+mfHLGxlUCU7Zg5
	 vs7jPjVvsUc6fVjsB/txgTzYjlsPN5kAvzfM/KM7OEXre+iHY++7pEQd/aGmWdEwMOX5p
	 Xx36OMxnB0iu9tdB4fV4gGHyNF5QfqknH4amas+feTS0JoXZn9yED2VwCKuogpkDSU/t6
	 NCwQhUjCfWHUSTuAVi1osV/Xtk+v8QsH7U+pOuyrbfKwCzfo8d22UxARAP0kL1QbS6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vla5eU0U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC869606A33D;
	Thu, 24 Dec 2026 23:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vla5eU0U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FC681F000E4;
	Thu, 24 Dec 2026 23:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155436;
	bh=0paT6c/3p51t1ZGqhq9e1skkPJYxFhIuQ0tpeX2FwOM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Vla5eU0UV6Jh8wkPU6MBZxbhNbE8bpNp/LyQaL34dgCov0XJgJ5G4aDBwyC6Av70p
	 JSvabtuZWRtv8d9cICvQzF4lMVlDs516Flctli3ZzCJEzpoXmLnx13BSUZ2Nte1IdW
	 JURhEwGfW39fmvm/t7DHwX96TYZE0tLMpdpX8i1lxfQksVqTB1t4yJJ4IaWPj2FIhs
	 V+G0aU7y7I9voxgWW0rlAag1xw+VlDKPOamZADkUNgNjzphaTSgOre6RBELMfNrWMg
	 xQQid8OsTfLNJURxhyTdEM42O4BkeIln+4ATjImeo2pBICcJnIbeJ3qgK9wnRGX6UK
	 jwC4HXuj0NDTQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 002393E692A1;
	Thu, 24 Dec 2026 23:37:15 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Serge Semin <Sergey.Semin@baikalelectronics.ru>, 
 Kuen-Han Tsai <khtsai@google.com>
Cc: linux-spi@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261224-b4-spi-dw-debugfs-pm-v1-1-6f4241676750@google.com>
References: <20261224-b4-spi-dw-debugfs-pm-v1-1-6f4241676750@google.com>
Subject: Re: [PATCH] spi: dw: wire up debugfs regset device for runtime PM
Message-Id: <179812487360.962067.16200595011850370683.b4-ty@b4>
Date: Thu, 24 Dec 2026 15:07:53 +0000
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

On Thu, 24 Dec 2026 18:29:16 +0800, Kuen-Han Tsai wrote:
> spi: dw: wire up debugfs regset device for runtime PM

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: dw: wire up debugfs regset device for runtime PM
      https://git.kernel.org/broonie/spi/c/faee4c8b3c57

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

