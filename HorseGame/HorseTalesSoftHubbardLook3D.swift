import SceneKit
import UIKit

/// Soft HT SoftHubbard accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHubbardLook3D {

    static func applyAll(on root: SCNNode) {{

        addShbBlooms(on: root)
        addShbStems(on: root)
        addShbLeaves(on: root)
        addShbBees(on: root)
        addShbDew(on: root)
        addShbGrass(on: root)
        addShbButterfly(on: root)
        addShbStone(on: root)
        addShbSoil(on: root)
        addShbCloth(on: root)
        addShbBase(on: root)
        addShbShadow(on: root)
        polishSoftHubbardMaterials(on: root)
    }

    private static func addShbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHubbardBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShbStems(on root: SCNNode) {
        if root.childNode(withName: "htShbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHubbardStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHubbardLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShbBees(on root: SCNNode) {
        if root.childNode(withName: "htShbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHubbardBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShbDew(on root: SCNNode) {
        if root.childNode(withName: "htShbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHubbardDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShbGrass(on root: SCNNode) {
        if root.childNode(withName: "htShbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHubbardGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHubbardButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShbStone(on root: SCNNode) {
        if root.childNode(withName: "htShbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHubbardStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShbSoil(on root: SCNNode) {
        if root.childNode(withName: "htShbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHubbardSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShbCloth(on root: SCNNode) {
        if root.childNode(withName: "htShbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHubbardCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShbBase(on root: SCNNode) {
        if root.childNode(withName: "htShbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHubbardBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShbShadow(on root: SCNNode) {
        if root.childNode(withName: "htShbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHubbardShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHubbardMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
