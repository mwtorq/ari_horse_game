import SceneKit
import UIKit

/// Soft HT SoftMilkBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilkBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUCBlooms(on: root)
        addDUCStems(on: root)
        addDUCLeaves(on: root)
        addDUCBees(on: root)
        addDUCDew(on: root)
        addDUCGrass(on: root)
        addDUCButterfly(on: root)
        addDUCStone(on: root)
        addDUCSoil(on: root)
        addDUCCloth(on: root)
        addDUCBase(on: root)
        addDUCShadow(on: root)
        polishSoftMilkBoxMossCrestMaterials(on: root)
    }

    private static func addDUCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilkBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUCStems(on root: SCNNode) {
        if root.childNode(withName: "htDUCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilkBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilkBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUCBees(on root: SCNNode) {
        if root.childNode(withName: "htDUCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilkBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUCDew(on root: SCNNode) {
        if root.childNode(withName: "htDUCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilkBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilkBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilkBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUCStone(on root: SCNNode) {
        if root.childNode(withName: "htDUCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilkBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMilkBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMilkBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUCBase(on root: SCNNode) {
        if root.childNode(withName: "htDUCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMilkBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMilkBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilkBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
