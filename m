Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989543;
	b=JvpIwBdxKQ9SopSj6uZwz20DHZ0Z1GSWcZzYr6V2EBIFuFJ2g6K6ZDdCWfQcgDflFgbO
	 zSTstYGppCMZEZbgVsaL8UGjFqDQT3vQDBkdnCOrGAWOWClqQJKgZvQMq7FVTymzScwYv
	 Z/O9khpHk/OsdCID/TsubDlNxjJzRW/DjQUpNeG8omSvpLAATe0cEoXenyvYX0YKP/5Oa
	 iIbohp+TVpF1W4aGSOwtyGptB6JHN5CCDkXtzSYgirEd2pKbgE3fxFI0izN5sj5LyUuPo
	 yb/DusYp1WFphJrE3fcktT3+OvnXV083unP1PtuhtJaAZehZ7yYbMtvdDhVQBlsnWkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989543;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OH/Ksys80yR1kqfGQ0sASzviFj7JBh0PtDOgdgYa0ws=;
	b=yaL4wvCqwtmZfcaAVUi5XpotJPtm6tdEHj4X+/ZEGvolNPRpzT6/G88U+mHuVeInCkAx
	 iAeFsYoZVg2450n8msqFxqKvMbYwm4dMv55Tw7aMuWa+UJhj2TLjLMfI/VlnfAkJ59ACl
	 qZwVYZOoL/o9RqYID9IiD6V9CiepbRC2unaMpQDKEbuph2OWfgmfF/UijKBwYP6+fxgU/
	 gmIjQXndK987dptVNOMuTHvHPXYYvlo29NSo+N5nD/Edr682Llw9UUIqlNfzB9z8L8x51
	 u4AjPOYNRelKzwAS63ZdHVIRv4SO/ylA7ULztpdUPD/P6Rhrkx90MAPi79ffU/29B/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jGVsEsy4;
	arc=none smtp.remote-ip=43.163.128.48
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76F7606A68F;
	Fri, 11 Dec 2026 11:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E76F7606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jGVsEsy4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796989539; bh=OH/Ksys80yR1kqfGQ0sASzviFj7JBh0PtDOgdgYa0ws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jGVsEsy4CnSz4smDHADZcoKerpfO62h/90/x5Onze3eTGGEg+zoTlcG4hPaghjKSI
	 GdLolvblZaOf7hMbZvI/dY4ZkLzIV9fbDBMu7es26f+HodeuGFwshtHlQJqkWJIgsm
	 tPNutxzGOI0UkrwpuVwmf00woOTQfdmFfYUk2rTE=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id B651AE04; Fri, 11 Dec 2026 19:45:37 +0800
X-QQ-mid: xmsmtpt1796989537t2kuofio9
Message-ID: <tencent_DF5B9A807113C456265EDDDFA55158D0E409@qq.com>
X-QQ-XMAILINFO: NT7uTz3cNku2CKQQUMp3LQta5+UNQzVCLvCf4YoP48NcjZVSWXotpm7HfNBqaH
	 qRqgdCdATdJesm/5ASc/vaGZE6C3f9XBljDqyBmrckzQaMwuwvaHk3PnyrxQ9St5RoXXpOAwItfA
	 zbLV5nIMi1E3wt6zFPTGABUtHN4C5tfuXE/cGKGWhHVC+pXdRpCLPhVxgaJdlqE9liGdLweEz9Ha
	 tAN2ucA5icTIobD6zSlAN2SPzgsyv38TK6XrIaawoCCuUWvL6Oc0iEdenFnFnVfQ4IVEZsWQt1Wx
	 ASfRJkvtujJqQSqjAoT7jyl4SKgNHZwS+rfQZNRZfhykW5MwbwHbpP0ktd+av1aAexcb6YA9vOAc
	 TPwS5odQJNQ62dlWjcOSoXMfAtHYMGHxLnKt7sHTaH4eR5b5CZMHi+EPna099iUwhKjzCqllEZoL
	 C5XQ4tdUbicRVXNU2QpUif6ZUnVh994IzGc6ApBcrEzJPSLBBapuI0eJz39kg1736qqkreOBtxE4
	 0f7qC5WPZlbcWmgrCka7DvmVTdIBBs/Ce4lL9NvOaxQxl76cQ0TBPKPeXqk/niT3xPeWvRCLc99o
	 NdWDYsCY3ha8ksps8iIe759rHZcHvxXhINtb7sxDpr7AUeRQHm97Wh+M6u7thBl85mFZ1fuD07aN
	 pUv9aKjwZLlM1Y0jps5e0aKHSz21fQsuh6zdwTQ5sRM8vauSUP1NhcWZZXmCpwp8o257bs8Wjyq2
	 lOayYnKCbfZ0wd9kVZTR2N/S1AnCbfGVola6eZ3ckV5BX31BJply4CuT8Lr/DgS4KsXKoo+rbANX
	 7Qp4kubfCAsiDN1gUJtNbr5i2Ha4wk61lLz5QURBSzl/I2AWDv08eqjhxn4BZywA0Gj9G+/UG4Op
	 ubZW/oy1EVdLj6bcywOEUerIoRG4N/jCTeXoPCGJy/lZjBSXEXfa40WSZTsLA5A1nvCgC8AdAfmQ
	 VrHU6kT+JOAXQw46EZjzLT0UQzz7mdM1l3I7eTXrS3SnULzEYIbYtTI+ty9KChvzYbrZlFVgeNuo
	 RBz3A7CXYcqjBl6qQ7BHQwDn02ERIOrMuXr8egJAFialT1wYH9umogaK5HzCBDfe0QqCUxUQ==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Shuai Liu <847807867@qq.com>
To: dakr@kernel.org
Cc: linux-spi@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	broonie@kernel.org,
	ojeda@kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 2/3] rust: spi: add SPI driver abstractions
Date: Fri, 11 Dec 2026 19:45:37 +0800
X-OQ-MSGID: <20261211114537.3767858-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <DNGKEMA8YQWM.ETTABHZLP2JF@kernel.org>
References: <DNGKEMA8YQWM.ETTABHZLP2JF@kernel.org>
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

Hi Danilo,

Thank you for the review. I have posted v9 as a new thread [1] addressing
all of your comments:

> Please drop the unbind() callback, also see [1]. With the you can also drop
> remove_callback() entirely.

Done. `unbind()` is gone from `spi::Driver`, and `remove_callback()` has
been dropped entirely. The `Data<'bound>` documentation now states that
device teardown should be performed in `Drop` or `PinnedDrop`, and that
the `'bound` lifetime allows the data to retain device resources and a
`Device<Bound>` reference for use during teardown, per the redesign
series [2].

> I'd avoid using "driver's private data" as it usually means the driver's
> bus device private data.

Done, now documented as "the driver's `IdInfo`".

> If you want this in a separate function, it should take a &SpiDevice<Bound>
> even though it is private.

Done, `spi_id_info()` takes a `&Device<Bound>`.

> Since it already gains the Rust module prefix, users can refer to this as
> spi::Device, which is what all other buses do as well.

Done, renamed `SpiDevice` to `Device` throughout.

> I'd suggest to split out the I/O primitives into a separate patch and leave
> the device, driver and bus abstractions as a separate patch.

Done. v9 is now a four-patch series: helpers, abstractions, device I/O
primitives, and the sample driver.

> I suggest to expose this as I/O backend [1], such that SPI can use the common
> register!() definition infrastructure [2], projections and views. Primitive for
> bulk and full duplex transfers can remain separate.

Agreed. I plan to follow up with an RFC converting the register accessors
to the I/O backend, keeping the bulk and full-duplex transfer primitives
separate.

Additionally, v9 fixes a build error that v8 had: the `tx` field of the
local `Bounce` struct was never read, which fails the build with
`-D warnings`. It is now `#[expect(dead_code)]` with a comment explaining
that the field only keeps the bounce buffer alive for the `tx_buf`
pointer.

[1] https://lore.kernel.org/rust-for-linux/tencent_2480D8EDC49EBB843429CBBD3C58D309AE06@qq.com/
[2] https://lore.kernel.org/driver-core/20261112005455.1224352-1-dakr@kernel.org/

Best regards,
Shuai Liu

