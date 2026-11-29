import SceneKit
import UIKit

/// Soft HT SoftHemostatClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHemostatClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJUBlooms(on: root)
        addCJUStems(on: root)
        addCJULeaves(on: root)
        addCJUBees(on: root)
        addCJUDew(on: root)
        addCJUGrass(on: root)
        addCJUButterfly(on: root)
        addCJUStone(on: root)
        addCJUSoil(on: root)
        addCJUCloth(on: root)
        addCJUBase(on: root)
        addCJUShadow(on: root)
        polishSoftHemostatClampMossCrestMaterials(on: root)
    }

    private static func addCJUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHemostatClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJUStems(on root: SCNNode) {
        if root.childNode(withName: "htCJUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHemostatClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHemostatClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJUBees(on root: SCNNode) {
        if root.childNode(withName: "htCJUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHemostatClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJUDew(on root: SCNNode) {
        if root.childNode(withName: "htCJUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHemostatClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHemostatClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHemostatClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJUStone(on root: SCNNode) {
        if root.childNode(withName: "htCJUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHemostatClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHemostatClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHemostatClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJUBase(on root: SCNNode) {
        if root.childNode(withName: "htCJUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHemostatClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHemostatClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHemostatClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
