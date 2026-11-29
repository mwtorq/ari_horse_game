import SceneKit
import UIKit

/// Soft HT SoftLipCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLQBlooms(on: root)
        addKLQStems(on: root)
        addKLQLeaves(on: root)
        addKLQBees(on: root)
        addKLQDew(on: root)
        addKLQGrass(on: root)
        addKLQButterfly(on: root)
        addKLQStone(on: root)
        addKLQSoil(on: root)
        addKLQCloth(on: root)
        addKLQBase(on: root)
        addKLQShadow(on: root)
        polishSoftLipCaseBarnMossCrestMaterials(on: root)
    }

    private static func addKLQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLQStems(on root: SCNNode) {
        if root.childNode(withName: "htKLQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLQBees(on root: SCNNode) {
        if root.childNode(withName: "htKLQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLQDew(on root: SCNNode) {
        if root.childNode(withName: "htKLQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLQStone(on root: SCNNode) {
        if root.childNode(withName: "htKLQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLipCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLipCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLQBase(on root: SCNNode) {
        if root.childNode(withName: "htKLQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLipCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLipCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
