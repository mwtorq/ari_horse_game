import SceneKit
import UIKit

/// Soft HT SoftWreathCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFQBlooms(on: root)
        addJFQStems(on: root)
        addJFQLeaves(on: root)
        addJFQBees(on: root)
        addJFQDew(on: root)
        addJFQGrass(on: root)
        addJFQButterfly(on: root)
        addJFQStone(on: root)
        addJFQSoil(on: root)
        addJFQCloth(on: root)
        addJFQBase(on: root)
        addJFQShadow(on: root)
        polishSoftWreathCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJFQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFQStems(on root: SCNNode) {
        if root.childNode(withName: "htJFQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFQBees(on root: SCNNode) {
        if root.childNode(withName: "htJFQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFQDew(on root: SCNNode) {
        if root.childNode(withName: "htJFQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFQStone(on root: SCNNode) {
        if root.childNode(withName: "htJFQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWreathCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWreathCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFQBase(on root: SCNNode) {
        if root.childNode(withName: "htJFQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWreathCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWreathCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
