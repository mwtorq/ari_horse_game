import SceneKit
import UIKit

/// Soft HT SoftRoseTrellisMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoseTrellisMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWcqBlooms(on: root)
        addWcqStems(on: root)
        addWcqLeaves(on: root)
        addWcqBees(on: root)
        addWcqDew(on: root)
        addWcqGrass(on: root)
        addWcqButterfly(on: root)
        addWcqStone(on: root)
        addWcqSoil(on: root)
        addWcqCloth(on: root)
        addWcqBase(on: root)
        addWcqShadow(on: root)
        polishSoftRoseTrellisMossCrestMaterials(on: root)
    }

    private static func addWcqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWcqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoseTrellisMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWcqStems(on root: SCNNode) {
        if root.childNode(withName: "htWcqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoseTrellisMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWcqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWcqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoseTrellisMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWcqBees(on root: SCNNode) {
        if root.childNode(withName: "htWcqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoseTrellisMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWcqDew(on root: SCNNode) {
        if root.childNode(withName: "htWcqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoseTrellisMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWcqGrass(on root: SCNNode) {
        if root.childNode(withName: "htWcqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoseTrellisMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWcqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWcqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoseTrellisMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWcqStone(on root: SCNNode) {
        if root.childNode(withName: "htWcqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoseTrellisMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWcqSoil(on root: SCNNode) {
        if root.childNode(withName: "htWcqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoseTrellisMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWcqCloth(on root: SCNNode) {
        if root.childNode(withName: "htWcqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoseTrellisMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWcqBase(on root: SCNNode) {
        if root.childNode(withName: "htWcqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoseTrellisMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWcqShadow(on root: SCNNode) {
        if root.childNode(withName: "htWcqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoseTrellisMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoseTrellisMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
