import SceneKit
import UIKit

/// Soft HT SoftStableBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRSBlooms(on: root)
        addGRSStems(on: root)
        addGRSLeaves(on: root)
        addGRSBees(on: root)
        addGRSDew(on: root)
        addGRSGrass(on: root)
        addGRSButterfly(on: root)
        addGRSStone(on: root)
        addGRSSoil(on: root)
        addGRSCloth(on: root)
        addGRSBase(on: root)
        addGRSShadow(on: root)
        polishSoftStableBootMossCrestMaterials(on: root)
    }

    private static func addGRSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRSStems(on root: SCNNode) {
        if root.childNode(withName: "htGRSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRSBees(on root: SCNNode) {
        if root.childNode(withName: "htGRSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRSDew(on root: SCNNode) {
        if root.childNode(withName: "htGRSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRSStone(on root: SCNNode) {
        if root.childNode(withName: "htGRSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRSBase(on root: SCNNode) {
        if root.childNode(withName: "htGRSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
