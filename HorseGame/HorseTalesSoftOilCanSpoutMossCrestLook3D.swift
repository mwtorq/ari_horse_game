import SceneKit
import UIKit

/// Soft HT SoftOilCanSpoutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOilCanSpoutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQRBlooms(on: root)
        addCQRStems(on: root)
        addCQRLeaves(on: root)
        addCQRBees(on: root)
        addCQRDew(on: root)
        addCQRGrass(on: root)
        addCQRButterfly(on: root)
        addCQRStone(on: root)
        addCQRSoil(on: root)
        addCQRCloth(on: root)
        addCQRBase(on: root)
        addCQRShadow(on: root)
        polishSoftOilCanSpoutMossCrestMaterials(on: root)
    }

    private static func addCQRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQRBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOilCanSpoutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQRStems(on root: SCNNode) {
        if root.childNode(withName: "htCQRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQRStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOilCanSpoutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQRLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOilCanSpoutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQRBees(on root: SCNNode) {
        if root.childNode(withName: "htCQRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQRBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOilCanSpoutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQRDew(on root: SCNNode) {
        if root.childNode(withName: "htCQRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQRDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOilCanSpoutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQRGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOilCanSpoutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQRButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOilCanSpoutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQRStone(on root: SCNNode) {
        if root.childNode(withName: "htCQRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQRStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOilCanSpoutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQRSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOilCanSpoutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQRCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOilCanSpoutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQRBase(on root: SCNNode) {
        if root.childNode(withName: "htCQRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQRBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOilCanSpoutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQRShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOilCanSpoutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOilCanSpoutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
