Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127899;
	b=EPDFDcxxruo0ZGHmt/653mR3FQMHToOUheTD0/R35W37aN6e8JLpNHsu+LRJ5cPTl8g3
	 0a9Cqso1Qt6rY4hRS+dJqa21eHGzYOJYDc9Ybsu1Ml3760jDWux6l1GxTheSE45t4QWOC
	 UIylAshhX+0o0qs59GlIPLm9ir+ycFBIOzsbCFM7328J/lSaQ8FOZvjbeQjFANVeZUG1n
	 dUgYL8g6X63xYVr5X6coOEHEX+76Nk3lMF/ifYjD/ifUUld71jujLODTi16JHl/kQVrv5
	 P1tJAv0UyE975G62St7s6L4zGmil6ax1FCWiV4+gBZj4VTDNscCIiv9NzI9pLiH4C/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127899;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6XfyXnyNDuIGYa8306uK1qoTp6uxgf0H9wOk8JjGh40=;
	b=Hk5pMruAggyPqdnG8R4pIMuCEwGnd5rSUGvz4PnZb1N0XSR7Vxo2cuKmvQ1WQjLHEbNf
	 4PauEoVH4W99HlcdQP4CjLWmI1Arv5PwpGpnx7pPolGL6Cm3R2IQoC2t/5drUBXFpZWHy
	 1cDkPIt8LLtXef94vp+7O4nN7BN78SrLkXdqnnIo+Uc06/dtomuI7mq9g/X76CNGvabTt
	 Iun8d6pGcV5h1+FbBKukPbPSrDPjd0NRooWK2aMRqhAbKRcflTDrU5QQcwmu7PGcpgngY
	 7sZMZI4TdO98CbZyoAwd82A4oEpH3E+AplD7hFAdOr1vTYIII366kWig7nuKUuSYo0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAKE3AXn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885FA606A31A;
	Tue,  1 Dec 2026 12:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAKE3AXn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416081F0089C;
	Tue,  1 Dec 2026 12:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127898;
	bh=6XfyXnyNDuIGYa8306uK1qoTp6uxgf0H9wOk8JjGh40=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BAKE3AXnMocvij2NS8xRoSjtWQo4BCOEmMkn3JKxYkTmVOCGyFy1hhcoK3ossRqOL
	 w23EbV8g0jD5qr/4qyT0T/ePDS17IalM3M8oMYbuIFZmFal6MurQIU8B7XucWccOWt
	 rl/1/F10vP4ti+HAECP8oipTpNGgcruKAw/OR5UolTzjIBWltdw/H4wpjVe2XMFBdQ
	 T78A6r40pE0gWi9C+nRzYfeDtdBiLEXS8icYZYtIvsH7mDJZNseeTBkjz/+aDs79st
	 3yFxakLKXYGy1z9lUuor0BsC3wS2FwWvneKCezibRFLs2asHjYe7oOg9rdS4DU2Y2S
	 RDkHnhIZ9FPlA==
From: Mark Brown <broonie@kernel.org>
To: Artem Novak <artem122novak@gmail.com>
Cc: florian.fainelli@broadcom.com, bcm-kernel-feedback-list@broadcom.com, 
 linux-spi@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261122082302.170387-1-artem122novak@gmail.com>
References: <20261122082302.170387-1-artem122novak@gmail.com>
Subject: Re: [PATCH] spi: bcm2835: clarify native chip-select fallback
Message-Id: <179606316637.253439.14325294691753894341.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:26:06 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1111; i=broonie@kernel.org;
 h=from:subject:message-id; bh=fHBwnoNFzyhscosma8D6NxqEOOk1E2SWk5v68eI41gE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL59kx/OzlnwsWWsPTIXzeuNf4/5tv318tCiU/t2b3Aq
 Pi3m/und5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiR9oZGe4tbJ0v5PYx496j
 qIaGUMljO7MvXD/58MV3wbxPFhurb5sz/Gaz+WcY/WGJi9ad3afCJnXMUdW6qRGseYn94XRVfva
 031wA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 22 Nov 2026 02:23:02 -0600, Artem Novak wrote:
> spi: bcm2835: clarify native chip-select fallback

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: bcm2835: clarify native chip-select fallback
      https://git.kernel.org/broonie/spi/c/3eacab835db7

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

