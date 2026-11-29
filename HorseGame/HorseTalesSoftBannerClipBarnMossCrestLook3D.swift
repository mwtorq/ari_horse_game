import SceneKit
import UIKit

/// Soft HT SoftBannerClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUTBlooms(on: root)
        addIUTStems(on: root)
        addIUTLeaves(on: root)
        addIUTBees(on: root)
        addIUTDew(on: root)
        addIUTGrass(on: root)
        addIUTButterfly(on: root)
        addIUTStone(on: root)
        addIUTSoil(on: root)
        addIUTCloth(on: root)
        addIUTBase(on: root)
        addIUTShadow(on: root)
        polishSoftBannerClipBarnMossCrestMaterials(on: root)
    }

    private static func addIUTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUTStems(on root: SCNNode) {
        if root.childNode(withName: "htIUTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUTBees(on root: SCNNode) {
        if root.childNode(withName: "htIUTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUTDew(on root: SCNNode) {
        if root.childNode(withName: "htIUTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUTGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUTStone(on root: SCNNode) {
        if root.childNode(withName: "htIUTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUTSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBannerClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUTCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBannerClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUTBase(on root: SCNNode) {
        if root.childNode(withName: "htIUTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBannerClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUTShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBannerClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
