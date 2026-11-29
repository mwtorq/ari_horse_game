import SceneKit
import UIKit

/// Soft HT SoftGirthFleeceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthFleeceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVGBlooms(on: root)
        addHVGStems(on: root)
        addHVGLeaves(on: root)
        addHVGBees(on: root)
        addHVGDew(on: root)
        addHVGGrass(on: root)
        addHVGButterfly(on: root)
        addHVGStone(on: root)
        addHVGSoil(on: root)
        addHVGCloth(on: root)
        addHVGBase(on: root)
        addHVGShadow(on: root)
        polishSoftGirthFleeceMossCrestMaterials(on: root)
    }

    private static func addHVGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthFleeceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVGStems(on root: SCNNode) {
        if root.childNode(withName: "htHVGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthFleeceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthFleeceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVGBees(on root: SCNNode) {
        if root.childNode(withName: "htHVGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthFleeceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVGDew(on root: SCNNode) {
        if root.childNode(withName: "htHVGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthFleeceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthFleeceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthFleeceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVGStone(on root: SCNNode) {
        if root.childNode(withName: "htHVGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthFleeceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGirthFleeceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGirthFleeceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVGBase(on root: SCNNode) {
        if root.childNode(withName: "htHVGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGirthFleeceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGirthFleeceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthFleeceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
