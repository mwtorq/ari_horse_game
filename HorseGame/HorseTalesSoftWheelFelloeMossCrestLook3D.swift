import SceneKit
import UIKit

/// Soft HT SoftWheelFelloeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheelFelloeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWLBlooms(on: root)
        addBWLStems(on: root)
        addBWLLeaves(on: root)
        addBWLBees(on: root)
        addBWLDew(on: root)
        addBWLGrass(on: root)
        addBWLButterfly(on: root)
        addBWLStone(on: root)
        addBWLSoil(on: root)
        addBWLCloth(on: root)
        addBWLBase(on: root)
        addBWLShadow(on: root)
        polishSoftWheelFelloeMossCrestMaterials(on: root)
    }

    private static func addBWLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheelFelloeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWLStems(on root: SCNNode) {
        if root.childNode(withName: "htBWLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheelFelloeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheelFelloeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWLBees(on root: SCNNode) {
        if root.childNode(withName: "htBWLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheelFelloeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWLDew(on root: SCNNode) {
        if root.childNode(withName: "htBWLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheelFelloeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheelFelloeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheelFelloeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWLStone(on root: SCNNode) {
        if root.childNode(withName: "htBWLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheelFelloeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWheelFelloeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWheelFelloeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWLBase(on root: SCNNode) {
        if root.childNode(withName: "htBWLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWheelFelloeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWheelFelloeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheelFelloeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
