import SceneKit
import UIKit

/// Soft HT SoftDrawknifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrawknifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCDBlooms(on: root)
        addDCDStems(on: root)
        addDCDLeaves(on: root)
        addDCDBees(on: root)
        addDCDDew(on: root)
        addDCDGrass(on: root)
        addDCDButterfly(on: root)
        addDCDStone(on: root)
        addDCDSoil(on: root)
        addDCDCloth(on: root)
        addDCDBase(on: root)
        addDCDShadow(on: root)
        polishSoftDrawknifeMossCrestMaterials(on: root)
    }

    private static func addDCDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrawknifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCDStems(on root: SCNNode) {
        if root.childNode(withName: "htDCDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrawknifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrawknifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCDBees(on root: SCNNode) {
        if root.childNode(withName: "htDCDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrawknifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCDDew(on root: SCNNode) {
        if root.childNode(withName: "htDCDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrawknifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrawknifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrawknifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCDStone(on root: SCNNode) {
        if root.childNode(withName: "htDCDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrawknifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrawknifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrawknifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCDBase(on root: SCNNode) {
        if root.childNode(withName: "htDCDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrawknifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrawknifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrawknifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
