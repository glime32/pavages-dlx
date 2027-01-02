$ErrorActionPreference = 'Stop'
Install-ChocolateyZipPackage -PackageName 'pavages-dlx' `
  -UnzipLocation (Split-Path -Parent $MyInvocation.MyCommand.Definition) `
  -Url64bit 'https://github.com/glime32/pavages-dlx/releases/download/v1.1.0/pavages-dlx-1.1.0-windows-x86_64.zip' `
  -Checksum64 'e99b12653bedebcc24baad88366ee8503f69d7cfe01007b7994321d0062a7c9d' `
  -ChecksumType64 'sha256'
