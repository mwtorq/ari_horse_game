import SceneKit
import UIKit

/// Soft HT SoftHelmetHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRMBlooms(on: root)
        addFRMStems(on: root)
        addFRMLeaves(on: root)
        addFRMBees(on: root)
        addFRMDew(on: root)
        addFRMGrass(on: root)
        addFRMButterfly(on: root)
        addFRMStone(on: root)
        addFRMSoil(on: root)
        addFRMCloth(on: root)
        addFRMBase(on: root)
        addFRMShadow(on: root)
        polishSoftHelmetHookBarnMossCrestMaterials(on: root)
    }

    private static func addFRMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRMStems(on root: SCNNode) {
        if root.childNode(withName: "htFRMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRMBees(on root: SCNNode) {
        if root.childNode(withName: "htFRMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRMDew(on root: SCNNode) {
        if root.childNode(withName: "htFRMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRMStone(on root: SCNNode) {
        if root.childNode(withName: "htFRMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRMBase(on root: SCNNode) {
        if root.childNode(withName: "htFRMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
