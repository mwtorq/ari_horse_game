import SceneKit
import UIKit

/// Soft HT SoftFlowAdditiveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlowAdditiveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQFBlooms(on: root)
        addEQFStems(on: root)
        addEQFLeaves(on: root)
        addEQFBees(on: root)
        addEQFDew(on: root)
        addEQFGrass(on: root)
        addEQFButterfly(on: root)
        addEQFStone(on: root)
        addEQFSoil(on: root)
        addEQFCloth(on: root)
        addEQFBase(on: root)
        addEQFShadow(on: root)
        polishSoftFlowAdditiveMossCrestMaterials(on: root)
    }

    private static func addEQFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlowAdditiveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQFStems(on root: SCNNode) {
        if root.childNode(withName: "htEQFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlowAdditiveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlowAdditiveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQFBees(on root: SCNNode) {
        if root.childNode(withName: "htEQFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlowAdditiveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQFDew(on root: SCNNode) {
        if root.childNode(withName: "htEQFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlowAdditiveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlowAdditiveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlowAdditiveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQFStone(on root: SCNNode) {
        if root.childNode(withName: "htEQFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlowAdditiveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlowAdditiveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlowAdditiveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQFBase(on root: SCNNode) {
        if root.childNode(withName: "htEQFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlowAdditiveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlowAdditiveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlowAdditiveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
