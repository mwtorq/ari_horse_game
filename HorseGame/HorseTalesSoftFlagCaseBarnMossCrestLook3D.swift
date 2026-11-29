import SceneKit
import UIKit

/// Soft HT SoftFlagCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXCBlooms(on: root)
        addIXCStems(on: root)
        addIXCLeaves(on: root)
        addIXCBees(on: root)
        addIXCDew(on: root)
        addIXCGrass(on: root)
        addIXCButterfly(on: root)
        addIXCStone(on: root)
        addIXCSoil(on: root)
        addIXCCloth(on: root)
        addIXCBase(on: root)
        addIXCShadow(on: root)
        polishSoftFlagCaseBarnMossCrestMaterials(on: root)
    }

    private static func addIXCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXCStems(on root: SCNNode) {
        if root.childNode(withName: "htIXCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXCBees(on root: SCNNode) {
        if root.childNode(withName: "htIXCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXCDew(on root: SCNNode) {
        if root.childNode(withName: "htIXCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXCStone(on root: SCNNode) {
        if root.childNode(withName: "htIXCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlagCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlagCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXCBase(on root: SCNNode) {
        if root.childNode(withName: "htIXCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlagCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlagCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
