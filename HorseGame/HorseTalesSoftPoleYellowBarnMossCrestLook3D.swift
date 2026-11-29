import SceneKit
import UIKit

/// Soft HT SoftPoleYellowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoleYellowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNMBlooms(on: root)
        addFNMStems(on: root)
        addFNMLeaves(on: root)
        addFNMBees(on: root)
        addFNMDew(on: root)
        addFNMGrass(on: root)
        addFNMButterfly(on: root)
        addFNMStone(on: root)
        addFNMSoil(on: root)
        addFNMCloth(on: root)
        addFNMBase(on: root)
        addFNMShadow(on: root)
        polishSoftPoleYellowBarnMossCrestMaterials(on: root)
    }

    private static func addFNMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoleYellowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNMStems(on root: SCNNode) {
        if root.childNode(withName: "htFNMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoleYellowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoleYellowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNMBees(on root: SCNNode) {
        if root.childNode(withName: "htFNMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoleYellowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNMDew(on root: SCNNode) {
        if root.childNode(withName: "htFNMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoleYellowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoleYellowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoleYellowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNMStone(on root: SCNNode) {
        if root.childNode(withName: "htFNMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoleYellowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPoleYellowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPoleYellowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNMBase(on root: SCNNode) {
        if root.childNode(withName: "htFNMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPoleYellowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPoleYellowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoleYellowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
