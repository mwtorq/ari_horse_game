import SceneKit
import UIKit

/// Soft HT SoftCrushedShellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrushedShellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOLBlooms(on: root)
        addDOLStems(on: root)
        addDOLLeaves(on: root)
        addDOLBees(on: root)
        addDOLDew(on: root)
        addDOLGrass(on: root)
        addDOLButterfly(on: root)
        addDOLStone(on: root)
        addDOLSoil(on: root)
        addDOLCloth(on: root)
        addDOLBase(on: root)
        addDOLShadow(on: root)
        polishSoftCrushedShellMossCrestMaterials(on: root)
    }

    private static func addDOLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrushedShellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOLStems(on root: SCNNode) {
        if root.childNode(withName: "htDOLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrushedShellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrushedShellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOLBees(on root: SCNNode) {
        if root.childNode(withName: "htDOLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrushedShellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOLDew(on root: SCNNode) {
        if root.childNode(withName: "htDOLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrushedShellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrushedShellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrushedShellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOLStone(on root: SCNNode) {
        if root.childNode(withName: "htDOLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrushedShellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrushedShellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrushedShellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOLBase(on root: SCNNode) {
        if root.childNode(withName: "htDOLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrushedShellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrushedShellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrushedShellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
