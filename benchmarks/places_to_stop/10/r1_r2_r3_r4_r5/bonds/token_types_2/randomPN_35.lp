%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a1).
ptarc(p0,t6,a0).
ptarcb(p2,t0,a0,a1).
ptarc(p4,t3,a0).
ptarc(p4,t3,a1).
ptarc(p5,t1,a1).
ptarc(p5,t1,a0).
ptarc(p7,t5,a0).
ptarc(p8,t2,a0).
tparcb(t0,p9,a0,a1).
tparc(t1,p1,a1).
tparc(t1,p4,a0).
tparc(t2,p2,a0).
tparc(t3,p3,a1).
tparc(t3,p7,a0).
tparc(t4,p5,a1).
tparc(t5,p6,a0).
tparc(t6,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
