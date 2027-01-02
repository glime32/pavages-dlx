Name:           pavages-dlx
Version:        1.1.0
Release:        1%{?dist}
Summary:        Tiling puzzle solver with Dancing Links
License:        MIT
URL:            https://github.com/glime32/pavages-dlx
Source0:        %{url}/releases/download/v%{version}/%{name}-%{version}.tar.gz
BuildRequires:  gcc
BuildRequires:  make

%description
Finds every tiling of a board with the twelve pentominoes or the Soma cube,
using Knuth's Algorithm X and Dancing Links.

%prep
%autosetup

%build
%make_build CFLAGS="%{optflags}" LDFLAGS="%{?build_ldflags}"

%install
%make_install PREFIX=%{_prefix} BINDIR=%{_bindir} DATADIR=%{_datadir}
rm -r %{buildroot}%{_datadir}/doc/%{name} %{buildroot}%{_datadir}/licenses/%{name}

%check
make check

%files
%license LICENSE
%doc README.md
%{_bindir}/pavages
%{_datadir}/%{name}/

%changelog
* Sat Jan 02 2027 glime32 <205535516+glime32@users.noreply.github.com> - 1.1.0-1
- First package
