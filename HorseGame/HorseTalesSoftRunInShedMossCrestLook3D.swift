import SceneKit
import UIKit

/// Soft HT SoftRunInShedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRunInShedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDweBlooms(on: root)
        addDweStems(on: root)
        addDweLeaves(on: root)
        addDweBees(on: root)
        addDweDew(on: root)
        addDweGrass(on: root)
        addDweButterfly(on: root)
        addDweStone(on: root)
        addDweSoil(on: root)
        addDweCloth(on: root)
        addDweBase(on: root)
        addDweShadow(on: root)
        polishSoftRunInShedMossCrestMaterials(on: root)
    }

    private static func addDweBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDweBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDweBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRunInShedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDweStems(on root: SCNNode) {
        if root.childNode(withName: "htDweStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDweStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRunInShedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDweLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDweLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDweLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRunInShedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDweBees(on root: SCNNode) {
        if root.childNode(withName: "htDweBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDweBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRunInShedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDweDew(on root: SCNNode) {
        if root.childNode(withName: "htDweDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDweDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRunInShedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDweGrass(on root: SCNNode) {
        if root.childNode(withName: "htDweGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDweGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRunInShedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDweButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDweButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDweButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRunInShedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDweStone(on root: SCNNode) {
        if root.childNode(withName: "htDweStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDweStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRunInShedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDweSoil(on root: SCNNode) {
        if root.childNode(withName: "htDweSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDweSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRunInShedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDweCloth(on root: SCNNode) {
        if root.childNode(withName: "htDweCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDweCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRunInShedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDweBase(on root: SCNNode) {
        if root.childNode(withName: "htDweBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDweBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRunInShedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDweShadow(on root: SCNNode) {
        if root.childNode(withName: "htDweShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDweShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRunInShedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRunInShedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
