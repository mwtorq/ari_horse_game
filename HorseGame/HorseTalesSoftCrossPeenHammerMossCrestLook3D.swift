import SceneKit
import UIKit

/// Soft HT SoftCrossPeenHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossPeenHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAQBlooms(on: root)
        addDAQStems(on: root)
        addDAQLeaves(on: root)
        addDAQBees(on: root)
        addDAQDew(on: root)
        addDAQGrass(on: root)
        addDAQButterfly(on: root)
        addDAQStone(on: root)
        addDAQSoil(on: root)
        addDAQCloth(on: root)
        addDAQBase(on: root)
        addDAQShadow(on: root)
        polishSoftCrossPeenHammerMossCrestMaterials(on: root)
    }

    private static func addDAQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossPeenHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAQStems(on root: SCNNode) {
        if root.childNode(withName: "htDAQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossPeenHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossPeenHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAQBees(on root: SCNNode) {
        if root.childNode(withName: "htDAQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossPeenHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAQDew(on root: SCNNode) {
        if root.childNode(withName: "htDAQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossPeenHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossPeenHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossPeenHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAQStone(on root: SCNNode) {
        if root.childNode(withName: "htDAQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossPeenHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossPeenHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossPeenHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAQBase(on root: SCNNode) {
        if root.childNode(withName: "htDAQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossPeenHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossPeenHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossPeenHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
