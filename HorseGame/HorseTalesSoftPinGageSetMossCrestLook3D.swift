import SceneKit
import UIKit

/// Soft HT SoftPinGageSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPinGageSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGDBlooms(on: root)
        addEGDStems(on: root)
        addEGDLeaves(on: root)
        addEGDBees(on: root)
        addEGDDew(on: root)
        addEGDGrass(on: root)
        addEGDButterfly(on: root)
        addEGDStone(on: root)
        addEGDSoil(on: root)
        addEGDCloth(on: root)
        addEGDBase(on: root)
        addEGDShadow(on: root)
        polishSoftPinGageSetMossCrestMaterials(on: root)
    }

    private static func addEGDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPinGageSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGDStems(on root: SCNNode) {
        if root.childNode(withName: "htEGDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPinGageSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPinGageSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGDBees(on root: SCNNode) {
        if root.childNode(withName: "htEGDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPinGageSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGDDew(on root: SCNNode) {
        if root.childNode(withName: "htEGDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPinGageSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPinGageSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPinGageSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGDStone(on root: SCNNode) {
        if root.childNode(withName: "htEGDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPinGageSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPinGageSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPinGageSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGDBase(on root: SCNNode) {
        if root.childNode(withName: "htEGDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPinGageSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPinGageSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPinGageSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
