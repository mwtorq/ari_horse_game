import SceneKit
import UIKit

/// Soft HT SoftCheesePressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCheesePressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSeqBlooms(on: root)
        addSeqStems(on: root)
        addSeqLeaves(on: root)
        addSeqBees(on: root)
        addSeqDew(on: root)
        addSeqGrass(on: root)
        addSeqButterfly(on: root)
        addSeqStone(on: root)
        addSeqSoil(on: root)
        addSeqCloth(on: root)
        addSeqBase(on: root)
        addSeqShadow(on: root)
        polishSoftCheesePressMossCrestMaterials(on: root)
    }

    private static func addSeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCheesePressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSeqStems(on root: SCNNode) {
        if root.childNode(withName: "htSeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCheesePressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCheesePressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSeqBees(on root: SCNNode) {
        if root.childNode(withName: "htSeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCheesePressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSeqDew(on root: SCNNode) {
        if root.childNode(withName: "htSeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCheesePressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htSeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCheesePressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCheesePressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSeqStone(on root: SCNNode) {
        if root.childNode(withName: "htSeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCheesePressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htSeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCheesePressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htSeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCheesePressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSeqBase(on root: SCNNode) {
        if root.childNode(withName: "htSeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCheesePressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htSeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCheesePressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCheesePressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
