import SceneKit
import UIKit

/// Soft HT SoftDiplomaCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOGBlooms(on: root)
        addJOGStems(on: root)
        addJOGLeaves(on: root)
        addJOGBees(on: root)
        addJOGDew(on: root)
        addJOGGrass(on: root)
        addJOGButterfly(on: root)
        addJOGStone(on: root)
        addJOGSoil(on: root)
        addJOGCloth(on: root)
        addJOGBase(on: root)
        addJOGShadow(on: root)
        polishSoftDiplomaCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJOGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOGStems(on root: SCNNode) {
        if root.childNode(withName: "htJOGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOGBees(on root: SCNNode) {
        if root.childNode(withName: "htJOGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOGDew(on root: SCNNode) {
        if root.childNode(withName: "htJOGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOGStone(on root: SCNNode) {
        if root.childNode(withName: "htJOGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiplomaCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiplomaCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOGBase(on root: SCNNode) {
        if root.childNode(withName: "htJOGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiplomaCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiplomaCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
