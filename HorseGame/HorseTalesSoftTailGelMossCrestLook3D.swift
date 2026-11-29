import SceneKit
import UIKit

/// Soft HT SoftTailGelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTailGelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCLBlooms(on: root)
        addBCLStems(on: root)
        addBCLLeaves(on: root)
        addBCLBees(on: root)
        addBCLDew(on: root)
        addBCLGrass(on: root)
        addBCLButterfly(on: root)
        addBCLStone(on: root)
        addBCLSoil(on: root)
        addBCLCloth(on: root)
        addBCLBase(on: root)
        addBCLShadow(on: root)
        polishSoftTailGelMossCrestMaterials(on: root)
    }

    private static func addBCLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTailGelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCLStems(on root: SCNNode) {
        if root.childNode(withName: "htBCLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTailGelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTailGelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCLBees(on root: SCNNode) {
        if root.childNode(withName: "htBCLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTailGelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCLDew(on root: SCNNode) {
        if root.childNode(withName: "htBCLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTailGelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTailGelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTailGelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCLStone(on root: SCNNode) {
        if root.childNode(withName: "htBCLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTailGelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTailGelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTailGelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCLBase(on root: SCNNode) {
        if root.childNode(withName: "htBCLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTailGelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTailGelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTailGelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
