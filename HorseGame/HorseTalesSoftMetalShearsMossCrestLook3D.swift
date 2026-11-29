import SceneKit
import UIKit

/// Soft HT SoftMetalShearsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMetalShearsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEGBlooms(on: root)
        addCEGStems(on: root)
        addCEGLeaves(on: root)
        addCEGBees(on: root)
        addCEGDew(on: root)
        addCEGGrass(on: root)
        addCEGButterfly(on: root)
        addCEGStone(on: root)
        addCEGSoil(on: root)
        addCEGCloth(on: root)
        addCEGBase(on: root)
        addCEGShadow(on: root)
        polishSoftMetalShearsMossCrestMaterials(on: root)
    }

    private static func addCEGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMetalShearsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEGStems(on root: SCNNode) {
        if root.childNode(withName: "htCEGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMetalShearsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMetalShearsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEGBees(on root: SCNNode) {
        if root.childNode(withName: "htCEGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMetalShearsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEGDew(on root: SCNNode) {
        if root.childNode(withName: "htCEGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMetalShearsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMetalShearsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMetalShearsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEGStone(on root: SCNNode) {
        if root.childNode(withName: "htCEGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMetalShearsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMetalShearsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMetalShearsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEGBase(on root: SCNNode) {
        if root.childNode(withName: "htCEGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMetalShearsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMetalShearsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMetalShearsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
