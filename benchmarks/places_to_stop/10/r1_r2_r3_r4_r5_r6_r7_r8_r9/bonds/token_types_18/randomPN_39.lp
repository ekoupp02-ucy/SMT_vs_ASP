%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a13).
ptarc(p2,t3,a0).
ptarc(p3,t4,a11).
ptarcb(p5,t0,a3,a6).
ptarc(p6,t1,a15).
ptarcb(p6,t1,a0,a11).
ptarc(p9,t5,a0).
tparcb(t0,p8,a3,a6).
tparcb(t1,p3,a0,a11).
tparc(t1,p6,a15).
tparc(t2,p4,a13).
tparc(t3,p9,a0).
tparc(t4,p7,a11).
tparc(t5,p5,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a16,0).
holds(p0,a17,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p6,a15,0).
holdsbonds(p5,a3,a6,0).
holdsbonds(p6,a0,a11,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
