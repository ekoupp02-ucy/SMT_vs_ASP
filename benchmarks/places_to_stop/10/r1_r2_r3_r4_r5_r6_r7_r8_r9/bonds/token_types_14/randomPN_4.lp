%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t2,a0,a12).
ptarc(p0,t7,a8).
ptarc(p2,t1,a5).
ptarc(p4,t0,a8).
ptarc(p4,t0,a11).
ptarcb(p4,t0,a10,a7).
ptarc(p5,t3,a8).
ptarcb(p6,t4,a11,a5).
ptarc(p7,t5,a0).
ptarc(p8,t6,a7).
tparcb(t0,p5,a11,a8).
tparcb(t0,p8,a10,a7).
tparc(t1,p6,a5).
tparcb(t2,p4,a0,a12).
tparc(t3,p3,a8).
tparcb(t4,p9,a11,a5).
tparc(t5,p2,a0).
tparc(t6,p7,a7).
tparc(t7,p3,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holdsbonds(p0,a0,a12,0).
holdsbonds(p4,a10,a7,0).
holdsbonds(p6,a11,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
