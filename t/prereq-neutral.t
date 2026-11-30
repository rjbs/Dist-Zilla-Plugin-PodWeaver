use strict;
use warnings;
use Test::More;

use Dist::Zilla::Plugin::PodWeaver;

plan skip_all => 'this Dist::Zilla has no PrereqNeutralMunger role'
  unless eval { require Dist::Zilla::Role::PrereqNeutralMunger; 1 };

ok(
  Dist::Zilla::Plugin::PodWeaver->does('Dist::Zilla::Role::PrereqNeutralMunger'),
  'PodWeaver declares that its munging cannot change the prerequisites',
);

ok(
  Dist::Zilla::Plugin::PodWeaver->does('Dist::Zilla::Role::FileMunger'),
  'and it is still a FileMunger, which a build runs',
);

done_testing;
