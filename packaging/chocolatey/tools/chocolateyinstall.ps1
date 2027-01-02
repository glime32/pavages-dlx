$ErrorActionPreference = 'Stop'
Install-ChocolateyZipPackage -PackageName 'pavages-dlx' `
  -UnzipLocation (Split-Path -Parent $MyInvocation.MyCommand.Definition) `
  -Url64bit 'https://github.com/glime32/pavages-dlx/releases/download/v1.1.0/pavages-dlx-1.1.0-windows-x86_64.zip' `
  -Checksum64 '7188316e6c9f4cb49ab06f5a25fd46988a942dc2f4bf6a0b96459b6b2216c541' `
  -ChecksumType64 'sha256'
