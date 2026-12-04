Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411379;
	b=UYd4k+V9LcUJ9rETf1qV7zFfnlF13z0jjB5of2JXTCnlMVr+HAXwGMxikP1Z0KjZCRSO
	 cuHzJ4P3myeVzn9nnfN4Rz1afUhBLFVf2kHYlhU7/u7YTVP5Zd7nIYN4j3reOzkcAIDf5
	 Ti+K9ZFRCnUitN00kuu/17+gCd/O8AqLtgHehY8hCyVsfkWsbNMnJl2+OiwyV9g0uYVrR
	 CbAUBV+JJyI3CnHeDdAKRRc0HxO+vn4gIwnT2LRuM7MXft69PY4HLdJkPPCwngNQtEcCE
	 7ZcNOYzv/pirKK2UsRxdQ7iBxk8Q4bSNPvC8eAlAoBnffMOEyUZ8KNHOJfjpnzBUnMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411379;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ssyyhMEXcMnFfjjydAKWiM1RrnyUc6w7fgPSOkDS5qQ=;
	b=COEJew/ueKw6XMXc1CSuXZTdbEo7Qpy511jb5idaAnPbBAA9TA2ItWYZ0PHrEFvtYaTZ
	 8IBzL8sssTTrUaSJ2JMpXvegkeSHnJi4DD2pSVPcC31r0cJABEslSdvY7lbjNjVYjN05x
	 upiQrGRagaPQR6H9PH+TuBqkka8wvthU+684E4uooyBsSYlXLaaFSHVimRZgD1ArgQKF/
	 s9znwj+GWdvau1D1DKn7PytmTc2VuDfXxSWLQHw9qqOuxK0Iz2pPDRuMJFGECg/nsKq59
	 AFXgldj1EPoEcweYHdWMQkmON84Bgm1na4RYro3y4TG+T6HC+ZqmtfjcmjoiL29B8mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jE9ZfrRw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F5E606A32F;
	Fri,  4 Dec 2026 19:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jE9ZfrRw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05FCE1F0093B;
	Fri,  4 Dec 2026 19:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796411378;
	bh=ssyyhMEXcMnFfjjydAKWiM1RrnyUc6w7fgPSOkDS5qQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jE9ZfrRw36kf1SpHiro0Flr8D+IGUXW1xjQwBQ6O6lqUV3lmIegtjwl+yTbEXukGS
	 AL5hHWbiv6lIlSvqmpnVM8yiDHNJZHNqA4G9gdyAO+N/RsBfqKw3FX2rlA1L2moi+f
	 aoQqzQSXCepAcmY+wxx9jiV6RpC6FGyLCpQbR1+nWGqFa79F+c58USZVQ0U1dc1teP
	 ojDac8tR2hFnhHP794LijfxZJt/IdEG0y4/L7wupPzanampNFpvXSIOwvOG9V+Sy97
	 O9hl7sDcXg+qD/wppk5oDVV5Nil2s0gsAFp0cVEvD/o3pyKNUSwKMS33mGYZl4xArf
	 eKUCuL4WswvAw==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 8125A198003A;
	Fri,  4 Dec 2026 14:09:36 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
  by ams-compute-01.internal (MEProxy); Fri, 04 Dec 2026 14:09:36 -0500
X-ME-Sender: <xms:7w8Ta95L7pniPGs_WmX-Qc-4jQ3OEHusxTfdvwGqOxLvFy4JrmbGWg>
    <xme:7w8Ta13gd6Y0exx5h0euL011xItv9rkxzFCuG6TOhrxcbOJE8JMWT_lAQ-0QmxRpL
    QyuQGL1_m7DDSUKBeEXiN7wKmOa_bRpspOszK70ClUVTekWPyFLJyGb>
X-ME-Received: <xmr:7w8TazeMYh5BuDITOjv8GP0DfaKu_sb-i081-zmaFd9d9AaWFPkvVpTNGvYvU8LI_Qs>
X-ME-Proxy-Cause: dmFkZTEYqKrrznVcq5LUgJd2tvzVquEt3Dv/lKsJnqW3eL63A4tn7COxofCIFpBP722w8M
    X7Zq5fDXXgXhZae57w/HlnhQZ0LSx0c8c/N7VPA9LoPZs9xA38A08e72jirPzMLBJH25ci
    swknSNMT2jzfFJ/YB+6ONRj/dvFnhe4P8aiPxF8nIlN8ddDJ71X4Qx6dirLPm5qxJOcI8s
    mnZI7dj4FfC8GNhd2//UKrBEJ0oNqlPuIySn67ZVhhxOVU8tuJrZWpxg58PHCkFSeEQ10l
    nj66KpRylVR4BDQfyi/gCKdfxgN9oja/uheGrubvUrWgs4//gGTbajUX15w4eOkmrAu2XP
    cQIRcgF45yFol+jJJI7fyTq12+R3k+zyH83MiLRX/mONc5Vxc1umlLVvP7ivMoY+di18GW
    srFHB+b19enqBuqr9I7PaqxWk9Lw+ADYeWB/aKcka+QCJHJK30Z97F9fNp2ftBoQW1XeEP
    fioRvdtblP2oxqp+7l6xnoBbLn+Ei1hv61XCIVEBlMySpriZEw1KW7noKml5MS9wM6Ap/q
    owv9CpczB4fBa5v8xg85JNnNgFAma/bbY6V87ydmPb7PuyuQyLK0LW//pJ8O5+XdlGinJx
    dWSHwEhBhm2XjvATmY3x0xgZVMU1YspD4bcHCU4Fo6xTgZaksDJicbSEisbA
X-ME-Proxy: <xmx:8A8Ta7chcW1qnJAy-kqWa2eVzrmMXS3KoPdRyr06lHq9R5nu5BKD9g>
    <xmx:8A8Ta-ygbe9SnPoYv2yYRnpO6JwSL8lfbS2EZmCinmdjf9lUrfmugg>
    <xmx:8A8Ta6_6gAAeL_lIs4XB-9brhwVt0FrOMnHuv9P1KzH87QfIqZCHMQ>
    <xmx:8A8Ta-jKLDscN_SQGP5YkiFEmyt1jm8kGOoIgwC5ZAw8YZKGGHVv4g>
    <xmx:8A8Ta5E0jADrFdMJBo5EGfu1-gM6nvay2SmRoawyCgAvc7g646yAQ-IQ>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 14:09:34 -0500 (EST)
Message-ID: <481c3eb1-ae17-46c1-a853-615d7ddc4a12@kernel.org>
Date: Fri, 4 Dec 2026 20:09:33 +0100
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 0/3] rust: spi: add SPI driver abstractions
To: Mark Brown <broonie@kernel.org>
Cc: Shuai Liu <847807867@qq.com>, linux-spi@vger.kernel.org,
 rust-for-linux@vger.kernel.org, ojeda@kernel.org,
 linux-kernel@vger.kernel.org
References: <tencent_5FBF490F375F4C66A2C8DD421A8E8542FE05@qq.com>
 <50ec630e-68c1-401d-b0a7-565c0c313ffc@sirena.org.uk>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <50ec630e-68c1-401d-b0a7-565c0c313ffc@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 8:07 PM, Mark Brown wrote:
> On Sat, Nov 14, 2026 at 09:05:04AM +0800, Shuai Liu wrote:
>> Add the Rust abstractions for the SPI driver subsystem, allowing SPI
>> drivers to be written in Rust.
> 
> Are there any thoughts on this from the Rust side?

If you give me a few days I will have a look from the driver core side of things.

Thanks,
Danilo
