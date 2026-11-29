import SceneKit
import UIKit

/// Soft HT SoftWarBridleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWarBridleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNFBlooms(on: root)
        addCNFStems(on: root)
        addCNFLeaves(on: root)
        addCNFBees(on: root)
        addCNFDew(on: root)
        addCNFGrass(on: root)
        addCNFButterfly(on: root)
        addCNFStone(on: root)
        addCNFSoil(on: root)
        addCNFCloth(on: root)
        addCNFBase(on: root)
        addCNFShadow(on: root)
        polishSoftWarBridleMossCrestMaterials(on: root)
    }

    private static func addCNFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNFBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWarBridleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNFStems(on root: SCNNode) {
        if root.childNode(withName: "htCNFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNFStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWarBridleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNFLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWarBridleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNFBees(on root: SCNNode) {
        if root.childNode(withName: "htCNFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNFBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWarBridleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNFDew(on root: SCNNode) {
        if root.childNode(withName: "htCNFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNFDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWarBridleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNFGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWarBridleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNFButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWarBridleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNFStone(on root: SCNNode) {
        if root.childNode(withName: "htCNFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNFStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWarBridleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNFSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarBridleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNFCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarBridleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNFBase(on root: SCNNode) {
        if root.childNode(withName: "htCNFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNFBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarBridleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNFShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarBridleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWarBridleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
