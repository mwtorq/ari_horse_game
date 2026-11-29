import SceneKit
import UIKit

/// Soft HT SoftBannerClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUDBlooms(on: root)
        addIUDStems(on: root)
        addIUDLeaves(on: root)
        addIUDBees(on: root)
        addIUDDew(on: root)
        addIUDGrass(on: root)
        addIUDButterfly(on: root)
        addIUDStone(on: root)
        addIUDSoil(on: root)
        addIUDCloth(on: root)
        addIUDBase(on: root)
        addIUDShadow(on: root)
        polishSoftBannerClothMossCrestMaterials(on: root)
    }

    private static func addIUDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUDStems(on root: SCNNode) {
        if root.childNode(withName: "htIUDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUDBees(on root: SCNNode) {
        if root.childNode(withName: "htIUDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUDDew(on root: SCNNode) {
        if root.childNode(withName: "htIUDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUDStone(on root: SCNNode) {
        if root.childNode(withName: "htIUDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUDBase(on root: SCNNode) {
        if root.childNode(withName: "htIUDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
