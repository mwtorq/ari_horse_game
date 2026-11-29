import SceneKit
import UIKit

/// Soft HT SoftCubanelleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCubanelleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCueBlooms(on: root)
        addCueStems(on: root)
        addCueLeaves(on: root)
        addCueBees(on: root)
        addCueDew(on: root)
        addCueGrass(on: root)
        addCueButterfly(on: root)
        addCueStone(on: root)
        addCueSoil(on: root)
        addCueCloth(on: root)
        addCueBase(on: root)
        addCueShadow(on: root)
        polishSoftCubanelleCrestMaterials(on: root)
    }

    private static func addCueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCueBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCubanelleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCueStems(on root: SCNNode) {
        if root.childNode(withName: "htCueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCueStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCubanelleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCueLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCubanelleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCueBees(on root: SCNNode) {
        if root.childNode(withName: "htCueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCueBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCubanelleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCueDew(on root: SCNNode) {
        if root.childNode(withName: "htCueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCueDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCubanelleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCueGrass(on root: SCNNode) {
        if root.childNode(withName: "htCueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCueGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCubanelleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCueButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCubanelleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCueStone(on root: SCNNode) {
        if root.childNode(withName: "htCueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCueStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCubanelleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCueSoil(on root: SCNNode) {
        if root.childNode(withName: "htCueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCueSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCubanelleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCueCloth(on root: SCNNode) {
        if root.childNode(withName: "htCueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCueCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCubanelleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCueBase(on root: SCNNode) {
        if root.childNode(withName: "htCueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCueBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCubanelleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCueShadow(on root: SCNNode) {
        if root.childNode(withName: "htCueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCueShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCubanelleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCubanelleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
