import SceneKit
import UIKit

/// Soft HT SoftCattailBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCattailBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANRBlooms(on: root)
        addANRStems(on: root)
        addANRLeaves(on: root)
        addANRBees(on: root)
        addANRDew(on: root)
        addANRGrass(on: root)
        addANRButterfly(on: root)
        addANRStone(on: root)
        addANRSoil(on: root)
        addANRCloth(on: root)
        addANRBase(on: root)
        addANRShadow(on: root)
        polishSoftCattailBedMossCrestMaterials(on: root)
    }

    private static func addANRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCattailBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANRStems(on root: SCNNode) {
        if root.childNode(withName: "htANRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCattailBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCattailBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANRBees(on root: SCNNode) {
        if root.childNode(withName: "htANRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCattailBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANRDew(on root: SCNNode) {
        if root.childNode(withName: "htANRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCattailBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANRGrass(on root: SCNNode) {
        if root.childNode(withName: "htANRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCattailBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCattailBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANRStone(on root: SCNNode) {
        if root.childNode(withName: "htANRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCattailBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANRSoil(on root: SCNNode) {
        if root.childNode(withName: "htANRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCattailBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANRCloth(on root: SCNNode) {
        if root.childNode(withName: "htANRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCattailBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANRBase(on root: SCNNode) {
        if root.childNode(withName: "htANRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCattailBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANRShadow(on root: SCNNode) {
        if root.childNode(withName: "htANRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCattailBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCattailBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
