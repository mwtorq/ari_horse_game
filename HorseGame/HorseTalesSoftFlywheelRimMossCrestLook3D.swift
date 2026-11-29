import SceneKit
import UIKit

/// Soft HT SoftFlywheelRimMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlywheelRimMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCDBlooms(on: root)
        addCCDStems(on: root)
        addCCDLeaves(on: root)
        addCCDBees(on: root)
        addCCDDew(on: root)
        addCCDGrass(on: root)
        addCCDButterfly(on: root)
        addCCDStone(on: root)
        addCCDSoil(on: root)
        addCCDCloth(on: root)
        addCCDBase(on: root)
        addCCDShadow(on: root)
        polishSoftFlywheelRimMossCrestMaterials(on: root)
    }

    private static func addCCDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCDBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlywheelRimMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCDStems(on root: SCNNode) {
        if root.childNode(withName: "htCCDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCDStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlywheelRimMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCDLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlywheelRimMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCDBees(on root: SCNNode) {
        if root.childNode(withName: "htCCDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCDBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlywheelRimMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCDDew(on root: SCNNode) {
        if root.childNode(withName: "htCCDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCDDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlywheelRimMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCDGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlywheelRimMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCDButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlywheelRimMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCDStone(on root: SCNNode) {
        if root.childNode(withName: "htCCDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCDStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlywheelRimMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCDSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlywheelRimMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCDCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlywheelRimMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCDBase(on root: SCNNode) {
        if root.childNode(withName: "htCCDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCDBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlywheelRimMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCDShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlywheelRimMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlywheelRimMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
