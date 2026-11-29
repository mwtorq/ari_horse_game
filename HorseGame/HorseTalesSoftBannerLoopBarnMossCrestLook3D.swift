import SceneKit
import UIKit

/// Soft HT SoftBannerLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUUBlooms(on: root)
        addIUUStems(on: root)
        addIUULeaves(on: root)
        addIUUBees(on: root)
        addIUUDew(on: root)
        addIUUGrass(on: root)
        addIUUButterfly(on: root)
        addIUUStone(on: root)
        addIUUSoil(on: root)
        addIUUCloth(on: root)
        addIUUBase(on: root)
        addIUUShadow(on: root)
        polishSoftBannerLoopBarnMossCrestMaterials(on: root)
    }

    private static func addIUUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUUStems(on root: SCNNode) {
        if root.childNode(withName: "htIUUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUUBees(on root: SCNNode) {
        if root.childNode(withName: "htIUUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUUDew(on root: SCNNode) {
        if root.childNode(withName: "htIUUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUUStone(on root: SCNNode) {
        if root.childNode(withName: "htIUUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBannerLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBannerLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUUBase(on root: SCNNode) {
        if root.childNode(withName: "htIUUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBannerLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBannerLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
