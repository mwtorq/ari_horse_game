import SceneKit
import UIKit

/// Soft HT SoftCoilHoseAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoilHoseAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELMBlooms(on: root)
        addELMStems(on: root)
        addELMLeaves(on: root)
        addELMBees(on: root)
        addELMDew(on: root)
        addELMGrass(on: root)
        addELMButterfly(on: root)
        addELMStone(on: root)
        addELMSoil(on: root)
        addELMCloth(on: root)
        addELMBase(on: root)
        addELMShadow(on: root)
        polishSoftCoilHoseAirMossCrestMaterials(on: root)
    }

    private static func addELMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoilHoseAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELMStems(on root: SCNNode) {
        if root.childNode(withName: "htELMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoilHoseAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoilHoseAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELMBees(on root: SCNNode) {
        if root.childNode(withName: "htELMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoilHoseAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELMDew(on root: SCNNode) {
        if root.childNode(withName: "htELMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoilHoseAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELMGrass(on root: SCNNode) {
        if root.childNode(withName: "htELMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoilHoseAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoilHoseAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELMStone(on root: SCNNode) {
        if root.childNode(withName: "htELMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoilHoseAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELMSoil(on root: SCNNode) {
        if root.childNode(withName: "htELMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoilHoseAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELMCloth(on root: SCNNode) {
        if root.childNode(withName: "htELMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoilHoseAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELMBase(on root: SCNNode) {
        if root.childNode(withName: "htELMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoilHoseAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELMShadow(on root: SCNNode) {
        if root.childNode(withName: "htELMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoilHoseAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoilHoseAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
