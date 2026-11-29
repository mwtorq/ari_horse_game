import SceneKit
import UIKit

/// Soft HT SoftFoalHalterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoalHalterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZCBlooms(on: root)
        addFZCStems(on: root)
        addFZCLeaves(on: root)
        addFZCBees(on: root)
        addFZCDew(on: root)
        addFZCGrass(on: root)
        addFZCButterfly(on: root)
        addFZCStone(on: root)
        addFZCSoil(on: root)
        addFZCCloth(on: root)
        addFZCBase(on: root)
        addFZCShadow(on: root)
        polishSoftFoalHalterBarnMossCrestMaterials(on: root)
    }

    private static func addFZCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoalHalterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZCStems(on root: SCNNode) {
        if root.childNode(withName: "htFZCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoalHalterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoalHalterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZCBees(on root: SCNNode) {
        if root.childNode(withName: "htFZCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoalHalterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZCDew(on root: SCNNode) {
        if root.childNode(withName: "htFZCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoalHalterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoalHalterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoalHalterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZCStone(on root: SCNNode) {
        if root.childNode(withName: "htFZCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoalHalterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFoalHalterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFoalHalterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZCBase(on root: SCNNode) {
        if root.childNode(withName: "htFZCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFoalHalterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFoalHalterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoalHalterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
