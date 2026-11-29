import SceneKit
import UIKit

/// Soft HT SoftLabCoatHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLabCoatHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLMBlooms(on: root)
        addCLMStems(on: root)
        addCLMLeaves(on: root)
        addCLMBees(on: root)
        addCLMDew(on: root)
        addCLMGrass(on: root)
        addCLMButterfly(on: root)
        addCLMStone(on: root)
        addCLMSoil(on: root)
        addCLMCloth(on: root)
        addCLMBase(on: root)
        addCLMShadow(on: root)
        polishSoftLabCoatHookMossCrestMaterials(on: root)
    }

    private static func addCLMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLabCoatHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLMStems(on root: SCNNode) {
        if root.childNode(withName: "htCLMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLabCoatHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLabCoatHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLMBees(on root: SCNNode) {
        if root.childNode(withName: "htCLMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLabCoatHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLMDew(on root: SCNNode) {
        if root.childNode(withName: "htCLMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLabCoatHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLabCoatHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLabCoatHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLMStone(on root: SCNNode) {
        if root.childNode(withName: "htCLMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLabCoatHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLabCoatHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLabCoatHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLMBase(on root: SCNNode) {
        if root.childNode(withName: "htCLMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLabCoatHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLabCoatHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLabCoatHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
