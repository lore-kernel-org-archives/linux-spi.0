Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796101090;
	b=lDXMOnnhV9NTjH5B1iyZXaI4lhjgSKihkZPaWMPrewmHPDx4/xdvflp8FyvyWrnaDbCT
	 X5DZ+b5ABAs8gShymXMNbIS95P5nWp2oI6guQtaVVTIGgHvkNPCh/WA2kqGW2h4kIj7PW
	 rDYbs5FlvivvwwdjZD8Mn56llBgDgkzjXQ1DNL2P62oGOG8x3wEnPXzBYqgHfBbGGQ5Wx
	 y2ZtV1NmIW3XWkm/jobGlmtHk9Rvryg6w9CkVR/kYEQeQQGCQ1HRJOwvgQJLv3/8HMzFR
	 Nzs89F2YbkO/IgCKb6HUagvAAT3nEh9cEWKOZfEgLEmWcduR5UnCkAF5Fgx7HA2Bq/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101090;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=su7R+GyqDh5CiqG5q4KU4dEn948hJfOzX1Ym1bCBK1I=;
	b=r2j3xaMQpEmRDSdte/gX+j9x83OdcmkRU/ugDqHvnSi7J/rBIOaEdXzXm463QpVHz+8i
	 BpzSpGAK5yF6Y++08TyCd6k/x7BR6QLOd9UKIy5W5jAa1+SPCGCQMRy/FyFHq3t7CVQnn
	 kFWI+wKf/I41tP0j6+b1LTzJVYcBeSg+KB7kledSRyUAYdvkb1FR5KmX6mvyB9ZqkWpx5
	 gwSKwG4YmuoERFV8hQH0BGrBku1mJFuErWZfXaPTiPWoS+oG6PMyiv2FRqExB4DDPZrt3
	 BgHosHfbD2ZK4ctdQBPn/lx/erUm1fR0cDrfAJY+bHA/kIbSZhOFc5SQmUePf1+COjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxyFC8eO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BD4606A31A
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 04:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxyFC8eO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 178AA1F00898;
	Tue,  1 Dec 2026 04:58:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796101089;
	bh=su7R+GyqDh5CiqG5q4KU4dEn948hJfOzX1Ym1bCBK1I=;
	h=Subject:From:Date:To;
	b=AxyFC8eOBfu0sUbKNbuC2VxLWBCHlVUIledN6cGU0iesp/tU/w5wYwY/ayJ9HTocj
	 00esseg4SBvmQbACYqASAu3g5cgyCcsXk4CaAu5kCMFtrz2s233G0aXHezzV92W1u5
	 /SgEj+UVcbnbH0V8yUM454fi3NxgRycTW3JOr4HfCdwX/9uzY/fCOO0NVpHOIqFkqT
	 BMu8S/vodC8Z/Jy/m+Mgh8btq/KqOEPSltrT+KfmZU78MHk3kv/MvzY7yvcHCxFQuZ
	 HKYd2KpANDWyllOfCqUVE0VDlGj1x9dcSZHeAJPxulDrEnx0mv+uqw/oKnBbX8JaZh
	 zAi+BUQigSJfQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 091B838068C0;
	Tue,  1 Dec 2026 04:58:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Patchwork housekeeping for: spi-devel-general
From: patchwork-bot+spi-devel-general@kernel.org
Message-Id: 
 <179610108793.7845.1974189685958333679.git-patchwork-housekeeping@kernel.org>
Date: Tue, 01 Dec 2026 04:58:07 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v4] HID: spi-hid: add quad-SPI support for Romulus13 (2026-12-01T04:09:02)
  Superseding: [v3] HID: spi-hid: add quad-SPI support for Romulus13 (2026-11-05T19:19:55):
    [RFC,v3,1/5] HID: spi-hid: isolate DMA transfers from protocol buffers
    [RFC,v3,2/5] HID: spi-hid: add spi-mem quad-SPI transfers
    [RFC,v3,3/5] HID: spi-hid: assemble bounded fragmented input reports
    [RFC,v3,4/5] dt-bindings: input: hid-over-spi: add the Surface Laptop 7 touchpad
    [RFC,v3,5/5] HID: spi-hid: support the Romulus13 QSPI touchpad

Checked 265 series in 3.12 seconds.
This project currently has 17320 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

