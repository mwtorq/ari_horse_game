import SceneKit
import UIKit

/// Soft HT SoftNagaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNagaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNagBlooms(on: root)
        addNagStems(on: root)
        addNagLeaves(on: root)
        addNagBees(on: root)
        addNagDew(on: root)
        addNagGrass(on: root)
        addNagButterfly(on: root)
        addNagStone(on: root)
        addNagSoil(on: root)
        addNagCloth(on: root)
        addNagBase(on: root)
        addNagShadow(on: root)
        polishSoftNagaCrestMaterials(on: root)
    }

    private static func addNagBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNagBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNagBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNagaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNagStems(on root: SCNNode) {
        if root.childNode(withName: "htNagStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNagStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNagaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNagLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNagLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNagLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNagaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNagBees(on root: SCNNode) {
        if root.childNode(withName: "htNagBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNagBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNagaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNagDew(on root: SCNNode) {
        if root.childNode(withName: "htNagDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNagDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNagaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNagGrass(on root: SCNNode) {
        if root.childNode(withName: "htNagGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNagGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNagaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNagButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNagButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNagButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNagaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNagStone(on root: SCNNode) {
        if root.childNode(withName: "htNagStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNagStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNagaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNagSoil(on root: SCNNode) {
        if root.childNode(withName: "htNagSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNagSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNagaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNagCloth(on root: SCNNode) {
        if root.childNode(withName: "htNagCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNagCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNagaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNagBase(on root: SCNNode) {
        if root.childNode(withName: "htNagBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNagBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNagaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNagShadow(on root: SCNNode) {
        if root.childNode(withName: "htNagShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNagShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNagaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNagaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
