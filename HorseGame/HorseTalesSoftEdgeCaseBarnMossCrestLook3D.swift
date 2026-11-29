import SceneKit
import UIKit

/// Soft HT SoftEdgeCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKKBlooms(on: root)
        addKKKStems(on: root)
        addKKKLeaves(on: root)
        addKKKBees(on: root)
        addKKKDew(on: root)
        addKKKGrass(on: root)
        addKKKButterfly(on: root)
        addKKKStone(on: root)
        addKKKSoil(on: root)
        addKKKCloth(on: root)
        addKKKBase(on: root)
        addKKKShadow(on: root)
        polishSoftEdgeCaseBarnMossCrestMaterials(on: root)
    }

    private static func addKKKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKKStems(on root: SCNNode) {
        if root.childNode(withName: "htKKKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKKBees(on root: SCNNode) {
        if root.childNode(withName: "htKKKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKKDew(on root: SCNNode) {
        if root.childNode(withName: "htKKKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKKStone(on root: SCNNode) {
        if root.childNode(withName: "htKKKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEdgeCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEdgeCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKKBase(on root: SCNNode) {
        if root.childNode(withName: "htKKKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEdgeCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEdgeCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
