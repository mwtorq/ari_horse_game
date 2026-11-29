import SceneKit
import UIKit

/// Soft HT SoftBadgeLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNDBlooms(on: root)
        addJNDStems(on: root)
        addJNDLeaves(on: root)
        addJNDBees(on: root)
        addJNDDew(on: root)
        addJNDGrass(on: root)
        addJNDButterfly(on: root)
        addJNDStone(on: root)
        addJNDSoil(on: root)
        addJNDCloth(on: root)
        addJNDBase(on: root)
        addJNDShadow(on: root)
        polishSoftBadgeLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJNDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNDStems(on root: SCNNode) {
        if root.childNode(withName: "htJNDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNDBees(on root: SCNNode) {
        if root.childNode(withName: "htJNDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNDDew(on root: SCNNode) {
        if root.childNode(withName: "htJNDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNDStone(on root: SCNNode) {
        if root.childNode(withName: "htJNDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBadgeLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBadgeLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNDBase(on root: SCNNode) {
        if root.childNode(withName: "htJNDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBadgeLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBadgeLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
