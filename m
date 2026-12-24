Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127203;
	b=mA9P++P2xpYr/1gLdBdd994CuGURbWsBOD1EgpcGwBo9w72BVoTUieETQSaVADTsD9F0
	 8vTgBV3ypxlVnEFhqyxbtRgl9g9PqrNrCrwRF5+uq9QNT8bswl+/7cxpZQOIi2T6P0qVs
	 XAWFY6hKSnymBTkR1lleHR1AbShEgWX1czL6Aek6aaD5DCnwfSZHKkPQ7Cyt3cMHqwbyx
	 VRUotDJ1FYH9J9csRUxHP9JXxUhoVqAoemgMb4mflmmPWyZWq3/4np8auKba0ua9TI/Ld
	 xD2Pla2MHRQzcIBRjVdOD6kGxDHFL38UktLlhC8I7RLDZfYzz88V+OKGLphyqcJB1bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127203;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ll+9wX8sxanS5b3Bn10e7s8GQwybyqIhxTlGR5TSVvg=;
	b=2XBlT4kab4x+ClUPWPmz9LfgnDogbu7+iwSnOM/Pd8HHdlUzaa2cb7W/j6czeAnNgvv5
	 ZCZV+VWV3Bnct8QJRTLbOGHXMwU6yEOmqx3k8QGzVJUCLkANeT0lvGlbH2rzRd8ZbVDV+
	 aJwn7aww6QuuZtdbmam42qQGe1sWY1yhYBbiH4iHpQplBtocGpV1RXN4GlsUkN0h4+HYj
	 mlyrErO44/vPTx20mBcNAH1E4Ul30zUyT98AAkdvm5I4dEMRfB5/10B/ATUuCf7N3qzlD
	 c6rSVGCEtVJin0HrN2aKuPRUxJBQIQi1PS6pG+9J9izDL/isPKRHPd5R/aGCmHElOhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXY1222w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FA5606A31A
	for <linux-spi@vger.kernel.org>; Thu, 24 Dec 2026 15:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXY1222w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135AF1F000D9;
	Thu, 24 Dec 2026 15:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798127203;
	bh=Ll+9wX8sxanS5b3Bn10e7s8GQwybyqIhxTlGR5TSVvg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TXY1222wjyQHirabLYjIyJsJyK/cEkf3YUUOGvflTwGRmsu8Zc0ZNHo0xpf1/lvba
	 on+0tTEKFM6xuXf1abxCBwi6zCbIDzEvTC4o7LH2CTx3Ywse8evYIsP2CHgQCZkbCI
	 ALhcZAVQJDlM6boE/YBnj/jBfCqMMLCANAU/aCCtes1dnVhBXVpeePAifKJ2KrHtbe
	 Ba1qyDsf8/piHQLBpt9AZpjYjTOmonWNtoimrfWDc5kLzVYGvEzDyokM3mBwTFLVGP
	 9IFZJfLBGYmhILtvIWRfMW189zXFGwt3oZsDO4SEqCAFXcCLfxPCycfq+Feo82x6lr
	 3/oT0pADKsSdA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 962E03DE879E;
	Thu, 24 Dec 2026 15:46:39 +0000 (GMT)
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
Subject: Re: [PATCH] spi: pci1xxxx: Abort suspend when an SPI queue fails
 to stop
From: Mark Brown <broonie@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
In-Reply-To: <179598033436.2.1173770915388682869.pattern-ext-051.1@gmail.com>
References: <179598033436.2.1173770915388682869.pattern-ext-051.1@gmail.com>
Date: Thu, 24 Dec 2026 15:46:38 +0000
Message-Id: <179812719880.962067.18362591454193396158.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=629; i=broonie@kernel.org;
 h=from:subject:message-id; bh=xseu5l/QxDLQW8lWFQwXLGWokDzq5PejKRaX+KL2pY0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ17eLnuX4s32Og75DdbTVF30iU4XPRboYZe859/Hcr8
 0T2db7yjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEyEWZ/hD3fQ27t7zGqXWgn/
 a2N/sOzNsbx28z3LEtcXbOQ0nPvHJ4Hhf/nDYyY+5y7FBpzO//445ulOlg+ikkpbA3x8bu0/3va
 gkQcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The driver's per-transfer wait can finish while the SPI core still has
> queued work. If the queue fails to drain, spi_controller_suspend()
> returns -EBUSY. The driver ignores the error, applies a mask that can
> suppress SPI completion interrupts, and reports success to PCI PM.

> @@ -1069,14 +1070,28 @@ static int pci1xxxx_spi_suspend(struct device *dev)
>  		while (spi_sub_ptr->spi_xfer_in_progress)
>  			msleep(20);

We also need pci1xxxx_spi_transfer_with_io() to clear _xfer_in_progress
when it fails, otherwise this will hang.  That's a preexisting issue
though.

-- 
Mark Brown <broonie@kernel.org>
