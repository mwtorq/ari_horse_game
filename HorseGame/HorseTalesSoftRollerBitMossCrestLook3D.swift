import SceneKit
import UIKit

/// Soft HT SoftRollerBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollerBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXDBlooms(on: root)
        addAXDStems(on: root)
        addAXDLeaves(on: root)
        addAXDBees(on: root)
        addAXDDew(on: root)
        addAXDGrass(on: root)
        addAXDButterfly(on: root)
        addAXDStone(on: root)
        addAXDSoil(on: root)
        addAXDCloth(on: root)
        addAXDBase(on: root)
        addAXDShadow(on: root)
        polishSoftRollerBitMossCrestMaterials(on: root)
    }

    private static func addAXDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollerBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXDStems(on root: SCNNode) {
        if root.childNode(withName: "htAXDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollerBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollerBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXDBees(on root: SCNNode) {
        if root.childNode(withName: "htAXDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollerBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXDDew(on root: SCNNode) {
        if root.childNode(withName: "htAXDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollerBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollerBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollerBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXDStone(on root: SCNNode) {
        if root.childNode(withName: "htAXDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollerBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollerBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollerBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXDBase(on root: SCNNode) {
        if root.childNode(withName: "htAXDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollerBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollerBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollerBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
