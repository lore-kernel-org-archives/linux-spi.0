Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417311;
	b=ZHvyCR0ji7CX0RgGRqPw/nj0n8LDfmTeaxf2fMYso+NaIS/CDVkYNQ2eugG18DtgYjVi
	 3EtGjJsbNh6bQEpLN3f+Hjkny2KfiyZU9YbAwPJpSd/SW0XzNKatXqJyrJ5UCIq+2wmGt
	 /Qz/ZesNO6xwFH3XILP4ScOyUd6r1FEunHZVKRqjn4ixZEf+q4dfwdz8kEtQPNQ1QvSJz
	 WRd2EIKnLT4fHwzz4yoRXvgEQ3QMl7laxMHqMzA1GkZe5JmzH1qZSvZGaznjt9VtryW8N
	 niKvYesPNQPNcxYQ/SQbozA8r8HIOIDS2YPnubFbDFWtiKfSACGQ3Zpj5r9VX656xhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417311;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Yb+PFQPKh1rr7kdnvDQM2Ec+lcXO7aWs3Q2Zwon2ETk=;
	b=dPUpw/+7QOOqfSnzzbOAOvHC/fuIwF6di8BtpECLupGr39npPaFXyHjVQFG1GH+A/j1S
	 D1LIU8VyozC2MRAEktuVGeIlR1LwPSjiCBMzuDlHVpA5Tunhegh/oA1C/PktGeY7IbmSq
	 3iBurTMO+DmtnlxGIQJd8zVb+hHGXkY/8E/38a1N4mmJnNVAPzEzYaF8JjvMGEvgf1wmt
	 oABCq4I4zZRHHatApMfiqSRvonNahta+dKCrqdWWP7DPWykDSYVqZsd6CrhDfObudb2Y7
	 plrovg/fplPWGSruvPXTtxTADrceATKTZTEgFkT/2S/j4vl0GnSftLjPzSYPqnDOC/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEN3cCay;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD173606A31F;
	Wed, 16 Dec 2026 10:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEN3cCay
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ABC71F01566;
	Wed, 16 Dec 2026 10:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417311;
	bh=Yb+PFQPKh1rr7kdnvDQM2Ec+lcXO7aWs3Q2Zwon2ETk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=iEN3cCayFoLe8j4EVDH2mupiCXTdQ4bMoY0yUUwyRQ87k91RS/1C9PQhqqTLQvQKw
	 D8MM7/f+/6RSj2loYgX61SmAReNrqK4c9cYj2NHNWvk9abUlCXEXU59egV9vVo+Irh
	 by4wuiTSuU3cn4dBsnUPjHGRe1YNjEWRs2gtz8VJKd/832vXAyGaIoGVirhSIdpT0/
	 LPTsX86uD5ysNFnBG5aLvJqTV7mdsGt28u7c2gq7xZ0gDwI+ufAjxLIF0fzmTpzt82
	 UMDjX1h9DVxPu1MvN7tSW/ozDHMB95ls+W2CzEya6VOeFtUWCAQl+0jNakcQ81nGHN
	 aL4/D1DVfXGig==
From: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Leilk Liu <leilk.liu@mediatek.com>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
In-Reply-To: <20261213-aries-spi-v1-1-24fa14a70412@yahoo.com>
References: <20261213-aries-spi-v1-1-24fa14a70412@yahoo.com>
Subject: Re: [PATCH] dt-bindings: spi: mediatek,spi-mt65xx: Add MT6983
Message-Id: <179735564585.5619.1223643061839135116.b4-ty@b4>
Date: Tue, 15 Dec 2026 17:27:25 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1116; i=broonie@kernel.org;
 h=from:subject:message-id; bh=um4j440Fbs71541H+n51yzqj7coc00yW7M3IHoyJ/Xg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMqOl9jM+U2dc3az79GOYzwVe9hPbxDxXhrC1etubn
 SxPVQjsKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwETUfzH8r4/8qXA6l/M7e9fx
 8ue10QfZPn53/nPiFeuf6ghZBvb4QoY/fIu3l+6/ytVy1IfLNF3/YkF7U32NXZvtVU+dmS+dbm5
 kAgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 13 Dec 2026 14:03:24 +0530, Venkat Yadlapati wrote:
> dt-bindings: spi: mediatek,spi-mt65xx: Add MT6983

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] dt-bindings: spi: mediatek,spi-mt65xx: Add MT6983
      https://git.kernel.org/broonie/spi/c/7abc43161585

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

