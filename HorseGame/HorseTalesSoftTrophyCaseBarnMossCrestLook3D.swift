import SceneKit
import UIKit

/// Soft HT SoftTrophyCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPQBlooms(on: root)
        addIPQStems(on: root)
        addIPQLeaves(on: root)
        addIPQBees(on: root)
        addIPQDew(on: root)
        addIPQGrass(on: root)
        addIPQButterfly(on: root)
        addIPQStone(on: root)
        addIPQSoil(on: root)
        addIPQCloth(on: root)
        addIPQBase(on: root)
        addIPQShadow(on: root)
        polishSoftTrophyCaseBarnMossCrestMaterials(on: root)
    }

    private static func addIPQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPQStems(on root: SCNNode) {
        if root.childNode(withName: "htIPQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPQBees(on root: SCNNode) {
        if root.childNode(withName: "htIPQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPQDew(on root: SCNNode) {
        if root.childNode(withName: "htIPQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPQStone(on root: SCNNode) {
        if root.childNode(withName: "htIPQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPQBase(on root: SCNNode) {
        if root.childNode(withName: "htIPQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
