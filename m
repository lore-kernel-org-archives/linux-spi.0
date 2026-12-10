Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891257;
	b=CC8vgYPEb1bsVgVHqwjFIgvWd5zi32JyRgwvCNx+hDo0VK9gLQHBg/ZPKdxU8EQQQilW
	 D8oy+VG1D13IGw40Ez9JdIGXfpUygQ+cGVNmLU+HntaitdcTyBGDwdzRyGQiieIbPJ59b
	 UrZuIpVrw+CavE4toGbTpLG5ykrZNK33fYFC2Cz6wNFyT5dzvUaXEShpCbHhxwogissIM
	 hnaGSNeC5XkHkxIE2c1bMp9OjMaBUbdv8+gZ87KLw2+mdjHqWu4KahqHGHRYK9wz69Yjt
	 5YAlctaSCRUBLwGMQt8MJ8CV/WutbWrnZFD6V7xNr+L8z6CyLVlkdnixb+yyJx9p21A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891257;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YBHG+clOXqUxygl2CPlqSp+7rgP6SESUKDbN1XfuwRM=;
	b=gp4CCl76xzGfJVFY7YUKolcYIvbImKWyV5NMJdtxjAJSFNu1U4WrwYo20tO9n440wWXX
	 J+ZD1aNFTdpBK2kgPYa/k3yp464uk1OFccjEdEqlOoSMvaKMemCcrUSMBUFoWVN/G1pM0
	 lwuw12l+eyK5kRKI1ZKyZaxkAeTlYpaTGPMdr58lsK++W7HEN9kQjw2kEpwI2XteADlHx
	 +XXFYL8HHzY69YPTXW3wk65l9qSoaRoI/ZKcOSCFr9rFDDS6l2QHmCGcArk8wKUCa8k6/
	 d2vqXW1zJk8f3YyjUOtnWX9VraCuE/RuhVkaPo7HVBoBwZp6GLXKV+UV8R3tQxvc18g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jovfTUyN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C29C606A33A;
	Thu, 10 Dec 2026 08:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jovfTUyN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EDDF1F00936;
	Thu, 10 Dec 2026 08:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891256;
	bh=YBHG+clOXqUxygl2CPlqSp+7rgP6SESUKDbN1XfuwRM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jovfTUyNvGSJq3jIiE++qUd9pMEpZoUk5rvvLMpghd8JK5g3E5HGWaiKsbdGtEtY1
	 kt8S20Fd0o1xGUMe9WCnYv71VVX6HxflE0KQshneQyqqHaQSuc8145zOEUGQyiQFqw
	 cE9VmAC0Reqvo2k3Li47LK4252E4oIgGZkEvp12BMpuEA/BkTB48A13Oo306ZNtm5A
	 MiBkLGivdLJU/vb+bxo5PGFDtzUuVt9JDMKYli/Bkm+QtJrtLkjHSSp1SD8IL0G05H
	 Z+/fiFQEaJfyBdci1IwwY4ZWsgepL2G47Vwz8mIO1lrwFtLzzJkwy8WZUtPLpOFy5R
	 MahhBHYPSobMQ==
Date: Thu, 10 Dec 2026 09:27:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Praveen Talari <praveen.talari@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org, 
	devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v3] spi: dt-bindings: qcom,sa8255p-geni-spi: Add
 compatible for Seca SA8787P
Message-ID: <20261210-rich-objective-grasshopper-f0cc9c@quoll>
References: <496043a7003917719f7eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <496043a7003917719f7eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 12:42:48AM +0530, Yadu M G wrote:
> Document the QUP GENI SPI controller on the Qualcomm Seca SA8787P SoC,
> where it is managed by firmware over SCMI and is compatible with the
> SA8255P controller.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---

You should have retract all the v1 patches you sent. You also ignored
message from Mark :/

Best regards,
Krzysztof

