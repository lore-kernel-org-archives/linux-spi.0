Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909741;
	b=Hl3PmvCBeWHsG/EPwwmIM3ZiUVPmHMZ+1xYaFdvUOEnCJ96UtyHcVVqzapU8hU4UQNbV
	 moVXzCoFSABzAd3W+2SxyyzqRgLrx+2omU8ctVRCf4a6AQ7XPJWOWwaaiyzJYMO+zE4sY
	 Ex1jSAX6uzj3Noq/F3gQxS4vwtXt8Ao7fA8lCYLHsSYIPAMuOOdBzY7X9WcRWCSPk1+H/
	 si9b/nl0MSSm0Z/k9GBkMLxvi3KdYSeVVlOXJlbFnjLjJ+TNAGPkepG/IrPXYnxJeeCzf
	 P/ePRKQ+LKz/ahTwR5a4ByOOPXzfuJ0/KX0Ms3g2emA/JrWjVmM3X+rotWS9CV+FatQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909741;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aw+OMEQY0l7XyRzY1Z4vqMpxXKjCvf45b9QxUjYY/aU=;
	b=gAo3Er6q4NRUFBMS+8LG768/oxSo0Xf+wZbaDZ1nfgfS0/3nwKageqLnnzas8PQHjyFz
	 Ivpd9dCTDTeA9PWlhG7wh0xbOW8xCu1zKnHG7tGMInuP4uaiiVCKEQlsjGKf0rZevTV2E
	 1/w6fKtPrUetSyTP+cqn9a9WJjmmnYuukEqQu48mHOaPnar40VzYZrD4mvZ6qBmnH92G8
	 XuQXnYDLNMxX9IRZVVKCHUAE/b1dvnLHJNGAN1bdpJywZuEUcK8q465QXL50mAlSIUowG
	 OVqY3rksDdW8s0+56Ezdmff3JglHUEedU6UTcKvJiA0ryRKez5Y/duUXHtKUIah6Fhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FS8XlfTK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F28606A325;
	Thu, 10 Dec 2026 13:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FS8XlfTK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD33C1F0092B;
	Thu, 10 Dec 2026 13:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909741;
	bh=aw+OMEQY0l7XyRzY1Z4vqMpxXKjCvf45b9QxUjYY/aU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=FS8XlfTKvwbY2WkXTVbcmPVm2TzvVCk+GW1CUO+cJm3PBOHjRXcquLgqT4JUi1G4S
	 0BQn51dSs8yEZi9sYdO/FSLChgXrQgnFNu/7Q8qcUJDtkVZnLLxITJn4afE84JnzB3
	 P1g/YmCRwjNtPhsVgx/ApSbStV9GHeobl0OgYLKm9fxaJbOXCWofy4z3VWAAqD7Fsh
	 oVQ/ViHsCCy5zFpDEp4b8t2irgbqNVnVfhzlyXQgBqr1AnPaKJPQl+UH17MR0V8No1
	 UkOIMBYrLJj18fO1WEVImXWOl3s0d67C1O+yWwZt3xHG4GN+2vvbICGSDkCo9AjOG+
	 biySRRpUD6jQA==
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
Subject: Re: [PATCH v2 2/2] spi: dw: add Ambarella CV75 quirks
From: Mark Brown <broonie@kernel.org>
To: Long Zhao <longzhao@ambarella.com>
Cc: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org, 
 Serge Semin <fancer.lancer@gmail.com>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210-cv75-spi-v2-2-8a2d99a83213@ambarella.com>
References: <20261210-cv75-spi-v2-0-8a2d99a83213@ambarella.com>
 <20261210-cv75-spi-v2-2-8a2d99a83213@ambarella.com>
Date: Thu, 10 Dec 2026 13:35:37 +0000
Message-Id: <179690973719.176092.1864193727101773475.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=957; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ytxfSoo06Zvcu2sE3UixtF1qzpKkydZtKN7Til2G4cA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlVq28qBCjmxJYPm/zszcsT8q3Mn/RC/mzhE/r74K8z
 eLP9x4+11HKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJZMQyMhxqnJXEL3P7UfWE
 pBfMpsE+8eGn4+Z9XaKqV5szd+363QsY/hd3ffYuTLv9SXSu36Syky4mk1YUvs3gqkzRX/tz5vf
 FeYwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The Ambarella CV75 SPI controller is Ambarella IP, not a Synopsys
> DesignWare licensed block, but close enough at the register level to
> reuse spi-dw with a small platform hook.
> 
> IMR[10:8] are Ambarella-only and reset unmasked, while
> dw_spi_mask_intr() and dw_spi_umask_intr() are read-modify-write on
> the [7:0] byte. Bit 9 (transfer_done) is master only, fires at the
> end of every transfer, and is never serviced by spi-dw, so leaving it
> unmasked keeps the IRQ line asserted. Clear IMR in ->init() and on
> resume instead of touching the shared IRQ paths.

Is there any downside to doing this for other devices, it seems safer to
just ensure every possible bit is fully masked on startup so any new
hardware like this will do the right thing?  It seems more likely that
new bits will be added to IMR with consistent masking behaviour than
that something wildly different will happen.

-- 
Mark Brown <broonie@kernel.org>
