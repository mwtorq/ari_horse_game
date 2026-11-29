import SceneKit
import UIKit

/// Soft HT SoftBannerSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUEBlooms(on: root)
        addIUEStems(on: root)
        addIUELeaves(on: root)
        addIUEBees(on: root)
        addIUEDew(on: root)
        addIUEGrass(on: root)
        addIUEButterfly(on: root)
        addIUEStone(on: root)
        addIUESoil(on: root)
        addIUECloth(on: root)
        addIUEBase(on: root)
        addIUEShadow(on: root)
        polishSoftBannerSprayMossCrestMaterials(on: root)
    }

    private static func addIUEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUEStems(on root: SCNNode) {
        if root.childNode(withName: "htIUEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUEBees(on root: SCNNode) {
        if root.childNode(withName: "htIUEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUEDew(on root: SCNNode) {
        if root.childNode(withName: "htIUEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUEStone(on root: SCNNode) {
        if root.childNode(withName: "htIUEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUESoil(on root: SCNNode) {
        if root.childNode(withName: "htIUESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBannerSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUECloth(on root: SCNNode) {
        if root.childNode(withName: "htIUECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBannerSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUEBase(on root: SCNNode) {
        if root.childNode(withName: "htIUEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBannerSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBannerSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
