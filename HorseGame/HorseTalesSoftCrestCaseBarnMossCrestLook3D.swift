import SceneKit
import UIKit

/// Soft HT SoftCrestCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVQBlooms(on: root)
        addJVQStems(on: root)
        addJVQLeaves(on: root)
        addJVQBees(on: root)
        addJVQDew(on: root)
        addJVQGrass(on: root)
        addJVQButterfly(on: root)
        addJVQStone(on: root)
        addJVQSoil(on: root)
        addJVQCloth(on: root)
        addJVQBase(on: root)
        addJVQShadow(on: root)
        polishSoftCrestCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJVQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVQStems(on root: SCNNode) {
        if root.childNode(withName: "htJVQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVQBees(on root: SCNNode) {
        if root.childNode(withName: "htJVQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVQDew(on root: SCNNode) {
        if root.childNode(withName: "htJVQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVQStone(on root: SCNNode) {
        if root.childNode(withName: "htJVQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrestCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrestCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVQBase(on root: SCNNode) {
        if root.childNode(withName: "htJVQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrestCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrestCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
