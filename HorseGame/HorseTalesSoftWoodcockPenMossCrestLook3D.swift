import SceneKit
import UIKit

/// Soft HT SoftWoodcockPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodcockPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNSBlooms(on: root)
        addBNSStems(on: root)
        addBNSLeaves(on: root)
        addBNSBees(on: root)
        addBNSDew(on: root)
        addBNSGrass(on: root)
        addBNSButterfly(on: root)
        addBNSStone(on: root)
        addBNSSoil(on: root)
        addBNSCloth(on: root)
        addBNSBase(on: root)
        addBNSShadow(on: root)
        polishSoftWoodcockPenMossCrestMaterials(on: root)
    }

    private static func addBNSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNSBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodcockPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNSStems(on root: SCNNode) {
        if root.childNode(withName: "htBNSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNSStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodcockPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNSLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodcockPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNSBees(on root: SCNNode) {
        if root.childNode(withName: "htBNSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNSBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodcockPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNSDew(on root: SCNNode) {
        if root.childNode(withName: "htBNSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNSDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodcockPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNSGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodcockPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNSButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodcockPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNSStone(on root: SCNNode) {
        if root.childNode(withName: "htBNSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNSStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodcockPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNSSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWoodcockPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNSCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWoodcockPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNSBase(on root: SCNNode) {
        if root.childNode(withName: "htBNSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNSBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWoodcockPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNSShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWoodcockPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodcockPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
