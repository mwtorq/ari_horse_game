import SceneKit
import UIKit

/// Soft HT SoftCrossTieBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRCBlooms(on: root)
        addFRCStems(on: root)
        addFRCLeaves(on: root)
        addFRCBees(on: root)
        addFRCDew(on: root)
        addFRCGrass(on: root)
        addFRCButterfly(on: root)
        addFRCStone(on: root)
        addFRCSoil(on: root)
        addFRCCloth(on: root)
        addFRCBase(on: root)
        addFRCShadow(on: root)
        polishSoftCrossTieBarnMossCrestMaterials(on: root)
    }

    private static func addFRCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRCStems(on root: SCNNode) {
        if root.childNode(withName: "htFRCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRCBees(on root: SCNNode) {
        if root.childNode(withName: "htFRCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRCDew(on root: SCNNode) {
        if root.childNode(withName: "htFRCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRCStone(on root: SCNNode) {
        if root.childNode(withName: "htFRCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRCBase(on root: SCNNode) {
        if root.childNode(withName: "htFRCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
