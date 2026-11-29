import SceneKit
import UIKit

/// Soft HT SoftSpoolTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCCBlooms(on: root)
        addKCCStems(on: root)
        addKCCLeaves(on: root)
        addKCCBees(on: root)
        addKCCDew(on: root)
        addKCCGrass(on: root)
        addKCCButterfly(on: root)
        addKCCStone(on: root)
        addKCCSoil(on: root)
        addKCCCloth(on: root)
        addKCCBase(on: root)
        addKCCShadow(on: root)
        polishSoftSpoolTrayBarnMossCrestMaterials(on: root)
    }

    private static func addKCCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCCStems(on root: SCNNode) {
        if root.childNode(withName: "htKCCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCCBees(on root: SCNNode) {
        if root.childNode(withName: "htKCCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCCDew(on root: SCNNode) {
        if root.childNode(withName: "htKCCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCCGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCCStone(on root: SCNNode) {
        if root.childNode(withName: "htKCCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCCSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCCCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCCBase(on root: SCNNode) {
        if root.childNode(withName: "htKCCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCCShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
