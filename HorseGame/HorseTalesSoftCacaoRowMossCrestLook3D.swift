import SceneKit
import UIKit

/// Soft HT SoftCacaoRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCacaoRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGFBlooms(on: root)
        addAGFStems(on: root)
        addAGFLeaves(on: root)
        addAGFBees(on: root)
        addAGFDew(on: root)
        addAGFGrass(on: root)
        addAGFButterfly(on: root)
        addAGFStone(on: root)
        addAGFSoil(on: root)
        addAGFCloth(on: root)
        addAGFBase(on: root)
        addAGFShadow(on: root)
        polishSoftCacaoRowMossCrestMaterials(on: root)
    }

    private static func addAGFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGFBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCacaoRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGFStems(on root: SCNNode) {
        if root.childNode(withName: "htAGFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGFStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCacaoRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGFLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCacaoRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGFBees(on root: SCNNode) {
        if root.childNode(withName: "htAGFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGFBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCacaoRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGFDew(on root: SCNNode) {
        if root.childNode(withName: "htAGFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGFDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCacaoRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGFGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCacaoRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGFButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCacaoRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGFStone(on root: SCNNode) {
        if root.childNode(withName: "htAGFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGFStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCacaoRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGFSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCacaoRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGFCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCacaoRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGFBase(on root: SCNNode) {
        if root.childNode(withName: "htAGFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGFBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCacaoRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGFShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCacaoRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCacaoRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
