import SceneKit
import UIKit

/// Soft HT SoftBannerOrangeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerOrangeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITZBlooms(on: root)
        addITZStems(on: root)
        addITZLeaves(on: root)
        addITZBees(on: root)
        addITZDew(on: root)
        addITZGrass(on: root)
        addITZButterfly(on: root)
        addITZStone(on: root)
        addITZSoil(on: root)
        addITZCloth(on: root)
        addITZBase(on: root)
        addITZShadow(on: root)
        polishSoftBannerOrangeMossCrestMaterials(on: root)
    }

    private static func addITZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerOrangeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITZStems(on root: SCNNode) {
        if root.childNode(withName: "htITZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerOrangeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerOrangeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITZBees(on root: SCNNode) {
        if root.childNode(withName: "htITZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerOrangeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITZDew(on root: SCNNode) {
        if root.childNode(withName: "htITZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerOrangeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITZGrass(on root: SCNNode) {
        if root.childNode(withName: "htITZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerOrangeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerOrangeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITZStone(on root: SCNNode) {
        if root.childNode(withName: "htITZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerOrangeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITZSoil(on root: SCNNode) {
        if root.childNode(withName: "htITZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBannerOrangeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITZCloth(on root: SCNNode) {
        if root.childNode(withName: "htITZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBannerOrangeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITZBase(on root: SCNNode) {
        if root.childNode(withName: "htITZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBannerOrangeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITZShadow(on root: SCNNode) {
        if root.childNode(withName: "htITZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBannerOrangeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerOrangeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
