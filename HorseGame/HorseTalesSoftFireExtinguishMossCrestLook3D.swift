import SceneKit
import UIKit

/// Soft HT SoftFireExtinguishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFireExtinguishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWMBlooms(on: root)
        addFWMStems(on: root)
        addFWMLeaves(on: root)
        addFWMBees(on: root)
        addFWMDew(on: root)
        addFWMGrass(on: root)
        addFWMButterfly(on: root)
        addFWMStone(on: root)
        addFWMSoil(on: root)
        addFWMCloth(on: root)
        addFWMBase(on: root)
        addFWMShadow(on: root)
        polishSoftFireExtinguishMossCrestMaterials(on: root)
    }

    private static func addFWMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFireExtinguishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWMStems(on root: SCNNode) {
        if root.childNode(withName: "htFWMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFireExtinguishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFireExtinguishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWMBees(on root: SCNNode) {
        if root.childNode(withName: "htFWMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFireExtinguishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWMDew(on root: SCNNode) {
        if root.childNode(withName: "htFWMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFireExtinguishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFireExtinguishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFireExtinguishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWMStone(on root: SCNNode) {
        if root.childNode(withName: "htFWMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFireExtinguishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFireExtinguishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFireExtinguishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWMBase(on root: SCNNode) {
        if root.childNode(withName: "htFWMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFireExtinguishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFireExtinguishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFireExtinguishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
