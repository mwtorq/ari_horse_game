import SceneKit
import UIKit

/// Soft HT SoftEdgeSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJPBlooms(on: root)
        addKJPStems(on: root)
        addKJPLeaves(on: root)
        addKJPBees(on: root)
        addKJPDew(on: root)
        addKJPGrass(on: root)
        addKJPButterfly(on: root)
        addKJPStone(on: root)
        addKJPSoil(on: root)
        addKJPCloth(on: root)
        addKJPBase(on: root)
        addKJPShadow(on: root)
        polishSoftEdgeSilverBarnMossCrestMaterials(on: root)
    }

    private static func addKJPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJPStems(on root: SCNNode) {
        if root.childNode(withName: "htKJPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJPBees(on root: SCNNode) {
        if root.childNode(withName: "htKJPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJPDew(on root: SCNNode) {
        if root.childNode(withName: "htKJPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJPStone(on root: SCNNode) {
        if root.childNode(withName: "htKJPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJPBase(on root: SCNNode) {
        if root.childNode(withName: "htKJPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
