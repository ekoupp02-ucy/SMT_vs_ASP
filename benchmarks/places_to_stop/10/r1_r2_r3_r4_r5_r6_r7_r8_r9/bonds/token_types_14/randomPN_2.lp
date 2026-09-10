%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a6).
ptarc(p0,t5,a9).
ptarcb(p2,t0,a11,a2).
ptarc(p4,t3,a6).
ptarc(p5,t8,a11).
ptarc(p6,t4,a9).
ptarc(p7,t6,a11).
ptarc(p8,t7,a6).
ptarcb(p9,t2,a4,a6).
tparcb(t0,p7,a11,a2).
tparc(t1,p4,a6).
tparcb(t2,p8,a4,a6).
tparc(t3,p3,a6).
tparc(t4,p2,a9).
tparc(t5,p4,a9).
tparc(t6,p5,a11).
tparc(t7,p6,a6).
tparc(t8,p9,a11).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holdsbonds(p2,a11,a2,0).
holdsbonds(p9,a4,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
