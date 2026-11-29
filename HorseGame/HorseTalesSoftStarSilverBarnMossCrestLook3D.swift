import SceneKit
import UIKit

/// Soft HT SoftStarSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPXBlooms(on: root)
        addJPXStems(on: root)
        addJPXLeaves(on: root)
        addJPXBees(on: root)
        addJPXDew(on: root)
        addJPXGrass(on: root)
        addJPXButterfly(on: root)
        addJPXStone(on: root)
        addJPXSoil(on: root)
        addJPXCloth(on: root)
        addJPXBase(on: root)
        addJPXShadow(on: root)
        polishSoftStarSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJPXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPXStems(on root: SCNNode) {
        if root.childNode(withName: "htJPXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPXBees(on root: SCNNode) {
        if root.childNode(withName: "htJPXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPXDew(on root: SCNNode) {
        if root.childNode(withName: "htJPXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPXStone(on root: SCNNode) {
        if root.childNode(withName: "htJPXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPXBase(on root: SCNNode) {
        if root.childNode(withName: "htJPXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
