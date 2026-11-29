import SceneKit
import UIKit

/// Soft HT SoftBannerHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUNBlooms(on: root)
        addIUNStems(on: root)
        addIUNLeaves(on: root)
        addIUNBees(on: root)
        addIUNDew(on: root)
        addIUNGrass(on: root)
        addIUNButterfly(on: root)
        addIUNStone(on: root)
        addIUNSoil(on: root)
        addIUNCloth(on: root)
        addIUNBase(on: root)
        addIUNShadow(on: root)
        polishSoftBannerHangerMossCrestMaterials(on: root)
    }

    private static func addIUNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUNStems(on root: SCNNode) {
        if root.childNode(withName: "htIUNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUNBees(on root: SCNNode) {
        if root.childNode(withName: "htIUNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUNDew(on root: SCNNode) {
        if root.childNode(withName: "htIUNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUNStone(on root: SCNNode) {
        if root.childNode(withName: "htIUNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUNBase(on root: SCNNode) {
        if root.childNode(withName: "htIUNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
