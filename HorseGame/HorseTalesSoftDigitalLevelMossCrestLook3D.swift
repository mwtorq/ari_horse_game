import SceneKit
import UIKit

/// Soft HT SoftDigitalLevelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDigitalLevelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZRBlooms(on: root)
        addCZRStems(on: root)
        addCZRLeaves(on: root)
        addCZRBees(on: root)
        addCZRDew(on: root)
        addCZRGrass(on: root)
        addCZRButterfly(on: root)
        addCZRStone(on: root)
        addCZRSoil(on: root)
        addCZRCloth(on: root)
        addCZRBase(on: root)
        addCZRShadow(on: root)
        polishSoftDigitalLevelMossCrestMaterials(on: root)
    }

    private static func addCZRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDigitalLevelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZRStems(on root: SCNNode) {
        if root.childNode(withName: "htCZRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDigitalLevelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDigitalLevelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZRBees(on root: SCNNode) {
        if root.childNode(withName: "htCZRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDigitalLevelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZRDew(on root: SCNNode) {
        if root.childNode(withName: "htCZRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDigitalLevelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDigitalLevelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDigitalLevelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZRStone(on root: SCNNode) {
        if root.childNode(withName: "htCZRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDigitalLevelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDigitalLevelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDigitalLevelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZRBase(on root: SCNNode) {
        if root.childNode(withName: "htCZRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDigitalLevelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDigitalLevelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDigitalLevelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
