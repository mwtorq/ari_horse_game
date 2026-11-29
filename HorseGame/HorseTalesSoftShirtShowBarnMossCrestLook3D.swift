import SceneKit
import UIKit

/// Soft HT SoftShirtShowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtShowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJWBlooms(on: root)
        addIJWStems(on: root)
        addIJWLeaves(on: root)
        addIJWBees(on: root)
        addIJWDew(on: root)
        addIJWGrass(on: root)
        addIJWButterfly(on: root)
        addIJWStone(on: root)
        addIJWSoil(on: root)
        addIJWCloth(on: root)
        addIJWBase(on: root)
        addIJWShadow(on: root)
        polishSoftShirtShowBarnMossCrestMaterials(on: root)
    }

    private static func addIJWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtShowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJWStems(on root: SCNNode) {
        if root.childNode(withName: "htIJWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtShowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtShowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJWBees(on root: SCNNode) {
        if root.childNode(withName: "htIJWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtShowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJWDew(on root: SCNNode) {
        if root.childNode(withName: "htIJWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtShowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtShowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtShowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJWStone(on root: SCNNode) {
        if root.childNode(withName: "htIJWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtShowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtShowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtShowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJWBase(on root: SCNNode) {
        if root.childNode(withName: "htIJWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtShowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtShowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtShowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
