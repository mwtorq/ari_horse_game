import SceneKit
import UIKit

/// Soft HT SoftSpongeShowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpongeShowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAPBlooms(on: root)
        addGAPStems(on: root)
        addGAPLeaves(on: root)
        addGAPBees(on: root)
        addGAPDew(on: root)
        addGAPGrass(on: root)
        addGAPButterfly(on: root)
        addGAPStone(on: root)
        addGAPSoil(on: root)
        addGAPCloth(on: root)
        addGAPBase(on: root)
        addGAPShadow(on: root)
        polishSoftSpongeShowBarnMossCrestMaterials(on: root)
    }

    private static func addGAPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpongeShowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAPStems(on root: SCNNode) {
        if root.childNode(withName: "htGAPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpongeShowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpongeShowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAPBees(on root: SCNNode) {
        if root.childNode(withName: "htGAPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpongeShowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAPDew(on root: SCNNode) {
        if root.childNode(withName: "htGAPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpongeShowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpongeShowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpongeShowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAPStone(on root: SCNNode) {
        if root.childNode(withName: "htGAPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpongeShowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGAPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpongeShowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGAPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpongeShowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAPBase(on root: SCNNode) {
        if root.childNode(withName: "htGAPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpongeShowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpongeShowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpongeShowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
