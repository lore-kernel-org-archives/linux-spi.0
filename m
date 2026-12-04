Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402624;
	b=isuZZ4VTUfR4qNM87V85vXEGYtgPAaXERkCzmn0O5YVyFnAdrQMhNbYozV/EXl0fvSWN
	 e12yhpwRASz9qcvGsOzsR3gMNyG6genGSmpy/aT1ioQQzIoN5IC1RwJoJDpLAyP/VDM9k
	 VY6ucIW29rdb/qGTz70JwrByz0p4jaDXg0B8GpL8OFyqXIWuJg6Vv7EYMh57HuM6nrVgC
	 7quhGxd8/BNT7eKaWyEIIpD1HsKQoziBhnmnoUJ1BPDA0bk4QOR3xQ5qHXEUibmVg9XTh
	 w7V/Uwg0K4X6xzLFB8a6SxUTLxPXtTIQTnEwBskZinMyQbXXvGodIACYwIsusVSO1Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402624;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VQCJkbDqO93ehuqisV9ES5b+0om4H0mY2/O82SgBi4Y=;
	b=BtlRJvz9DSTegi0iv5yzXthk6dXyWxbavBJ96JaH8rYAmmDjp4sF1RnOUG2dA4PLlgDb
	 wnIOeYrinH7rGsOXqQIbiMWElXOv8uRSifumMjczg6vfgQuW66Z4EJiaxAK0/ug7rQxQN
	 Of22NqMb9nleGe40DCUEQFfU1kulbdQexcGX9tUFuLBmD6qPOtRNH8T65SVp5w4aQof66
	 ma1sFSuyBAtv38iMcqnm/z5c0JB0/TfXuB/qitUf9z7lkN+L0BTwR7U3LKk2MXeLAm6EV
	 jDfIoRGpw+FImw1Izwkk2bq0+GeANg5FLT2GDfkXk4HsrvkK3opLRhZarIknN+/ZcPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWI6r3nt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F0E606A32F;
	Fri,  4 Dec 2026 16:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWI6r3nt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B21F11F00934;
	Fri,  4 Dec 2026 16:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796402623;
	bh=VQCJkbDqO93ehuqisV9ES5b+0om4H0mY2/O82SgBi4Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OWI6r3ntD7bF1q4cdoaGIJL7IFsjf9XEP5uBbdefvs5MWKgNv1uV8BWNXuuHKEp3p
	 CvZqAgri5rIkWDrGtk5MAlwPqd53WS3rYDJkgo0W4xPkLywaVJ2BEmB9PuajFQ5zgx
	 3wGJwzzopS+LAULYRDRBN0bIHgF7K97VCAKXFRQemBHQX8UTqHzaJW3MK7PuU351Wa
	 O4DHdz8/6Q8dl8/srtwwC3pvDyZpDyqClnyjXwLC+rMl7cKTUSI8DwOeXR0lKEUxfW
	 8b8y+m48E6DeeoGgI5B9dL/agWV3YBZ12l9ocY7ey0di+SOUdDgHHRjN2Lc0+17nkr
	 owVDJhJtv1/Iw==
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
Subject: Re: [PATCH 2/2] spi: airoha: add support for AN7589
From: Mark Brown <broonie@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Ray Liu <ray.liu@airoha.com>, 
 Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Christian Marangi <ansuelsmth@gmail.com>, devicetree@vger.kernel.org, 
 lei.dong@airoha.com, Linqi.zhang@airoha.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-spi@vger.kernel.org, Rajeev.kumar@airoha.com, upstream@airoha.com, 
 Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
In-Reply-To: <20261202180735.3591430-3-john@phrozen.org>
References: <20261202180735.3591430-1-john@phrozen.org>
 <20261202180735.3591430-3-john@phrozen.org>
Date: Fri, 04 Dec 2026 16:43:38 +0000
Message-Id: <179640261817.164407.8883851733002358066.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=937; i=broonie@kernel.org;
 h=from:subject:message-id; bh=okdR1RKeTx5ECXN+uqVq1Tz5MSIXMUzB16zW0TMlWDk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKF3u6K2iUhJpr7PvVX9Kag8/Fbb1e22ijOuqx47tqGm
 PX5O7dJd5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiRpaMDJfYrjlPW263P+SH
 NX+jSV9Hm0W54F7G5LU/krj33lLV4GX4H3B9fuCr3JAJKbyyLKuXW3iY3lTPSp7AFxbKJ5Auxza
 FFwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The AN7589 NFI takes a 36 bit DMA address: the upper 4 bits go into a
> second register at 0x88. Add match data with the width of the DMA
> address, use it for the DMA mask and write the upper register only on
> the AN7589, so the EN7581 and EN7523 never touch an offset they do not
> document.

> @@ -1073,6 +1106,7 @@ static int airoha_snand_probe(struct platform_device *pdev)
>  
>  	as_ctrl = spi_controller_get_devdata(ctrl);
>  	as_ctrl->dev = dev;
> +	as_ctrl->data = device_get_match_data(dev);

We should really check this...

> @@ -1114,7 +1148,8 @@ static int airoha_snand_probe(struct platform_device *pdev)
>  		}
>  	}
>  
> -	err = dma_set_mask(as_ctrl->dev, DMA_BIT_MASK(32));
> +	err = dma_set_mask(as_ctrl->dev,
> +			   DMA_BIT_MASK(as_ctrl->data->dma_addr_bits));
>  	if (err)
>  		return err;
>  

...because we deference it unconditionally here.

-- 
Mark Brown <broonie@kernel.org>
