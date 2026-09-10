%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a17).
ptarc(p2,t0,a13).
ptarc(p2,t0,a8).
ptarc(p3,t2,a0).
ptarc(p3,t2,a12).
ptarc(p4,t3,a17).
ptarcb(p5,t2,a4,a7).
ptarc(p7,t4,a13).
ptarc(p9,t5,a17).
tparc(t0,p5,a8).
tparc(t0,p7,a13).
tparc(t1,p4,a17).
tparc(t2,p1,a0).
tparcb(t2,p1,a4,a7).
tparc(t2,p8,a12).
tparc(t3,p9,a17).
tparc(t4,p3,a13).
tparc(t5,p2,a17).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a16,0).
holds(p0,a17,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a13,0).
holds(p2,a8,0).
holds(p3,a0,0).
holds(p3,a12,0).
holdsbonds(p5,a4,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
