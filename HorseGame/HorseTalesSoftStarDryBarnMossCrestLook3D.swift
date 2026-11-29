import SceneKit
import UIKit

/// Soft HT SoftStarDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQRBlooms(on: root)
        addJQRStems(on: root)
        addJQRLeaves(on: root)
        addJQRBees(on: root)
        addJQRDew(on: root)
        addJQRGrass(on: root)
        addJQRButterfly(on: root)
        addJQRStone(on: root)
        addJQRSoil(on: root)
        addJQRCloth(on: root)
        addJQRBase(on: root)
        addJQRShadow(on: root)
        polishSoftStarDryBarnMossCrestMaterials(on: root)
    }

    private static func addJQRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQRStems(on root: SCNNode) {
        if root.childNode(withName: "htJQRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQRBees(on root: SCNNode) {
        if root.childNode(withName: "htJQRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQRDew(on root: SCNNode) {
        if root.childNode(withName: "htJQRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQRStone(on root: SCNNode) {
        if root.childNode(withName: "htJQRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQRBase(on root: SCNNode) {
        if root.childNode(withName: "htJQRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
