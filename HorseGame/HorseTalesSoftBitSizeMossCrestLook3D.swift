import SceneKit
import UIKit

/// Soft HT SoftBitSizeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitSizeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEDBlooms(on: root)
        addBEDStems(on: root)
        addBEDLeaves(on: root)
        addBEDBees(on: root)
        addBEDDew(on: root)
        addBEDGrass(on: root)
        addBEDButterfly(on: root)
        addBEDStone(on: root)
        addBEDSoil(on: root)
        addBEDCloth(on: root)
        addBEDBase(on: root)
        addBEDShadow(on: root)
        polishSoftBitSizeMossCrestMaterials(on: root)
    }

    private static func addBEDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitSizeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEDStems(on root: SCNNode) {
        if root.childNode(withName: "htBEDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitSizeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitSizeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEDBees(on root: SCNNode) {
        if root.childNode(withName: "htBEDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitSizeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEDDew(on root: SCNNode) {
        if root.childNode(withName: "htBEDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitSizeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitSizeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitSizeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEDStone(on root: SCNNode) {
        if root.childNode(withName: "htBEDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitSizeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitSizeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitSizeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEDBase(on root: SCNNode) {
        if root.childNode(withName: "htBEDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitSizeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitSizeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitSizeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
