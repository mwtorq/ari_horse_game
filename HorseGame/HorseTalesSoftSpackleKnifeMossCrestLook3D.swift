import SceneKit
import UIKit

/// Soft HT SoftSpackleKnifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpackleKnifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGDBlooms(on: root)
        addDGDStems(on: root)
        addDGDLeaves(on: root)
        addDGDBees(on: root)
        addDGDDew(on: root)
        addDGDGrass(on: root)
        addDGDButterfly(on: root)
        addDGDStone(on: root)
        addDGDSoil(on: root)
        addDGDCloth(on: root)
        addDGDBase(on: root)
        addDGDShadow(on: root)
        polishSoftSpackleKnifeMossCrestMaterials(on: root)
    }

    private static func addDGDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpackleKnifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGDStems(on root: SCNNode) {
        if root.childNode(withName: "htDGDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpackleKnifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpackleKnifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGDBees(on root: SCNNode) {
        if root.childNode(withName: "htDGDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpackleKnifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGDDew(on root: SCNNode) {
        if root.childNode(withName: "htDGDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpackleKnifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpackleKnifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpackleKnifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGDStone(on root: SCNNode) {
        if root.childNode(withName: "htDGDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpackleKnifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpackleKnifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpackleKnifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGDBase(on root: SCNNode) {
        if root.childNode(withName: "htDGDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpackleKnifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpackleKnifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpackleKnifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
