import SceneKit
import UIKit

/// Soft HT SoftLipClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLMBlooms(on: root)
        addKLMStems(on: root)
        addKLMLeaves(on: root)
        addKLMBees(on: root)
        addKLMDew(on: root)
        addKLMGrass(on: root)
        addKLMButterfly(on: root)
        addKLMStone(on: root)
        addKLMSoil(on: root)
        addKLMCloth(on: root)
        addKLMBase(on: root)
        addKLMShadow(on: root)
        polishSoftLipClockBarnMossCrestMaterials(on: root)
    }

    private static func addKLMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLMStems(on root: SCNNode) {
        if root.childNode(withName: "htKLMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLMBees(on root: SCNNode) {
        if root.childNode(withName: "htKLMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLMDew(on root: SCNNode) {
        if root.childNode(withName: "htKLMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLMGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLMStone(on root: SCNNode) {
        if root.childNode(withName: "htKLMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLMSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLipClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLMCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLipClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLMBase(on root: SCNNode) {
        if root.childNode(withName: "htKLMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLipClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLMShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLipClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
