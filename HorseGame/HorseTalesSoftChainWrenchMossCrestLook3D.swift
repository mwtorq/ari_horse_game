import SceneKit
import UIKit

/// Soft HT SoftChainWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChainWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWFBlooms(on: root)
        addCWFStems(on: root)
        addCWFLeaves(on: root)
        addCWFBees(on: root)
        addCWFDew(on: root)
        addCWFGrass(on: root)
        addCWFButterfly(on: root)
        addCWFStone(on: root)
        addCWFSoil(on: root)
        addCWFCloth(on: root)
        addCWFBase(on: root)
        addCWFShadow(on: root)
        polishSoftChainWrenchMossCrestMaterials(on: root)
    }

    private static func addCWFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWFBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChainWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWFStems(on root: SCNNode) {
        if root.childNode(withName: "htCWFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWFStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChainWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWFLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChainWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWFBees(on root: SCNNode) {
        if root.childNode(withName: "htCWFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWFBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChainWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWFDew(on root: SCNNode) {
        if root.childNode(withName: "htCWFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWFDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChainWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWFGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChainWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWFButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChainWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWFStone(on root: SCNNode) {
        if root.childNode(withName: "htCWFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWFStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChainWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWFSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChainWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWFCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChainWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWFBase(on root: SCNNode) {
        if root.childNode(withName: "htCWFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWFBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChainWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWFShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChainWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChainWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
