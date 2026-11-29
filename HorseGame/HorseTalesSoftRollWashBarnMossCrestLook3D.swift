import SceneKit
import UIKit

/// Soft HT SoftRollWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTCBlooms(on: root)
        addJTCStems(on: root)
        addJTCLeaves(on: root)
        addJTCBees(on: root)
        addJTCDew(on: root)
        addJTCGrass(on: root)
        addJTCButterfly(on: root)
        addJTCStone(on: root)
        addJTCSoil(on: root)
        addJTCCloth(on: root)
        addJTCBase(on: root)
        addJTCShadow(on: root)
        polishSoftRollWashBarnMossCrestMaterials(on: root)
    }

    private static func addJTCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTCStems(on root: SCNNode) {
        if root.childNode(withName: "htJTCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTCBees(on root: SCNNode) {
        if root.childNode(withName: "htJTCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTCDew(on root: SCNNode) {
        if root.childNode(withName: "htJTCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTCStone(on root: SCNNode) {
        if root.childNode(withName: "htJTCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTCBase(on root: SCNNode) {
        if root.childNode(withName: "htJTCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
