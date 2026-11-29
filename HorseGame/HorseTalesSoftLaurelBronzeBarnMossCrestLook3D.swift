import SceneKit
import UIKit

/// Soft HT SoftLaurelBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDQBlooms(on: root)
        addJDQStems(on: root)
        addJDQLeaves(on: root)
        addJDQBees(on: root)
        addJDQDew(on: root)
        addJDQGrass(on: root)
        addJDQButterfly(on: root)
        addJDQStone(on: root)
        addJDQSoil(on: root)
        addJDQCloth(on: root)
        addJDQBase(on: root)
        addJDQShadow(on: root)
        polishSoftLaurelBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJDQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDQStems(on root: SCNNode) {
        if root.childNode(withName: "htJDQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDQBees(on root: SCNNode) {
        if root.childNode(withName: "htJDQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDQDew(on root: SCNNode) {
        if root.childNode(withName: "htJDQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDQStone(on root: SCNNode) {
        if root.childNode(withName: "htJDQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLaurelBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLaurelBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDQBase(on root: SCNNode) {
        if root.childNode(withName: "htJDQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLaurelBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLaurelBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
