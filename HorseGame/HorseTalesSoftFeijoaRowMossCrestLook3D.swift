import SceneKit
import UIKit

/// Soft HT SoftFeijoaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeijoaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANHBlooms(on: root)
        addANHStems(on: root)
        addANHLeaves(on: root)
        addANHBees(on: root)
        addANHDew(on: root)
        addANHGrass(on: root)
        addANHButterfly(on: root)
        addANHStone(on: root)
        addANHSoil(on: root)
        addANHCloth(on: root)
        addANHBase(on: root)
        addANHShadow(on: root)
        polishSoftFeijoaRowMossCrestMaterials(on: root)
    }

    private static func addANHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANHBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeijoaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANHStems(on root: SCNNode) {
        if root.childNode(withName: "htANHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANHStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeijoaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANHLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeijoaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANHBees(on root: SCNNode) {
        if root.childNode(withName: "htANHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANHBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeijoaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANHDew(on root: SCNNode) {
        if root.childNode(withName: "htANHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANHDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeijoaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANHGrass(on root: SCNNode) {
        if root.childNode(withName: "htANHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANHGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeijoaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANHButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeijoaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANHStone(on root: SCNNode) {
        if root.childNode(withName: "htANHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANHStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeijoaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANHSoil(on root: SCNNode) {
        if root.childNode(withName: "htANHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANHSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeijoaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANHCloth(on root: SCNNode) {
        if root.childNode(withName: "htANHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANHCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeijoaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANHBase(on root: SCNNode) {
        if root.childNode(withName: "htANHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANHBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeijoaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANHShadow(on root: SCNNode) {
        if root.childNode(withName: "htANHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANHShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeijoaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeijoaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
