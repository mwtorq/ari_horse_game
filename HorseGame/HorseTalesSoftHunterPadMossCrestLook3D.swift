import SceneKit
import UIKit

/// Soft HT SoftHunterPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHunterPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBULBlooms(on: root)
        addBULStems(on: root)
        addBULLeaves(on: root)
        addBULBees(on: root)
        addBULDew(on: root)
        addBULGrass(on: root)
        addBULButterfly(on: root)
        addBULStone(on: root)
        addBULSoil(on: root)
        addBULCloth(on: root)
        addBULBase(on: root)
        addBULShadow(on: root)
        polishSoftHunterPadMossCrestMaterials(on: root)
    }

    private static func addBULBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBULBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBULBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHunterPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBULStems(on root: SCNNode) {
        if root.childNode(withName: "htBULStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBULStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHunterPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBULLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBULLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBULLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHunterPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBULBees(on root: SCNNode) {
        if root.childNode(withName: "htBULBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBULBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHunterPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBULDew(on root: SCNNode) {
        if root.childNode(withName: "htBULDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBULDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHunterPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBULGrass(on root: SCNNode) {
        if root.childNode(withName: "htBULGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBULGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHunterPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBULButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBULButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBULButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHunterPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBULStone(on root: SCNNode) {
        if root.childNode(withName: "htBULStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBULStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHunterPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBULSoil(on root: SCNNode) {
        if root.childNode(withName: "htBULSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBULSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHunterPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBULCloth(on root: SCNNode) {
        if root.childNode(withName: "htBULCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBULCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHunterPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBULBase(on root: SCNNode) {
        if root.childNode(withName: "htBULBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBULBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHunterPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBULShadow(on root: SCNNode) {
        if root.childNode(withName: "htBULShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBULShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHunterPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHunterPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
