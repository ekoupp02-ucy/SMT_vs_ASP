%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a1).
ptarcb(p0,t4,a0,a1).
ptarc(p2,t1,a1).
ptarc(p3,t7,a1).
ptarc(p4,t5,a1).
ptarc(p5,t6,a1).
ptarc(p6,t0,a1).
ptarc(p7,t3,a1).
ptarc(p8,t2,a0).
ptarc(p9,t8,a1).
tparc(t0,p3,a1).
tparc(t1,p1,a1).
tparc(t2,p2,a0).
tparc(t3,p4,a1).
tparc(t4,p5,a1).
tparcb(t4,p5,a0,a1).
tparc(t5,p6,a1).
tparc(t6,p9,a1).
tparc(t7,p8,a1).
tparc(t8,p7,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
