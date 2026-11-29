import SceneKit
import UIKit

/// Soft HT SoftForsythiaHedgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForsythiaHedgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANXBlooms(on: root)
        addANXStems(on: root)
        addANXLeaves(on: root)
        addANXBees(on: root)
        addANXDew(on: root)
        addANXGrass(on: root)
        addANXButterfly(on: root)
        addANXStone(on: root)
        addANXSoil(on: root)
        addANXCloth(on: root)
        addANXBase(on: root)
        addANXShadow(on: root)
        polishSoftForsythiaHedgeMossCrestMaterials(on: root)
    }

    private static func addANXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANXBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softForsythiaHedgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANXStems(on root: SCNNode) {
        if root.childNode(withName: "htANXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANXStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softForsythiaHedgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANXLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softForsythiaHedgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANXBees(on root: SCNNode) {
        if root.childNode(withName: "htANXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANXBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softForsythiaHedgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANXDew(on root: SCNNode) {
        if root.childNode(withName: "htANXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANXDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softForsythiaHedgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANXGrass(on root: SCNNode) {
        if root.childNode(withName: "htANXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANXGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softForsythiaHedgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANXButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softForsythiaHedgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANXStone(on root: SCNNode) {
        if root.childNode(withName: "htANXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANXStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softForsythiaHedgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANXSoil(on root: SCNNode) {
        if root.childNode(withName: "htANXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANXSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForsythiaHedgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANXCloth(on root: SCNNode) {
        if root.childNode(withName: "htANXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANXCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForsythiaHedgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANXBase(on root: SCNNode) {
        if root.childNode(withName: "htANXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANXBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForsythiaHedgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANXShadow(on root: SCNNode) {
        if root.childNode(withName: "htANXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANXShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForsythiaHedgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForsythiaHedgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
