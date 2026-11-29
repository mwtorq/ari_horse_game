import SceneKit
import UIKit

/// Soft HT SoftHemmingToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHemmingToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETZBlooms(on: root)
        addETZStems(on: root)
        addETZLeaves(on: root)
        addETZBees(on: root)
        addETZDew(on: root)
        addETZGrass(on: root)
        addETZButterfly(on: root)
        addETZStone(on: root)
        addETZSoil(on: root)
        addETZCloth(on: root)
        addETZBase(on: root)
        addETZShadow(on: root)
        polishSoftHemmingToolMossCrestMaterials(on: root)
    }

    private static func addETZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHemmingToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETZStems(on root: SCNNode) {
        if root.childNode(withName: "htETZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHemmingToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHemmingToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETZBees(on root: SCNNode) {
        if root.childNode(withName: "htETZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHemmingToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETZDew(on root: SCNNode) {
        if root.childNode(withName: "htETZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHemmingToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETZGrass(on root: SCNNode) {
        if root.childNode(withName: "htETZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHemmingToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHemmingToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETZStone(on root: SCNNode) {
        if root.childNode(withName: "htETZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHemmingToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETZSoil(on root: SCNNode) {
        if root.childNode(withName: "htETZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHemmingToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETZCloth(on root: SCNNode) {
        if root.childNode(withName: "htETZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHemmingToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETZBase(on root: SCNNode) {
        if root.childNode(withName: "htETZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHemmingToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETZShadow(on root: SCNNode) {
        if root.childNode(withName: "htETZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHemmingToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHemmingToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
