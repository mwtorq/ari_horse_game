import SceneKit
import UIKit

/// Soft HT SoftLintRollerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLintRollerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZLBlooms(on: root)
        addDZLStems(on: root)
        addDZLLeaves(on: root)
        addDZLBees(on: root)
        addDZLDew(on: root)
        addDZLGrass(on: root)
        addDZLButterfly(on: root)
        addDZLStone(on: root)
        addDZLSoil(on: root)
        addDZLCloth(on: root)
        addDZLBase(on: root)
        addDZLShadow(on: root)
        polishSoftLintRollerMossCrestMaterials(on: root)
    }

    private static func addDZLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLintRollerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZLStems(on root: SCNNode) {
        if root.childNode(withName: "htDZLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLintRollerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLintRollerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZLBees(on root: SCNNode) {
        if root.childNode(withName: "htDZLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLintRollerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZLDew(on root: SCNNode) {
        if root.childNode(withName: "htDZLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLintRollerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLintRollerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLintRollerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZLStone(on root: SCNNode) {
        if root.childNode(withName: "htDZLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLintRollerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLintRollerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLintRollerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZLBase(on root: SCNNode) {
        if root.childNode(withName: "htDZLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLintRollerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLintRollerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLintRollerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
