import SceneKit
import UIKit

/// Soft HT SoftHayFlakeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayFlakeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPGBlooms(on: root)
        addFPGStems(on: root)
        addFPGLeaves(on: root)
        addFPGBees(on: root)
        addFPGDew(on: root)
        addFPGGrass(on: root)
        addFPGButterfly(on: root)
        addFPGStone(on: root)
        addFPGSoil(on: root)
        addFPGCloth(on: root)
        addFPGBase(on: root)
        addFPGShadow(on: root)
        polishSoftHayFlakeBarnMossCrestMaterials(on: root)
    }

    private static func addFPGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayFlakeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPGStems(on root: SCNNode) {
        if root.childNode(withName: "htFPGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayFlakeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayFlakeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPGBees(on root: SCNNode) {
        if root.childNode(withName: "htFPGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayFlakeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPGDew(on root: SCNNode) {
        if root.childNode(withName: "htFPGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayFlakeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayFlakeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayFlakeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPGStone(on root: SCNNode) {
        if root.childNode(withName: "htFPGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayFlakeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayFlakeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayFlakeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPGBase(on root: SCNNode) {
        if root.childNode(withName: "htFPGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayFlakeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayFlakeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayFlakeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
