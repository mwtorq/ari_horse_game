import SceneKit
import UIKit

/// Soft HT SoftFenceStayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceStayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWEBlooms(on: root)
        addGWEStems(on: root)
        addGWELeaves(on: root)
        addGWEBees(on: root)
        addGWEDew(on: root)
        addGWEGrass(on: root)
        addGWEButterfly(on: root)
        addGWEStone(on: root)
        addGWESoil(on: root)
        addGWECloth(on: root)
        addGWEBase(on: root)
        addGWEShadow(on: root)
        polishSoftFenceStayBarnMossCrestMaterials(on: root)
    }

    private static func addGWEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceStayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWEStems(on root: SCNNode) {
        if root.childNode(withName: "htGWEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceStayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceStayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWEBees(on root: SCNNode) {
        if root.childNode(withName: "htGWEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceStayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWEDew(on root: SCNNode) {
        if root.childNode(withName: "htGWEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceStayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceStayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceStayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWEStone(on root: SCNNode) {
        if root.childNode(withName: "htGWEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceStayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWESoil(on root: SCNNode) {
        if root.childNode(withName: "htGWESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceStayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWECloth(on root: SCNNode) {
        if root.childNode(withName: "htGWECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceStayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWEBase(on root: SCNNode) {
        if root.childNode(withName: "htGWEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceStayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceStayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceStayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
