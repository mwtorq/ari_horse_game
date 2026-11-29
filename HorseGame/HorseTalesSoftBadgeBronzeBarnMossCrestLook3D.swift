import SceneKit
import UIKit

/// Soft HT SoftBadgeBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMGBlooms(on: root)
        addJMGStems(on: root)
        addJMGLeaves(on: root)
        addJMGBees(on: root)
        addJMGDew(on: root)
        addJMGGrass(on: root)
        addJMGButterfly(on: root)
        addJMGStone(on: root)
        addJMGSoil(on: root)
        addJMGCloth(on: root)
        addJMGBase(on: root)
        addJMGShadow(on: root)
        polishSoftBadgeBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJMGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMGStems(on root: SCNNode) {
        if root.childNode(withName: "htJMGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMGBees(on root: SCNNode) {
        if root.childNode(withName: "htJMGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMGDew(on root: SCNNode) {
        if root.childNode(withName: "htJMGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMGStone(on root: SCNNode) {
        if root.childNode(withName: "htJMGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBadgeBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBadgeBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMGBase(on root: SCNNode) {
        if root.childNode(withName: "htJMGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBadgeBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBadgeBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
