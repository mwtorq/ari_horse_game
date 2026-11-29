import SceneKit
import UIKit

/// Soft HT SoftDiamondChiselMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiamondChiselMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBRBlooms(on: root)
        addDBRStems(on: root)
        addDBRLeaves(on: root)
        addDBRBees(on: root)
        addDBRDew(on: root)
        addDBRGrass(on: root)
        addDBRButterfly(on: root)
        addDBRStone(on: root)
        addDBRSoil(on: root)
        addDBRCloth(on: root)
        addDBRBase(on: root)
        addDBRShadow(on: root)
        polishSoftDiamondChiselMossCrestMaterials(on: root)
    }

    private static func addDBRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBRBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiamondChiselMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBRStems(on root: SCNNode) {
        if root.childNode(withName: "htDBRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBRStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiamondChiselMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBRLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiamondChiselMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBRBees(on root: SCNNode) {
        if root.childNode(withName: "htDBRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBRBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiamondChiselMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBRDew(on root: SCNNode) {
        if root.childNode(withName: "htDBRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBRDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiamondChiselMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBRGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiamondChiselMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBRButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiamondChiselMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBRStone(on root: SCNNode) {
        if root.childNode(withName: "htDBRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBRStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiamondChiselMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBRSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiamondChiselMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBRCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiamondChiselMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBRBase(on root: SCNNode) {
        if root.childNode(withName: "htDBRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBRBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiamondChiselMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBRShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiamondChiselMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiamondChiselMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
