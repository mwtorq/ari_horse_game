import SceneKit
import UIKit

/// Soft HT Maypole accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMaypoleLook3D {

    static func applyAll(on root: SCNNode) {
        addMaypolePole(on: root)
        addMaypoleRibbons(on: root)
        addMaypoleCrown(on: root)
        addMaypoleFlowers(on: root)
        addMaypoleRing(on: root)
        addMaypoleStreams(on: root)
        addMaypoleWreath(on: root)
        addMaypoleLantern(on: root)
        addMaypoleGrass(on: root)
        addMaypoleBall(on: root)
        addMaypoleBase(on: root)
        addMaypoleShadow(on: root)
        polishMaypoleMaterials(on: root)
    }

    private static func addMaypolePole(on root: SCNNode) {
        if root.childNode(withName: "htMaypolePole", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaypolePole"
        let p = WorldCoords3D.place(.lawn)
        let pole = GeometryKit3D.maypolePole()
        pole.position = SCNVector3(p.x + 0.5, 1.2, p.z + 2.0)
        group.addChildNode(pole)
        root.addChildNode(group)
    }

    private static func addMaypoleRibbons(on root: SCNNode) {
        if root.childNode(withName: "htMaypoleRibbons", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaypoleRibbons"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<6 {
            let r = GeometryKit3D.maypoleRibbon(index: i)
            let a = Float(i) * (.pi * 2 / 6)
            r.position = SCNVector3(p.x + 0.5 + cos(a) * 0.3, 1.4, p.z + 2.0 + sin(a) * 0.3)
            r.eulerAngles.y = a
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addMaypoleCrown(on root: SCNNode) {
        if root.childNode(withName: "htMaypoleCrown", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaypoleCrown"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.maypoleCrown()
        c.position = SCNVector3(p.x + 0.5, 2.45, p.z + 2.0)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addMaypoleFlowers(on root: SCNNode) {
        if root.childNode(withName: "htMaypoleFlowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaypoleFlowers"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let f = GeometryKit3D.maypoleFlower(index: i)
            let a = Float(i) * 1.2
            f.position = SCNVector3(p.x + 0.5 + cos(a) * 0.2, 2.35, p.z + 2.0 + sin(a) * 0.2)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addMaypoleRing(on root: SCNNode) {
        if root.childNode(withName: "htMaypoleRing", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaypoleRing"
        let p = WorldCoords3D.place(.lawn)
        let r = GeometryKit3D.maypoleBaseRing()
        r.position = SCNVector3(p.x + 0.5, 0.1, p.z + 2.0)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addMaypoleStreams(on root: SCNNode) {
        if root.childNode(withName: "htMaypoleStreams", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaypoleStreams"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let s = GeometryKit3D.maypoleStream(index: i)
            let a = Float(i) * (.pi / 2) + 0.3
            s.position = SCNVector3(p.x + 0.5 + cos(a) * 0.5, 1.5, p.z + 2.0 + sin(a) * 0.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addMaypoleWreath(on root: SCNNode) {
        if root.childNode(withName: "htMaypoleWreath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaypoleWreath"
        let p = WorldCoords3D.place(.lawn)
        let w = GeometryKit3D.maypoleWreath()
        w.position = SCNVector3(p.x + 0.5, 2.2, p.z + 2.0)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addMaypoleLantern(on root: SCNNode) {
        if root.childNode(withName: "htMaypoleLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaypoleLantern"
        let p = WorldCoords3D.place(.lawn)
        let l = GeometryKit3D.maypoleLantern()
        l.position = SCNVector3(p.x + 0.8, 1.8, p.z + 2.0)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addMaypoleGrass(on root: SCNNode) {
        if root.childNode(withName: "htMaypoleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaypoleGrass"
        let p = WorldCoords3D.place(.lawn)
        let g = GeometryKit3D.maypoleGrass()
        g.position = SCNVector3(p.x + 0.5, 0.01, p.z + 2.0)
        group.addChildNode(g)
        root.addChildNode(group)
    }

    private static func addMaypoleBall(on root: SCNNode) {
        if root.childNode(withName: "htMaypoleBall", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaypoleBall"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.maypoleBall()
        b.position = SCNVector3(p.x + 0.5, 2.55, p.z + 2.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addMaypoleBase(on root: SCNNode) {
        if root.childNode(withName: "htMaypoleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaypoleBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.maypoleBase()
        b.position = SCNVector3(p.x + 0.5, 0.005, p.z + 2.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addMaypoleShadow(on root: SCNNode) {
        if root.childNode(withName: "htMaypoleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaypoleShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.maypoleShadow()
        sh.position = SCNVector3(p.x + 0.5, 0.002, p.z + 2.0)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishMaypoleMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
