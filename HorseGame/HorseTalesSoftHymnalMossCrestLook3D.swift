import SceneKit
import UIKit

/// Soft HT SoftHymnalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHymnalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNkuBlooms(on: root)
        addNkuStems(on: root)
        addNkuLeaves(on: root)
        addNkuBees(on: root)
        addNkuDew(on: root)
        addNkuGrass(on: root)
        addNkuButterfly(on: root)
        addNkuStone(on: root)
        addNkuSoil(on: root)
        addNkuCloth(on: root)
        addNkuBase(on: root)
        addNkuShadow(on: root)
        polishSoftHymnalMossCrestMaterials(on: root)
    }

    private static func addNkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHymnalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNkuStems(on root: SCNNode) {
        if root.childNode(withName: "htNkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHymnalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHymnalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNkuBees(on root: SCNNode) {
        if root.childNode(withName: "htNkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHymnalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNkuDew(on root: SCNNode) {
        if root.childNode(withName: "htNkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHymnalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htNkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHymnalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHymnalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNkuStone(on root: SCNNode) {
        if root.childNode(withName: "htNkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHymnalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htNkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHymnalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htNkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHymnalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNkuBase(on root: SCNNode) {
        if root.childNode(withName: "htNkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHymnalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htNkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHymnalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHymnalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
