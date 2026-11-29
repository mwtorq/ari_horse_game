import SceneKit
import UIKit

/// Soft HT SoftRodGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIIBlooms(on: root)
        addKIIStems(on: root)
        addKIILeaves(on: root)
        addKIIBees(on: root)
        addKIIDew(on: root)
        addKIIGrass(on: root)
        addKIIButterfly(on: root)
        addKIIStone(on: root)
        addKIISoil(on: root)
        addKIICloth(on: root)
        addKIIBase(on: root)
        addKIIShadow(on: root)
        polishSoftRodGoldBarnMossCrestMaterials(on: root)
    }

    private static func addKIIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIIStems(on root: SCNNode) {
        if root.childNode(withName: "htKIIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIIBees(on root: SCNNode) {
        if root.childNode(withName: "htKIIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIIDew(on root: SCNNode) {
        if root.childNode(withName: "htKIIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIIStone(on root: SCNNode) {
        if root.childNode(withName: "htKIIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIISoil(on root: SCNNode) {
        if root.childNode(withName: "htKIISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIICloth(on root: SCNNode) {
        if root.childNode(withName: "htKIICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIIBase(on root: SCNNode) {
        if root.childNode(withName: "htKIIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
