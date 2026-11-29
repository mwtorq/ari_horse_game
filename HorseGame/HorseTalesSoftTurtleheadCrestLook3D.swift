import SceneKit
import UIKit

/// Soft HT SoftTurtleheadCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurtleheadCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addThxBlooms(on: root)
        addThxStems(on: root)
        addThxLeaves(on: root)
        addThxBees(on: root)
        addThxDew(on: root)
        addThxGrass(on: root)
        addThxButterfly(on: root)
        addThxStone(on: root)
        addThxSoil(on: root)
        addThxCloth(on: root)
        addThxBase(on: root)
        addThxShadow(on: root)
        polishSoftTurtleheadCrestMaterials(on: root)
    }

    private static func addThxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htThxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurtleheadCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThxStems(on root: SCNNode) {
        if root.childNode(withName: "htThxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurtleheadCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htThxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurtleheadCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addThxBees(on root: SCNNode) {
        if root.childNode(withName: "htThxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurtleheadCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThxDew(on root: SCNNode) {
        if root.childNode(withName: "htThxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurtleheadCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addThxGrass(on root: SCNNode) {
        if root.childNode(withName: "htThxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurtleheadCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addThxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htThxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurtleheadCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThxStone(on root: SCNNode) {
        if root.childNode(withName: "htThxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurtleheadCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThxSoil(on root: SCNNode) {
        if root.childNode(withName: "htThxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurtleheadCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThxCloth(on root: SCNNode) {
        if root.childNode(withName: "htThxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurtleheadCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThxBase(on root: SCNNode) {
        if root.childNode(withName: "htThxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurtleheadCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThxShadow(on root: SCNNode) {
        if root.childNode(withName: "htThxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurtleheadCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurtleheadCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
