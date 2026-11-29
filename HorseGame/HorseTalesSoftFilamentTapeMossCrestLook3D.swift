import SceneKit
import UIKit

/// Soft HT SoftFilamentTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFilamentTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHDBlooms(on: root)
        addDHDStems(on: root)
        addDHDLeaves(on: root)
        addDHDBees(on: root)
        addDHDDew(on: root)
        addDHDGrass(on: root)
        addDHDButterfly(on: root)
        addDHDStone(on: root)
        addDHDSoil(on: root)
        addDHDCloth(on: root)
        addDHDBase(on: root)
        addDHDShadow(on: root)
        polishSoftFilamentTapeMossCrestMaterials(on: root)
    }

    private static func addDHDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHDBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFilamentTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHDStems(on root: SCNNode) {
        if root.childNode(withName: "htDHDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHDStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFilamentTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHDLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFilamentTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHDBees(on root: SCNNode) {
        if root.childNode(withName: "htDHDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHDBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFilamentTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHDDew(on root: SCNNode) {
        if root.childNode(withName: "htDHDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHDDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFilamentTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHDGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFilamentTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHDButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFilamentTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHDStone(on root: SCNNode) {
        if root.childNode(withName: "htDHDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHDStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFilamentTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHDSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFilamentTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHDCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFilamentTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHDBase(on root: SCNNode) {
        if root.childNode(withName: "htDHDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHDBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFilamentTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHDShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFilamentTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFilamentTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
