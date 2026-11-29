import SceneKit
import UIKit

/// Soft HT SoftSaddleCantleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleCantleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPABlooms(on: root)
        addHPAStems(on: root)
        addHPALeaves(on: root)
        addHPABees(on: root)
        addHPADew(on: root)
        addHPAGrass(on: root)
        addHPAButterfly(on: root)
        addHPAStone(on: root)
        addHPASoil(on: root)
        addHPACloth(on: root)
        addHPABase(on: root)
        addHPAShadow(on: root)
        polishSoftSaddleCantleMossCrestMaterials(on: root)
    }

    private static func addHPABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleCantleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPAStems(on root: SCNNode) {
        if root.childNode(withName: "htHPAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleCantleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleCantleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPABees(on root: SCNNode) {
        if root.childNode(withName: "htHPABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleCantleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPADew(on root: SCNNode) {
        if root.childNode(withName: "htHPADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleCantleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleCantleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleCantleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPAStone(on root: SCNNode) {
        if root.childNode(withName: "htHPAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleCantleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPASoil(on root: SCNNode) {
        if root.childNode(withName: "htHPASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleCantleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPACloth(on root: SCNNode) {
        if root.childNode(withName: "htHPACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleCantleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPABase(on root: SCNNode) {
        if root.childNode(withName: "htHPABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleCantleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleCantleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleCantleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
