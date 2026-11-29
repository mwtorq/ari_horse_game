import SceneKit
import UIKit

/// Soft HT SoftSaddleSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPTBlooms(on: root)
        addHPTStems(on: root)
        addHPTLeaves(on: root)
        addHPTBees(on: root)
        addHPTDew(on: root)
        addHPTGrass(on: root)
        addHPTButterfly(on: root)
        addHPTStone(on: root)
        addHPTSoil(on: root)
        addHPTCloth(on: root)
        addHPTBase(on: root)
        addHPTShadow(on: root)
        polishSoftSaddleSpongeMossCrestMaterials(on: root)
    }

    private static func addHPTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPTStems(on root: SCNNode) {
        if root.childNode(withName: "htHPTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPTBees(on root: SCNNode) {
        if root.childNode(withName: "htHPTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPTDew(on root: SCNNode) {
        if root.childNode(withName: "htHPTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPTStone(on root: SCNNode) {
        if root.childNode(withName: "htHPTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPTBase(on root: SCNNode) {
        if root.childNode(withName: "htHPTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
