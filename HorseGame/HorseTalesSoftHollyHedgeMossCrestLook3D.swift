import SceneKit
import UIKit

/// Soft HT SoftHollyHedgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHollyHedgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOSBlooms(on: root)
        addAOSStems(on: root)
        addAOSLeaves(on: root)
        addAOSBees(on: root)
        addAOSDew(on: root)
        addAOSGrass(on: root)
        addAOSButterfly(on: root)
        addAOSStone(on: root)
        addAOSSoil(on: root)
        addAOSCloth(on: root)
        addAOSBase(on: root)
        addAOSShadow(on: root)
        polishSoftHollyHedgeMossCrestMaterials(on: root)
    }

    private static func addAOSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHollyHedgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOSStems(on root: SCNNode) {
        if root.childNode(withName: "htAOSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHollyHedgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHollyHedgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOSBees(on root: SCNNode) {
        if root.childNode(withName: "htAOSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHollyHedgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOSDew(on root: SCNNode) {
        if root.childNode(withName: "htAOSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHollyHedgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHollyHedgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHollyHedgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOSStone(on root: SCNNode) {
        if root.childNode(withName: "htAOSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHollyHedgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHollyHedgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHollyHedgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOSBase(on root: SCNNode) {
        if root.childNode(withName: "htAOSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHollyHedgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHollyHedgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHollyHedgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
