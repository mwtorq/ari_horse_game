import SceneKit
import UIKit

/// Soft HT SoftBreakerLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreakerLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAMBlooms(on: root)
        addEAMStems(on: root)
        addEAMLeaves(on: root)
        addEAMBees(on: root)
        addEAMDew(on: root)
        addEAMGrass(on: root)
        addEAMButterfly(on: root)
        addEAMStone(on: root)
        addEAMSoil(on: root)
        addEAMCloth(on: root)
        addEAMBase(on: root)
        addEAMShadow(on: root)
        polishSoftBreakerLabelMossCrestMaterials(on: root)
    }

    private static func addEAMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreakerLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAMStems(on root: SCNNode) {
        if root.childNode(withName: "htEAMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreakerLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreakerLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAMBees(on root: SCNNode) {
        if root.childNode(withName: "htEAMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreakerLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAMDew(on root: SCNNode) {
        if root.childNode(withName: "htEAMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreakerLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreakerLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreakerLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAMStone(on root: SCNNode) {
        if root.childNode(withName: "htEAMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreakerLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreakerLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreakerLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAMBase(on root: SCNNode) {
        if root.childNode(withName: "htEAMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreakerLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreakerLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreakerLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
