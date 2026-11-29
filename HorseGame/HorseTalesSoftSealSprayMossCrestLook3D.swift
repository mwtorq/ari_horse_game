import SceneKit
import UIKit

/// Soft HT SoftSealSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKCBlooms(on: root)
        addJKCStems(on: root)
        addJKCLeaves(on: root)
        addJKCBees(on: root)
        addJKCDew(on: root)
        addJKCGrass(on: root)
        addJKCButterfly(on: root)
        addJKCStone(on: root)
        addJKCSoil(on: root)
        addJKCCloth(on: root)
        addJKCBase(on: root)
        addJKCShadow(on: root)
        polishSoftSealSprayMossCrestMaterials(on: root)
    }

    private static func addJKCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKCStems(on root: SCNNode) {
        if root.childNode(withName: "htJKCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKCBees(on root: SCNNode) {
        if root.childNode(withName: "htJKCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKCDew(on root: SCNNode) {
        if root.childNode(withName: "htJKCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKCStone(on root: SCNNode) {
        if root.childNode(withName: "htJKCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKCBase(on root: SCNNode) {
        if root.childNode(withName: "htJKCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
