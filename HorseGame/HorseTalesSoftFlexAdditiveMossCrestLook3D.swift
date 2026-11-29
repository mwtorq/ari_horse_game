import SceneKit
import UIKit

/// Soft HT SoftFlexAdditiveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlexAdditiveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQGBlooms(on: root)
        addEQGStems(on: root)
        addEQGLeaves(on: root)
        addEQGBees(on: root)
        addEQGDew(on: root)
        addEQGGrass(on: root)
        addEQGButterfly(on: root)
        addEQGStone(on: root)
        addEQGSoil(on: root)
        addEQGCloth(on: root)
        addEQGBase(on: root)
        addEQGShadow(on: root)
        polishSoftFlexAdditiveMossCrestMaterials(on: root)
    }

    private static func addEQGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlexAdditiveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQGStems(on root: SCNNode) {
        if root.childNode(withName: "htEQGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlexAdditiveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlexAdditiveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQGBees(on root: SCNNode) {
        if root.childNode(withName: "htEQGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlexAdditiveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQGDew(on root: SCNNode) {
        if root.childNode(withName: "htEQGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlexAdditiveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlexAdditiveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlexAdditiveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQGStone(on root: SCNNode) {
        if root.childNode(withName: "htEQGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlexAdditiveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlexAdditiveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlexAdditiveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQGBase(on root: SCNNode) {
        if root.childNode(withName: "htEQGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlexAdditiveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlexAdditiveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlexAdditiveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
