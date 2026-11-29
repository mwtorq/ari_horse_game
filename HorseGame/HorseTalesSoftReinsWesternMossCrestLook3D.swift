import SceneKit
import UIKit

/// Soft HT SoftReinsWesternMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinsWesternMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIZBlooms(on: root)
        addFIZStems(on: root)
        addFIZLeaves(on: root)
        addFIZBees(on: root)
        addFIZDew(on: root)
        addFIZGrass(on: root)
        addFIZButterfly(on: root)
        addFIZStone(on: root)
        addFIZSoil(on: root)
        addFIZCloth(on: root)
        addFIZBase(on: root)
        addFIZShadow(on: root)
        polishSoftReinsWesternMossCrestMaterials(on: root)
    }

    private static func addFIZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinsWesternMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIZStems(on root: SCNNode) {
        if root.childNode(withName: "htFIZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinsWesternMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinsWesternMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIZBees(on root: SCNNode) {
        if root.childNode(withName: "htFIZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinsWesternMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIZDew(on root: SCNNode) {
        if root.childNode(withName: "htFIZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinsWesternMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinsWesternMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinsWesternMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIZStone(on root: SCNNode) {
        if root.childNode(withName: "htFIZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinsWesternMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinsWesternMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinsWesternMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIZBase(on root: SCNNode) {
        if root.childNode(withName: "htFIZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinsWesternMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinsWesternMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinsWesternMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
