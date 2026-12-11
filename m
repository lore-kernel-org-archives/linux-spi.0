Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989358;
	b=jgZcxJFR6nk6S4UeSCXfl3UaVUPME2cKzJiJ+imbHc1b8FQ+osguIgSN5mXUM2z9DBsM
	 /c/SthWUBfD36OSk7j39p5ZGS5XKcG3+68DPDd21eZuhH6kxSSwcGpPYo9Go4gcFvuroC
	 Wtrz9jWwBVvCpnB6jfXZ5XfkdmiPRooKk3r6DNR9bfQ9IazPXFtDvbgH305WA5geqKL//
	 coKXLV/eco2GsB6NBNd7wH41j5CXQ4w9hFER4a3akFUmZvqJS2YpfKfjFmDYp7CqDIOqJ
	 JcMhoG5yfaGll899TE+JsusJ+YmY2BNzEocJEBNYvWTi4W4V/o4leJdHZ/6xKXxSNDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989358;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GcmLSIn2cBt2a8DBesw4wizxV3aysUNBakGjIR6NRqM=;
	b=FLcLpTyq+Z1Y+4bqVdm7zmLQRXOlsvtdZyZtWs6ArJp2FYTtQ/P5xVgViX/bD9H2vOx4
	 XnZCb865E7hFqu16gBKWQqgdMS0dLn+/EHvltE3LHdPn0jqGP7RNN0c1R+O1UVBXoyDR9
	 6bZLB5GFPpPSkyGQVCOeeikem0MUrxKUV1P/D0Hln7vj2Vlbnaf237JnPWbGpPV5TVJWa
	 vhM9hLFRD9oIM/0uP8fASqnvMxh2NWXQTSWgyuejj8S48SMK3DdjWocpAS0p1sYKbcfqR
	 0lxualZDv8/mvNYiB3rZtthtrZPXBEOj2+yBG79cTIFz1NgyJbqrMkidDGtvam+ehmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SBtrrcka;
	arc=none smtp.remote-ip=43.163.128.52
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED6D606A31A;
	Fri, 11 Dec 2026 11:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SBtrrcka
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796989352; bh=GcmLSIn2cBt2a8DBesw4wizxV3aysUNBakGjIR6NRqM=;
	h=From:To:Cc:Subject:Date;
	b=SBtrrckalP3NCxeGBlvO0nZiXm/KJM/V3GsCecjcnmmjmFBs/UV/cCtfbA/hwH1Rc
	 z3aavtf5XWx6JRp5VNTIdp5hsHBliDJQrAG3IRg7GkaO4t5VGZlX3XgGmG7NiW0/uJ
	 hsRiipFmRwt4H2H8ABNdh+a4u81E9l9/1yHVORxw=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id A9D200A0; Fri, 11 Dec 2026 19:42:29 +0800
X-QQ-mid: xmsmtpt1796989349tryfhhpjw
Message-ID: <tencent_2480D8EDC49EBB843429CBBD3C58D309AE06@qq.com>
X-QQ-XMAILINFO: OATpkVjS499uysN+I0HXsztFFXRnKXM0lsWkH0CtUW8VhIkwcmuqmh+exEGr9S
	 +6WW29xNsMgd33cPt0v8QZmYDqkzZj8hJ9O9im0byNHwW7f6X/rqak4IvNhX3XcxfwrIc87r4MR0
	 CT1pacIbo8VlSLX/Uw6huphGjQ5/4EKEKrtGE5GYuJ+iWYhv2+QOXdJBpXhxtcpMlxAD9sE2IEVB
	 9Z/Ri2PGpvsMd0HZRIjq7ua4GUOLPrtuKkqVmw78ZShaMFcW+BdTvzHHcyX9t6d95qZqWOVyk94w
	 DPb2HqQzJlLdW8I3wtBX68R6txDPq6X7woNFzZxRiNB2mfZijU79RlWhp7q7SUaGagVj3fbRM30E
	 RPlc/tyWLxsJbS4O7y+Eqv0XQoynunYxXnl2hrWeW9yCu4UJfaWabWTCMBJy2bpPOBJkUhU+L4/u
	 LfXPEBwv2kk+PyWIoF7uH+n+LSk1NwW5+danwNJ8BKysMZMO4klFkdcOXkgAKeWfN88ot1fwzQYU
	 XY4qxMVPiWY1NbkRE1o+rD0WsbbqEI2pdNWKag95MNOiSyPjn+TCUq4mFThAPmFHrUleJTj53RH6
	 3s7atGe2o0Dztbc5EF6d6EswPhpT6e8CGnH02N3Wn9VvYF/kMICWcAuAZy5la9R0zCl3fQ6+QGT5
	 9bnit52lMO8Z102TU7xR/iypnuumlmNLNVuWF7QxLGrmGsBJw7Z7YK0AKmjkD0TBRNViVAwiyL18
	 IiSJay4NLxl5QnUiT8UKMgw96fT2SiL5m1/JITR0D1kKKUhUbGeY5aveyFWRQYZyAHYJScldtP3g
	 ai08ZaeXic3crov0DwV9NyKD2Zm6NR+qS97J0opvgf/eBs6IaHXPnuIap7tUeYwpN8zzu9rMn8xh
	 aKqjk8Fdk9Du2IvqhOjl0bS3B5u3YIdBgil62w1NMXjAcGlUf/gJeZZuHkdXKceZT1bfgEqh5MIk
	 J2k1A21qvJxYYhNifl/Jl30Gv6mWMU6IfC2KCsqs0uqNl5t4s/m4tzKLqkzri3XI+Nhrfaemn697
	 q3WLpdSD62aGImRmfc0lnu94DuYfXSRynAOvEqug8pwtMKSs5DQ/t+rDipO8c=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Shuai Liu <847807867@qq.com>
To: linux-spi@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Cc: broonie@kernel.org,
	ojeda@kernel.org,
	dakr@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 0/4] rust: spi: add SPI driver abstractions
Date: Fri, 11 Dec 2026 19:42:29 +0800
X-OQ-MSGID: <20261211114229.3767190-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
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

Add the Rust abstractions for the SPI driver subsystem, allowing SPI
drivers to be written in Rust.

The series is organized as:
- patch 1: C helpers for SPI functions that are `static inline` in C.
- patch 2: the driver, device and bus abstractions (`spi::Driver`,
  `spi::Device`, `spi::Adapter`, id tables and macros).
- patch 3: the device I/O primitives (`spi::Transfer`,
  `spi::Device::transfer()` and the Bound-only configuration accessors).
- patch 4: a sample driver demonstrating probe, shutdown and teardown.

Changes in v9:
- Drop the `unbind()` callback from `spi::Driver` and remove
  `remove_callback()` entirely: with the device lifecycle redesign [1],
  the generic driver registration drops the driver data on unbind while
  its `Drop`/`PinnedDrop` destructors still have access to the device
  reference, so an explicit unbind callback is redundant. Device
  teardown is documented to happen in `Drop` or `PinnedDrop`.
- Rename `SpiDevice` to `Device`, matching all other buses.
- `spi_id_info()` now takes a `&Device<Bound>` and its documentation
  avoids "driver's private data" in favor of "driver's `IdInfo`".
- Split the I/O primitives out of the abstractions patch into a patch
  of their own.
- Fix a build error in the I/O patch: the `tx` field of the local
  `Bounce` struct was never read, which fails the build with
  `-D warnings`; it is now `#[expect(dead_code)]` with a comment
  explaining that the field only keeps the bounce buffer alive for the
  `tx_buf` pointer.
- Exposing the register accessors through the I/O backend (such that
  SPI can use the common `register!()` definition infrastructure) is
  left for a follow-up RFC.

Base commit: b3b75d4f18c4 ("Merge tag 'kbuild-fixes-7.4-3' of
git://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux").

Built with `LLVM=1` on x86_64 (CONFIG_RUST + CONFIG_SPI +
CONFIG_SAMPLE_RUST_DRIVER_SPI=y) and booted in QEMU; the SPI
abstractions KUnit tests (`rust_kernel_spi`) pass.

[1] https://lore.kernel.org/driver-core/20261112005455.1224352-1-dakr@kernel.org/

Shuai Liu (4):
  rust: helpers: add SPI helpers
  rust: spi: add SPI driver abstractions
  rust: spi: add device I/O primitives
  samples: rust: add SPI driver sample

 rust/bindings/bindings_helper.h |   1 +
 rust/helpers/helpers.c          |   1 +
 rust/helpers/spi.c              |  26 ++
 rust/kernel/Kconfig.test        |  11 +
 rust/kernel/lib.rs              |   2 +
 rust/kernel/spi.rs              | 657 ++++++++++++++++++++++++++++++++
 samples/rust/Kconfig            |  11 +
 samples/rust/Makefile           |   1 +
 samples/rust/rust_driver_spi.rs |  68 ++++
 9 files changed, 778 insertions(+)
 create mode 100644 rust/helpers/spi.c
 create mode 100644 rust/kernel/spi.rs
 create mode 100644 samples/rust/rust_driver_spi.rs

-- 
2.43.0

