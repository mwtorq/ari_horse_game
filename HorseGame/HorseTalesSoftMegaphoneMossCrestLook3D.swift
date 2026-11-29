import SceneKit
import UIKit

/// Soft HT SoftMegaphoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMegaphoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBMBlooms(on: root)
        addEBMStems(on: root)
        addEBMLeaves(on: root)
        addEBMBees(on: root)
        addEBMDew(on: root)
        addEBMGrass(on: root)
        addEBMButterfly(on: root)
        addEBMStone(on: root)
        addEBMSoil(on: root)
        addEBMCloth(on: root)
        addEBMBase(on: root)
        addEBMShadow(on: root)
        polishSoftMegaphoneMossCrestMaterials(on: root)
    }

    private static func addEBMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMegaphoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBMStems(on root: SCNNode) {
        if root.childNode(withName: "htEBMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMegaphoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMegaphoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBMBees(on root: SCNNode) {
        if root.childNode(withName: "htEBMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMegaphoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBMDew(on root: SCNNode) {
        if root.childNode(withName: "htEBMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMegaphoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMegaphoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMegaphoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBMStone(on root: SCNNode) {
        if root.childNode(withName: "htEBMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMegaphoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMegaphoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMegaphoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBMBase(on root: SCNNode) {
        if root.childNode(withName: "htEBMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMegaphoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMegaphoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMegaphoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
