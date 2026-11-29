import SceneKit
import UIKit

/// Soft HT SoftBobberMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobberMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDmwBlooms(on: root)
        addDmwStems(on: root)
        addDmwLeaves(on: root)
        addDmwBees(on: root)
        addDmwDew(on: root)
        addDmwGrass(on: root)
        addDmwButterfly(on: root)
        addDmwStone(on: root)
        addDmwSoil(on: root)
        addDmwCloth(on: root)
        addDmwBase(on: root)
        addDmwShadow(on: root)
        polishSoftBobberMossCrestMaterials(on: root)
    }

    private static func addDmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobberMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmwStems(on root: SCNNode) {
        if root.childNode(withName: "htDmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobberMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobberMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDmwBees(on root: SCNNode) {
        if root.childNode(withName: "htDmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobberMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmwDew(on root: SCNNode) {
        if root.childNode(withName: "htDmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobberMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htDmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobberMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobberMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmwStone(on root: SCNNode) {
        if root.childNode(withName: "htDmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobberMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htDmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobberMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htDmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobberMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmwBase(on root: SCNNode) {
        if root.childNode(withName: "htDmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobberMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htDmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobberMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobberMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
