import SceneKit
import UIKit

/// Soft HT SoftCrossTieFanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieFanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDCBlooms(on: root)
        addHDCStems(on: root)
        addHDCLeaves(on: root)
        addHDCBees(on: root)
        addHDCDew(on: root)
        addHDCGrass(on: root)
        addHDCButterfly(on: root)
        addHDCStone(on: root)
        addHDCSoil(on: root)
        addHDCCloth(on: root)
        addHDCBase(on: root)
        addHDCShadow(on: root)
        polishSoftCrossTieFanMossCrestMaterials(on: root)
    }

    private static func addHDCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieFanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDCStems(on root: SCNNode) {
        if root.childNode(withName: "htHDCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieFanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieFanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDCBees(on root: SCNNode) {
        if root.childNode(withName: "htHDCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieFanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDCDew(on root: SCNNode) {
        if root.childNode(withName: "htHDCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieFanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieFanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieFanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDCStone(on root: SCNNode) {
        if root.childNode(withName: "htHDCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieFanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrossTieFanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrossTieFanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDCBase(on root: SCNNode) {
        if root.childNode(withName: "htHDCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrossTieFanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrossTieFanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieFanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
