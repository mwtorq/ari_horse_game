import SceneKit
import UIKit

/// Soft HT SoftBannerRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITTBlooms(on: root)
        addITTStems(on: root)
        addITTLeaves(on: root)
        addITTBees(on: root)
        addITTDew(on: root)
        addITTGrass(on: root)
        addITTButterfly(on: root)
        addITTStone(on: root)
        addITTSoil(on: root)
        addITTCloth(on: root)
        addITTBase(on: root)
        addITTShadow(on: root)
        polishSoftBannerRedBarnMossCrestMaterials(on: root)
    }

    private static func addITTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITTStems(on root: SCNNode) {
        if root.childNode(withName: "htITTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITTBees(on root: SCNNode) {
        if root.childNode(withName: "htITTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITTDew(on root: SCNNode) {
        if root.childNode(withName: "htITTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITTGrass(on root: SCNNode) {
        if root.childNode(withName: "htITTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITTStone(on root: SCNNode) {
        if root.childNode(withName: "htITTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITTSoil(on root: SCNNode) {
        if root.childNode(withName: "htITTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITTCloth(on root: SCNNode) {
        if root.childNode(withName: "htITTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITTBase(on root: SCNNode) {
        if root.childNode(withName: "htITTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITTShadow(on root: SCNNode) {
        if root.childNode(withName: "htITTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
