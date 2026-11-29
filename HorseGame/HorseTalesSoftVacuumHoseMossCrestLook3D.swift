import SceneKit
import UIKit

/// Soft HT SoftVacuumHoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVacuumHoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRQBlooms(on: root)
        addCRQStems(on: root)
        addCRQLeaves(on: root)
        addCRQBees(on: root)
        addCRQDew(on: root)
        addCRQGrass(on: root)
        addCRQButterfly(on: root)
        addCRQStone(on: root)
        addCRQSoil(on: root)
        addCRQCloth(on: root)
        addCRQBase(on: root)
        addCRQShadow(on: root)
        polishSoftVacuumHoseMossCrestMaterials(on: root)
    }

    private static func addCRQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softVacuumHoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRQStems(on root: SCNNode) {
        if root.childNode(withName: "htCRQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softVacuumHoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softVacuumHoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRQBees(on root: SCNNode) {
        if root.childNode(withName: "htCRQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softVacuumHoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRQDew(on root: SCNNode) {
        if root.childNode(withName: "htCRQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softVacuumHoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softVacuumHoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softVacuumHoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRQStone(on root: SCNNode) {
        if root.childNode(withName: "htCRQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softVacuumHoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVacuumHoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVacuumHoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRQBase(on root: SCNNode) {
        if root.childNode(withName: "htCRQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVacuumHoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVacuumHoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVacuumHoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
