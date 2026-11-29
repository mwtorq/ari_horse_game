import SceneKit
import UIKit

/// Soft HT SoftBannerCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUQBlooms(on: root)
        addIUQStems(on: root)
        addIUQLeaves(on: root)
        addIUQBees(on: root)
        addIUQDew(on: root)
        addIUQGrass(on: root)
        addIUQButterfly(on: root)
        addIUQStone(on: root)
        addIUQSoil(on: root)
        addIUQCloth(on: root)
        addIUQBase(on: root)
        addIUQShadow(on: root)
        polishSoftBannerCaseBarnMossCrestMaterials(on: root)
    }

    private static func addIUQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUQStems(on root: SCNNode) {
        if root.childNode(withName: "htIUQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUQBees(on root: SCNNode) {
        if root.childNode(withName: "htIUQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUQDew(on root: SCNNode) {
        if root.childNode(withName: "htIUQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUQStone(on root: SCNNode) {
        if root.childNode(withName: "htIUQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBannerCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBannerCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUQBase(on root: SCNNode) {
        if root.childNode(withName: "htIUQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBannerCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBannerCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
