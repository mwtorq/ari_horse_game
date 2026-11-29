import SceneKit
import UIKit

/// Soft HT SoftHoeWarrenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoeWarrenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMGBlooms(on: root)
        addDMGStems(on: root)
        addDMGLeaves(on: root)
        addDMGBees(on: root)
        addDMGDew(on: root)
        addDMGGrass(on: root)
        addDMGButterfly(on: root)
        addDMGStone(on: root)
        addDMGSoil(on: root)
        addDMGCloth(on: root)
        addDMGBase(on: root)
        addDMGShadow(on: root)
        polishSoftHoeWarrenMossCrestMaterials(on: root)
    }

    private static func addDMGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMGBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoeWarrenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMGStems(on root: SCNNode) {
        if root.childNode(withName: "htDMGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMGStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoeWarrenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMGLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoeWarrenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMGBees(on root: SCNNode) {
        if root.childNode(withName: "htDMGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMGBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoeWarrenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMGDew(on root: SCNNode) {
        if root.childNode(withName: "htDMGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMGDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoeWarrenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMGGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoeWarrenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMGButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoeWarrenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMGStone(on root: SCNNode) {
        if root.childNode(withName: "htDMGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMGStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoeWarrenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMGSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoeWarrenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMGCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoeWarrenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMGBase(on root: SCNNode) {
        if root.childNode(withName: "htDMGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMGBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoeWarrenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMGShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoeWarrenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoeWarrenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
