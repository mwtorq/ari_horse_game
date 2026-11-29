import SceneKit
import UIKit

/// Soft HT SoftFlagFoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagFoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXDBlooms(on: root)
        addIXDStems(on: root)
        addIXDLeaves(on: root)
        addIXDBees(on: root)
        addIXDDew(on: root)
        addIXDGrass(on: root)
        addIXDButterfly(on: root)
        addIXDStone(on: root)
        addIXDSoil(on: root)
        addIXDCloth(on: root)
        addIXDBase(on: root)
        addIXDShadow(on: root)
        polishSoftFlagFoldBarnMossCrestMaterials(on: root)
    }

    private static func addIXDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagFoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXDStems(on root: SCNNode) {
        if root.childNode(withName: "htIXDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagFoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagFoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXDBees(on root: SCNNode) {
        if root.childNode(withName: "htIXDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagFoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXDDew(on root: SCNNode) {
        if root.childNode(withName: "htIXDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagFoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagFoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagFoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXDStone(on root: SCNNode) {
        if root.childNode(withName: "htIXDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagFoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlagFoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlagFoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXDBase(on root: SCNNode) {
        if root.childNode(withName: "htIXDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlagFoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlagFoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagFoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
