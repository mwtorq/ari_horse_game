import SceneKit
import UIKit

/// Soft HT SoftFenceStretcherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceStretcherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOEBlooms(on: root)
        addCOEStems(on: root)
        addCOELeaves(on: root)
        addCOEBees(on: root)
        addCOEDew(on: root)
        addCOEGrass(on: root)
        addCOEButterfly(on: root)
        addCOEStone(on: root)
        addCOESoil(on: root)
        addCOECloth(on: root)
        addCOEBase(on: root)
        addCOEShadow(on: root)
        polishSoftFenceStretcherMossCrestMaterials(on: root)
    }

    private static func addCOEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceStretcherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOEStems(on root: SCNNode) {
        if root.childNode(withName: "htCOEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceStretcherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceStretcherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOEBees(on root: SCNNode) {
        if root.childNode(withName: "htCOEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceStretcherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOEDew(on root: SCNNode) {
        if root.childNode(withName: "htCOEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceStretcherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceStretcherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceStretcherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOEStone(on root: SCNNode) {
        if root.childNode(withName: "htCOEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceStretcherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOESoil(on root: SCNNode) {
        if root.childNode(withName: "htCOESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceStretcherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOECloth(on root: SCNNode) {
        if root.childNode(withName: "htCOECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceStretcherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOEBase(on root: SCNNode) {
        if root.childNode(withName: "htCOEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceStretcherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceStretcherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceStretcherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
