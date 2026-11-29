import SceneKit
import UIKit

/// Soft HT SoftQuickLinkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuickLinkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCORBlooms(on: root)
        addCORStems(on: root)
        addCORLeaves(on: root)
        addCORBees(on: root)
        addCORDew(on: root)
        addCORGrass(on: root)
        addCORButterfly(on: root)
        addCORStone(on: root)
        addCORSoil(on: root)
        addCORCloth(on: root)
        addCORBase(on: root)
        addCORShadow(on: root)
        polishSoftQuickLinkMossCrestMaterials(on: root)
    }

    private static func addCORBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCORBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCORBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuickLinkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCORStems(on root: SCNNode) {
        if root.childNode(withName: "htCORStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCORStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuickLinkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCORLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCORLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCORLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuickLinkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCORBees(on root: SCNNode) {
        if root.childNode(withName: "htCORBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCORBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuickLinkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCORDew(on root: SCNNode) {
        if root.childNode(withName: "htCORDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCORDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuickLinkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCORGrass(on root: SCNNode) {
        if root.childNode(withName: "htCORGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCORGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuickLinkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCORButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCORButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCORButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuickLinkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCORStone(on root: SCNNode) {
        if root.childNode(withName: "htCORStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCORStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuickLinkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCORSoil(on root: SCNNode) {
        if root.childNode(withName: "htCORSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCORSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuickLinkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCORCloth(on root: SCNNode) {
        if root.childNode(withName: "htCORCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCORCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuickLinkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCORBase(on root: SCNNode) {
        if root.childNode(withName: "htCORBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCORBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuickLinkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCORShadow(on root: SCNNode) {
        if root.childNode(withName: "htCORShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCORShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuickLinkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuickLinkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
