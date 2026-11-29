import SceneKit
import UIKit

/// Soft HT SoftConcordRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConcordRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMFBlooms(on: root)
        addAMFStems(on: root)
        addAMFLeaves(on: root)
        addAMFBees(on: root)
        addAMFDew(on: root)
        addAMFGrass(on: root)
        addAMFButterfly(on: root)
        addAMFStone(on: root)
        addAMFSoil(on: root)
        addAMFCloth(on: root)
        addAMFBase(on: root)
        addAMFShadow(on: root)
        polishSoftConcordRowMossCrestMaterials(on: root)
    }

    private static func addAMFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMFBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softConcordRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMFStems(on root: SCNNode) {
        if root.childNode(withName: "htAMFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMFStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softConcordRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMFLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softConcordRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMFBees(on root: SCNNode) {
        if root.childNode(withName: "htAMFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMFBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softConcordRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMFDew(on root: SCNNode) {
        if root.childNode(withName: "htAMFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMFDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softConcordRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMFGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softConcordRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMFButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softConcordRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMFStone(on root: SCNNode) {
        if root.childNode(withName: "htAMFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMFStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softConcordRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMFSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softConcordRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMFCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softConcordRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMFBase(on root: SCNNode) {
        if root.childNode(withName: "htAMFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMFBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softConcordRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMFShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softConcordRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConcordRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
