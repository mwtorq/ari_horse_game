import SceneKit
import UIKit

/// Soft HT SoftBannerLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUFBlooms(on: root)
        addIUFStems(on: root)
        addIUFLeaves(on: root)
        addIUFBees(on: root)
        addIUFDew(on: root)
        addIUFGrass(on: root)
        addIUFButterfly(on: root)
        addIUFStone(on: root)
        addIUFSoil(on: root)
        addIUFCloth(on: root)
        addIUFBase(on: root)
        addIUFShadow(on: root)
        polishSoftBannerLabelMossCrestMaterials(on: root)
    }

    private static func addIUFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUFStems(on root: SCNNode) {
        if root.childNode(withName: "htIUFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUFBees(on root: SCNNode) {
        if root.childNode(withName: "htIUFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUFDew(on root: SCNNode) {
        if root.childNode(withName: "htIUFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUFStone(on root: SCNNode) {
        if root.childNode(withName: "htIUFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBannerLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBannerLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUFBase(on root: SCNNode) {
        if root.childNode(withName: "htIUFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBannerLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBannerLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
