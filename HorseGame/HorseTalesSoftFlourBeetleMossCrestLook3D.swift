import SceneKit
import UIKit

/// Soft HT SoftFlourBeetleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlourBeetleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGRBlooms(on: root)
        addBGRStems(on: root)
        addBGRLeaves(on: root)
        addBGRBees(on: root)
        addBGRDew(on: root)
        addBGRGrass(on: root)
        addBGRButterfly(on: root)
        addBGRStone(on: root)
        addBGRSoil(on: root)
        addBGRCloth(on: root)
        addBGRBase(on: root)
        addBGRShadow(on: root)
        polishSoftFlourBeetleMossCrestMaterials(on: root)
    }

    private static func addBGRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlourBeetleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGRStems(on root: SCNNode) {
        if root.childNode(withName: "htBGRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlourBeetleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlourBeetleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGRBees(on root: SCNNode) {
        if root.childNode(withName: "htBGRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlourBeetleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGRDew(on root: SCNNode) {
        if root.childNode(withName: "htBGRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlourBeetleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlourBeetleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlourBeetleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGRStone(on root: SCNNode) {
        if root.childNode(withName: "htBGRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlourBeetleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlourBeetleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlourBeetleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGRBase(on root: SCNNode) {
        if root.childNode(withName: "htBGRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlourBeetleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlourBeetleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlourBeetleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
