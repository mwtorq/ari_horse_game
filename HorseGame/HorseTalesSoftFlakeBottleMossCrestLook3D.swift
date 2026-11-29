import SceneKit
import UIKit

/// Soft HT SoftFlakeBottleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlakeBottleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQABlooms(on: root)
        addEQAStems(on: root)
        addEQALeaves(on: root)
        addEQABees(on: root)
        addEQADew(on: root)
        addEQAGrass(on: root)
        addEQAButterfly(on: root)
        addEQAStone(on: root)
        addEQASoil(on: root)
        addEQACloth(on: root)
        addEQABase(on: root)
        addEQAShadow(on: root)
        polishSoftFlakeBottleMossCrestMaterials(on: root)
    }

    private static func addEQABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlakeBottleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQAStems(on root: SCNNode) {
        if root.childNode(withName: "htEQAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlakeBottleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlakeBottleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQABees(on root: SCNNode) {
        if root.childNode(withName: "htEQABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlakeBottleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQADew(on root: SCNNode) {
        if root.childNode(withName: "htEQADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlakeBottleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlakeBottleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlakeBottleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQAStone(on root: SCNNode) {
        if root.childNode(withName: "htEQAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlakeBottleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQASoil(on root: SCNNode) {
        if root.childNode(withName: "htEQASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlakeBottleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQACloth(on root: SCNNode) {
        if root.childNode(withName: "htEQACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlakeBottleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQABase(on root: SCNNode) {
        if root.childNode(withName: "htEQABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlakeBottleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlakeBottleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlakeBottleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
