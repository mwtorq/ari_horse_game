import SceneKit
import UIKit

/// Soft HT SoftShirtPlacketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtPlacketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKDBlooms(on: root)
        addIKDStems(on: root)
        addIKDLeaves(on: root)
        addIKDBees(on: root)
        addIKDDew(on: root)
        addIKDGrass(on: root)
        addIKDButterfly(on: root)
        addIKDStone(on: root)
        addIKDSoil(on: root)
        addIKDCloth(on: root)
        addIKDBase(on: root)
        addIKDShadow(on: root)
        polishSoftShirtPlacketMossCrestMaterials(on: root)
    }

    private static func addIKDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtPlacketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKDStems(on root: SCNNode) {
        if root.childNode(withName: "htIKDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtPlacketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtPlacketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKDBees(on root: SCNNode) {
        if root.childNode(withName: "htIKDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtPlacketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKDDew(on root: SCNNode) {
        if root.childNode(withName: "htIKDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtPlacketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtPlacketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtPlacketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKDStone(on root: SCNNode) {
        if root.childNode(withName: "htIKDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtPlacketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShirtPlacketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShirtPlacketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKDBase(on root: SCNNode) {
        if root.childNode(withName: "htIKDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShirtPlacketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShirtPlacketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtPlacketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
