import SceneKit
import UIKit

/// Soft HT SoftDropseedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDropseedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLbxBlooms(on: root)
        addLbxStems(on: root)
        addLbxLeaves(on: root)
        addLbxBees(on: root)
        addLbxDew(on: root)
        addLbxGrass(on: root)
        addLbxButterfly(on: root)
        addLbxStone(on: root)
        addLbxSoil(on: root)
        addLbxCloth(on: root)
        addLbxBase(on: root)
        addLbxShadow(on: root)
        polishSoftDropseedMossCrestMaterials(on: root)
    }

    private static func addLbxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLbxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbxBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDropseedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbxStems(on root: SCNNode) {
        if root.childNode(withName: "htLbxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbxStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDropseedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLbxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbxLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDropseedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLbxBees(on root: SCNNode) {
        if root.childNode(withName: "htLbxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbxBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDropseedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbxDew(on root: SCNNode) {
        if root.childNode(withName: "htLbxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbxDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDropseedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLbxGrass(on root: SCNNode) {
        if root.childNode(withName: "htLbxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbxGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDropseedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLbxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLbxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbxButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDropseedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbxStone(on root: SCNNode) {
        if root.childNode(withName: "htLbxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbxStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDropseedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbxSoil(on root: SCNNode) {
        if root.childNode(withName: "htLbxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbxSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDropseedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbxCloth(on root: SCNNode) {
        if root.childNode(withName: "htLbxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbxCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDropseedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbxBase(on root: SCNNode) {
        if root.childNode(withName: "htLbxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbxBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDropseedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbxShadow(on root: SCNNode) {
        if root.childNode(withName: "htLbxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbxShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDropseedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDropseedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
