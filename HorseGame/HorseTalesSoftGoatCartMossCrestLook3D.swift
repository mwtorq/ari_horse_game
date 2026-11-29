import SceneKit
import UIKit

/// Soft HT SoftGoatCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoatCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZMBlooms(on: root)
        addBZMStems(on: root)
        addBZMLeaves(on: root)
        addBZMBees(on: root)
        addBZMDew(on: root)
        addBZMGrass(on: root)
        addBZMButterfly(on: root)
        addBZMStone(on: root)
        addBZMSoil(on: root)
        addBZMCloth(on: root)
        addBZMBase(on: root)
        addBZMShadow(on: root)
        polishSoftGoatCartMossCrestMaterials(on: root)
    }

    private static func addBZMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoatCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZMStems(on root: SCNNode) {
        if root.childNode(withName: "htBZMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoatCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoatCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZMBees(on root: SCNNode) {
        if root.childNode(withName: "htBZMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoatCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZMDew(on root: SCNNode) {
        if root.childNode(withName: "htBZMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoatCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoatCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoatCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZMStone(on root: SCNNode) {
        if root.childNode(withName: "htBZMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoatCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGoatCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGoatCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZMBase(on root: SCNNode) {
        if root.childNode(withName: "htBZMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGoatCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGoatCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoatCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
