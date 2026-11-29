import SceneKit
import UIKit

/// Soft HT SoftThrasherNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThrasherNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBILBlooms(on: root)
        addBILStems(on: root)
        addBILLeaves(on: root)
        addBILBees(on: root)
        addBILDew(on: root)
        addBILGrass(on: root)
        addBILButterfly(on: root)
        addBILStone(on: root)
        addBILSoil(on: root)
        addBILCloth(on: root)
        addBILBase(on: root)
        addBILShadow(on: root)
        polishSoftThrasherNestMossCrestMaterials(on: root)
    }

    private static func addBILBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBILBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBILBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softThrasherNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBILStems(on root: SCNNode) {
        if root.childNode(withName: "htBILStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBILStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softThrasherNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBILLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBILLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBILLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softThrasherNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBILBees(on root: SCNNode) {
        if root.childNode(withName: "htBILBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBILBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softThrasherNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBILDew(on root: SCNNode) {
        if root.childNode(withName: "htBILDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBILDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softThrasherNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBILGrass(on root: SCNNode) {
        if root.childNode(withName: "htBILGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBILGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softThrasherNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBILButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBILButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBILButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softThrasherNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBILStone(on root: SCNNode) {
        if root.childNode(withName: "htBILStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBILStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softThrasherNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBILSoil(on root: SCNNode) {
        if root.childNode(withName: "htBILSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBILSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThrasherNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBILCloth(on root: SCNNode) {
        if root.childNode(withName: "htBILCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBILCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThrasherNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBILBase(on root: SCNNode) {
        if root.childNode(withName: "htBILBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBILBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThrasherNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBILShadow(on root: SCNNode) {
        if root.childNode(withName: "htBILShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBILShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThrasherNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThrasherNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
