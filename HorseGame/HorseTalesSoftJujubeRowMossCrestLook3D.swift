import SceneKit
import UIKit

/// Soft HT SoftJujubeRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJujubeRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANFBlooms(on: root)
        addANFStems(on: root)
        addANFLeaves(on: root)
        addANFBees(on: root)
        addANFDew(on: root)
        addANFGrass(on: root)
        addANFButterfly(on: root)
        addANFStone(on: root)
        addANFSoil(on: root)
        addANFCloth(on: root)
        addANFBase(on: root)
        addANFShadow(on: root)
        polishSoftJujubeRowMossCrestMaterials(on: root)
    }

    private static func addANFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJujubeRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANFStems(on root: SCNNode) {
        if root.childNode(withName: "htANFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJujubeRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJujubeRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANFBees(on root: SCNNode) {
        if root.childNode(withName: "htANFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJujubeRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANFDew(on root: SCNNode) {
        if root.childNode(withName: "htANFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJujubeRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANFGrass(on root: SCNNode) {
        if root.childNode(withName: "htANFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJujubeRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJujubeRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANFStone(on root: SCNNode) {
        if root.childNode(withName: "htANFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJujubeRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANFSoil(on root: SCNNode) {
        if root.childNode(withName: "htANFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJujubeRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANFCloth(on root: SCNNode) {
        if root.childNode(withName: "htANFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJujubeRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANFBase(on root: SCNNode) {
        if root.childNode(withName: "htANFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJujubeRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANFShadow(on root: SCNNode) {
        if root.childNode(withName: "htANFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJujubeRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJujubeRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
