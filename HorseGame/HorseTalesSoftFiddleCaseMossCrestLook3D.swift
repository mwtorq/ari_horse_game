import SceneKit
import UIKit

/// Soft HT SoftFiddleCaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFiddleCaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFkuBlooms(on: root)
        addFkuStems(on: root)
        addFkuLeaves(on: root)
        addFkuBees(on: root)
        addFkuDew(on: root)
        addFkuGrass(on: root)
        addFkuButterfly(on: root)
        addFkuStone(on: root)
        addFkuSoil(on: root)
        addFkuCloth(on: root)
        addFkuBase(on: root)
        addFkuShadow(on: root)
        polishSoftFiddleCaseMossCrestMaterials(on: root)
    }

    private static func addFkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFiddleCaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkuStems(on root: SCNNode) {
        if root.childNode(withName: "htFkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFiddleCaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFiddleCaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFkuBees(on root: SCNNode) {
        if root.childNode(withName: "htFkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFiddleCaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkuDew(on root: SCNNode) {
        if root.childNode(withName: "htFkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFiddleCaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htFkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFiddleCaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFiddleCaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkuStone(on root: SCNNode) {
        if root.childNode(withName: "htFkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFiddleCaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htFkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFiddleCaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htFkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFiddleCaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkuBase(on root: SCNNode) {
        if root.childNode(withName: "htFkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFiddleCaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htFkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFiddleCaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFiddleCaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
