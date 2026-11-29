import SceneKit
import UIKit

/// Soft HT SoftSaluteSpotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaluteSpotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBADBlooms(on: root)
        addBADStems(on: root)
        addBADLeaves(on: root)
        addBADBees(on: root)
        addBADDew(on: root)
        addBADGrass(on: root)
        addBADButterfly(on: root)
        addBADStone(on: root)
        addBADSoil(on: root)
        addBADCloth(on: root)
        addBADBase(on: root)
        addBADShadow(on: root)
        polishSoftSaluteSpotMossCrestMaterials(on: root)
    }

    private static func addBADBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBADBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBADBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaluteSpotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBADStems(on root: SCNNode) {
        if root.childNode(withName: "htBADStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBADStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaluteSpotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBADLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBADLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBADLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaluteSpotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBADBees(on root: SCNNode) {
        if root.childNode(withName: "htBADBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBADBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaluteSpotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBADDew(on root: SCNNode) {
        if root.childNode(withName: "htBADDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBADDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaluteSpotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBADGrass(on root: SCNNode) {
        if root.childNode(withName: "htBADGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBADGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaluteSpotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBADButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBADButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBADButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaluteSpotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBADStone(on root: SCNNode) {
        if root.childNode(withName: "htBADStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBADStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaluteSpotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBADSoil(on root: SCNNode) {
        if root.childNode(withName: "htBADSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBADSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaluteSpotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBADCloth(on root: SCNNode) {
        if root.childNode(withName: "htBADCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBADCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaluteSpotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBADBase(on root: SCNNode) {
        if root.childNode(withName: "htBADBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBADBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaluteSpotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBADShadow(on root: SCNNode) {
        if root.childNode(withName: "htBADShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBADShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaluteSpotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaluteSpotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
