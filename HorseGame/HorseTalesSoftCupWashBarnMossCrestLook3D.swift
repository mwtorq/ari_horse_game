import SceneKit
import UIKit

/// Soft HT SoftCupWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDCBlooms(on: root)
        addJDCStems(on: root)
        addJDCLeaves(on: root)
        addJDCBees(on: root)
        addJDCDew(on: root)
        addJDCGrass(on: root)
        addJDCButterfly(on: root)
        addJDCStone(on: root)
        addJDCSoil(on: root)
        addJDCCloth(on: root)
        addJDCBase(on: root)
        addJDCShadow(on: root)
        polishSoftCupWashBarnMossCrestMaterials(on: root)
    }

    private static func addJDCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDCStems(on root: SCNNode) {
        if root.childNode(withName: "htJDCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDCBees(on root: SCNNode) {
        if root.childNode(withName: "htJDCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDCDew(on root: SCNNode) {
        if root.childNode(withName: "htJDCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDCStone(on root: SCNNode) {
        if root.childNode(withName: "htJDCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDCBase(on root: SCNNode) {
        if root.childNode(withName: "htJDCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
