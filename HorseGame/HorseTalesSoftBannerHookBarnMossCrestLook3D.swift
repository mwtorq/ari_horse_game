import SceneKit
import UIKit

/// Soft HT SoftBannerHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUABlooms(on: root)
        addIUAStems(on: root)
        addIUALeaves(on: root)
        addIUABees(on: root)
        addIUADew(on: root)
        addIUAGrass(on: root)
        addIUAButterfly(on: root)
        addIUAStone(on: root)
        addIUASoil(on: root)
        addIUACloth(on: root)
        addIUABase(on: root)
        addIUAShadow(on: root)
        polishSoftBannerHookBarnMossCrestMaterials(on: root)
    }

    private static func addIUABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUAStems(on root: SCNNode) {
        if root.childNode(withName: "htIUAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUABees(on root: SCNNode) {
        if root.childNode(withName: "htIUABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUADew(on root: SCNNode) {
        if root.childNode(withName: "htIUADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUAStone(on root: SCNNode) {
        if root.childNode(withName: "htIUAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUASoil(on root: SCNNode) {
        if root.childNode(withName: "htIUASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBannerHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUACloth(on root: SCNNode) {
        if root.childNode(withName: "htIUACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBannerHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUABase(on root: SCNNode) {
        if root.childNode(withName: "htIUABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBannerHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBannerHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
