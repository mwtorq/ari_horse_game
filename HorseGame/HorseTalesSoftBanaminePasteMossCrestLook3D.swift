import SceneKit
import UIKit

/// Soft HT SoftBanaminePasteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBanaminePasteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFECBlooms(on: root)
        addFECStems(on: root)
        addFECLeaves(on: root)
        addFECBees(on: root)
        addFECDew(on: root)
        addFECGrass(on: root)
        addFECButterfly(on: root)
        addFECStone(on: root)
        addFECSoil(on: root)
        addFECCloth(on: root)
        addFECBase(on: root)
        addFECShadow(on: root)
        polishSoftBanaminePasteMossCrestMaterials(on: root)
    }

    private static func addFECBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFECBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFECBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBanaminePasteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFECStems(on root: SCNNode) {
        if root.childNode(withName: "htFECStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFECStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBanaminePasteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFECLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFECLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFECLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBanaminePasteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFECBees(on root: SCNNode) {
        if root.childNode(withName: "htFECBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFECBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBanaminePasteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFECDew(on root: SCNNode) {
        if root.childNode(withName: "htFECDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFECDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBanaminePasteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFECGrass(on root: SCNNode) {
        if root.childNode(withName: "htFECGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFECGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBanaminePasteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFECButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFECButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFECButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBanaminePasteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFECStone(on root: SCNNode) {
        if root.childNode(withName: "htFECStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFECStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBanaminePasteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFECSoil(on root: SCNNode) {
        if root.childNode(withName: "htFECSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFECSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBanaminePasteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFECCloth(on root: SCNNode) {
        if root.childNode(withName: "htFECCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFECCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBanaminePasteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFECBase(on root: SCNNode) {
        if root.childNode(withName: "htFECBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFECBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBanaminePasteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFECShadow(on root: SCNNode) {
        if root.childNode(withName: "htFECShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFECShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBanaminePasteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBanaminePasteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
