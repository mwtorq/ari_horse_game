import SceneKit
import UIKit

/// Soft HT SoftFrenchTugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrenchTugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYGBlooms(on: root)
        addBYGStems(on: root)
        addBYGLeaves(on: root)
        addBYGBees(on: root)
        addBYGDew(on: root)
        addBYGGrass(on: root)
        addBYGButterfly(on: root)
        addBYGStone(on: root)
        addBYGSoil(on: root)
        addBYGCloth(on: root)
        addBYGBase(on: root)
        addBYGShadow(on: root)
        polishSoftFrenchTugMossCrestMaterials(on: root)
    }

    private static func addBYGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrenchTugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYGStems(on root: SCNNode) {
        if root.childNode(withName: "htBYGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrenchTugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrenchTugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYGBees(on root: SCNNode) {
        if root.childNode(withName: "htBYGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrenchTugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYGDew(on root: SCNNode) {
        if root.childNode(withName: "htBYGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrenchTugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrenchTugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrenchTugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYGStone(on root: SCNNode) {
        if root.childNode(withName: "htBYGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrenchTugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrenchTugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrenchTugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYGBase(on root: SCNNode) {
        if root.childNode(withName: "htBYGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrenchTugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrenchTugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrenchTugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
