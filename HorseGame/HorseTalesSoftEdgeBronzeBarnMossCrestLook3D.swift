import SceneKit
import UIKit

/// Soft HT SoftEdgeBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJQBlooms(on: root)
        addKJQStems(on: root)
        addKJQLeaves(on: root)
        addKJQBees(on: root)
        addKJQDew(on: root)
        addKJQGrass(on: root)
        addKJQButterfly(on: root)
        addKJQStone(on: root)
        addKJQSoil(on: root)
        addKJQCloth(on: root)
        addKJQBase(on: root)
        addKJQShadow(on: root)
        polishSoftEdgeBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addKJQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJQStems(on root: SCNNode) {
        if root.childNode(withName: "htKJQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJQBees(on root: SCNNode) {
        if root.childNode(withName: "htKJQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJQDew(on root: SCNNode) {
        if root.childNode(withName: "htKJQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJQStone(on root: SCNNode) {
        if root.childNode(withName: "htKJQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEdgeBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEdgeBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJQBase(on root: SCNNode) {
        if root.childNode(withName: "htKJQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEdgeBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEdgeBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
