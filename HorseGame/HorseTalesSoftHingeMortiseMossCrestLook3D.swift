import SceneKit
import UIKit

/// Soft HT SoftHingeMortiseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHingeMortiseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEZBlooms(on: root)
        addDEZStems(on: root)
        addDEZLeaves(on: root)
        addDEZBees(on: root)
        addDEZDew(on: root)
        addDEZGrass(on: root)
        addDEZButterfly(on: root)
        addDEZStone(on: root)
        addDEZSoil(on: root)
        addDEZCloth(on: root)
        addDEZBase(on: root)
        addDEZShadow(on: root)
        polishSoftHingeMortiseMossCrestMaterials(on: root)
    }

    private static func addDEZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEZBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHingeMortiseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEZStems(on root: SCNNode) {
        if root.childNode(withName: "htDEZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEZStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHingeMortiseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEZLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHingeMortiseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEZBees(on root: SCNNode) {
        if root.childNode(withName: "htDEZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEZBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHingeMortiseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEZDew(on root: SCNNode) {
        if root.childNode(withName: "htDEZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEZDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHingeMortiseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEZGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHingeMortiseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEZButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHingeMortiseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEZStone(on root: SCNNode) {
        if root.childNode(withName: "htDEZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEZStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHingeMortiseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEZSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHingeMortiseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEZCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHingeMortiseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEZBase(on root: SCNNode) {
        if root.childNode(withName: "htDEZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEZBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHingeMortiseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEZShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHingeMortiseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHingeMortiseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
