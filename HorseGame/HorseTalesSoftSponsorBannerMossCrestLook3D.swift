import SceneKit
import UIKit

/// Soft HT SoftSponsorBannerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSponsorBannerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJFBlooms(on: root)
        addGJFStems(on: root)
        addGJFLeaves(on: root)
        addGJFBees(on: root)
        addGJFDew(on: root)
        addGJFGrass(on: root)
        addGJFButterfly(on: root)
        addGJFStone(on: root)
        addGJFSoil(on: root)
        addGJFCloth(on: root)
        addGJFBase(on: root)
        addGJFShadow(on: root)
        polishSoftSponsorBannerMossCrestMaterials(on: root)
    }

    private static func addGJFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSponsorBannerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJFStems(on root: SCNNode) {
        if root.childNode(withName: "htGJFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSponsorBannerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSponsorBannerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJFBees(on root: SCNNode) {
        if root.childNode(withName: "htGJFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSponsorBannerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJFDew(on root: SCNNode) {
        if root.childNode(withName: "htGJFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSponsorBannerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSponsorBannerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSponsorBannerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJFStone(on root: SCNNode) {
        if root.childNode(withName: "htGJFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSponsorBannerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSponsorBannerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSponsorBannerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJFBase(on root: SCNNode) {
        if root.childNode(withName: "htGJFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSponsorBannerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSponsorBannerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSponsorBannerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
