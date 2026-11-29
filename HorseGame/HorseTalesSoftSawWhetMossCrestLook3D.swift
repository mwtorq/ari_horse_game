import SceneKit
import UIKit

/// Soft HT SoftSawWhetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSawWhetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKLBlooms(on: root)
        addBKLStems(on: root)
        addBKLLeaves(on: root)
        addBKLBees(on: root)
        addBKLDew(on: root)
        addBKLGrass(on: root)
        addBKLButterfly(on: root)
        addBKLStone(on: root)
        addBKLSoil(on: root)
        addBKLCloth(on: root)
        addBKLBase(on: root)
        addBKLShadow(on: root)
        polishSoftSawWhetMossCrestMaterials(on: root)
    }

    private static func addBKLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSawWhetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKLStems(on root: SCNNode) {
        if root.childNode(withName: "htBKLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSawWhetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSawWhetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKLBees(on root: SCNNode) {
        if root.childNode(withName: "htBKLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSawWhetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKLDew(on root: SCNNode) {
        if root.childNode(withName: "htBKLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSawWhetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSawWhetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSawWhetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKLStone(on root: SCNNode) {
        if root.childNode(withName: "htBKLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSawWhetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSawWhetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSawWhetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKLBase(on root: SCNNode) {
        if root.childNode(withName: "htBKLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSawWhetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSawWhetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSawWhetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
