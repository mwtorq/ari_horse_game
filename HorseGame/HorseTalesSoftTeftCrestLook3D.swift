import SceneKit
import UIKit

/// Soft HT SoftTeftCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeftCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTegBlooms(on: root)
        addTegStems(on: root)
        addTegLeaves(on: root)
        addTegBees(on: root)
        addTegDew(on: root)
        addTegGrass(on: root)
        addTegButterfly(on: root)
        addTegStone(on: root)
        addTegSoil(on: root)
        addTegCloth(on: root)
        addTegBase(on: root)
        addTegShadow(on: root)
        polishSoftTeftCrestMaterials(on: root)
    }

    private static func addTegBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTegBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTegBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeftCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTegStems(on root: SCNNode) {
        if root.childNode(withName: "htTegStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTegStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeftCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTegLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTegLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTegLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeftCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTegBees(on root: SCNNode) {
        if root.childNode(withName: "htTegBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTegBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeftCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTegDew(on root: SCNNode) {
        if root.childNode(withName: "htTegDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTegDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeftCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTegGrass(on root: SCNNode) {
        if root.childNode(withName: "htTegGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTegGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeftCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTegButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTegButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTegButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeftCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTegStone(on root: SCNNode) {
        if root.childNode(withName: "htTegStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTegStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeftCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTegSoil(on root: SCNNode) {
        if root.childNode(withName: "htTegSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTegSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeftCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTegCloth(on root: SCNNode) {
        if root.childNode(withName: "htTegCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTegCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeftCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTegBase(on root: SCNNode) {
        if root.childNode(withName: "htTegBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTegBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeftCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTegShadow(on root: SCNNode) {
        if root.childNode(withName: "htTegShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTegShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeftCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeftCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
