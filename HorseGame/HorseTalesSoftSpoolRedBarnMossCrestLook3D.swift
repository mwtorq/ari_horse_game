import SceneKit
import UIKit

/// Soft HT SoftSpoolRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBCBlooms(on: root)
        addKBCStems(on: root)
        addKBCLeaves(on: root)
        addKBCBees(on: root)
        addKBCDew(on: root)
        addKBCGrass(on: root)
        addKBCButterfly(on: root)
        addKBCStone(on: root)
        addKBCSoil(on: root)
        addKBCCloth(on: root)
        addKBCBase(on: root)
        addKBCShadow(on: root)
        polishSoftSpoolRedBarnMossCrestMaterials(on: root)
    }

    private static func addKBCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBCStems(on root: SCNNode) {
        if root.childNode(withName: "htKBCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBCBees(on root: SCNNode) {
        if root.childNode(withName: "htKBCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBCDew(on root: SCNNode) {
        if root.childNode(withName: "htKBCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBCGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBCStone(on root: SCNNode) {
        if root.childNode(withName: "htKBCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBCSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpoolRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBCCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpoolRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBCBase(on root: SCNNode) {
        if root.childNode(withName: "htKBCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpoolRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBCShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpoolRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
