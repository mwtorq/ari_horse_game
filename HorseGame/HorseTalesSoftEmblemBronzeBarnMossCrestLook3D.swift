import SceneKit
import UIKit

/// Soft HT SoftEmblemBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTQBlooms(on: root)
        addJTQStems(on: root)
        addJTQLeaves(on: root)
        addJTQBees(on: root)
        addJTQDew(on: root)
        addJTQGrass(on: root)
        addJTQButterfly(on: root)
        addJTQStone(on: root)
        addJTQSoil(on: root)
        addJTQCloth(on: root)
        addJTQBase(on: root)
        addJTQShadow(on: root)
        polishSoftEmblemBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJTQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTQStems(on root: SCNNode) {
        if root.childNode(withName: "htJTQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTQBees(on root: SCNNode) {
        if root.childNode(withName: "htJTQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTQDew(on root: SCNNode) {
        if root.childNode(withName: "htJTQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTQStone(on root: SCNNode) {
        if root.childNode(withName: "htJTQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmblemBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmblemBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTQBase(on root: SCNNode) {
        if root.childNode(withName: "htJTQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmblemBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmblemBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
