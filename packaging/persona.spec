# The package of somebody who can stand in for Nina: the folder of its files, for every car. By packaging/package.sh.
%global __os_install_post %{nil}
# The car's rpm reads zstd.
%global _binary_payload w19.zstdio
# The same sums from a second run: times from SOURCE_DATE_EPOCH (the commit's), no build host.
%global use_source_date_epoch_as_buildtime 1
%global clamp_mtime_to_source_date_epoch 1
%global _buildhost reproducible
Name:      ivx-plugin-%{plugin}
Version:   %{version}
Release:   r0
Summary:   Somebody who can stand in for Nina: %{plugin}
License:   Apache-2.0 AND CC-BY-NC-SA-4.0 AND LicenseRef-see-CREDIT.md
BuildArch: noarch
# It asks for nothing: a car whose Nina does not know it leaves it out.
AutoReqProv: no
Provides:  ivx-plugin-%{plugin} = %{version}-r0

%description
Files that Nina reads: a face, a character, a voice's name and a wake word. Its credit and terms are in CREDIT.md.

%install
cp -a %{stage}/. %{buildroot}/

%files
%defattr(-,root,root,-)
/usr/share/ivx/plugins/%{plugin}
