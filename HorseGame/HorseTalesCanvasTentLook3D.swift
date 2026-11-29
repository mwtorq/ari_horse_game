import SceneKit
import UIKit

/// Soft HT CanvasTent accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCanvasTentLook3D {

    static func applyAll(on root: SCNNode) {
        addCanvasTent(on: root)
        addTentPole(on: root)
        addTentFlap(on: root)
        addTentGuys(on: root)
        addTentPegs(on: root)
        addTentBedroll(on: root)
        addTentLantern(on: root)
        addTentMat(on: root)
        addTentFlag(on: root)
        addTentBag(on: root)
        addTentBase(on: root)
        addTentShadow(on: root)
        polishCanvasTentMaterials(on: root)
    }

    private static func addCanvasTent(on root: SCNNode) {
        if root.childNode(withName: "htCanvasTent", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanvasTent"
        let p = WorldCoords3D.place(.forest)
        let t = GeometryKit3D.canvasTentBody()
        t.position = SCNVector3(p.x - 1.5, 0.55, p.z + 3.5)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addTentPole(on root: SCNNode) {
        if root.childNode(withName: "htTentPole", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTentPole"
        let p = WorldCoords3D.place(.forest)
        let pole = GeometryKit3D.canvasTentPole()
        pole.position = SCNVector3(p.x - 1.5, 0.6, p.z + 3.5)
        group.addChildNode(pole)
        root.addChildNode(group)
    }

    private static func addTentFlap(on root: SCNNode) {
        if root.childNode(withName: "htTentFlap", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTentFlap"
        let p = WorldCoords3D.place(.forest)
        let f = GeometryKit3D.canvasTentFlap()
        f.position = SCNVector3(p.x - 1.5, 0.4, p.z + 4.2)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addTentGuys(on root: SCNNode) {
        if root.childNode(withName: "htTentGuys", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTentGuys"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let g = GeometryKit3D.canvasTentGuy(index: i)
            let a = Float(i) * (.pi / 2) + 0.3
            g.position = SCNVector3(p.x - 1.5 + cos(a) * 0.7, 0.4, p.z + 3.5 + sin(a) * 0.7)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }

    private static func addTentPegs(on root: SCNNode) {
        if root.childNode(withName: "htTentPegs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTentPegs"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let peg = GeometryKit3D.canvasTentPeg(index: i)
            let a = Float(i) * (.pi / 2)
            peg.position = SCNVector3(p.x - 1.5 + cos(a) * 1.0, 0.04, p.z + 3.5 + sin(a) * 1.0)
            group.addChildNode(peg)
        }
        root.addChildNode(group)
    }

    private static func addTentBedroll(on root: SCNNode) {
        if root.childNode(withName: "htTentBedroll", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTentBedroll"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.canvasTentBedroll()
        b.position = SCNVector3(p.x - 1.5, 0.12, p.z + 3.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTentLantern(on root: SCNNode) {
        if root.childNode(withName: "htTentLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTentLantern"
        let p = WorldCoords3D.place(.forest)
        let l = GeometryKit3D.canvasTentLantern()
        l.position = SCNVector3(p.x - 1.1, 0.5, p.z + 3.9)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addTentMat(on root: SCNNode) {
        if root.childNode(withName: "htTentMat", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTentMat"
        let p = WorldCoords3D.place(.forest)
        let m = GeometryKit3D.canvasTentMat()
        m.position = SCNVector3(p.x - 1.5, 0.02, p.z + 3.5)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addTentFlag(on root: SCNNode) {
        if root.childNode(withName: "htTentFlag", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTentFlag"
        let p = WorldCoords3D.place(.forest)
        let f = GeometryKit3D.canvasTentFlag()
        f.position = SCNVector3(p.x - 1.5, 1.2, p.z + 3.5)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addTentBag(on root: SCNNode) {
        if root.childNode(withName: "htTentBag", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTentBag"
        let p = WorldCoords3D.place(.forest)
        let bag = GeometryKit3D.canvasTentBag()
        bag.position = SCNVector3(p.x - 2.1, 0.1, p.z + 3.2)
        group.addChildNode(bag)
        root.addChildNode(group)
    }

    private static func addTentBase(on root: SCNNode) {
        if root.childNode(withName: "htTentBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTentBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.canvasTentBase()
        b.position = SCNVector3(p.x - 1.5, 0.01, p.z + 3.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTentShadow(on root: SCNNode) {
        if root.childNode(withName: "htTentShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTentShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.canvasTentShadow()
        sh.position = SCNVector3(p.x - 1.5, 0.005, p.z + 3.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishCanvasTentMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
