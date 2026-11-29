import SceneKit
import UIKit

/// Soft HT SoftNeedleRushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleRushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJggBlooms(on: root)
        addJggStems(on: root)
        addJggLeaves(on: root)
        addJggBees(on: root)
        addJggDew(on: root)
        addJggGrass(on: root)
        addJggButterfly(on: root)
        addJggStone(on: root)
        addJggSoil(on: root)
        addJggCloth(on: root)
        addJggBase(on: root)
        addJggShadow(on: root)
        polishSoftNeedleRushCrestMaterials(on: root)
    }

    private static func addJggBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJggBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJggBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleRushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJggStems(on root: SCNNode) {
        if root.childNode(withName: "htJggStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJggStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleRushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJggLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJggLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJggLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleRushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJggBees(on root: SCNNode) {
        if root.childNode(withName: "htJggBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJggBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleRushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJggDew(on root: SCNNode) {
        if root.childNode(withName: "htJggDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJggDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleRushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJggGrass(on root: SCNNode) {
        if root.childNode(withName: "htJggGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJggGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleRushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJggButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJggButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJggButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleRushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJggStone(on root: SCNNode) {
        if root.childNode(withName: "htJggStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJggStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleRushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJggSoil(on root: SCNNode) {
        if root.childNode(withName: "htJggSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJggSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleRushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJggCloth(on root: SCNNode) {
        if root.childNode(withName: "htJggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJggCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleRushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJggBase(on root: SCNNode) {
        if root.childNode(withName: "htJggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJggBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleRushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJggShadow(on root: SCNNode) {
        if root.childNode(withName: "htJggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJggShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleRushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleRushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
